/************************************************************
 * CAS2107 – Programming Assignment 5
 * Unix File Diff and Patch Utility
 ************************************************************/

#include <unistd.h>
#include <fcntl.h>
#include <stdlib.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <errno.h>
#include <string.h>

// 숫자를 문자열로 변환하여 파일에 쓰는 함수 작성(아스키코드)
void write_int(int fd, off_t num) {
    char buf[20];
    int i = 0;
    if (num == 0) { write(fd, "0", 1); return; }
    while (num > 0) {
        buf[i++] = (num % 10) + '0';
        num /= 10;
    }
    while (i--) write(fd, &buf[i], 1);
}
// 문자열을 숫자(off_t)로 바꾸는함수
off_t parse_num(char **ptr) {
    off_t num = 0;
    // 숫자가 아닌 문자는 건너뜀
    while (**ptr != '\0' && (**ptr < '0' || **ptr > '9')) {
        (*ptr)++;
    }
    // 숫자를 읽어서 변환
    while (**ptr >= '0' && **ptr <= '9') {
        num = num * 10 + (**ptr - '0');
        (*ptr)++;
    }
    return num;
}
// 특정 문자열을 찾아주는 함수
int match_keyword(char **ptr, const char *keyword) {
    char *p = *ptr;
    const char *k = keyword;
    while (*k) {
        if (*p != *k) return 0;
        p++;
        k++;
    }
    *ptr = p; // 일치하면 키워드 길이만큼 포인터 이동
    return 1;
}

