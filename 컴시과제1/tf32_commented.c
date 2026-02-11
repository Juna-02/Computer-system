#include <stdio.h>
#include "tf32.h"

tf32 int2tf32(int in) {
    tf32 result = 0;
    unsigned int abs = 0;
    int sign = 0;
    int index = 0;
    int bias = 127;
    int exp = 0;
    int significand = 0;
    if(in == 0) {                               // int 값이 0일 경우 0x00000을 반환.
        result = 0;
    } else {
        if(in < 0) {                            // int 값이 음수일 경우의 sign비트와 절댓값
            abs = ~((unsigned int)in) + 1;
            sign = 1;
        } else if(in > 0) {
            abs = in;
            sign = 0;
        }
        for(int i = 31; i>=0; i--) {            // MSB의 위치찾기
            if((abs >> i) & 1) {
                index = i;
                break;
            }
        }

        exp = index + bias;                     // bias 값을 더해 형식맞추기
        int guard =0;
        int round = 0;
        int sticky = 0;
        if(index > 10) {
            guard = ((abs << (31 - index + 11)) >> 31) & 1;
        }
        if(index > 11) {
            round = ((abs << (31 - index + 12)) >> 31) & 1;
        }
        if(index > 12) {
            if(((abs << (31 - index + 13)) | 0U) == 0) {
                sticky = 0;
            } else {
                sticky = 1;
            }
        }
        significand = (abs << (32 - index)) >> 22;  // MSB다음 비트가 가장 왼쪽으로 오도록 shift한 후 10자리가 남도록 오른쪽으로 shift.
        int lsb = (significand & 0x00000001);
        if(guard == 1) {                        // 반올림 규칙.
            if(round == 1) {                    // G,R이 1이면 올림
                significand += 1;
            } else if(round == 0){
                if(sticky == 1) {significand += 1;} // G,R,S가 1, 0, 1일 경우 올림
                else if (sticky == 0){          // G,R,S가 1,0,0일 경우 significand의 lsb를 확인하고 짝수방향으로 처리
                    if(lsb == 1) {
                        significand += 1;
                    }
                }
            }
        }
        if(significand > 0x3FF) {               // significand가 10비트의 최대값에서 +1 되어 오버플로우가 발생한 경우
            significand = 0;                    // significand를 0으로 만들고
            exp += 1;                           // 지수를 1 증가시킴
        }
        result = (sign << 18) | (exp << 10) | significand;
    }

    return result;
}

