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
    if(in == 0) {
        result = 0;
    } else {
        if(in < 0) {
            abs = ~((unsigned int)in) + 1;
            sign = 1;
        } else if(in > 0) {
            abs = in;
            sign = 0;
        }
        for(int i = 31; i>=0; i--) {
            if((abs >> i) & 1) {
                index = i;
                break;
            }
        }

        exp = index + bias;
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
        significand = (abs << (32 - index)) >> 22;
        int lsb = (significand & 0x00000001);
        if(guard == 1) {
            if(round == 1) {
                significand += 1;
            } else if(round == 0){
                if(sticky == 1) {
                    significand += 1;
                } else if (sticky == 0){
                    if(lsb == 1) {
                        significand += 1;
                    }
                }
            }
        }
        if(significand > 0x3FF) {
            significand = 0;
            exp += 1;
        }
        result = (sign << 18) | (exp << 10) | significand;
    }

    return result;
}

int tf322int(tf32 in) {
    int result = 0;
    int sign = 0;
    int exp = 0;
    int E = 0;
    int bias = 127;
    int significand = 0;
    int TMIN = 0x80000000;
    int TMAX = 0x7FFFFFFF;

    sign = in >> 18;
    exp = (in >> 10) & 0xFF;
    significand = in & 0x3FF;

    if(exp == 0x00) {
        result = 0;
    } else if(exp == 0xFF) {
        if(significand == 0) {
            if(sign == 1) {
                result = TMIN;
            } else if(sign == 0) {
                result = TMAX;
            }
        } else {
            result = TMIN;
        }
    } else {
        if(exp >= 158) {
            if(sign == 1) {
                result = TMIN;
            } else if(sign == 0) {
                result = TMAX;
            }
        } else {
            int guard =0;
            int round = 0;
            int sticky = 0;
            int lsb = 0;

            if(exp >= 137) {
                result = ((significand + 1024) << (exp - 137));
            } else {
                lsb = ((significand + 1024) >> (137 - exp)) & 0x1;
                guard = ((significand + 1024) >> (136 - exp)) & 0x1;
                round = ((significand + 1024) >> (135 - exp)) & 0x1;
                int shift = 137 - exp;
                if (shift > 1) {
                    round = ((significand + 1024) >> (shift - 2)) & 0x1;
                } else {
                    round = 0;
                }
                
                if (shift > 2) {
                    int sticky_mask = (1 << (shift - 2)) - 1;
                    if (((significand + 1024) & sticky_mask) != 0) {
                        sticky = 1;
                    } else {
                        sticky = 0;
                    }
                } else {
                    sticky = 0;
                }

                if(guard == 0) {
                    {
                        result = ((significand + 1024) >> (137 - exp));
                    }
                } else if(guard == 1) {
                    if(round == 1 || sticky == 1) {
                        if(significand == 0x3FF) {
                            result = (0x800 >> (137 - exp));
                        } else {
                            result = ((significand + 1 + 1024) >> (137 - exp));
                        }
                    } else {
                        if(lsb == 0) {
                            result = ((significand + 1024) >> (137 - exp));
                        } else if(lsb == 1) {
                            result = ((significand + 1024 + 1) >> (137 - exp));
                        }
                    }
                }
            }
            if(sign == 1) {
                result = (~result) + 1;
            }
        }
    }
    return result;
}

typedef union {
    double d;
    unsigned long long u;
} converter;