void run_diff(const char *orig_path, const char *mod_path, const char *patch_path) {
    int fd_ori, fd_mod, fd_pat;
    struct stat st_ori, st_mod;

    // 파일 열고 fd값 할당하기
    if ((fd_ori = open(orig_path, O_RDONLY)) < 0) {
        write(STDERR_FILENO, "Open ori error\n", 15); exit(1);
    }
    if ((fd_mod = open(mod_path, O_RDONLY)) < 0) {
        write(STDERR_FILENO, "Open mod error\n", 15); exit(1);
    }
    if ((fd_pat = open(patch_path, O_WRONLY | O_CREAT | O_TRUNC, 0644)) < 0) {
        write(STDERR_FILENO, "Open pat error\n", 15); exit(1);
    }

    // fstat으로 파일 사이즈 확인 및 할당하기
    fstat(fd_ori, &st_ori);
    fstat(fd_mod, &st_mod);
    off_t size_ori = st_ori.st_size;
    off_t size_mod = st_mod.st_size;

    // 버퍼 할당 및 버퍼에 파일내용 복사시키기
    char *buf_ori = (char *)malloc(size_ori);
    char *buf_mod = (char *)malloc(size_mod);

    // 파일을 끝까지 읽을 때까지 반복 
    off_t bytes_read_ori = 0;
    while (bytes_read_ori < size_ori) {
        ssize_t n = read(fd_ori, buf_ori + bytes_read_ori, size_ori - bytes_read_ori);
        if (n <= 0) break;
        bytes_read_ori += n;
    }
    off_t bytes_read_mod = 0;
    while (bytes_read_mod < size_mod) {
        ssize_t n = read(fd_mod, buf_mod + bytes_read_mod, size_mod - bytes_read_mod);
        if (n <= 0) break;
        bytes_read_mod += n;
    }

    // 변화 개수를 세기위해 먼저 훑기
    int num_changes = 0;
    off_t temp_i = 0;
    while (temp_i < size_mod || temp_i < size_ori) {
        if (temp_i >= size_mod) break;

        int is_diff = 0;
        if (temp_i < size_ori && temp_i < size_mod) {
            if (buf_ori[temp_i] != buf_mod[temp_i]) is_diff = 1;
        } else {
            is_diff = 1;
        }

        if (is_diff) {
            num_changes++;
            while (temp_i < size_mod || temp_i < size_ori) {
                int still_diff = 0;
                if (temp_i < size_ori && temp_i < size_mod) {
                    if (buf_ori[temp_i] != buf_mod[temp_i]) still_diff = 1;
                } else if (temp_i < size_mod || temp_i < size_ori) {
                    still_diff = 1;
                }
                if (!still_diff) break;
                temp_i++;
            }
        } else {
            temp_i++;
        }
    }

    // 패치 헤더 부분 작성하기
    write(fd_pat, "ORIGINAL_SIZE: ", 15);
    write_int(fd_pat, size_ori);
    write(fd_pat, "\n", 1);

    write(fd_pat, "MODIFIED_SIZE: ", 15);
    write_int(fd_pat, size_mod);
    write(fd_pat, "\n", 1);
    
    write(fd_pat, "NUM_CHANGES: ", 13);
    write_int(fd_pat, num_changes);
    write(fd_pat, "\n", 1);

    off_t i = 0;
    int change_index = 0;   // 몇번째 차이점인지를 기록

    // 바이트단위로 비교하며, 다른지점을 발견하면 작성프로세스 시작
    while (i < size_mod || i < size_ori) {
        if (i >= size_mod) break;
        int is_diff = 0;
        if (i < size_ori && i < size_mod) {
            if (buf_ori[i] != buf_mod[i]) is_diff = 1;
        } else {
            is_diff = 1;
        }

        // 작성 프로세스 시작
        if (is_diff) {
            change_index++;
            off_t start = i;
            // 차이가 끝나는 지점을 찾고, 찾으면 그 길이를 저장
            while (i < size_mod || i < size_ori) {
                if (i >= size_mod) break;
                int still_diff = 0;
                if (i < size_ori && i < size_mod) {
                    if (buf_ori[i] != buf_mod[i]) still_diff = 1;
                } else if (i < size_mod || i < size_ori) {
                    still_diff = 1;
                }
                if (!still_diff) break;
                i++;
            }
            off_t length = i - start;

            // CHANGE 정보 기록
            write(fd_pat, "---\n", 4);
            write(fd_pat, "CHANGE #", 8); 
            write_int(fd_pat, change_index);
            write(fd_pat, ":\n", 2);

            write(fd_pat, "  OFFSET: ", 10);
            write_int(fd_pat, start);
            write(fd_pat, "\n", 1);

            write(fd_pat, "  LENGTH: ", 10);
            write_int(fd_pat, length);
            write(fd_pat, "\n", 1);

            write(fd_pat, "  DATA: ", 8);
            // 데이터 기록
            for (off_t j = start; j < start + length; j++) {
                if (j < size_mod) {
                    if (buf_mod[j] == '\n') write(fd_pat, "\\n", 2);
                    else write(fd_pat, &buf_mod[j], 1);
                }
            }
            write(fd_pat, "\n", 1);
        } else {
            i++;
        }
    }
    free(buf_ori); free(buf_mod);
    close(fd_ori); close(fd_mod); close(fd_pat);
}