int tf322int(tf32 in) {
    int result = 0;
    int sign = 0;
    int exp = 0;
    int bias = 127;
    int significand = 0;                        // tf32를 위한 변수들 초기화
    int TMIN = 0x80000000;                      // TMIN, TMAX 상수 만들기
    int TMAX = 0x7FFFFFFF;

    sign = in >> 18;
    exp = (in >> 10) & 0xFF;
    significand = in & 0x3FF;                   // shift와 masking을 통해 sign, exp, significand 추출

    if(exp == 0x00) {                           // Denormalized - exp가 0인 경우, 0으로 처리.
        result = 0;
    } else if(exp == 0xFF) {                    // Denormalized - exp의 비트가 모두 1인 경우.
        if(significand == 0) {                  // +-infinity의 경우
            if(sign == 1) {
                result = TMIN;
            } else if(sign == 0) {
                result = TMAX;
            }
        } else {
            result = TMIN;                      // NaN의 경우
        }
    } else {
        if(exp >= 158) {                        // 값이 TMIN 이하 혹은 TMAX 이상인 경우
            if(sign == 1) {
                result = TMIN;
            } else if(sign == 0) {
                result = TMAX;
            }
        } else {                                // 일반적인 경우
            int guard =0;
            int round = 0;
            int sticky = 0;
            int lsb = 0;

            if(exp >= 137) {                    // 소수점이 존재하지 않아 반올림을 고려하지 않는 경우
                result = ((significand + 1024) << (exp - 137));
            } else {
                lsb = ((significand + 1024) >> (137 - exp)) & 0x1;  // shift와 masking을 이용해 lsb와 GRS 구하기
                guard = ((significand + 1024) >> (136 - exp)) & 0x1;
                
                int shift = 137 - exp;
                if (shift > 1) {                // shift가 2 이상일 때만 round 비트 계산, 그 외는 0으로 처리
                    round = ((significand + 1024) >> (shift - 2)) & 0x1;
                } else {
                    round = 0;
                }
                
                if (shift > 2) {                // shift가 3 이상일 때만 sticky 비트 계산
                    int sticky_mask = (1 << (shift - 2)) - 1;
                    if (((significand + 1024) & sticky_mask) != 0) {
                        sticky = 1;
                    } else {
                        sticky = 0;
                    }
                } else {
                    sticky = 0;
                }

                if(guard == 0) {                // 올림수가 없을 경우
                    result = ((significand + 1024) >> (137 - exp));
                } else if(guard == 1) {
                    if(round == 1 || sticky == 1) { // 올려야하는 경우
                        if(significand == 0x3FF) {
                            result = (0x800 >> (137 - exp)); // 올림수로 인해 hidden bit까지 올림이 발생한 경우
                        } else {
                            result = ((significand + 1 + 1024) >> (137 - exp));  // 일반적인 올림
                        }
                    } else {                      // 짝수에 가까워지게 처리
                        if(lsb == 0) {
                            result = ((significand + 1024) >> (137 - exp));
                        } else if(lsb == 1) {
                            result = ((significand + 1024 + 1) >> (137 - exp));
                        }
                    }
                }
            }
            if(sign == 1) {                     // 음수일 경우 2의 보수 처리
                result = (~result) + 1;
            }
        }
    }
    return result;
}

typedef union {                                 // double 값을 비트 단위 연산하기 위해 만든 union
    double d;
    unsigned long long u;
} converter;

tf32 double2tf32(double in) {
    tf32 result = 0;
    converter c;
    c.d = in;
    unsigned long long u_in = c.u;              // double인 in을 64비트 unsigned long long으로

    unsigned int sign = u_in >> 63;
    int double_exp = (u_in >> 52) & 0x7FF;
    unsigned long long double_significand = u_in & 0x000FFFFFFFFFFFFF; // double에서 sign, exp, significand 추출

    int tf32_exp = 0;
    unsigned int tf32_significand = 0;          // tf32로 변환된 exp, significand 변수

    if (double_exp == 0x7FF) {                  // Denormalized - exponent가 모두 1이면 infinity 또는 NaN
        if (double_significand == 0) {          // infinity인 경우
            result = (sign << 18) | (0xFF << 10) | 0; // sign을 그대로 하고 tf32에서 infinity로 조립
        } else {                                // NaN인 경우
            result = (sign << 18) | (0xFF << 10) | 0x00F; // tf_32에서도 NaN이어야 하므로 임의의 NaN값으로 조립
        }
    } else if (double_exp == 0) {               // Denormalized - exponent가 모두 0인 경우 0으로 처리
        result = (sign << 18);                  // sign을 유지한 채 0으로 처리.
    } else {                                    // 정규화된(Normalized) 수 처리
        tf32_exp = double_exp - 1023 + 127;     // double의 bias인 1023을 빼준 E에 다시 tf32의 bias인 127 더해주기

        if (tf32_exp >= 0xFF) {                 // tf32 지수로 인해 오버플로우가 생기면 +- 무한대로 처리
            result = (sign << 18) | (0xFF << 10) | 0;
        } else if (tf32_exp <= 0) {             // tf32 지수가 0 이하면 0으로 처리
            result = (sign << 18);
        } else {                                // 일반적인 case 경우
            int lsb = (double_significand >> 42) & 0x1; // lsb, GRS 비트 구하기
            int guard = (double_significand >> 41) & 0x1;
            int round = (double_significand >> 40) & 0x1;
            int sticky = (double_significand & 0xFFFFFFFFFF) != 0;

            tf32_significand = double_significand >> 42; // double의 52비트 중 상위 10비트를 tf의 significand에 복사

            if(guard == 1) {                    // 반올림 처리
                if (round == 1 || sticky == 1) { // 올림수가 발생
                    tf32_significand += 1;
                } else {                         // 짝수에 가까워지게 처리
                    if (lsb == 1) {
                        tf32_significand += 1;
                    }
                }
            }

            if (tf32_significand > 0x3FF) {     // 올림수로 인해 연쇄적인 올림이 일어나 범위 밖으로 커진 경우(오버플로우)
                tf32_significand = 0;
                tf32_exp += 1;                  // 지수를 1 증가시키고 significand는 0으로
            }

            if (tf32_exp >= 0xFF) {             // 지수가 증가한 후 지수부분도 오버플로우가 생겼으면 infinity로 처리
                result = (sign << 18) | (0xFF << 10) | 0;
            } else {
                result = (sign << 18) | (tf32_exp << 10) | tf32_significand; // 일반적인 경우의 tf32값 조립하기
            }
        }
    }
    return result;
}