tf32 double2tf32(double in) {
    tf32 result = 0;
    converter c;
    c.d = in;
    unsigned long long u_in = c.u;

    unsigned int sign = u_in >> 63;
    int double_exp = (u_in >> 52) & 0x7FF;
    unsigned long long double_significand = u_in & 0x000FFFFFFFFFFFFF;

    int tf32_exp = 0;
    unsigned int tf32_significand = 0;

    if (double_exp == 0x7FF) {
        if (double_significand == 0) {
            result = (sign << 18) | (0xFF << 10) | 0;
        } else {
            result = (sign << 18) | (0xFF << 10) | 0x00F;
        }
    } else if (double_exp == 0) {
        result = (sign << 18);
    } else {
        tf32_exp = double_exp - 1023 + 127;

        if (tf32_exp >= 0xFF) {
            result = (sign << 18) | (0xFF << 10) | 0;
        } else if (tf32_exp <= 0) {
            result = (sign << 18);
        } else {
            int lsb = 0;
            int guard = 0;
            int round = 0;
            int sticky = 0;

            lsb = (double_significand >> 42) & 0x1;
            guard = (double_significand >> 41) & 0x1;
            round = (double_significand >> 40) & 0x1;
            sticky = (double_significand & 0xFFFFFFFFFF) != 0;

            tf32_significand = double_significand >> 42;

            if(guard == 0) {
            } else if (guard == 1) {
                if (round == 1 || sticky == 1) {
                    tf32_significand += 1;
                } else {
                    if (lsb == 1) {
                        tf32_significand += 1;
                    }
                }
            }

            if (tf32_significand > 0x3FF) {
                tf32_significand = 0;
                tf32_exp += 1;
            }

            if (tf32_exp >= 0xFF) {
                result = (sign << 18) | (0xFF << 10) | 0;
            } else {
                result = (sign << 18) | (tf32_exp << 10) | tf32_significand;
            }
        }
    }

    return result;
}

double tf322double(tf32 in) {
    double result = 0;
    converter c;
    unsigned long long u_result = 0;

    unsigned int sign = 0;
    int tf32_exp = 0;
    unsigned int tf32_significand = 0;

    int double_exp = 0;
    unsigned long long double_significand = 0;

    sign = in >> 18;
    tf32_exp = (in >> 10) & 0xFF;
    tf32_significand = in & 0x3FF;

    if (tf32_exp == 0xFF) {
        if (tf32_significand == 0) {
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)0x7FF << 52) | 0x0;
        } else {
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)0x7FF << 52) | 0x1;
        }
    } else if (tf32_exp == 0) {
        if(tf32_significand == 0){
            u_result = ((unsigned long long)sign << 63);
        } else {
            int index = 0;
            for (int i = 9; i >= 0; i--) {
                if ((tf32_significand >> i) & 1) {
                    index = i;
                    break;
                }
            }

            double_exp = index + 888;
            double_significand = ((unsigned long long)(tf32_significand) << (52 - index));
            u_result = ((unsigned long long)sign << 63) | ((unsigned long long)double_exp << 52) | (double_significand & 0x000FFFFFFFFFFFFF);
        }
    } else {
        double_exp = tf32_exp - 127 + 1023;
        double_significand = (unsigned long long)tf32_significand << 42;
        u_result = ((unsigned long long)sign << 63) | ((unsigned long long)double_exp << 52) | double_significand;
    }

    c.u = u_result;
    result = c.d;
    return result;
}