void run_patch(const char *orig_path, const char *patch_path, const char *out_path) {
    int fd_ori, fd_pat, fd_out;
    struct stat st_ori, st_pat;

    if ((fd_ori = open(orig_path, O_RDONLY)) < 0) {
        write(STDERR_FILENO, "Open ori error\n", 15); exit(1);
    }
    if ((fd_pat = open(patch_path, O_RDONLY)) < 0) {
        write(STDERR_FILENO, "Open pat error\n", 15); exit(1);
    }
    if ((fd_out = open(out_path, O_RDWR | O_CREAT | O_TRUNC, 0644)) < 0) {
        write(STDERR_FILENO, "Open out error\n", 15); exit(1);
    }

    // fstat으로 사이즈 확인 및 할당
    fstat(fd_ori, &st_ori);
    fstat(fd_pat, &st_pat);
    off_t size_ori = st_ori.st_size;

    // 원본 파일을를 출력 파일에 먼저 그대로 작성하기
    char *buf_ori = (char *)malloc(size_ori);
    off_t total_read = 0;
    while (total_read < size_ori) {
        ssize_t n = read(fd_ori, buf_ori + total_read, size_ori - total_read);
        if (n <= 0) break;
        total_read += n;
    }
    write(fd_out, buf_ori, size_ori);
    free(buf_ori);
    close(fd_ori);

    // 패치 파일 버퍼링
    char *buf_pat = (char *)malloc(st_pat.st_size + 1);
    total_read = 0;
    while (total_read < st_pat.st_size) {
        ssize_t n = read(fd_pat, buf_pat + total_read, st_pat.st_size - total_read);
        if (n <= 0) break;
        total_read += n;
    }
    buf_pat[st_pat.st_size] = '\0';

    char *curr = buf_pat;
    off_t mod_size = 0;
    int num_changes = 0;

    // 헤더의 내용 중 주요 정보를 파싱
    while (*curr) {
        if (match_keyword(&curr, "MODIFIED_SIZE: ")) {
            mod_size = parse_num(&curr);
        }
        else if (match_keyword(&curr, "NUM_CHANGES: ")) {
            num_changes = (int)parse_num(&curr);
            break; 
        } else curr++;
    }

    // 각 변경 사항 적용
    for (int i = 0; i < num_changes; i++) {
        while (*curr && !match_keyword(&curr, "OFFSET: ")) curr++;
        off_t offset = parse_num(&curr);

        while (*curr && !match_keyword(&curr, "LENGTH: ")) curr++;
        off_t length = parse_num(&curr);

        while (*curr && !match_keyword(&curr, "DATA: ")) curr++;
        
        lseek(fd_out, offset, SEEK_SET); 
        off_t written_len = 0;
        while (written_len < length) {
            if (*curr == '\\' && *(curr + 1) == 'n') { // 실제 개행문자로 변환 
                write(fd_out, "\n", 1);
                curr += 2;
            } else {
                write(fd_out, curr, 1);
                curr++;
            }
            written_len++;
        }
    }

    if (mod_size < size_ori) ftruncate(fd_out, mod_size); // 파일 크기 축소
    
    free(buf_pat);
    close(fd_pat); close(fd_out);
}



void run_verify(const char *file1, const char *file2) {
    int fd1, fd2;
    struct stat st1, st2;
    if ((fd1 = open(file1, O_RDONLY)) < 0) {
        exit(1);
    }
    if ((fd2 = open(file2, O_RDONLY)) < 0) {
        exit(1);
    }
    fstat(fd1, &st1); 
    fstat(fd2, &st2);

    if (st1.st_size != st2.st_size) {   // 사이즈가 다를 경우 무조건 다른 파일.
        write(1, "Files are different\n", 20);
        close(fd1); close(fd2); return;
    }

    // 한번에 비교할 크기. 넉넉하게 4096바이트씩 비교
    char buf1[4096], buf2[4096];
    ssize_t n1, n2;
    
    while (1) {
        n1 = read(fd1, buf1, sizeof(buf1));
        n2 = read(fd2, buf2, sizeof(buf2));

        if (n1 != n2) { // 읽은 길이가 다르면 다른 파일
             write(1, "Files are different\n", 20);
             close(fd1); close(fd2); return;
        }
        if (n1 == 0) break; // 둘 다 끝까지 읽었으면 종료

        // 버퍼 내용 비교
        for (int k = 0; k < n1; k++) {
            if (buf1[k] != buf2[k]) {
                write(1, "Files are different\n", 20);
                close(fd1); close(fd2); return;
            }
        }
    }
    write(STDOUT_FILENO, "Files are identical\n", 20);

    close(fd1); 
    close(fd2);
}

int main(int argc, char *argv[]) {

    if (argc < 2) {
        write(STDERR_FILENO, "Invalid arguments\n", 18);
        return 1;
    }

    if (argc == 5 && !strcmp(argv[1], "diff")) {
        run_diff(argv[2], argv[3], argv[4]);
        return 0;
    }

    if (argc == 5 && !strcmp(argv[1], "patch")) {
        run_patch(argv[2], argv[3], argv[4]);
        return 0;
    }

    if (argc == 4 && !strcmp(argv[1], "verify")) {
        run_verify(argv[2], argv[3]);
        return 0;
    }

    write(STDERR_FILENO, "Invalid arguments\n", 18);
    return 1;
}