double tf322double(tf32 in) {
    double result = 0;
    converter c;                                // double과 unsigned long long 전환을 위한 union 선언
    unsigned long long u_result = 0;            // 64비트 패턴을 저장하기 위해 만든 정수 변수.

    unsigned int sign = 0;
    int tf32_exp = 0;
    unsigned int tf32_significand = 0;          // tf32 변수 선언

    int double_exp = 0;
    unsigned long long double_significand = 0;  // double 변수 선언

    sign = in >> 18;                            // shift와 masking을 이용해 in으로부터 tf에서의 sign, exp, significand 추출
    tf32_exp = (in >> 10) & 0xFF;
    tf32_significand = in & 0x3FF;

    if (tf32_exp == 0xFF) {                     // Denormalized - exp가 모두 1인 경우 (infinify 또는 NaN)
        if (tf32_significand == 0) {            // infinity의 경우
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)0x7FF << 52) | 0x0; // double에서 infinity를 나타내는 수로 조립
        } else {                                // NaN의 경우
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)0x7FF << 52) | 0x1; // double에서 NaN이 되도록 하는 임의의 수로 조립
        }
    } else if (tf32_exp == 0) {                 // Denormalized - 지수 비트가 모두 0인 경우
        if(tf32_significand == 0){              // significand도 0이라 최종값이 0인경우
            u_result = ((unsigned long long)sign << 63); // 부호를 그대로 한 채 0으로
        } else {                                // significand가 0이 아닌경우 - exp와 significand 조정 필요
            int index = 0;
            for (int i = 9; i >= 0; i--) {      // significand의 MSB 위치 찾기
                if ((tf32_significand >> i) & 1) {
                    index = i;
                    break;
                }
            }

            double_exp = index + 888;           // E = -126 - (9 - index) + 1023(double의 bias값) = 888 + index
            double_significand = ((unsigned long long)(tf32_significand) << (52 - index));  // double의 significand 위치도 조정
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)double_exp << 52) | (double_significand & 0x000FFFFFFFFFFFFF);   // hidden비트 마스킹 후 결과 조립
        }
    } else {                                    // Normalized 시작
        double_exp = tf32_exp - 127 + 1023;     // tf32의 bias를 뺸 후 double의 bias 더해주기
        double_significand = (unsigned long long)tf32_significand << 42; // 52 - 10 = 42. 위치에 맞게 shift해주기
        u_result = ((unsigned long long)sign << 63) | ((unsigned long long)double_exp << 52) | double_significand;  // 일반적인 경우 조립하기
    }

    c.u = u_result;                             // 완성된 64비트 패턴을 union의 64비트 정수에 복사
    result = c.d;                               // 최종결과는 비트패턴을 다시 double로 바꿔줘야 하므로 할당
    return result;
}