tf32 tf32_add(tf32 a, tf32 b) {
    tf32 result = 0;
    unsigned int tf32_NaN = 0x3FC01;
    unsigned int tf32_p_infi = 0x3FC00;
    unsigned int tf32_n_infi = 0x7FC00;

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;

    if (exp_a == 0xFF && significand_a != 0) {
        result = tf32_NaN;
    } else if (exp_b == 0xFF && significand_b != 0) {
        result = tf32_NaN;
    } else if (exp_a == 0xFF) {
        if (exp_b == 0xFF && (sign_a != sign_b)) {
            result = tf32_NaN;
        } else {
            if(sign_a == 0) {
                result = tf32_p_infi;
            } else if (sign_a == 1) {
                result = tf32_n_infi;
            }
        }
    } else if (exp_b == 0xFF) {
        if(sign_b == 0) {
            result = tf32_p_infi;
        } else if (sign_b == 1) {
            result = tf32_n_infi;
        }
    } else {
        if ((exp_a == 0 && significand_a == 0)) {
            result = b;
        } else if ((exp_b == 0 && significand_b == 0)) {
            result = a;
        } else {
            if (exp_a != 0) {
                significand_a += 1024;
            } else {
                exp_a = 1;
            }
            if (exp_b != 0) {
                significand_b += 1024;
            } else {
                exp_b = 1;
            }

            int exp_diff = exp_a - exp_b;

            if (exp_diff > 12) {
                result = a;
            } else if (exp_diff < -12) {
                result = b;
            } else {
                unsigned int guard = 0, round = 0, sticky = 0;
                if (exp_diff > 0) {
                    if (exp_diff > 0) {
                        guard = (significand_b >> (exp_diff - 1)) & 1;
                        if (exp_diff > 1) {
                            round =(significand_b >> (exp_diff - 2)) & 1;
                        }
                        if (exp_diff > 2) {
                            sticky = ((significand_b & ((1U << (exp_diff - 2)) - 1)) != 0);
                        }
                    }
                    significand_b >>= exp_diff;
                } else if (exp_diff < 0) {
                    int shift = -exp_diff;
                    if (shift > 0) {
                        guard = (significand_a >> (shift - 1)) & 1;
                        if (shift > 1) {
                            round = (significand_a >> (shift - 2)) & 1;
                        }
                        if (shift > 2) {
                            sticky = ((significand_a & ((1U << (shift - 2)) - 1)) != 0);
                        }
                    }
                    significand_a >>= shift;
                }

                int exp;
                if (exp_a > exp_b) {
                    exp = exp_a;
                } else {
                    exp = exp_b;
                }

                unsigned int significand;
                unsigned int sign = 0;

                if (sign_a == sign_b) {
                    sign = sign_a;
                    significand = significand_a + significand_b;
                } else {
                    if (significand_a > significand_b) {
                        significand = significand_a - significand_b;
                        sign = sign_a;
                    } else if (significand_b > significand_a) {
                        significand = significand_b - significand_a;
                        sign = sign_b;
                    } else {
                        significand = 0;
                    }
                }

                if (significand == 0) {
                    result = 0;
                } else {
                    if ((significand & 0x800) != 0) {
                        sticky = sticky | round | guard;
                        guard = significand & 1;
                        round = 0;
                        significand >>= 1;
                        exp++;
                    } else {
                        while ((significand & 0x400) == 0) {
                            significand <<= 1;
                            exp--;
                        }
                    }

                    if (guard == 1 && ((round == 1 || sticky == 1) || (significand & 1) == 1)) {
                        significand++;
                        if ((significand & 0x800) != 0) {
                            significand >>= 1;
                            exp++;
                        }
                    }

                    if (exp >= 0xFF) {
                        if (sign == 0) {
                            result = tf32_p_infi;
                        } else {
                            result = tf32_n_infi;
                        }
                    } else if (exp <= 0) {
                        int shift = 1 - exp;
                        if (shift > 0) {
                            guard = (significand >> (shift - 1)) & 1;
                            if (shift > 1) round = (significand >> (shift - 2)) & 1;
                            if (shift > 2) sticky = ((significand & ((1U << (shift - 2)) - 1)) != 0);
                        } else {
                            guard = 0;
                            round = 0;
                            sticky = 0;
                        }
                        significand >>= shift;
                        if (guard == 1 && ((round == 1 || sticky == 1) || (significand & 1) == 1)) {
                            significand++;
                        }
                        exp = 0;
                        result = (sign << 18) | (exp << 10) | (significand & 0x3FF);
                    } else {
                        result = (sign << 18) | (exp << 10) | (significand & 0x3FF);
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
    unsigned int tf32_n_infi = 0x7FC00;

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;

    unsigned int sign = sign_a ^ sign_b;

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {
        result = tf32_NaN;
    } else if (exp_a == 0xFF || exp_b == 0xFF) {
        if ((exp_a == 0 && significand_a == 0) || (exp_b == 0 && significand_b == 0)) {
            result = tf32_NaN;
        } else {
            if (sign == 0) {
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        }
    } else if ((exp_a == 0 && significand_a == 0) || (exp_b == 0 && significand_b == 0)) {
        result = (sign << 18);
    } else {
        if (exp_a == 0) {
            exp_a = 1;
        } else {
            significand_a += 1024;
        }

        if (exp_b == 0) {
            exp_b = 1;
        } else {
            significand_b += 1024;
        }

        int exp = exp_a + exp_b - 127;
        unsigned long long significand = (unsigned long long)significand_a * significand_b;

        if ((significand & (1ULL << 21)) != 0) {
            significand >>= 1;
            exp++;
        } else {
            while ((significand & (1ULL << 20)) == 0 && significand != 0) {
                significand <<= 1;
                exp--;
            }
        }

        if (exp >= 0xFF) {
            if (sign == 0) {
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        } else if (exp <= 0) {
            int shift = 1 - exp;
            unsigned int shifted_significand = 0;

            if (shift < 22) {
                int lsb = (significand >> shift) & 1;
                int guard = 0;
                if (shift > 0) {
                    guard = (significand >> (shift - 1)) & 1;
                }
                
                int round = 0;
                if (shift > 1) {
                    round = (significand >> (shift - 2)) & 1;
                }

                int sticky = 0;
                if (shift > 2) {
                    if ((significand & ((1ULL << (shift - 2)) - 1)) != 0) {
                        sticky = 1;
                    } else {
                        sticky = 0;
                    }
                }

                shifted_significand = significand >> shift;

                if (guard == 1) {
                    if (round == 1 || sticky == 1) {
                        shifted_significand++;
                    } else {
                        if (lsb == 1) {
                            shifted_significand++;
                        }
                    }
                }
            }
            result = (sign << 18) | shifted_significand;
        } else {
            int lsb = (significand >> 10) & 1;
            int guard = (significand >> 9) & 1;
            int round = (significand >> 8) & 1;
            int sticky = (significand & 0xFF) != 0;

            unsigned int final_significand = (significand >> 10) & 0x3FF;

            if (guard == 1) {
                if (round == 1 || sticky == 1) {
                    final_significand++;
                } else {
                    if (lsb == 1) {
                        final_significand++;
                    }
                }
            }

            if (final_significand & 0x400) {
                final_significand = 0;
                exp++;
                if (exp >= 0xFF) {
                    if (sign == 0) {
                        result = tf32_p_infi;
                    } else {
                        result = tf32_n_infi;
                    }
                } else {
                    result = (sign << 18) | (exp << 10) | final_significand;
                }
            } else {
                result = (sign << 18) | (exp << 10) | final_significand;
            }
        }
    }
    return result;
}

tf32 tf32_div(tf32 a, tf32 b) {
    tf32 result = 0;
    unsigned int tf32_NaN = 0x7FC01;
    unsigned int tf32_p_infi = 0x3FC00;
    unsigned int tf32_n_infi = 0x7FC00;

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;

    unsigned int sign = sign_a ^ sign_b;

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {
        result = tf32_NaN;
    } else if (exp_b == 0 && significand_b == 0) {
        if (exp_a == 0 && significand_a == 0) {
            result = tf32_NaN;
        } else {
            if (sign == 0) {
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        }
    } else if (exp_a == 0xFF && significand_a == 0) {
        if (exp_b == 0xFF && significand_b == 0) {
            result = tf32_NaN;
        } else {
            if (sign == 0) {
                result = tf32_p_infi;
            } else {
                result = tf32_n_infi;
            }
        }
    } else if (exp_b == 0xFF && significand_b == 0) {
        result = (sign << 18);
    } else if (exp_a == 0 && significand_a == 0) {
        result = (sign << 18);
    } else {
        tf32 reciprocal_b;
        tf32 b_normalized = b;
        b_normalized &= 0x3FFFF;
        reciprocal_b = (sign_b << 18) | ((254 - exp_b) << 10) | 0;

        const tf32 tf32_two = 0x20000;

        for (int i = 0; i < 5; i++) {
            tf32 b_mul_y = tf32_mul(b, reciprocal_b);
            tf32 neg_b_mul_y = b_mul_y ^ 0x40000;
            tf32 term = tf32_add(tf32_two, neg_b_mul_y);
            reciprocal_b = tf32_mul(reciprocal_b, term);
        }

        result = tf32_mul(a, reciprocal_b);
    }

    return result;
}

int tf32_compare(tf32 a, tf32 b) {
    int result = 0;

    unsigned int sign_a = a >> 18;
    unsigned int exp_a = (a >> 10) & 0xFF;
    unsigned int significand_a = a & 0x3FF;

    unsigned int sign_b = b >> 18;
    unsigned int exp_b = (b >> 10) & 0xFF;
    unsigned int significand_b = b & 0x3FF;

    if ((exp_a == 0xFF && significand_a != 0) || (exp_b == 0xFF && significand_b != 0)) {
        result = -2;
    } else if (a == b) {
        result = 0;
    } else if ((a & 0x7FFFF) == 0 && (b & 0x7FFFF) == 0) {
        result = 0;
    } else {
        if (sign_a != sign_b) {
            if (sign_a == 0) {
                result = 1;
            } else {
                result = -1;
            }
        } else {
            if (sign_a == 0) {
                if (a > b) {
                    result = 1;
                } else {
                    result = -1;
                }
            } else {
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