tf32 tf32_add(tf32 a, tf32 b) {
    tf32 result = 0;
    unsigned int tf32_NaN = 0x3FC01;            // NaN을 나타내는 상수
    unsigned int tf32_p_infi = 0x3FC00;
    unsigned int tf32_n_infi = 0x7FC00;         // +- infinity를 나타내는 상수

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;     // masiking과 shift를 통해 a의 sign, exp, significand 추출

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;     // 같은방식으로 b의 변수들 추출

    if (exp_a == 0xFF && significand_a != 0) { result = tf32_NaN; } // 특수경우 - NaN : 한쪽이라도 NaN이면 NaN이 출력
    else if (exp_b == 0xFF && significand_b != 0) { result = tf32_NaN; }
    else if (exp_a == 0xFF) {                   // 특수경우 - a가 infinity인 경우
        if (exp_b == 0xFF && (sign_a != sign_b)) { // b가 부호가 다른 infinity인 경우 : NaN값 할당
            result = tf32_NaN;
        } else {
            if(sign_a == 0) { result = tf32_p_infi; } // a가 + infinity인 경우
            else if (sign_a == 1) { result = tf32_n_infi; } // a가 - infinity인 경우
        }
    } else if (exp_b == 0xFF) {                 // a가 일반적인 숫자고 b만 infinity인 경우
        if(sign_b == 0) { result = tf32_p_infi; }
        else if (sign_b == 1) { result = tf32_n_infi; }
    } else {
        if ((exp_a == 0 && significand_a == 0)) { // 한쪽이 0이고 다른 쪽은 일반적인 수인 경우
            result = b;
        } else if ((exp_b == 0 && significand_b == 0)) {
            result = a;
        } else {                                // 양쪽 다 0이 아닌 일반적인 수인 경우
            if (exp_a != 0) { significand_a += 1024; } // a가 Normalized인 경우 히든비트 추가
            else { exp_a = 1; }                 // a가 Denormalized 경우 지수를 1로 간주
            if (exp_b != 0) { significand_b += 1024; } // b에도 동일하게 적용
            else { exp_b = 1; }

            int exp_diff = exp_a - exp_b;       // exp값의 차이를 상수로 저장.

            if (exp_diff > 12) { result = a; }  // 차이가 너무 커서 한쪽 값이 무시될 경우 큰 쪽을 저장
            else if (exp_diff < -12) { result = b; }
            else {                              // 차이가 크지 않아 합쳐야 하는 경우.
                unsigned int guard = 0, round = 0, sticky = 0;
                if (exp_diff > 0) {             // 지수 정렬. a가 큰 경우 b를 오른쪽으로 shift.
                    guard = (significand_b >> (exp_diff - 1)) & 1;
                    if (exp_diff > 1) { round =(significand_b >> (exp_diff - 2)) & 1; }
                    if (exp_diff > 2) { sticky = ((significand_b & ((1U << (exp_diff - 2)) - 1)) != 0); }
                    significand_b >>= exp_diff;
                } else if (exp_diff < 0) {      // 반대의 경우.
                    int shift = -exp_diff;
                    guard = (significand_a >> (shift - 1)) & 1;
                    if (shift > 1) { round = (significand_a >> (shift - 2)) & 1; }
                    if (shift > 2) { sticky = ((significand_a & ((1U << (shift - 2)) - 1)) != 0); }
                    significand_a >>= shift;
                }

                int exp;                        // 더 큰 쪽의 exp에 맞춰서 공동으로 쓸 exp 생성
                if (exp_a > exp_b) {
                    exp = exp_a;
                } else {
                    exp = exp_b;
                }

                unsigned int significand;       // 둘의 significand를 합할 변수
                unsigned int sign = 0;

                if (sign_a == sign_b) {         // 둘의 sign이 같다면 그냥 더함.
                    sign = sign_a;
                    significand = significand_a + significand_b;
                } else {                        // 다를 경우, 절댓값이 더 큰 쪽의 sign을 따라감
                    if (significand_a > significand_b) {
                        significand = significand_a - significand_b;
                        sign = sign_a;
                    } else if (significand_b > significand_a) {
                        significand = significand_b - significand_a;
                        sign = sign_b;
                    } else {                    // 둘의 절댓값이 같은 경우 0.
                        significand = 0;
                    }
                }

                if (significand == 0) { result = 0; } // 부호가 다르고 절댓값이 같아 0이 된경우
                else {
                    if ((significand & 0x800) != 0) { // 덧셈으로 오버플로우 발생 시 정규화
                        sticky = sticky | round | guard;
                        guard = significand & 1;
                        round = 0;
                        significand >>= 1;
                        exp++;
                    } else {                    // 뺄셈으로 상위 비트가 0이 된 경우 정규화
                        while ((significand & 0x400) == 0) {
                            significand <<= 1;
                            exp--;
                        }
                    }

                    if (guard == 1 && ((round == 1 || sticky == 1) || (significand & 1) == 1)) {
                        significand++;          // GRS 비트를 이용한 라운딩
                        if ((significand & 0x800) != 0) { // 라운딩 후 오버플로우 예외처리
                            significand >>= 1;
                            exp++;
                        }
                    }

                    if (exp >= 0xFF) {          // 만약 exp가 범위를 넘어가면 무한으로 처리
                        if (sign == 0) { result = tf32_p_infi; } 
                        else { result = tf32_n_infi; }
                    } else if (exp <= 0) {      // exp가 0이하로 떨어질 경우 비정규화(Denormalized) 처리
                        int shift = 1 - exp;
                        if (shift > 0) {
                            guard = (significand >> (shift - 1)) & 1;
                            if (shift > 1) round = (significand >> (shift - 2)) & 1;
                            if (shift > 2) sticky = ((significand & ((1U << (shift - 2)) - 1)) != 0);
                        } else {
                            guard = 0; round = 0; sticky = 0;
                        }
                        significand >>= shift;
                        if (guard == 1 && ((round == 1 || sticky == 1) || (significand & 1) == 1)) {
                           significand++;
                        }
                        exp = 0;
                        result = (sign << 18) | (exp << 10) | (significand & 0x3FF);
                    } else {
                        result = (sign << 18) | (exp << 10) | (significand & 0x3FF); // 완성된 수들 tf형식에 맞게 조립
                    }
                }
            }
        }
    }
    return result;
}

tf32 tf32_mul(tf32 a, tf32 b) {
    tf32 result = 0;

    unsigned int tf32_NaN = 0x7FC01;
    unsigned int tf32_p_infi = 0x3FC00;
    unsigned int tf32_n_infi = 0x7FC00;         // NaN 및 무한대 값에 대한 상수 정의

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;     // a와 b의 sign, exponent, significand 추출

    unsigned int sign = sign_a ^ sign_b;        // 결과의 부호는 두 부호를 XOR하여 결정

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {   // 입력 중 하나라도 NaN인 경우 결과값도 NaN
        result = tf32_NaN;
    } else if (exp_a == 0xFF || exp_b == 0xFF) {  // 입력 중 무한대가 존재할 경우
        if ((exp_a == 0 && significand_a == 0) || (exp_b == 0 && significand_b == 0)) { // 반대쪽이 0일 경우 0 * infinity 연산은 NaN
            result = tf32_NaN;
        } else {
            if (sign == 0) {                    // 부호에 맞는 무한대 할당
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        }
    } else if ((exp_a == 0 && significand_a == 0) || (exp_b == 0 && significand_b == 0)) { // 하나가 0이고 다른쪽은 일반적인 수인 경우
        result = (sign << 18);                  // 부호에 맞는 0 할당
    } else {                                    // 두 수 모두 일반적인 수인 경우
        if (exp_a == 0) {                       // a가 비정규화 수인 경우
            exp_a = 1;                          // E = 1 - bias로 취급
        } else {                                // a가 정규화 수인 경우
            significand_a += 1024;              // hidden bit인 1을 추가
        }

        if (exp_b == 0) {                       // b에도 동일하게 적용
            exp_b = 1;
        } else {
            significand_b += 1024;
        }

        int exp = exp_a + exp_b - 127;          // exp 계산 (E = E_a + E_b)
        unsigned long long significand = (unsigned long long)significand_a * significand_b;  // significand 계산

        if ((significand & (1ULL << 21)) != 0) { // 곱셈 결과 significand가 2.0 이상이면 오른쪽으로 shift하여 정규화
            significand >>= 1;
            exp++;
        } else if ((significand & (1ULL << 20)) == 0 && significand != 0) { // 1.0 미만이면 왼쪽으로 shift하여 정규화
            significand <<= 1;
            exp--;
        }

        if (exp >= 0xFF) {                      // exp에 오버플로우가 발생했을 경우 무한대로 처리
            if (sign == 0) {
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        } else if (exp <= 0) {                  // exp가 너무 작아져 비정규화 수가 되는 경우
            int shift = 1 - exp;
            unsigned int shifted_significand = 0;

            if (shift < 22) {
                int lsb = (significand >> shift) & 1;   // lsb와 GRS 구하기
                int guard = 0;
                if (shift > 0) { guard = (significand >> (shift - 1)) & 1; }
                int round = 0;
                if (shift > 1) { round = (significand >> (shift - 2)) & 1; }
                int sticky = 0;
                if (shift > 2) {
                    if ((significand & ((1ULL << (shift - 2)) - 1)) != 0) { sticky = 1; }
                }

                shifted_significand = significand >> shift; //shift해서 버릴 비트 버리기

                if (guard == 1) {                       // lsb와 GRS를 통해 반올림처리
                    if (round == 1 || sticky == 1) {
                        shifted_significand++;
                    } else {
                        if (lsb == 1) {
                            shifted_significand++;
                        }
                    }
                }
            }
            result = (sign << 18) | shifted_significand; // exp값은 0이므로 생략
        } else {                                        // exp값이 일반적인 경우
            int lsb = (significand >> 10) & 1;
            int guard = (significand >> 9) & 1;
            int round = (significand >> 8) & 1;
            int sticky = (significand & 0xFF) != 0;     // lsb와 GRS 비트 구하기

            unsigned int final_significand = (significand >> 10) & 0x3FF; // 10개 비트만 남도록 shift

            if (guard == 1) {                           // lsb와 GRS비트를 이용한 반올림
                if (round == 1 || sticky == 1) {
                    final_significand++;
                } else {
                    if (lsb == 1) {
                        final_significand++;
                    }
                }
            }

            if (final_significand & 0x400) {            // 반올림으로 significand 오버플로우가 생긴경우
                final_significand = 0;                  // significand를 0으로 바꾸고
                exp++;                                  // 지수부분을 +1
                if (exp >= 0xFF) {                      // 지수도 오버플로우가 일어나면 무한대로 처리
                    if (sign == 0) { result = tf32_p_infi; } 
                    else { result = tf32_n_infi; }
                } else {
                    result = (sign << 18) | (exp << 10) | final_significand; // 지수는 괜찮으면 조립
                }
            } else {
                result = (sign << 18) | (exp << 10) | final_significand; // 일반적인 경우에 대해 조립
            }
        }
    }
    return result;
}

tf32 tf32_div(tf32 a, tf32 b) {
    tf32 result = 0;
    unsigned int tf32_NaN = 0x7FC01;
    unsigned int tf32_p_infi = 0x3FC00;
    unsigned int tf32_n_infi = 0x7FC00;         // NaN 및 무한대 값에 대한 상수 정의

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;     // a의 sign, exponent, significand 추출

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;     // b에도 동일하게 적용

    unsigned int sign = sign_a ^ sign_b;        // 결과의 부호는 두 부호를 XOR하여 결정

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {   // 입력 중 하나라도 NaN이면 결과는 NaN
        return tf32_NaN;
    }
    if (exp_b == 0 && significand_b == 0) {     // 분모 b가 0인 경우
        if (exp_a == 0 && significand_a == 0) { // 분자 a도 0이면 0/0이므로 결과는 NaN
            return tf32_NaN;
        }
        return (sign == 0) ? tf32_p_infi : tf32_n_infi; // 분자 a가 0이 아니면 부호에 맞는 무한대
    }
    if (exp_a == 0xFF && significand_a == 0) {  // 분자 a가 무한대인 경우 결과는 부호에 맞는 무한대
        return (sign == 0) ? tf32_p_infi : tf32_n_infi;
    }
    if (exp_b == 0xFF && significand_b == 0) {  // 분모 b가 무한대이고 a가 일반 값이면 0
        return (sign << 18);
    }
    if (exp_a == 0 && significand_a == 0) {     // 분자 a가 0이고 b가 일반 값이면 0
        return (sign << 18);
    }

    tf32 reciprocal_b = (sign_b << 18) | ((254 - exp_b) << 10); // 1/b의 초기 근사값 계산

    const tf32 tf32_two = (0 << 18) | (128 << 10); // 뉴턴-랩슨법에 사용할 상수 2.0을 TF32 형식으로 정의

    for (int i = 0; i < 5; i++) {               // 과제 명세에 따라 5회 반복
        tf32 b_mul_y = tf32_mul(b, reciprocal_b); // Xn+1 = Xn * (2 - b*Xn) 계산 시작
        tf32 neg_b_mul_y = b_mul_y ^ 0x40000;   // -(b*Xn)를 만들기 위해 부호 비트 반전
        tf32 term = tf32_add(tf32_two, neg_b_mul_y); // 2 + (-(b*Xn)) 계산
        reciprocal_b = tf32_mul(reciprocal_b, term); // Xn+1 계산(업데이트된 b의 역수)
    }

    result = tf32_mul(a, reciprocal_b);         // 근사된 1/b를 가지고 최종 결과 a * (1/b) 계산

    return result;
}

int tf32_compare(tf32 a, tf32 b) {
    int result = 0;

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;     // masiking과 shift를 통해 a의 sign, exp, significand 추출

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;     // 같은방식으로 b의 변수들 추출

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {
        result = -2;                            // NaN인지 확인. 한 쪽이라도 NaN이면, 명세에 따라 -2를 반환.
    } else if (a == b) {
        result = 0;                             // 두 값이 비트 수준에서 완전히 동일한지 확인.
    } else if ((a & 0x7FFFF) == 0 && (b & 0x7FFFF) == 0) {    // 두 값이 부호만 다른 0인지(+0, -0) 확인. 이 경우 두 값은 같다고 판단.
        result = 0;
    } else {                                    // 일반적인 수, 0, 무한대 값들의 비교
        if (sign_a != sign_b) {                 // 부호가 다른 경우, 양수가 항상 음수보다 큼.
            if (sign_a == 0) {                  // a가 양수, b가 음수인 경우
                result = 1;
            } else {                            // a가 음수, b가 양수인 경우
                result = -1;
            }
        } else {                                // 부호가 같은 경우
            if (sign_a == 0) {                  // 둘 다 양수인 경우, 비트 값이 큰 쪽이 더 큰 수.
                if (a > b) {
                    result = 1;
                } else {
                    result = -1;
                }
            } else {                            // 둘 다 음수인 경우, 비트 값이 작은 쪽이 더 큰 수.
                if (a < b) {
                    result = 1;
                } else {
                    result = -1;
                }
            }
        }
    }
    return result;
}