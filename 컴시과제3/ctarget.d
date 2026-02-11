
ctarget:     file format elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 4f 00 00 	mov    0x4fd1(%rip),%rax        # 405fe0 <__gmon_start__@Base>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	call   *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	ret

Disassembly of section .plt:

0000000000401020 <.plt>:
  401020:	ff 35 ca 4f 00 00    	push   0x4fca(%rip)        # 405ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 4f 00 00    	jmp    *0x4fcc(%rip)        # 405ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
  40102c:	0f 1f 40 00          	nopl   0x0(%rax)
  401030:	f3 0f 1e fa          	endbr64
  401034:	68 00 00 00 00       	push   $0x0
  401039:	e9 e2 ff ff ff       	jmp    401020 <_init+0x20>
  40103e:	66 90                	xchg   %ax,%ax
  401040:	f3 0f 1e fa          	endbr64
  401044:	68 01 00 00 00       	push   $0x1
  401049:	e9 d2 ff ff ff       	jmp    401020 <_init+0x20>
  40104e:	66 90                	xchg   %ax,%ax
  401050:	f3 0f 1e fa          	endbr64
  401054:	68 02 00 00 00       	push   $0x2
  401059:	e9 c2 ff ff ff       	jmp    401020 <_init+0x20>
  40105e:	66 90                	xchg   %ax,%ax
  401060:	f3 0f 1e fa          	endbr64
  401064:	68 03 00 00 00       	push   $0x3
  401069:	e9 b2 ff ff ff       	jmp    401020 <_init+0x20>
  40106e:	66 90                	xchg   %ax,%ax
  401070:	f3 0f 1e fa          	endbr64
  401074:	68 04 00 00 00       	push   $0x4
  401079:	e9 a2 ff ff ff       	jmp    401020 <_init+0x20>
  40107e:	66 90                	xchg   %ax,%ax
  401080:	f3 0f 1e fa          	endbr64
  401084:	68 05 00 00 00       	push   $0x5
  401089:	e9 92 ff ff ff       	jmp    401020 <_init+0x20>
  40108e:	66 90                	xchg   %ax,%ax
  401090:	f3 0f 1e fa          	endbr64
  401094:	68 06 00 00 00       	push   $0x6
  401099:	e9 82 ff ff ff       	jmp    401020 <_init+0x20>
  40109e:	66 90                	xchg   %ax,%ax
  4010a0:	f3 0f 1e fa          	endbr64
  4010a4:	68 07 00 00 00       	push   $0x7
  4010a9:	e9 72 ff ff ff       	jmp    401020 <_init+0x20>
  4010ae:	66 90                	xchg   %ax,%ax
  4010b0:	f3 0f 1e fa          	endbr64
  4010b4:	68 08 00 00 00       	push   $0x8
  4010b9:	e9 62 ff ff ff       	jmp    401020 <_init+0x20>
  4010be:	66 90                	xchg   %ax,%ax
  4010c0:	f3 0f 1e fa          	endbr64
  4010c4:	68 09 00 00 00       	push   $0x9
  4010c9:	e9 52 ff ff ff       	jmp    401020 <_init+0x20>
  4010ce:	66 90                	xchg   %ax,%ax
  4010d0:	f3 0f 1e fa          	endbr64
  4010d4:	68 0a 00 00 00       	push   $0xa
  4010d9:	e9 42 ff ff ff       	jmp    401020 <_init+0x20>
  4010de:	66 90                	xchg   %ax,%ax
  4010e0:	f3 0f 1e fa          	endbr64
  4010e4:	68 0b 00 00 00       	push   $0xb
  4010e9:	e9 32 ff ff ff       	jmp    401020 <_init+0x20>
  4010ee:	66 90                	xchg   %ax,%ax
  4010f0:	f3 0f 1e fa          	endbr64
  4010f4:	68 0c 00 00 00       	push   $0xc
  4010f9:	e9 22 ff ff ff       	jmp    401020 <_init+0x20>
  4010fe:	66 90                	xchg   %ax,%ax
  401100:	f3 0f 1e fa          	endbr64
  401104:	68 0d 00 00 00       	push   $0xd
  401109:	e9 12 ff ff ff       	jmp    401020 <_init+0x20>
  40110e:	66 90                	xchg   %ax,%ax
  401110:	f3 0f 1e fa          	endbr64
  401114:	68 0e 00 00 00       	push   $0xe
  401119:	e9 02 ff ff ff       	jmp    401020 <_init+0x20>
  40111e:	66 90                	xchg   %ax,%ax
  401120:	f3 0f 1e fa          	endbr64
  401124:	68 0f 00 00 00       	push   $0xf
  401129:	e9 f2 fe ff ff       	jmp    401020 <_init+0x20>
  40112e:	66 90                	xchg   %ax,%ax
  401130:	f3 0f 1e fa          	endbr64
  401134:	68 10 00 00 00       	push   $0x10
  401139:	e9 e2 fe ff ff       	jmp    401020 <_init+0x20>
  40113e:	66 90                	xchg   %ax,%ax
  401140:	f3 0f 1e fa          	endbr64
  401144:	68 11 00 00 00       	push   $0x11
  401149:	e9 d2 fe ff ff       	jmp    401020 <_init+0x20>
  40114e:	66 90                	xchg   %ax,%ax
  401150:	f3 0f 1e fa          	endbr64
  401154:	68 12 00 00 00       	push   $0x12
  401159:	e9 c2 fe ff ff       	jmp    401020 <_init+0x20>
  40115e:	66 90                	xchg   %ax,%ax
  401160:	f3 0f 1e fa          	endbr64
  401164:	68 13 00 00 00       	push   $0x13
  401169:	e9 b2 fe ff ff       	jmp    401020 <_init+0x20>
  40116e:	66 90                	xchg   %ax,%ax
  401170:	f3 0f 1e fa          	endbr64
  401174:	68 14 00 00 00       	push   $0x14
  401179:	e9 a2 fe ff ff       	jmp    401020 <_init+0x20>
  40117e:	66 90                	xchg   %ax,%ax
  401180:	f3 0f 1e fa          	endbr64
  401184:	68 15 00 00 00       	push   $0x15
  401189:	e9 92 fe ff ff       	jmp    401020 <_init+0x20>
  40118e:	66 90                	xchg   %ax,%ax
  401190:	f3 0f 1e fa          	endbr64
  401194:	68 16 00 00 00       	push   $0x16
  401199:	e9 82 fe ff ff       	jmp    401020 <_init+0x20>
  40119e:	66 90                	xchg   %ax,%ax
  4011a0:	f3 0f 1e fa          	endbr64
  4011a4:	68 17 00 00 00       	push   $0x17
  4011a9:	e9 72 fe ff ff       	jmp    401020 <_init+0x20>
  4011ae:	66 90                	xchg   %ax,%ax
  4011b0:	f3 0f 1e fa          	endbr64
  4011b4:	68 18 00 00 00       	push   $0x18
  4011b9:	e9 62 fe ff ff       	jmp    401020 <_init+0x20>
  4011be:	66 90                	xchg   %ax,%ax
  4011c0:	f3 0f 1e fa          	endbr64
  4011c4:	68 19 00 00 00       	push   $0x19
  4011c9:	e9 52 fe ff ff       	jmp    401020 <_init+0x20>
  4011ce:	66 90                	xchg   %ax,%ax
  4011d0:	f3 0f 1e fa          	endbr64
  4011d4:	68 1a 00 00 00       	push   $0x1a
  4011d9:	e9 42 fe ff ff       	jmp    401020 <_init+0x20>
  4011de:	66 90                	xchg   %ax,%ax
  4011e0:	f3 0f 1e fa          	endbr64
  4011e4:	68 1b 00 00 00       	push   $0x1b
  4011e9:	e9 32 fe ff ff       	jmp    401020 <_init+0x20>
  4011ee:	66 90                	xchg   %ax,%ax
  4011f0:	f3 0f 1e fa          	endbr64
  4011f4:	68 1c 00 00 00       	push   $0x1c
  4011f9:	e9 22 fe ff ff       	jmp    401020 <_init+0x20>
  4011fe:	66 90                	xchg   %ax,%ax
  401200:	f3 0f 1e fa          	endbr64
  401204:	68 1d 00 00 00       	push   $0x1d
  401209:	e9 12 fe ff ff       	jmp    401020 <_init+0x20>
  40120e:	66 90                	xchg   %ax,%ax
  401210:	f3 0f 1e fa          	endbr64
  401214:	68 1e 00 00 00       	push   $0x1e
  401219:	e9 02 fe ff ff       	jmp    401020 <_init+0x20>
  40121e:	66 90                	xchg   %ax,%ax
  401220:	f3 0f 1e fa          	endbr64
  401224:	68 1f 00 00 00       	push   $0x1f
  401229:	e9 f2 fd ff ff       	jmp    401020 <_init+0x20>
  40122e:	66 90                	xchg   %ax,%ax
  401230:	f3 0f 1e fa          	endbr64
  401234:	68 20 00 00 00       	push   $0x20
  401239:	e9 e2 fd ff ff       	jmp    401020 <_init+0x20>
  40123e:	66 90                	xchg   %ax,%ax
  401240:	f3 0f 1e fa          	endbr64
  401244:	68 21 00 00 00       	push   $0x21
  401249:	e9 d2 fd ff ff       	jmp    401020 <_init+0x20>
  40124e:	66 90                	xchg   %ax,%ax
  401250:	f3 0f 1e fa          	endbr64
  401254:	68 22 00 00 00       	push   $0x22
  401259:	e9 c2 fd ff ff       	jmp    401020 <_init+0x20>
  40125e:	66 90                	xchg   %ax,%ax

Disassembly of section .plt.sec:

0000000000401260 <strcasecmp@plt>:
  401260:	f3 0f 1e fa          	endbr64
  401264:	ff 25 96 4d 00 00    	jmp    *0x4d96(%rip)        # 406000 <strcasecmp@GLIBC_2.2.5>
  40126a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401270 <__errno_location@plt>:
  401270:	f3 0f 1e fa          	endbr64
  401274:	ff 25 8e 4d 00 00    	jmp    *0x4d8e(%rip)        # 406008 <__errno_location@GLIBC_2.2.5>
  40127a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401280 <srandom@plt>:
  401280:	f3 0f 1e fa          	endbr64
  401284:	ff 25 86 4d 00 00    	jmp    *0x4d86(%rip)        # 406010 <srandom@GLIBC_2.2.5>
  40128a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401290 <strncmp@plt>:
  401290:	f3 0f 1e fa          	endbr64
  401294:	ff 25 7e 4d 00 00    	jmp    *0x4d7e(%rip)        # 406018 <strncmp@GLIBC_2.2.5>
  40129a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012a0 <strcpy@plt>:
  4012a0:	f3 0f 1e fa          	endbr64
  4012a4:	ff 25 76 4d 00 00    	jmp    *0x4d76(%rip)        # 406020 <strcpy@GLIBC_2.2.5>
  4012aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012b0 <puts@plt>:
  4012b0:	f3 0f 1e fa          	endbr64
  4012b4:	ff 25 6e 4d 00 00    	jmp    *0x4d6e(%rip)        # 406028 <puts@GLIBC_2.2.5>
  4012ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012c0 <write@plt>:
  4012c0:	f3 0f 1e fa          	endbr64
  4012c4:	ff 25 66 4d 00 00    	jmp    *0x4d66(%rip)        # 406030 <write@GLIBC_2.2.5>
  4012ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012d0 <strlen@plt>:
  4012d0:	f3 0f 1e fa          	endbr64
  4012d4:	ff 25 5e 4d 00 00    	jmp    *0x4d5e(%rip)        # 406038 <strlen@GLIBC_2.2.5>
  4012da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012e0 <__stack_chk_fail@plt>:
  4012e0:	f3 0f 1e fa          	endbr64
  4012e4:	ff 25 56 4d 00 00    	jmp    *0x4d56(%rip)        # 406040 <__stack_chk_fail@GLIBC_2.4>
  4012ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012f0 <mmap@plt>:
  4012f0:	f3 0f 1e fa          	endbr64
  4012f4:	ff 25 4e 4d 00 00    	jmp    *0x4d4e(%rip)        # 406048 <mmap@GLIBC_2.2.5>
  4012fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401300 <alarm@plt>:
  401300:	f3 0f 1e fa          	endbr64
  401304:	ff 25 46 4d 00 00    	jmp    *0x4d46(%rip)        # 406050 <alarm@GLIBC_2.2.5>
  40130a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401310 <close@plt>:
  401310:	f3 0f 1e fa          	endbr64
  401314:	ff 25 3e 4d 00 00    	jmp    *0x4d3e(%rip)        # 406058 <close@GLIBC_2.2.5>
  40131a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401320 <read@plt>:
  401320:	f3 0f 1e fa          	endbr64
  401324:	ff 25 36 4d 00 00    	jmp    *0x4d36(%rip)        # 406060 <read@GLIBC_2.2.5>
  40132a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401330 <strcmp@plt>:
  401330:	f3 0f 1e fa          	endbr64
  401334:	ff 25 2e 4d 00 00    	jmp    *0x4d2e(%rip)        # 406068 <strcmp@GLIBC_2.2.5>
  40133a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401340 <signal@plt>:
  401340:	f3 0f 1e fa          	endbr64
  401344:	ff 25 26 4d 00 00    	jmp    *0x4d26(%rip)        # 406070 <signal@GLIBC_2.2.5>
  40134a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401350 <gethostbyname@plt>:
  401350:	f3 0f 1e fa          	endbr64
  401354:	ff 25 1e 4d 00 00    	jmp    *0x4d1e(%rip)        # 406078 <gethostbyname@GLIBC_2.2.5>
  40135a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401360 <__memmove_chk@plt>:
  401360:	f3 0f 1e fa          	endbr64
  401364:	ff 25 16 4d 00 00    	jmp    *0x4d16(%rip)        # 406080 <__memmove_chk@GLIBC_2.3.4>
  40136a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401370 <strtol@plt>:
  401370:	f3 0f 1e fa          	endbr64
  401374:	ff 25 0e 4d 00 00    	jmp    *0x4d0e(%rip)        # 406088 <strtol@GLIBC_2.2.5>
  40137a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401380 <memcpy@plt>:
  401380:	f3 0f 1e fa          	endbr64
  401384:	ff 25 06 4d 00 00    	jmp    *0x4d06(%rip)        # 406090 <memcpy@GLIBC_2.14>
  40138a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401390 <time@plt>:
  401390:	f3 0f 1e fa          	endbr64
  401394:	ff 25 fe 4c 00 00    	jmp    *0x4cfe(%rip)        # 406098 <time@GLIBC_2.2.5>
  40139a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013a0 <random@plt>:
  4013a0:	f3 0f 1e fa          	endbr64
  4013a4:	ff 25 f6 4c 00 00    	jmp    *0x4cf6(%rip)        # 4060a0 <random@GLIBC_2.2.5>
  4013aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013b0 <__isoc99_sscanf@plt>:
  4013b0:	f3 0f 1e fa          	endbr64
  4013b4:	ff 25 ee 4c 00 00    	jmp    *0x4cee(%rip)        # 4060a8 <__isoc99_sscanf@GLIBC_2.7>
  4013ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013c0 <munmap@plt>:
  4013c0:	f3 0f 1e fa          	endbr64
  4013c4:	ff 25 e6 4c 00 00    	jmp    *0x4ce6(%rip)        # 4060b0 <munmap@GLIBC_2.2.5>
  4013ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013d0 <__printf_chk@plt>:
  4013d0:	f3 0f 1e fa          	endbr64
  4013d4:	ff 25 de 4c 00 00    	jmp    *0x4cde(%rip)        # 4060b8 <__printf_chk@GLIBC_2.3.4>
  4013da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013e0 <fopen@plt>:
  4013e0:	f3 0f 1e fa          	endbr64
  4013e4:	ff 25 d6 4c 00 00    	jmp    *0x4cd6(%rip)        # 4060c0 <fopen@GLIBC_2.2.5>
  4013ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013f0 <getopt@plt>:
  4013f0:	f3 0f 1e fa          	endbr64
  4013f4:	ff 25 ce 4c 00 00    	jmp    *0x4cce(%rip)        # 4060c8 <getopt@GLIBC_2.2.5>
  4013fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401400 <strtoul@plt>:
  401400:	f3 0f 1e fa          	endbr64
  401404:	ff 25 c6 4c 00 00    	jmp    *0x4cc6(%rip)        # 4060d0 <strtoul@GLIBC_2.2.5>
  40140a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401410 <gethostname@plt>:
  401410:	f3 0f 1e fa          	endbr64
  401414:	ff 25 be 4c 00 00    	jmp    *0x4cbe(%rip)        # 4060d8 <gethostname@GLIBC_2.2.5>
  40141a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401420 <__memset_chk@plt>:
  401420:	f3 0f 1e fa          	endbr64
  401424:	ff 25 b6 4c 00 00    	jmp    *0x4cb6(%rip)        # 4060e0 <__memset_chk@GLIBC_2.3.4>
  40142a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401430 <exit@plt>:
  401430:	f3 0f 1e fa          	endbr64
  401434:	ff 25 ae 4c 00 00    	jmp    *0x4cae(%rip)        # 4060e8 <exit@GLIBC_2.2.5>
  40143a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401440 <connect@plt>:
  401440:	f3 0f 1e fa          	endbr64
  401444:	ff 25 a6 4c 00 00    	jmp    *0x4ca6(%rip)        # 4060f0 <connect@GLIBC_2.2.5>
  40144a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401450 <__fprintf_chk@plt>:
  401450:	f3 0f 1e fa          	endbr64
  401454:	ff 25 9e 4c 00 00    	jmp    *0x4c9e(%rip)        # 4060f8 <__fprintf_chk@GLIBC_2.3.4>
  40145a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401460 <getc@plt>:
  401460:	f3 0f 1e fa          	endbr64
  401464:	ff 25 96 4c 00 00    	jmp    *0x4c96(%rip)        # 406100 <getc@GLIBC_2.2.5>
  40146a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401470 <__sprintf_chk@plt>:
  401470:	f3 0f 1e fa          	endbr64
  401474:	ff 25 8e 4c 00 00    	jmp    *0x4c8e(%rip)        # 406108 <__sprintf_chk@GLIBC_2.3.4>
  40147a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401480 <socket@plt>:
  401480:	f3 0f 1e fa          	endbr64
  401484:	ff 25 86 4c 00 00    	jmp    *0x4c86(%rip)        # 406110 <socket@GLIBC_2.2.5>
  40148a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

Disassembly of section .text:

0000000000401490 <_start>:
  401490:	f3 0f 1e fa          	endbr64
  401494:	31 ed                	xor    %ebp,%ebp
  401496:	49 89 d1             	mov    %rdx,%r9
  401499:	5e                   	pop    %rsi
  40149a:	48 89 e2             	mov    %rsp,%rdx
  40149d:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
  4014a1:	50                   	push   %rax
  4014a2:	54                   	push   %rsp
  4014a3:	45 31 c0             	xor    %r8d,%r8d
  4014a6:	31 c9                	xor    %ecx,%ecx
  4014a8:	48 c7 c7 b7 17 40 00 	mov    $0x4017b7,%rdi
  4014af:	ff 15 23 4b 00 00    	call   *0x4b23(%rip)        # 405fd8 <__libc_start_main@GLIBC_2.34>
  4014b5:	f4                   	hlt
  4014b6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4014bd:	00 00 00 

00000000004014c0 <_dl_relocate_static_pie>:
  4014c0:	f3 0f 1e fa          	endbr64
  4014c4:	c3                   	ret
  4014c5:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4014cc:	00 00 00 
  4014cf:	90                   	nop

00000000004014d0 <deregister_tm_clones>:
  4014d0:	b8 98 64 40 00       	mov    $0x406498,%eax
  4014d5:	48 3d 98 64 40 00    	cmp    $0x406498,%rax
  4014db:	74 13                	je     4014f0 <deregister_tm_clones+0x20>
  4014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  4014e2:	48 85 c0             	test   %rax,%rax
  4014e5:	74 09                	je     4014f0 <deregister_tm_clones+0x20>
  4014e7:	bf 98 64 40 00       	mov    $0x406498,%edi
  4014ec:	ff e0                	jmp    *%rax
  4014ee:	66 90                	xchg   %ax,%ax
  4014f0:	c3                   	ret
  4014f1:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4014f8:	00 00 00 00 
  4014fc:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401500 <register_tm_clones>:
  401500:	be 98 64 40 00       	mov    $0x406498,%esi
  401505:	48 81 ee 98 64 40 00 	sub    $0x406498,%rsi
  40150c:	48 89 f0             	mov    %rsi,%rax
  40150f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  401513:	48 c1 f8 03          	sar    $0x3,%rax
  401517:	48 01 c6             	add    %rax,%rsi
  40151a:	48 d1 fe             	sar    $1,%rsi
  40151d:	74 11                	je     401530 <register_tm_clones+0x30>
  40151f:	b8 00 00 00 00       	mov    $0x0,%eax
  401524:	48 85 c0             	test   %rax,%rax
  401527:	74 07                	je     401530 <register_tm_clones+0x30>
  401529:	bf 98 64 40 00       	mov    $0x406498,%edi
  40152e:	ff e0                	jmp    *%rax
  401530:	c3                   	ret
  401531:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401538:	00 00 00 00 
  40153c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401540 <__do_global_dtors_aux>:
  401540:	f3 0f 1e fa          	endbr64
  401544:	80 3d 9d 4f 00 00 00 	cmpb   $0x0,0x4f9d(%rip)        # 4064e8 <completed.0>
  40154b:	75 13                	jne    401560 <__do_global_dtors_aux+0x20>
  40154d:	55                   	push   %rbp
  40154e:	48 89 e5             	mov    %rsp,%rbp
  401551:	e8 7a ff ff ff       	call   4014d0 <deregister_tm_clones>
  401556:	c6 05 8b 4f 00 00 01 	movb   $0x1,0x4f8b(%rip)        # 4064e8 <completed.0>
  40155d:	5d                   	pop    %rbp
  40155e:	c3                   	ret
  40155f:	90                   	nop
  401560:	c3                   	ret
  401561:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401568:	00 00 00 00 
  40156c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401570 <frame_dummy>:
  401570:	f3 0f 1e fa          	endbr64
  401574:	eb 8a                	jmp    401500 <register_tm_clones>

0000000000401576 <usage>:
  401576:	50                   	push   %rax
  401577:	58                   	pop    %rax
  401578:	48 83 ec 08          	sub    $0x8,%rsp
  40157c:	48 89 fa             	mov    %rdi,%rdx
  40157f:	83 3d aa 4f 00 00 00 	cmpl   $0x0,0x4faa(%rip)        # 406530 <is_checker>
  401586:	74 50                	je     4015d8 <usage+0x62>
  401588:	48 8d 35 79 2a 00 00 	lea    0x2a79(%rip),%rsi        # 404008 <_IO_stdin_used+0x8>
  40158f:	bf 02 00 00 00       	mov    $0x2,%edi
  401594:	b8 00 00 00 00       	mov    $0x0,%eax
  401599:	e8 32 fe ff ff       	call   4013d0 <__printf_chk@plt>
  40159e:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404040 <_IO_stdin_used+0x40>
  4015a5:	e8 06 fd ff ff       	call   4012b0 <puts@plt>
  4015aa:	48 8d 3d 2c 2f 00 00 	lea    0x2f2c(%rip),%rdi        # 4044dd <_IO_stdin_used+0x4dd>
  4015b1:	e8 fa fc ff ff       	call   4012b0 <puts@plt>
  4015b6:	48 8d 3d ab 2a 00 00 	lea    0x2aab(%rip),%rdi        # 404068 <_IO_stdin_used+0x68>
  4015bd:	e8 ee fc ff ff       	call   4012b0 <puts@plt>
  4015c2:	48 8d 3d 2e 2f 00 00 	lea    0x2f2e(%rip),%rdi        # 4044f7 <_IO_stdin_used+0x4f7>
  4015c9:	e8 e2 fc ff ff       	call   4012b0 <puts@plt>
  4015ce:	bf 00 00 00 00       	mov    $0x0,%edi
  4015d3:	e8 58 fe ff ff       	call   401430 <exit@plt>
  4015d8:	48 8d 35 34 2f 00 00 	lea    0x2f34(%rip),%rsi        # 404513 <_IO_stdin_used+0x513>
  4015df:	bf 02 00 00 00       	mov    $0x2,%edi
  4015e4:	b8 00 00 00 00       	mov    $0x0,%eax
  4015e9:	e8 e2 fd ff ff       	call   4013d0 <__printf_chk@plt>
  4015ee:	48 8d 3d 9b 2a 00 00 	lea    0x2a9b(%rip),%rdi        # 404090 <_IO_stdin_used+0x90>
  4015f5:	e8 b6 fc ff ff       	call   4012b0 <puts@plt>
  4015fa:	48 8d 3d b7 2a 00 00 	lea    0x2ab7(%rip),%rdi        # 4040b8 <_IO_stdin_used+0xb8>
  401601:	e8 aa fc ff ff       	call   4012b0 <puts@plt>
  401606:	48 8d 3d 24 2f 00 00 	lea    0x2f24(%rip),%rdi        # 404531 <_IO_stdin_used+0x531>
  40160d:	e8 9e fc ff ff       	call   4012b0 <puts@plt>
  401612:	eb ba                	jmp    4015ce <usage+0x58>

0000000000401614 <initialize_target>:
  401614:	55                   	push   %rbp
  401615:	53                   	push   %rbx
  401616:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  40161d:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  401622:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  401629:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  40162e:	48 81 ec 18 01 00 00 	sub    $0x118,%rsp
  401635:	89 f5                	mov    %esi,%ebp
  401637:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  40163e:	00 00 
  401640:	48 89 84 24 08 21 00 	mov    %rax,0x2108(%rsp)
  401647:	00 
  401648:	31 c0                	xor    %eax,%eax
  40164a:	89 3d d0 4e 00 00    	mov    %edi,0x4ed0(%rip)        # 406520 <check_level>
  401650:	8b 3d da 4a 00 00    	mov    0x4ada(%rip),%edi        # 406130 <target_id>
  401656:	e8 97 1e 00 00       	call   4034f2 <gencookie>
  40165b:	89 c7                	mov    %eax,%edi
  40165d:	89 05 c9 4e 00 00    	mov    %eax,0x4ec9(%rip)        # 40652c <cookie>
  401663:	e8 8a 1e 00 00       	call   4034f2 <gencookie>
  401668:	89 05 ba 4e 00 00    	mov    %eax,0x4eba(%rip)        # 406528 <authkey>
  40166e:	8b 05 bc 4a 00 00    	mov    0x4abc(%rip),%eax        # 406130 <target_id>
  401674:	8d 78 01             	lea    0x1(%rax),%edi
  401677:	e8 04 fc ff ff       	call   401280 <srandom@plt>
  40167c:	e8 1f fd ff ff       	call   4013a0 <random@plt>
  401681:	89 c7                	mov    %eax,%edi
  401683:	e8 39 03 00 00       	call   4019c1 <scramble>
  401688:	89 c3                	mov    %eax,%ebx
  40168a:	85 ed                	test   %ebp,%ebp
  40168c:	75 54                	jne    4016e2 <initialize_target+0xce>
  40168e:	b8 00 00 00 00       	mov    $0x0,%eax
  401693:	01 d8                	add    %ebx,%eax
  401695:	0f b7 c0             	movzwl %ax,%eax
  401698:	8d 04 c5 00 01 00 00 	lea    0x100(,%rax,8),%eax
  40169f:	89 c0                	mov    %eax,%eax
  4016a1:	48 89 05 e8 4d 00 00 	mov    %rax,0x4de8(%rip)        # 406490 <buf_offset>
  4016a8:	c6 05 3a 4e 00 00 63 	movb   $0x63,0x4e3a(%rip)        # 4064e9 <target_prefix>
  4016af:	83 3d d2 4d 00 00 00 	cmpl   $0x0,0x4dd2(%rip)        # 406488 <notify>
  4016b6:	74 09                	je     4016c1 <initialize_target+0xad>
  4016b8:	83 3d 71 4e 00 00 00 	cmpl   $0x0,0x4e71(%rip)        # 406530 <is_checker>
  4016bf:	74 39                	je     4016fa <initialize_target+0xe6>
  4016c1:	48 8b 84 24 08 21 00 	mov    0x2108(%rsp),%rax
  4016c8:	00 
  4016c9:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4016d0:	00 00 
  4016d2:	0f 85 da 00 00 00    	jne    4017b2 <initialize_target+0x19e>
  4016d8:	48 81 c4 18 21 00 00 	add    $0x2118,%rsp
  4016df:	5b                   	pop    %rbx
  4016e0:	5d                   	pop    %rbp
  4016e1:	c3                   	ret
  4016e2:	bf 00 00 00 00       	mov    $0x0,%edi
  4016e7:	e8 a4 fc ff ff       	call   401390 <time@plt>
  4016ec:	89 c7                	mov    %eax,%edi
  4016ee:	e8 8d fb ff ff       	call   401280 <srandom@plt>
  4016f3:	e8 a8 fc ff ff       	call   4013a0 <random@plt>
  4016f8:	eb 99                	jmp    401693 <initialize_target+0x7f>
  4016fa:	48 89 e7             	mov    %rsp,%rdi
  4016fd:	be 00 01 00 00       	mov    $0x100,%esi
  401702:	e8 09 fd ff ff       	call   401410 <gethostname@plt>
  401707:	89 c5                	mov    %eax,%ebp
  401709:	85 c0                	test   %eax,%eax
  40170b:	75 26                	jne    401733 <initialize_target+0x11f>
  40170d:	89 c3                	mov    %eax,%ebx
  40170f:	48 63 c3             	movslq %ebx,%rax
  401712:	48 8d 15 47 4a 00 00 	lea    0x4a47(%rip),%rdx        # 406160 <host_table>
  401719:	48 8b 3c c2          	mov    (%rdx,%rax,8),%rdi
  40171d:	48 85 ff             	test   %rdi,%rdi
  401720:	74 2c                	je     40174e <initialize_target+0x13a>
  401722:	48 89 e6             	mov    %rsp,%rsi
  401725:	e8 36 fb ff ff       	call   401260 <strcasecmp@plt>
  40172a:	85 c0                	test   %eax,%eax
  40172c:	74 1b                	je     401749 <initialize_target+0x135>
  40172e:	83 c3 01             	add    $0x1,%ebx
  401731:	eb dc                	jmp    40170f <initialize_target+0xfb>
  401733:	48 8d 3d ae 29 00 00 	lea    0x29ae(%rip),%rdi        # 4040e8 <_IO_stdin_used+0xe8>
  40173a:	e8 71 fb ff ff       	call   4012b0 <puts@plt>
  40173f:	bf 08 00 00 00       	mov    $0x8,%edi
  401744:	e8 e7 fc ff ff       	call   401430 <exit@plt>
  401749:	bd 01 00 00 00       	mov    $0x1,%ebp
  40174e:	85 ed                	test   %ebp,%ebp
  401750:	74 3d                	je     40178f <initialize_target+0x17b>
  401752:	48 8d bc 24 00 01 00 	lea    0x100(%rsp),%rdi
  401759:	00 
  40175a:	e8 ca 1a 00 00       	call   403229 <init_driver>
  40175f:	85 c0                	test   %eax,%eax
  401761:	0f 89 5a ff ff ff    	jns    4016c1 <initialize_target+0xad>
  401767:	48 8d 94 24 00 01 00 	lea    0x100(%rsp),%rdx
  40176e:	00 
  40176f:	48 8d 35 ea 29 00 00 	lea    0x29ea(%rip),%rsi        # 404160 <_IO_stdin_used+0x160>
  401776:	bf 02 00 00 00       	mov    $0x2,%edi
  40177b:	b8 00 00 00 00       	mov    $0x0,%eax
  401780:	e8 4b fc ff ff       	call   4013d0 <__printf_chk@plt>
  401785:	bf 08 00 00 00       	mov    $0x8,%edi
  40178a:	e8 a1 fc ff ff       	call   401430 <exit@plt>
  40178f:	48 89 e2             	mov    %rsp,%rdx
  401792:	48 8d 35 87 29 00 00 	lea    0x2987(%rip),%rsi        # 404120 <_IO_stdin_used+0x120>
  401799:	bf 02 00 00 00       	mov    $0x2,%edi
  40179e:	b8 00 00 00 00       	mov    $0x0,%eax
  4017a3:	e8 28 fc ff ff       	call   4013d0 <__printf_chk@plt>
  4017a8:	bf 08 00 00 00       	mov    $0x8,%edi
  4017ad:	e8 7e fc ff ff       	call   401430 <exit@plt>
  4017b2:	e8 29 fb ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004017b7 <main>:
  4017b7:	f3 0f 1e fa          	endbr64
  4017bb:	41 56                	push   %r14
  4017bd:	41 55                	push   %r13
  4017bf:	41 54                	push   %r12
  4017c1:	55                   	push   %rbp
  4017c2:	53                   	push   %rbx
  4017c3:	89 fd                	mov    %edi,%ebp
  4017c5:	48 89 f3             	mov    %rsi,%rbx
  4017c8:	ba 01 00 00 00       	mov    $0x1,%edx
  4017cd:	48 8d 35 83 2d 00 00 	lea    0x2d83(%rip),%rsi        # 404557 <_IO_stdin_used+0x557>
  4017d4:	bf 02 00 00 00       	mov    $0x2,%edi
  4017d9:	b8 00 00 00 00       	mov    $0x0,%eax
  4017de:	e8 ed fb ff ff       	call   4013d0 <__printf_chk@plt>
  4017e3:	48 c7 c6 37 25 40 00 	mov    $0x402537,%rsi
  4017ea:	bf 0b 00 00 00       	mov    $0xb,%edi
  4017ef:	e8 4c fb ff ff       	call   401340 <signal@plt>
  4017f4:	48 c7 c6 dd 24 40 00 	mov    $0x4024dd,%rsi
  4017fb:	bf 07 00 00 00       	mov    $0x7,%edi
  401800:	e8 3b fb ff ff       	call   401340 <signal@plt>
  401805:	48 c7 c6 91 25 40 00 	mov    $0x402591,%rsi
  40180c:	bf 04 00 00 00       	mov    $0x4,%edi
  401811:	e8 2a fb ff ff       	call   401340 <signal@plt>
  401816:	83 3d 13 4d 00 00 00 	cmpl   $0x0,0x4d13(%rip)        # 406530 <is_checker>
  40181d:	75 26                	jne    401845 <main+0x8e>
  40181f:	4c 8d 25 24 2d 00 00 	lea    0x2d24(%rip),%r12        # 40454a <_IO_stdin_used+0x54a>
  401826:	48 8b 05 73 4c 00 00 	mov    0x4c73(%rip),%rax        # 4064a0 <stdin@GLIBC_2.2.5>
  40182d:	48 89 05 e4 4c 00 00 	mov    %rax,0x4ce4(%rip)        # 406518 <infile>
  401834:	41 bd 00 00 00 00    	mov    $0x0,%r13d
  40183a:	41 be 00 00 00 00    	mov    $0x0,%r14d
  401840:	e9 8d 00 00 00       	jmp    4018d2 <main+0x11b>
  401845:	48 c7 c6 eb 25 40 00 	mov    $0x4025eb,%rsi
  40184c:	bf 0e 00 00 00       	mov    $0xe,%edi
  401851:	e8 ea fa ff ff       	call   401340 <signal@plt>
  401856:	bf 05 00 00 00       	mov    $0x5,%edi
  40185b:	e8 a0 fa ff ff       	call   401300 <alarm@plt>
  401860:	4c 8d 25 e8 2c 00 00 	lea    0x2ce8(%rip),%r12        # 40454f <_IO_stdin_used+0x54f>
  401867:	eb bd                	jmp    401826 <main+0x6f>
  401869:	48 8b 3b             	mov    (%rbx),%rdi
  40186c:	e8 05 fd ff ff       	call   401576 <usage>
  401871:	48 8d 35 94 2e 00 00 	lea    0x2e94(%rip),%rsi        # 40470c <_IO_stdin_used+0x70c>
  401878:	48 8b 3d 41 4c 00 00 	mov    0x4c41(%rip),%rdi        # 4064c0 <optarg@GLIBC_2.2.5>
  40187f:	e8 5c fb ff ff       	call   4013e0 <fopen@plt>
  401884:	48 89 05 8d 4c 00 00 	mov    %rax,0x4c8d(%rip)        # 406518 <infile>
  40188b:	48 85 c0             	test   %rax,%rax
  40188e:	75 42                	jne    4018d2 <main+0x11b>
  401890:	48 8b 0d 29 4c 00 00 	mov    0x4c29(%rip),%rcx        # 4064c0 <optarg@GLIBC_2.2.5>
  401897:	48 8d 15 c6 2c 00 00 	lea    0x2cc6(%rip),%rdx        # 404564 <_IO_stdin_used+0x564>
  40189e:	be 02 00 00 00       	mov    $0x2,%esi
  4018a3:	48 8b 3d 36 4c 00 00 	mov    0x4c36(%rip),%rdi        # 4064e0 <stderr@GLIBC_2.2.5>
  4018aa:	e8 a1 fb ff ff       	call   401450 <__fprintf_chk@plt>
  4018af:	b8 01 00 00 00       	mov    $0x1,%eax
  4018b4:	e9 da 00 00 00       	jmp    401993 <main+0x1dc>
  4018b9:	ba 10 00 00 00       	mov    $0x10,%edx
  4018be:	be 00 00 00 00       	mov    $0x0,%esi
  4018c3:	48 8b 3d f6 4b 00 00 	mov    0x4bf6(%rip),%rdi        # 4064c0 <optarg@GLIBC_2.2.5>
  4018ca:	e8 31 fb ff ff       	call   401400 <strtoul@plt>
  4018cf:	41 89 c6             	mov    %eax,%r14d
  4018d2:	4c 89 e2             	mov    %r12,%rdx
  4018d5:	48 89 de             	mov    %rbx,%rsi
  4018d8:	89 ef                	mov    %ebp,%edi
  4018da:	e8 11 fb ff ff       	call   4013f0 <getopt@plt>
  4018df:	3c ff                	cmp    $0xff,%al
  4018e1:	74 64                	je     401947 <main+0x190>
  4018e3:	8d 50 9f             	lea    -0x61(%rax),%edx
  4018e6:	80 fa 10             	cmp    $0x10,%dl
  4018e9:	77 3b                	ja     401926 <main+0x16f>
  4018eb:	0f b6 d2             	movzbl %dl,%edx
  4018ee:	48 8d 0d cf 2e 00 00 	lea    0x2ecf(%rip),%rcx        # 4047c4 <_IO_stdin_used+0x7c4>
  4018f5:	48 63 14 91          	movslq (%rcx,%rdx,4),%rdx
  4018f9:	48 01 ca             	add    %rcx,%rdx
  4018fc:	3e ff e2             	notrack jmp *%rdx
  4018ff:	ba 0a 00 00 00       	mov    $0xa,%edx
  401904:	be 00 00 00 00       	mov    $0x0,%esi
  401909:	48 8b 3d b0 4b 00 00 	mov    0x4bb0(%rip),%rdi        # 4064c0 <optarg@GLIBC_2.2.5>
  401910:	e8 5b fa ff ff       	call   401370 <strtol@plt>
  401915:	41 89 c5             	mov    %eax,%r13d
  401918:	eb b8                	jmp    4018d2 <main+0x11b>
  40191a:	c7 05 64 4b 00 00 00 	movl   $0x0,0x4b64(%rip)        # 406488 <notify>
  401921:	00 00 00 
  401924:	eb ac                	jmp    4018d2 <main+0x11b>
  401926:	0f be d0             	movsbl %al,%edx
  401929:	48 8d 35 51 2c 00 00 	lea    0x2c51(%rip),%rsi        # 404581 <_IO_stdin_used+0x581>
  401930:	bf 02 00 00 00       	mov    $0x2,%edi
  401935:	b8 00 00 00 00       	mov    $0x0,%eax
  40193a:	e8 91 fa ff ff       	call   4013d0 <__printf_chk@plt>
  40193f:	48 8b 3b             	mov    (%rbx),%rdi
  401942:	e8 2f fc ff ff       	call   401576 <usage>
  401947:	be 00 00 00 00       	mov    $0x0,%esi
  40194c:	44 89 ef             	mov    %r13d,%edi
  40194f:	e8 c0 fc ff ff       	call   401614 <initialize_target>
  401954:	83 3d d5 4b 00 00 00 	cmpl   $0x0,0x4bd5(%rip)        # 406530 <is_checker>
  40195b:	74 09                	je     401966 <main+0x1af>
  40195d:	44 39 35 c4 4b 00 00 	cmp    %r14d,0x4bc4(%rip)        # 406528 <authkey>
  401964:	75 36                	jne    40199c <main+0x1e5>
  401966:	8b 15 c0 4b 00 00    	mov    0x4bc0(%rip),%edx        # 40652c <cookie>
  40196c:	48 8d 35 21 2c 00 00 	lea    0x2c21(%rip),%rsi        # 404594 <_IO_stdin_used+0x594>
  401973:	bf 02 00 00 00       	mov    $0x2,%edi
  401978:	b8 00 00 00 00       	mov    $0x0,%eax
  40197d:	e8 4e fa ff ff       	call   4013d0 <__printf_chk@plt>
  401982:	48 8b 3d 07 4b 00 00 	mov    0x4b07(%rip),%rdi        # 406490 <buf_offset>
  401989:	e8 af 0d 00 00       	call   40273d <stable_launch>
  40198e:	b8 00 00 00 00       	mov    $0x0,%eax
  401993:	5b                   	pop    %rbx
  401994:	5d                   	pop    %rbp
  401995:	41 5c                	pop    %r12
  401997:	41 5d                	pop    %r13
  401999:	41 5e                	pop    %r14
  40199b:	c3                   	ret
  40199c:	44 89 f2             	mov    %r14d,%edx
  40199f:	48 8d 35 e2 27 00 00 	lea    0x27e2(%rip),%rsi        # 404188 <_IO_stdin_used+0x188>
  4019a6:	bf 02 00 00 00       	mov    $0x2,%edi
  4019ab:	b8 00 00 00 00       	mov    $0x0,%eax
  4019b0:	e8 1b fa ff ff       	call   4013d0 <__printf_chk@plt>
  4019b5:	b8 00 00 00 00       	mov    $0x0,%eax
  4019ba:	e8 5e 07 00 00       	call   40211d <check_fail>
  4019bf:	eb a5                	jmp    401966 <main+0x1af>

00000000004019c1 <scramble>:
  4019c1:	f3 0f 1e fa          	endbr64
  4019c5:	48 83 ec 38          	sub    $0x38,%rsp
  4019c9:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4019d0:	00 00 
  4019d2:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  4019d7:	31 c0                	xor    %eax,%eax
  4019d9:	eb 10                	jmp    4019eb <scramble+0x2a>
  4019db:	69 d0 45 7d 00 00    	imul   $0x7d45,%eax,%edx
  4019e1:	01 fa                	add    %edi,%edx
  4019e3:	89 c1                	mov    %eax,%ecx
  4019e5:	89 14 8c             	mov    %edx,(%rsp,%rcx,4)
  4019e8:	83 c0 01             	add    $0x1,%eax
  4019eb:	83 f8 09             	cmp    $0x9,%eax
  4019ee:	76 eb                	jbe    4019db <scramble+0x1a>
  4019f0:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  4019f4:	69 c0 97 2b 00 00    	imul   $0x2b97,%eax,%eax
  4019fa:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  4019fe:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401a02:	69 c0 ee a0 00 00    	imul   $0xa0ee,%eax,%eax
  401a08:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401a0c:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401a10:	69 c0 81 9d 00 00    	imul   $0x9d81,%eax,%eax
  401a16:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401a1a:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401a1e:	69 c0 4a e8 00 00    	imul   $0xe84a,%eax,%eax
  401a24:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401a28:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401a2c:	69 c0 05 33 00 00    	imul   $0x3305,%eax,%eax
  401a32:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401a36:	8b 04 24             	mov    (%rsp),%eax
  401a39:	69 c0 89 6a 00 00    	imul   $0x6a89,%eax,%eax
  401a3f:	89 04 24             	mov    %eax,(%rsp)
  401a42:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401a46:	69 c0 0c 10 00 00    	imul   $0x100c,%eax,%eax
  401a4c:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401a50:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401a54:	69 c0 db 60 00 00    	imul   $0x60db,%eax,%eax
  401a5a:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401a5e:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401a62:	69 c0 68 fb 00 00    	imul   $0xfb68,%eax,%eax
  401a68:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401a6c:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401a70:	69 c0 bc 78 00 00    	imul   $0x78bc,%eax,%eax
  401a76:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401a7a:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401a7e:	69 c0 8b 0d 00 00    	imul   $0xd8b,%eax,%eax
  401a84:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401a88:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401a8c:	69 c0 24 7f 00 00    	imul   $0x7f24,%eax,%eax
  401a92:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401a96:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401a9a:	69 c0 0e 01 00 00    	imul   $0x10e,%eax,%eax
  401aa0:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401aa4:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401aa8:	69 c0 5c 89 00 00    	imul   $0x895c,%eax,%eax
  401aae:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401ab2:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401ab6:	69 c0 26 7a 00 00    	imul   $0x7a26,%eax,%eax
  401abc:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401ac0:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401ac4:	69 c0 83 6b 00 00    	imul   $0x6b83,%eax,%eax
  401aca:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401ace:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401ad2:	69 c0 72 53 00 00    	imul   $0x5372,%eax,%eax
  401ad8:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401adc:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401ae0:	69 c0 9b 60 00 00    	imul   $0x609b,%eax,%eax
  401ae6:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401aea:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401aee:	69 c0 b3 5f 00 00    	imul   $0x5fb3,%eax,%eax
  401af4:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401af8:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401afc:	69 c0 85 6f 00 00    	imul   $0x6f85,%eax,%eax
  401b02:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401b06:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401b0a:	69 c0 f9 77 00 00    	imul   $0x77f9,%eax,%eax
  401b10:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401b14:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401b18:	69 c0 63 5b 00 00    	imul   $0x5b63,%eax,%eax
  401b1e:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401b22:	8b 04 24             	mov    (%rsp),%eax
  401b25:	69 c0 3d d7 00 00    	imul   $0xd73d,%eax,%eax
  401b2b:	89 04 24             	mov    %eax,(%rsp)
  401b2e:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401b32:	69 c0 45 f3 00 00    	imul   $0xf345,%eax,%eax
  401b38:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401b3c:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401b40:	69 c0 ad b5 00 00    	imul   $0xb5ad,%eax,%eax
  401b46:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401b4a:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401b4e:	69 c0 ac 83 00 00    	imul   $0x83ac,%eax,%eax
  401b54:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401b58:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401b5c:	69 c0 e3 ac 00 00    	imul   $0xace3,%eax,%eax
  401b62:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401b66:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401b6a:	69 c0 0e 41 00 00    	imul   $0x410e,%eax,%eax
  401b70:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401b74:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401b78:	69 c0 32 76 00 00    	imul   $0x7632,%eax,%eax
  401b7e:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401b82:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401b86:	69 c0 30 9c 00 00    	imul   $0x9c30,%eax,%eax
  401b8c:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401b90:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401b94:	69 c0 8c b7 00 00    	imul   $0xb78c,%eax,%eax
  401b9a:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401b9e:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401ba2:	69 c0 15 96 00 00    	imul   $0x9615,%eax,%eax
  401ba8:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401bac:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401bb0:	69 c0 25 14 00 00    	imul   $0x1425,%eax,%eax
  401bb6:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401bba:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401bbe:	69 c0 f2 fb 00 00    	imul   $0xfbf2,%eax,%eax
  401bc4:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401bc8:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401bcc:	69 c0 95 3f 00 00    	imul   $0x3f95,%eax,%eax
  401bd2:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401bd6:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401bda:	69 c0 92 06 00 00    	imul   $0x692,%eax,%eax
  401be0:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401be4:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401be8:	69 c0 86 45 00 00    	imul   $0x4586,%eax,%eax
  401bee:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401bf2:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401bf6:	69 c0 95 3f 00 00    	imul   $0x3f95,%eax,%eax
  401bfc:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401c00:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401c04:	69 c0 33 1e 00 00    	imul   $0x1e33,%eax,%eax
  401c0a:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401c0e:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401c12:	69 c0 69 ef 00 00    	imul   $0xef69,%eax,%eax
  401c18:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401c1c:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401c20:	69 c0 db 9e 00 00    	imul   $0x9edb,%eax,%eax
  401c26:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401c2a:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c2e:	69 c0 18 97 00 00    	imul   $0x9718,%eax,%eax
  401c34:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401c38:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401c3c:	69 c0 e7 75 00 00    	imul   $0x75e7,%eax,%eax
  401c42:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401c46:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401c4a:	69 c0 af f9 00 00    	imul   $0xf9af,%eax,%eax
  401c50:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401c54:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401c58:	69 c0 92 a2 00 00    	imul   $0xa292,%eax,%eax
  401c5e:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401c62:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401c66:	69 c0 71 dc 00 00    	imul   $0xdc71,%eax,%eax
  401c6c:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401c70:	8b 04 24             	mov    (%rsp),%eax
  401c73:	69 c0 93 9d 00 00    	imul   $0x9d93,%eax,%eax
  401c79:	89 04 24             	mov    %eax,(%rsp)
  401c7c:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c80:	69 c0 1d 65 00 00    	imul   $0x651d,%eax,%eax
  401c86:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401c8a:	8b 04 24             	mov    (%rsp),%eax
  401c8d:	69 c0 37 69 00 00    	imul   $0x6937,%eax,%eax
  401c93:	89 04 24             	mov    %eax,(%rsp)
  401c96:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401c9a:	69 c0 91 25 00 00    	imul   $0x2591,%eax,%eax
  401ca0:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401ca4:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401ca8:	69 c0 88 cc 00 00    	imul   $0xcc88,%eax,%eax
  401cae:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401cb2:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401cb6:	69 c0 5b 60 00 00    	imul   $0x605b,%eax,%eax
  401cbc:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401cc0:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401cc4:	69 c0 18 8e 00 00    	imul   $0x8e18,%eax,%eax
  401cca:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401cce:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401cd2:	69 c0 d2 2e 00 00    	imul   $0x2ed2,%eax,%eax
  401cd8:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401cdc:	8b 04 24             	mov    (%rsp),%eax
  401cdf:	69 c0 ca d2 00 00    	imul   $0xd2ca,%eax,%eax
  401ce5:	89 04 24             	mov    %eax,(%rsp)
  401ce8:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401cec:	69 c0 2c 80 00 00    	imul   $0x802c,%eax,%eax
  401cf2:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401cf6:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401cfa:	69 c0 52 91 00 00    	imul   $0x9152,%eax,%eax
  401d00:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401d04:	8b 44 24 14          	mov    0x14(%rsp),%eax
  401d08:	69 c0 63 bd 00 00    	imul   $0xbd63,%eax,%eax
  401d0e:	89 44 24 14          	mov    %eax,0x14(%rsp)
  401d12:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401d16:	69 c0 6c ef 00 00    	imul   $0xef6c,%eax,%eax
  401d1c:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401d20:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401d24:	69 c0 52 f3 00 00    	imul   $0xf352,%eax,%eax
  401d2a:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401d2e:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401d32:	69 c0 f2 4c 00 00    	imul   $0x4cf2,%eax,%eax
  401d38:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401d3c:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401d40:	69 c0 1c ec 00 00    	imul   $0xec1c,%eax,%eax
  401d46:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401d4a:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401d4e:	69 c0 49 42 00 00    	imul   $0x4249,%eax,%eax
  401d54:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401d58:	8b 04 24             	mov    (%rsp),%eax
  401d5b:	69 c0 3e 9c 00 00    	imul   $0x9c3e,%eax,%eax
  401d61:	89 04 24             	mov    %eax,(%rsp)
  401d64:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401d68:	69 c0 4a b2 00 00    	imul   $0xb24a,%eax,%eax
  401d6e:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401d72:	8b 44 24 18          	mov    0x18(%rsp),%eax
  401d76:	69 c0 4d 54 00 00    	imul   $0x544d,%eax,%eax
  401d7c:	89 44 24 18          	mov    %eax,0x18(%rsp)
  401d80:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401d84:	69 c0 f3 ed 00 00    	imul   $0xedf3,%eax,%eax
  401d8a:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401d8e:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401d92:	69 c0 e0 90 00 00    	imul   $0x90e0,%eax,%eax
  401d98:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401d9c:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401da0:	69 c0 99 54 00 00    	imul   $0x5499,%eax,%eax
  401da6:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401daa:	8b 44 24 04          	mov    0x4(%rsp),%eax
  401dae:	69 c0 57 28 00 00    	imul   $0x2857,%eax,%eax
  401db4:	89 44 24 04          	mov    %eax,0x4(%rsp)
  401db8:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401dbc:	69 c0 ef dd 00 00    	imul   $0xddef,%eax,%eax
  401dc2:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401dc6:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401dca:	69 c0 09 99 00 00    	imul   $0x9909,%eax,%eax
  401dd0:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401dd4:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401dd8:	69 c0 c9 bf 00 00    	imul   $0xbfc9,%eax,%eax
  401dde:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401de2:	8b 44 24 1c          	mov    0x1c(%rsp),%eax
  401de6:	69 c0 7a 76 00 00    	imul   $0x767a,%eax,%eax
  401dec:	89 44 24 1c          	mov    %eax,0x1c(%rsp)
  401df0:	8b 44 24 10          	mov    0x10(%rsp),%eax
  401df4:	69 c0 7f 0d 00 00    	imul   $0xd7f,%eax,%eax
  401dfa:	89 44 24 10          	mov    %eax,0x10(%rsp)
  401dfe:	8b 04 24             	mov    (%rsp),%eax
  401e01:	69 c0 33 41 00 00    	imul   $0x4133,%eax,%eax
  401e07:	89 04 24             	mov    %eax,(%rsp)
  401e0a:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401e0e:	69 c0 8f 39 00 00    	imul   $0x398f,%eax,%eax
  401e14:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401e18:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401e1c:	69 c0 f7 44 00 00    	imul   $0x44f7,%eax,%eax
  401e22:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401e26:	8b 44 24 0c          	mov    0xc(%rsp),%eax
  401e2a:	69 c0 89 7e 00 00    	imul   $0x7e89,%eax,%eax
  401e30:	89 44 24 0c          	mov    %eax,0xc(%rsp)
  401e34:	8b 44 24 24          	mov    0x24(%rsp),%eax
  401e38:	69 c0 59 27 00 00    	imul   $0x2759,%eax,%eax
  401e3e:	89 44 24 24          	mov    %eax,0x24(%rsp)
  401e42:	8b 44 24 20          	mov    0x20(%rsp),%eax
  401e46:	69 c0 05 a3 00 00    	imul   $0xa305,%eax,%eax
  401e4c:	89 44 24 20          	mov    %eax,0x20(%rsp)
  401e50:	8b 44 24 08          	mov    0x8(%rsp),%eax
  401e54:	69 c0 a5 af 00 00    	imul   $0xafa5,%eax,%eax
  401e5a:	89 44 24 08          	mov    %eax,0x8(%rsp)
  401e5e:	b8 00 00 00 00       	mov    $0x0,%eax
  401e63:	ba 00 00 00 00       	mov    $0x0,%edx
  401e68:	eb 0a                	jmp    401e74 <scramble+0x4b3>
  401e6a:	89 c1                	mov    %eax,%ecx
  401e6c:	8b 0c 8c             	mov    (%rsp,%rcx,4),%ecx
  401e6f:	01 ca                	add    %ecx,%edx
  401e71:	83 c0 01             	add    $0x1,%eax
  401e74:	83 f8 09             	cmp    $0x9,%eax
  401e77:	76 f1                	jbe    401e6a <scramble+0x4a9>
  401e79:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
  401e7e:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  401e85:	00 00 
  401e87:	75 07                	jne    401e90 <scramble+0x4cf>
  401e89:	89 d0                	mov    %edx,%eax
  401e8b:	48 83 c4 38          	add    $0x38,%rsp
  401e8f:	c3                   	ret
  401e90:	e8 4b f4 ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000401e95 <getbuf>:
  401e95:	f3 0f 1e fa          	endbr64
  401e99:	48 83 ec 38          	sub    $0x38,%rsp
  401e9d:	48 89 e7             	mov    %rsp,%rdi
  401ea0:	e8 b6 02 00 00       	call   40215b <Gets>
  401ea5:	b8 01 00 00 00       	mov    $0x1,%eax
  401eaa:	48 83 c4 38          	add    $0x38,%rsp
  401eae:	c3                   	ret

0000000000401eaf <touch1>:
  401eaf:	f3 0f 1e fa          	endbr64
  401eb3:	50                   	push   %rax
  401eb4:	58                   	pop    %rax
  401eb5:	48 83 ec 08          	sub    $0x8,%rsp
  401eb9:	c7 05 61 46 00 00 01 	movl   $0x1,0x4661(%rip)        # 406524 <vlevel>
  401ec0:	00 00 00 
  401ec3:	48 8d 3d 5e 27 00 00 	lea    0x275e(%rip),%rdi        # 404628 <_IO_stdin_used+0x628>
  401eca:	e8 e1 f3 ff ff       	call   4012b0 <puts@plt>
  401ecf:	bf 01 00 00 00       	mov    $0x1,%edi
  401ed4:	e8 04 05 00 00       	call   4023dd <validate>
  401ed9:	bf 00 00 00 00       	mov    $0x0,%edi
  401ede:	e8 4d f5 ff ff       	call   401430 <exit@plt>

0000000000401ee3 <touch2>:
  401ee3:	f3 0f 1e fa          	endbr64
  401ee7:	50                   	push   %rax
  401ee8:	58                   	pop    %rax
  401ee9:	48 83 ec 08          	sub    $0x8,%rsp
  401eed:	89 fa                	mov    %edi,%edx
  401eef:	c7 05 2b 46 00 00 02 	movl   $0x2,0x462b(%rip)        # 406524 <vlevel>
  401ef6:	00 00 00 
  401ef9:	39 3d 2d 46 00 00    	cmp    %edi,0x462d(%rip)        # 40652c <cookie>
  401eff:	74 2a                	je     401f2b <touch2+0x48>
  401f01:	48 8d 35 d8 22 00 00 	lea    0x22d8(%rip),%rsi        # 4041e0 <_IO_stdin_used+0x1e0>
  401f08:	bf 02 00 00 00       	mov    $0x2,%edi
  401f0d:	b8 00 00 00 00       	mov    $0x0,%eax
  401f12:	e8 b9 f4 ff ff       	call   4013d0 <__printf_chk@plt>
  401f17:	bf 02 00 00 00       	mov    $0x2,%edi
  401f1c:	e8 90 05 00 00       	call   4024b1 <fail>
  401f21:	bf 00 00 00 00       	mov    $0x0,%edi
  401f26:	e8 05 f5 ff ff       	call   401430 <exit@plt>
  401f2b:	48 8d 35 86 22 00 00 	lea    0x2286(%rip),%rsi        # 4041b8 <_IO_stdin_used+0x1b8>
  401f32:	bf 02 00 00 00       	mov    $0x2,%edi
  401f37:	b8 00 00 00 00       	mov    $0x0,%eax
  401f3c:	e8 8f f4 ff ff       	call   4013d0 <__printf_chk@plt>
  401f41:	bf 02 00 00 00       	mov    $0x2,%edi
  401f46:	e8 92 04 00 00       	call   4023dd <validate>
  401f4b:	eb d4                	jmp    401f21 <touch2+0x3e>

0000000000401f4d <hexmatch>:
  401f4d:	f3 0f 1e fa          	endbr64
  401f51:	41 54                	push   %r12
  401f53:	55                   	push   %rbp
  401f54:	53                   	push   %rbx
  401f55:	48 83 c4 80          	add    $0xffffffffffffff80,%rsp
  401f59:	89 fd                	mov    %edi,%ebp
  401f5b:	48 89 f3             	mov    %rsi,%rbx
  401f5e:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  401f65:	00 00 
  401f67:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
  401f6c:	31 c0                	xor    %eax,%eax
  401f6e:	e8 2d f4 ff ff       	call   4013a0 <random@plt>
  401f73:	48 89 c6             	mov    %rax,%rsi
  401f76:	48 ba 0b d7 a3 70 3d 	movabs $0xa3d70a3d70a3d70b,%rdx
  401f7d:	0a d7 a3 
  401f80:	48 f7 ea             	imul   %rdx
  401f83:	48 8d 0c 32          	lea    (%rdx,%rsi,1),%rcx
  401f87:	48 c1 f9 06          	sar    $0x6,%rcx
  401f8b:	48 89 f0             	mov    %rsi,%rax
  401f8e:	48 c1 f8 3f          	sar    $0x3f,%rax
  401f92:	48 29 c1             	sub    %rax,%rcx
  401f95:	48 8d 04 89          	lea    (%rcx,%rcx,4),%rax
  401f99:	48 8d 04 80          	lea    (%rax,%rax,4),%rax
  401f9d:	48 c1 e0 02          	shl    $0x2,%rax
  401fa1:	48 29 c6             	sub    %rax,%rsi
  401fa4:	4c 8d 24 34          	lea    (%rsp,%rsi,1),%r12
  401fa8:	ba 6e 00 00 00       	mov    $0x6e,%edx
  401fad:	48 39 d6             	cmp    %rdx,%rsi
  401fb0:	48 0f 43 d6          	cmovae %rsi,%rdx
  401fb4:	48 29 f2             	sub    %rsi,%rdx
  401fb7:	41 89 e8             	mov    %ebp,%r8d
  401fba:	48 8d 0d 84 26 00 00 	lea    0x2684(%rip),%rcx        # 404645 <_IO_stdin_used+0x645>
  401fc1:	be 02 00 00 00       	mov    $0x2,%esi
  401fc6:	4c 89 e7             	mov    %r12,%rdi
  401fc9:	b8 00 00 00 00       	mov    $0x0,%eax
  401fce:	e8 9d f4 ff ff       	call   401470 <__sprintf_chk@plt>
  401fd3:	ba 09 00 00 00       	mov    $0x9,%edx
  401fd8:	4c 89 e6             	mov    %r12,%rsi
  401fdb:	48 89 df             	mov    %rbx,%rdi
  401fde:	e8 ad f2 ff ff       	call   401290 <strncmp@plt>
  401fe3:	85 c0                	test   %eax,%eax
  401fe5:	0f 94 c0             	sete   %al
  401fe8:	48 8b 54 24 78       	mov    0x78(%rsp),%rdx
  401fed:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  401ff4:	00 00 
  401ff6:	75 0c                	jne    402004 <hexmatch+0xb7>
  401ff8:	0f b6 c0             	movzbl %al,%eax
  401ffb:	48 83 ec 80          	sub    $0xffffffffffffff80,%rsp
  401fff:	5b                   	pop    %rbx
  402000:	5d                   	pop    %rbp
  402001:	41 5c                	pop    %r12
  402003:	c3                   	ret
  402004:	e8 d7 f2 ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000402009 <touch3>:
  402009:	f3 0f 1e fa          	endbr64
  40200d:	53                   	push   %rbx
  40200e:	48 89 fb             	mov    %rdi,%rbx
  402011:	c7 05 09 45 00 00 03 	movl   $0x3,0x4509(%rip)        # 406524 <vlevel>
  402018:	00 00 00 
  40201b:	48 89 fe             	mov    %rdi,%rsi
  40201e:	8b 3d 08 45 00 00    	mov    0x4508(%rip),%edi        # 40652c <cookie>
  402024:	e8 24 ff ff ff       	call   401f4d <hexmatch>
  402029:	85 c0                	test   %eax,%eax
  40202b:	74 2d                	je     40205a <touch3+0x51>
  40202d:	48 89 da             	mov    %rbx,%rdx
  402030:	48 8d 35 d1 21 00 00 	lea    0x21d1(%rip),%rsi        # 404208 <_IO_stdin_used+0x208>
  402037:	bf 02 00 00 00       	mov    $0x2,%edi
  40203c:	b8 00 00 00 00       	mov    $0x0,%eax
  402041:	e8 8a f3 ff ff       	call   4013d0 <__printf_chk@plt>
  402046:	bf 03 00 00 00       	mov    $0x3,%edi
  40204b:	e8 8d 03 00 00       	call   4023dd <validate>
  402050:	bf 00 00 00 00       	mov    $0x0,%edi
  402055:	e8 d6 f3 ff ff       	call   401430 <exit@plt>
  40205a:	48 89 da             	mov    %rbx,%rdx
  40205d:	48 8d 35 cc 21 00 00 	lea    0x21cc(%rip),%rsi        # 404230 <_IO_stdin_used+0x230>
  402064:	bf 02 00 00 00       	mov    $0x2,%edi
  402069:	b8 00 00 00 00       	mov    $0x0,%eax
  40206e:	e8 5d f3 ff ff       	call   4013d0 <__printf_chk@plt>
  402073:	bf 03 00 00 00       	mov    $0x3,%edi
  402078:	e8 34 04 00 00       	call   4024b1 <fail>
  40207d:	eb d1                	jmp    402050 <touch3+0x47>

000000000040207f <test>:
  40207f:	f3 0f 1e fa          	endbr64
  402083:	48 83 ec 08          	sub    $0x8,%rsp
  402087:	b8 00 00 00 00       	mov    $0x0,%eax
  40208c:	e8 04 fe ff ff       	call   401e95 <getbuf>
  402091:	89 c2                	mov    %eax,%edx
  402093:	48 8d 35 be 21 00 00 	lea    0x21be(%rip),%rsi        # 404258 <_IO_stdin_used+0x258>
  40209a:	bf 02 00 00 00       	mov    $0x2,%edi
  40209f:	b8 00 00 00 00       	mov    $0x0,%eax
  4020a4:	e8 27 f3 ff ff       	call   4013d0 <__printf_chk@plt>
  4020a9:	48 83 c4 08          	add    $0x8,%rsp
  4020ad:	c3                   	ret

00000000004020ae <save_char>:
  4020ae:	8b 05 90 50 00 00    	mov    0x5090(%rip),%eax        # 407144 <gets_cnt>
  4020b4:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  4020b9:	7f 4a                	jg     402105 <save_char+0x57>
  4020bb:	89 f9                	mov    %edi,%ecx
  4020bd:	c0 e9 04             	shr    $0x4,%cl
  4020c0:	8d 14 40             	lea    (%rax,%rax,2),%edx
  4020c3:	4c 8d 05 46 27 00 00 	lea    0x2746(%rip),%r8        # 404810 <trans_char>
  4020ca:	83 e1 0f             	and    $0xf,%ecx
  4020cd:	45 0f b6 0c 08       	movzbl (%r8,%rcx,1),%r9d
  4020d2:	48 8d 0d 67 44 00 00 	lea    0x4467(%rip),%rcx        # 406540 <gets_buf>
  4020d9:	48 63 f2             	movslq %edx,%rsi
  4020dc:	44 88 0c 31          	mov    %r9b,(%rcx,%rsi,1)
  4020e0:	8d 72 01             	lea    0x1(%rdx),%esi
  4020e3:	83 e7 0f             	and    $0xf,%edi
  4020e6:	41 0f b6 3c 38       	movzbl (%r8,%rdi,1),%edi
  4020eb:	48 63 f6             	movslq %esi,%rsi
  4020ee:	40 88 3c 31          	mov    %dil,(%rcx,%rsi,1)
  4020f2:	83 c2 02             	add    $0x2,%edx
  4020f5:	48 63 d2             	movslq %edx,%rdx
  4020f8:	c6 04 11 20          	movb   $0x20,(%rcx,%rdx,1)
  4020fc:	83 c0 01             	add    $0x1,%eax
  4020ff:	89 05 3f 50 00 00    	mov    %eax,0x503f(%rip)        # 407144 <gets_cnt>
  402105:	c3                   	ret

0000000000402106 <save_term>:
  402106:	8b 05 38 50 00 00    	mov    0x5038(%rip),%eax        # 407144 <gets_cnt>
  40210c:	8d 04 40             	lea    (%rax,%rax,2),%eax
  40210f:	48 98                	cltq
  402111:	48 8d 15 28 44 00 00 	lea    0x4428(%rip),%rdx        # 406540 <gets_buf>
  402118:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  40211c:	c3                   	ret

000000000040211d <check_fail>:
  40211d:	f3 0f 1e fa          	endbr64
  402121:	50                   	push   %rax
  402122:	58                   	pop    %rax
  402123:	48 83 ec 08          	sub    $0x8,%rsp
  402127:	0f be 15 bb 43 00 00 	movsbl 0x43bb(%rip),%edx        # 4064e9 <target_prefix>
  40212e:	4c 8d 05 0b 44 00 00 	lea    0x440b(%rip),%r8        # 406540 <gets_buf>
  402135:	8b 0d e5 43 00 00    	mov    0x43e5(%rip),%ecx        # 406520 <check_level>
  40213b:	48 8d 35 08 25 00 00 	lea    0x2508(%rip),%rsi        # 40464a <_IO_stdin_used+0x64a>
  402142:	bf 02 00 00 00       	mov    $0x2,%edi
  402147:	b8 00 00 00 00       	mov    $0x0,%eax
  40214c:	e8 7f f2 ff ff       	call   4013d0 <__printf_chk@plt>
  402151:	bf 01 00 00 00       	mov    $0x1,%edi
  402156:	e8 d5 f2 ff ff       	call   401430 <exit@plt>

000000000040215b <Gets>:
  40215b:	f3 0f 1e fa          	endbr64
  40215f:	41 54                	push   %r12
  402161:	55                   	push   %rbp
  402162:	53                   	push   %rbx
  402163:	49 89 fc             	mov    %rdi,%r12
  402166:	c7 05 d4 4f 00 00 00 	movl   $0x0,0x4fd4(%rip)        # 407144 <gets_cnt>
  40216d:	00 00 00 
  402170:	48 89 fb             	mov    %rdi,%rbx
  402173:	eb 11                	jmp    402186 <Gets+0x2b>
  402175:	48 8d 6b 01          	lea    0x1(%rbx),%rbp
  402179:	88 03                	mov    %al,(%rbx)
  40217b:	0f b6 f8             	movzbl %al,%edi
  40217e:	e8 2b ff ff ff       	call   4020ae <save_char>
  402183:	48 89 eb             	mov    %rbp,%rbx
  402186:	48 8b 3d 8b 43 00 00 	mov    0x438b(%rip),%rdi        # 406518 <infile>
  40218d:	e8 ce f2 ff ff       	call   401460 <getc@plt>
  402192:	83 f8 ff             	cmp    $0xffffffff,%eax
  402195:	74 05                	je     40219c <Gets+0x41>
  402197:	83 f8 0a             	cmp    $0xa,%eax
  40219a:	75 d9                	jne    402175 <Gets+0x1a>
  40219c:	c6 03 00             	movb   $0x0,(%rbx)
  40219f:	b8 00 00 00 00       	mov    $0x0,%eax
  4021a4:	e8 5d ff ff ff       	call   402106 <save_term>
  4021a9:	4c 89 e0             	mov    %r12,%rax
  4021ac:	5b                   	pop    %rbx
  4021ad:	5d                   	pop    %rbp
  4021ae:	41 5c                	pop    %r12
  4021b0:	c3                   	ret

00000000004021b1 <notify_server>:
  4021b1:	f3 0f 1e fa          	endbr64
  4021b5:	55                   	push   %rbp
  4021b6:	53                   	push   %rbx
  4021b7:	4c 8d 9c 24 00 c0 ff 	lea    -0x4000(%rsp),%r11
  4021be:	ff 
  4021bf:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  4021c6:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  4021cb:	4c 39 dc             	cmp    %r11,%rsp
  4021ce:	75 ef                	jne    4021bf <notify_server+0xe>
  4021d0:	48 83 ec 18          	sub    $0x18,%rsp
  4021d4:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4021db:	00 00 
  4021dd:	48 89 84 24 08 40 00 	mov    %rax,0x4008(%rsp)
  4021e4:	00 
  4021e5:	31 c0                	xor    %eax,%eax
  4021e7:	83 3d 42 43 00 00 00 	cmpl   $0x0,0x4342(%rip)        # 406530 <is_checker>
  4021ee:	0f 85 35 01 00 00    	jne    402329 <notify_server+0x178>
  4021f4:	89 fb                	mov    %edi,%ebx
  4021f6:	81 3d 44 4f 00 00 9c 	cmpl   $0x1f9c,0x4f44(%rip)        # 407144 <gets_cnt>
  4021fd:	1f 00 00 
  402200:	0f 8f be 00 00 00    	jg     4022c4 <notify_server+0x113>
  402206:	0f be 05 dc 42 00 00 	movsbl 0x42dc(%rip),%eax        # 4064e9 <target_prefix>
  40220d:	83 3d 74 42 00 00 00 	cmpl   $0x0,0x4274(%rip)        # 406488 <notify>
  402214:	0f 84 c5 00 00 00    	je     4022df <notify_server+0x12e>
  40221a:	8b 15 08 43 00 00    	mov    0x4308(%rip),%edx        # 406528 <authkey>
  402220:	85 db                	test   %ebx,%ebx
  402222:	0f 84 c1 00 00 00    	je     4022e9 <notify_server+0x138>
  402228:	48 8d 2d 31 24 00 00 	lea    0x2431(%rip),%rbp        # 404660 <_IO_stdin_used+0x660>
  40222f:	48 89 e7             	mov    %rsp,%rdi
  402232:	48 8d 0d 07 43 00 00 	lea    0x4307(%rip),%rcx        # 406540 <gets_buf>
  402239:	51                   	push   %rcx
  40223a:	56                   	push   %rsi
  40223b:	50                   	push   %rax
  40223c:	52                   	push   %rdx
  40223d:	49 89 e9             	mov    %rbp,%r9
  402240:	44 8b 05 e9 3e 00 00 	mov    0x3ee9(%rip),%r8d        # 406130 <target_id>
  402247:	48 8d 0d 1c 24 00 00 	lea    0x241c(%rip),%rcx        # 40466a <_IO_stdin_used+0x66a>
  40224e:	ba 00 20 00 00       	mov    $0x2000,%edx
  402253:	be 02 00 00 00       	mov    $0x2,%esi
  402258:	b8 00 00 00 00       	mov    $0x0,%eax
  40225d:	e8 0e f2 ff ff       	call   401470 <__sprintf_chk@plt>
  402262:	48 83 c4 20          	add    $0x20,%rsp
  402266:	83 3d 1b 42 00 00 00 	cmpl   $0x0,0x421b(%rip)        # 406488 <notify>
  40226d:	0f 84 d7 00 00 00    	je     40234a <notify_server+0x199>
  402273:	85 db                	test   %ebx,%ebx
  402275:	0f 84 a2 00 00 00    	je     40231d <notify_server+0x16c>
  40227b:	48 89 e1             	mov    %rsp,%rcx
  40227e:	4c 8d 8c 24 00 20 00 	lea    0x2000(%rsp),%r9
  402285:	00 
  402286:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40228c:	48 8b 15 b5 3e 00 00 	mov    0x3eb5(%rip),%rdx        # 406148 <lab>
  402293:	48 8b 35 e6 41 00 00 	mov    0x41e6(%rip),%rsi        # 406480 <course>
  40229a:	48 8b 3d 9f 3e 00 00 	mov    0x3e9f(%rip),%rdi        # 406140 <user_id>
  4022a1:	e8 a1 11 00 00       	call   403447 <driver_post>
  4022a6:	85 c0                	test   %eax,%eax
  4022a8:	78 4b                	js     4022f5 <notify_server+0x144>
  4022aa:	48 8d 3d ff 1f 00 00 	lea    0x1fff(%rip),%rdi        # 4042b0 <_IO_stdin_used+0x2b0>
  4022b1:	e8 fa ef ff ff       	call   4012b0 <puts@plt>
  4022b6:	48 8d 3d d5 23 00 00 	lea    0x23d5(%rip),%rdi        # 404692 <_IO_stdin_used+0x692>
  4022bd:	e8 ee ef ff ff       	call   4012b0 <puts@plt>
  4022c2:	eb 65                	jmp    402329 <notify_server+0x178>
  4022c4:	48 8d 35 b5 1f 00 00 	lea    0x1fb5(%rip),%rsi        # 404280 <_IO_stdin_used+0x280>
  4022cb:	bf 02 00 00 00       	mov    $0x2,%edi
  4022d0:	e8 fb f0 ff ff       	call   4013d0 <__printf_chk@plt>
  4022d5:	bf 01 00 00 00       	mov    $0x1,%edi
  4022da:	e8 51 f1 ff ff       	call   401430 <exit@plt>
  4022df:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  4022e4:	e9 37 ff ff ff       	jmp    402220 <notify_server+0x6f>
  4022e9:	48 8d 2d 75 23 00 00 	lea    0x2375(%rip),%rbp        # 404665 <_IO_stdin_used+0x665>
  4022f0:	e9 3a ff ff ff       	jmp    40222f <notify_server+0x7e>
  4022f5:	48 8d 94 24 00 20 00 	lea    0x2000(%rsp),%rdx
  4022fc:	00 
  4022fd:	48 8d 35 82 23 00 00 	lea    0x2382(%rip),%rsi        # 404686 <_IO_stdin_used+0x686>
  402304:	bf 02 00 00 00       	mov    $0x2,%edi
  402309:	b8 00 00 00 00       	mov    $0x0,%eax
  40230e:	e8 bd f0 ff ff       	call   4013d0 <__printf_chk@plt>
  402313:	bf 01 00 00 00       	mov    $0x1,%edi
  402318:	e8 13 f1 ff ff       	call   401430 <exit@plt>
  40231d:	48 8d 3d 78 23 00 00 	lea    0x2378(%rip),%rdi        # 40469c <_IO_stdin_used+0x69c>
  402324:	e8 87 ef ff ff       	call   4012b0 <puts@plt>
  402329:	48 8b 84 24 08 40 00 	mov    0x4008(%rsp),%rax
  402330:	00 
  402331:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  402338:	00 00 
  40233a:	0f 85 98 00 00 00    	jne    4023d8 <notify_server+0x227>
  402340:	48 81 c4 18 40 00 00 	add    $0x4018,%rsp
  402347:	5b                   	pop    %rbx
  402348:	5d                   	pop    %rbp
  402349:	c3                   	ret
  40234a:	48 89 ea             	mov    %rbp,%rdx
  40234d:	48 8d 35 94 1f 00 00 	lea    0x1f94(%rip),%rsi        # 4042e8 <_IO_stdin_used+0x2e8>
  402354:	bf 02 00 00 00       	mov    $0x2,%edi
  402359:	b8 00 00 00 00       	mov    $0x0,%eax
  40235e:	e8 6d f0 ff ff       	call   4013d0 <__printf_chk@plt>
  402363:	48 8b 15 d6 3d 00 00 	mov    0x3dd6(%rip),%rdx        # 406140 <user_id>
  40236a:	48 8d 35 32 23 00 00 	lea    0x2332(%rip),%rsi        # 4046a3 <_IO_stdin_used+0x6a3>
  402371:	bf 02 00 00 00       	mov    $0x2,%edi
  402376:	b8 00 00 00 00       	mov    $0x0,%eax
  40237b:	e8 50 f0 ff ff       	call   4013d0 <__printf_chk@plt>
  402380:	48 8b 15 f9 40 00 00 	mov    0x40f9(%rip),%rdx        # 406480 <course>
  402387:	48 8d 35 22 23 00 00 	lea    0x2322(%rip),%rsi        # 4046b0 <_IO_stdin_used+0x6b0>
  40238e:	bf 02 00 00 00       	mov    $0x2,%edi
  402393:	b8 00 00 00 00       	mov    $0x0,%eax
  402398:	e8 33 f0 ff ff       	call   4013d0 <__printf_chk@plt>
  40239d:	48 8b 15 a4 3d 00 00 	mov    0x3da4(%rip),%rdx        # 406148 <lab>
  4023a4:	48 8d 35 11 23 00 00 	lea    0x2311(%rip),%rsi        # 4046bc <_IO_stdin_used+0x6bc>
  4023ab:	bf 02 00 00 00       	mov    $0x2,%edi
  4023b0:	b8 00 00 00 00       	mov    $0x0,%eax
  4023b5:	e8 16 f0 ff ff       	call   4013d0 <__printf_chk@plt>
  4023ba:	48 89 e2             	mov    %rsp,%rdx
  4023bd:	48 8d 35 01 23 00 00 	lea    0x2301(%rip),%rsi        # 4046c5 <_IO_stdin_used+0x6c5>
  4023c4:	bf 02 00 00 00       	mov    $0x2,%edi
  4023c9:	b8 00 00 00 00       	mov    $0x0,%eax
  4023ce:	e8 fd ef ff ff       	call   4013d0 <__printf_chk@plt>
  4023d3:	e9 51 ff ff ff       	jmp    402329 <notify_server+0x178>
  4023d8:	e8 03 ef ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004023dd <validate>:
  4023dd:	f3 0f 1e fa          	endbr64
  4023e1:	53                   	push   %rbx
  4023e2:	89 fb                	mov    %edi,%ebx
  4023e4:	83 3d 45 41 00 00 00 	cmpl   $0x0,0x4145(%rip)        # 406530 <is_checker>
  4023eb:	74 72                	je     40245f <validate+0x82>
  4023ed:	39 3d 31 41 00 00    	cmp    %edi,0x4131(%rip)        # 406524 <vlevel>
  4023f3:	75 32                	jne    402427 <validate+0x4a>
  4023f5:	8b 15 25 41 00 00    	mov    0x4125(%rip),%edx        # 406520 <check_level>
  4023fb:	39 fa                	cmp    %edi,%edx
  4023fd:	75 3e                	jne    40243d <validate+0x60>
  4023ff:	0f be 15 e3 40 00 00 	movsbl 0x40e3(%rip),%edx        # 4064e9 <target_prefix>
  402406:	4c 8d 05 33 41 00 00 	lea    0x4133(%rip),%r8        # 406540 <gets_buf>
  40240d:	89 f9                	mov    %edi,%ecx
  40240f:	48 8d 35 d9 22 00 00 	lea    0x22d9(%rip),%rsi        # 4046ef <_IO_stdin_used+0x6ef>
  402416:	bf 02 00 00 00       	mov    $0x2,%edi
  40241b:	b8 00 00 00 00       	mov    $0x0,%eax
  402420:	e8 ab ef ff ff       	call   4013d0 <__printf_chk@plt>
  402425:	5b                   	pop    %rbx
  402426:	c3                   	ret
  402427:	48 8d 3d a3 22 00 00 	lea    0x22a3(%rip),%rdi        # 4046d1 <_IO_stdin_used+0x6d1>
  40242e:	e8 7d ee ff ff       	call   4012b0 <puts@plt>
  402433:	b8 00 00 00 00       	mov    $0x0,%eax
  402438:	e8 e0 fc ff ff       	call   40211d <check_fail>
  40243d:	89 f9                	mov    %edi,%ecx
  40243f:	48 8d 35 ca 1e 00 00 	lea    0x1eca(%rip),%rsi        # 404310 <_IO_stdin_used+0x310>
  402446:	bf 02 00 00 00       	mov    $0x2,%edi
  40244b:	b8 00 00 00 00       	mov    $0x0,%eax
  402450:	e8 7b ef ff ff       	call   4013d0 <__printf_chk@plt>
  402455:	b8 00 00 00 00       	mov    $0x0,%eax
  40245a:	e8 be fc ff ff       	call   40211d <check_fail>
  40245f:	39 3d bf 40 00 00    	cmp    %edi,0x40bf(%rip)        # 406524 <vlevel>
  402465:	74 1a                	je     402481 <validate+0xa4>
  402467:	48 8d 3d 63 22 00 00 	lea    0x2263(%rip),%rdi        # 4046d1 <_IO_stdin_used+0x6d1>
  40246e:	e8 3d ee ff ff       	call   4012b0 <puts@plt>
  402473:	89 de                	mov    %ebx,%esi
  402475:	bf 00 00 00 00       	mov    $0x0,%edi
  40247a:	e8 32 fd ff ff       	call   4021b1 <notify_server>
  40247f:	eb a4                	jmp    402425 <validate+0x48>
  402481:	0f be 0d 61 40 00 00 	movsbl 0x4061(%rip),%ecx        # 4064e9 <target_prefix>
  402488:	89 fa                	mov    %edi,%edx
  40248a:	48 8d 35 a7 1e 00 00 	lea    0x1ea7(%rip),%rsi        # 404338 <_IO_stdin_used+0x338>
  402491:	bf 02 00 00 00       	mov    $0x2,%edi
  402496:	b8 00 00 00 00       	mov    $0x0,%eax
  40249b:	e8 30 ef ff ff       	call   4013d0 <__printf_chk@plt>
  4024a0:	89 de                	mov    %ebx,%esi
  4024a2:	bf 01 00 00 00       	mov    $0x1,%edi
  4024a7:	e8 05 fd ff ff       	call   4021b1 <notify_server>
  4024ac:	e9 74 ff ff ff       	jmp    402425 <validate+0x48>

00000000004024b1 <fail>:
  4024b1:	f3 0f 1e fa          	endbr64
  4024b5:	48 83 ec 08          	sub    $0x8,%rsp
  4024b9:	83 3d 70 40 00 00 00 	cmpl   $0x0,0x4070(%rip)        # 406530 <is_checker>
  4024c0:	75 11                	jne    4024d3 <fail+0x22>
  4024c2:	89 fe                	mov    %edi,%esi
  4024c4:	bf 00 00 00 00       	mov    $0x0,%edi
  4024c9:	e8 e3 fc ff ff       	call   4021b1 <notify_server>
  4024ce:	48 83 c4 08          	add    $0x8,%rsp
  4024d2:	c3                   	ret
  4024d3:	b8 00 00 00 00       	mov    $0x0,%eax
  4024d8:	e8 40 fc ff ff       	call   40211d <check_fail>

00000000004024dd <bushandler>:
  4024dd:	f3 0f 1e fa          	endbr64
  4024e1:	50                   	push   %rax
  4024e2:	58                   	pop    %rax
  4024e3:	48 83 ec 08          	sub    $0x8,%rsp
  4024e7:	83 3d 42 40 00 00 00 	cmpl   $0x0,0x4042(%rip)        # 406530 <is_checker>
  4024ee:	74 16                	je     402506 <bushandler+0x29>
  4024f0:	48 8d 3d 0d 22 00 00 	lea    0x220d(%rip),%rdi        # 404704 <_IO_stdin_used+0x704>
  4024f7:	e8 b4 ed ff ff       	call   4012b0 <puts@plt>
  4024fc:	b8 00 00 00 00       	mov    $0x0,%eax
  402501:	e8 17 fc ff ff       	call   40211d <check_fail>
  402506:	48 8d 3d 63 1e 00 00 	lea    0x1e63(%rip),%rdi        # 404370 <_IO_stdin_used+0x370>
  40250d:	e8 9e ed ff ff       	call   4012b0 <puts@plt>
  402512:	48 8d 3d f5 21 00 00 	lea    0x21f5(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  402519:	e8 92 ed ff ff       	call   4012b0 <puts@plt>
  40251e:	be 00 00 00 00       	mov    $0x0,%esi
  402523:	bf 00 00 00 00       	mov    $0x0,%edi
  402528:	e8 84 fc ff ff       	call   4021b1 <notify_server>
  40252d:	bf 01 00 00 00       	mov    $0x1,%edi
  402532:	e8 f9 ee ff ff       	call   401430 <exit@plt>

0000000000402537 <seghandler>:
  402537:	f3 0f 1e fa          	endbr64
  40253b:	50                   	push   %rax
  40253c:	58                   	pop    %rax
  40253d:	48 83 ec 08          	sub    $0x8,%rsp
  402541:	83 3d e8 3f 00 00 00 	cmpl   $0x0,0x3fe8(%rip)        # 406530 <is_checker>
  402548:	74 16                	je     402560 <seghandler+0x29>
  40254a:	48 8d 3d d3 21 00 00 	lea    0x21d3(%rip),%rdi        # 404724 <_IO_stdin_used+0x724>
  402551:	e8 5a ed ff ff       	call   4012b0 <puts@plt>
  402556:	b8 00 00 00 00       	mov    $0x0,%eax
  40255b:	e8 bd fb ff ff       	call   40211d <check_fail>
  402560:	48 8d 3d 29 1e 00 00 	lea    0x1e29(%rip),%rdi        # 404390 <_IO_stdin_used+0x390>
  402567:	e8 44 ed ff ff       	call   4012b0 <puts@plt>
  40256c:	48 8d 3d 9b 21 00 00 	lea    0x219b(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  402573:	e8 38 ed ff ff       	call   4012b0 <puts@plt>
  402578:	be 00 00 00 00       	mov    $0x0,%esi
  40257d:	bf 00 00 00 00       	mov    $0x0,%edi
  402582:	e8 2a fc ff ff       	call   4021b1 <notify_server>
  402587:	bf 01 00 00 00       	mov    $0x1,%edi
  40258c:	e8 9f ee ff ff       	call   401430 <exit@plt>

0000000000402591 <illegalhandler>:
  402591:	f3 0f 1e fa          	endbr64
  402595:	50                   	push   %rax
  402596:	58                   	pop    %rax
  402597:	48 83 ec 08          	sub    $0x8,%rsp
  40259b:	83 3d 8e 3f 00 00 00 	cmpl   $0x0,0x3f8e(%rip)        # 406530 <is_checker>
  4025a2:	74 16                	je     4025ba <illegalhandler+0x29>
  4025a4:	48 8d 3d 8c 21 00 00 	lea    0x218c(%rip),%rdi        # 404737 <_IO_stdin_used+0x737>
  4025ab:	e8 00 ed ff ff       	call   4012b0 <puts@plt>
  4025b0:	b8 00 00 00 00       	mov    $0x0,%eax
  4025b5:	e8 63 fb ff ff       	call   40211d <check_fail>
  4025ba:	48 8d 3d f7 1d 00 00 	lea    0x1df7(%rip),%rdi        # 4043b8 <_IO_stdin_used+0x3b8>
  4025c1:	e8 ea ec ff ff       	call   4012b0 <puts@plt>
  4025c6:	48 8d 3d 41 21 00 00 	lea    0x2141(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  4025cd:	e8 de ec ff ff       	call   4012b0 <puts@plt>
  4025d2:	be 00 00 00 00       	mov    $0x0,%esi
  4025d7:	bf 00 00 00 00       	mov    $0x0,%edi
  4025dc:	e8 d0 fb ff ff       	call   4021b1 <notify_server>
  4025e1:	bf 01 00 00 00       	mov    $0x1,%edi
  4025e6:	e8 45 ee ff ff       	call   401430 <exit@plt>

00000000004025eb <sigalrmhandler>:
  4025eb:	f3 0f 1e fa          	endbr64
  4025ef:	50                   	push   %rax
  4025f0:	58                   	pop    %rax
  4025f1:	48 83 ec 08          	sub    $0x8,%rsp
  4025f5:	83 3d 34 3f 00 00 00 	cmpl   $0x0,0x3f34(%rip)        # 406530 <is_checker>
  4025fc:	74 16                	je     402614 <sigalrmhandler+0x29>
  4025fe:	48 8d 3d 46 21 00 00 	lea    0x2146(%rip),%rdi        # 40474b <_IO_stdin_used+0x74b>
  402605:	e8 a6 ec ff ff       	call   4012b0 <puts@plt>
  40260a:	b8 00 00 00 00       	mov    $0x0,%eax
  40260f:	e8 09 fb ff ff       	call   40211d <check_fail>
  402614:	ba 05 00 00 00       	mov    $0x5,%edx
  402619:	48 8d 35 c8 1d 00 00 	lea    0x1dc8(%rip),%rsi        # 4043e8 <_IO_stdin_used+0x3e8>
  402620:	bf 02 00 00 00       	mov    $0x2,%edi
  402625:	b8 00 00 00 00       	mov    $0x0,%eax
  40262a:	e8 a1 ed ff ff       	call   4013d0 <__printf_chk@plt>
  40262f:	be 00 00 00 00       	mov    $0x0,%esi
  402634:	bf 00 00 00 00       	mov    $0x0,%edi
  402639:	e8 73 fb ff ff       	call   4021b1 <notify_server>
  40263e:	bf 01 00 00 00       	mov    $0x1,%edi
  402643:	e8 e8 ed ff ff       	call   401430 <exit@plt>

0000000000402648 <launch>:
  402648:	f3 0f 1e fa          	endbr64
  40264c:	55                   	push   %rbp
  40264d:	48 89 e5             	mov    %rsp,%rbp
  402650:	48 83 ec 10          	sub    $0x10,%rsp
  402654:	48 89 fa             	mov    %rdi,%rdx
  402657:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  40265e:	00 00 
  402660:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  402664:	31 c0                	xor    %eax,%eax
  402666:	48 8d 47 17          	lea    0x17(%rdi),%rax
  40266a:	48 89 c6             	mov    %rax,%rsi
  40266d:	48 83 e6 f0          	and    $0xfffffffffffffff0,%rsi
  402671:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
  402677:	48 89 e1             	mov    %rsp,%rcx
  40267a:	48 29 c1             	sub    %rax,%rcx
  40267d:	48 39 cc             	cmp    %rcx,%rsp
  402680:	74 12                	je     402694 <launch+0x4c>
  402682:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402689:	48 83 8c 24 f8 0f 00 	orq    $0x0,0xff8(%rsp)
  402690:	00 00 
  402692:	eb e9                	jmp    40267d <launch+0x35>
  402694:	48 89 f0             	mov    %rsi,%rax
  402697:	25 ff 0f 00 00       	and    $0xfff,%eax
  40269c:	48 29 c4             	sub    %rax,%rsp
  40269f:	48 85 c0             	test   %rax,%rax
  4026a2:	74 06                	je     4026aa <launch+0x62>
  4026a4:	48 83 4c 04 f8 00    	orq    $0x0,-0x8(%rsp,%rax,1)
  4026aa:	48 8d 7c 24 0f       	lea    0xf(%rsp),%rdi
  4026af:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  4026b3:	48 89 d1             	mov    %rdx,%rcx
  4026b6:	be f4 00 00 00       	mov    $0xf4,%esi
  4026bb:	e8 60 ed ff ff       	call   401420 <__memset_chk@plt>
  4026c0:	48 8b 05 d9 3d 00 00 	mov    0x3dd9(%rip),%rax        # 4064a0 <stdin@GLIBC_2.2.5>
  4026c7:	48 39 05 4a 3e 00 00 	cmp    %rax,0x3e4a(%rip)        # 406518 <infile>
  4026ce:	74 3a                	je     40270a <launch+0xc2>
  4026d0:	c7 05 4a 3e 00 00 00 	movl   $0x0,0x3e4a(%rip)        # 406524 <vlevel>
  4026d7:	00 00 00 
  4026da:	b8 00 00 00 00       	mov    $0x0,%eax
  4026df:	e8 9b f9 ff ff       	call   40207f <test>
  4026e4:	83 3d 45 3e 00 00 00 	cmpl   $0x0,0x3e45(%rip)        # 406530 <is_checker>
  4026eb:	75 35                	jne    402722 <launch+0xda>
  4026ed:	48 8d 3d 77 20 00 00 	lea    0x2077(%rip),%rdi        # 40476b <_IO_stdin_used+0x76b>
  4026f4:	e8 b7 eb ff ff       	call   4012b0 <puts@plt>
  4026f9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4026fd:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  402704:	00 00 
  402706:	75 30                	jne    402738 <launch+0xf0>
  402708:	c9                   	leave
  402709:	c3                   	ret
  40270a:	48 8d 35 42 20 00 00 	lea    0x2042(%rip),%rsi        # 404753 <_IO_stdin_used+0x753>
  402711:	bf 02 00 00 00       	mov    $0x2,%edi
  402716:	b8 00 00 00 00       	mov    $0x0,%eax
  40271b:	e8 b0 ec ff ff       	call   4013d0 <__printf_chk@plt>
  402720:	eb ae                	jmp    4026d0 <launch+0x88>
  402722:	48 8d 3d 37 20 00 00 	lea    0x2037(%rip),%rdi        # 404760 <_IO_stdin_used+0x760>
  402729:	e8 82 eb ff ff       	call   4012b0 <puts@plt>
  40272e:	b8 00 00 00 00       	mov    $0x0,%eax
  402733:	e8 e5 f9 ff ff       	call   40211d <check_fail>
  402738:	e8 a3 eb ff ff       	call   4012e0 <__stack_chk_fail@plt>

000000000040273d <stable_launch>:
  40273d:	f3 0f 1e fa          	endbr64
  402741:	53                   	push   %rbx
  402742:	48 89 3d c7 3d 00 00 	mov    %rdi,0x3dc7(%rip)        # 406510 <global_offset>
  402749:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  40274f:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  402755:	b9 32 01 00 00       	mov    $0x132,%ecx
  40275a:	ba 07 00 00 00       	mov    $0x7,%edx
  40275f:	be 00 00 10 00       	mov    $0x100000,%esi
  402764:	bf 00 60 58 55       	mov    $0x55586000,%edi
  402769:	e8 82 eb ff ff       	call   4012f0 <mmap@plt>
  40276e:	48 89 c3             	mov    %rax,%rbx
  402771:	48 3d 00 60 58 55    	cmp    $0x55586000,%rax
  402777:	75 43                	jne    4027bc <stable_launch+0x7f>
  402779:	48 8d 90 f8 ff 0f 00 	lea    0xffff8(%rax),%rdx
  402780:	48 89 15 81 3d 00 00 	mov    %rdx,0x3d81(%rip)        # 406508 <stack_top>
  402787:	48 89 e0             	mov    %rsp,%rax
  40278a:	48 89 d4             	mov    %rdx,%rsp
  40278d:	48 89 c2             	mov    %rax,%rdx
  402790:	48 89 15 69 3d 00 00 	mov    %rdx,0x3d69(%rip)        # 406500 <global_save_stack>
  402797:	48 8b 3d 72 3d 00 00 	mov    0x3d72(%rip),%rdi        # 406510 <global_offset>
  40279e:	e8 a5 fe ff ff       	call   402648 <launch>
  4027a3:	48 8b 05 56 3d 00 00 	mov    0x3d56(%rip),%rax        # 406500 <global_save_stack>
  4027aa:	48 89 c4             	mov    %rax,%rsp
  4027ad:	be 00 00 10 00       	mov    $0x100000,%esi
  4027b2:	48 89 df             	mov    %rbx,%rdi
  4027b5:	e8 06 ec ff ff       	call   4013c0 <munmap@plt>
  4027ba:	5b                   	pop    %rbx
  4027bb:	c3                   	ret
  4027bc:	be 00 00 10 00       	mov    $0x100000,%esi
  4027c1:	48 89 c7             	mov    %rax,%rdi
  4027c4:	e8 f7 eb ff ff       	call   4013c0 <munmap@plt>
  4027c9:	b9 00 60 58 55       	mov    $0x55586000,%ecx
  4027ce:	48 8d 15 4b 1c 00 00 	lea    0x1c4b(%rip),%rdx        # 404420 <_IO_stdin_used+0x420>
  4027d5:	be 02 00 00 00       	mov    $0x2,%esi
  4027da:	48 8b 3d ff 3c 00 00 	mov    0x3cff(%rip),%rdi        # 4064e0 <stderr@GLIBC_2.2.5>
  4027e1:	b8 00 00 00 00       	mov    $0x0,%eax
  4027e6:	e8 65 ec ff ff       	call   401450 <__fprintf_chk@plt>
  4027eb:	bf 01 00 00 00       	mov    $0x1,%edi
  4027f0:	e8 3b ec ff ff       	call   401430 <exit@plt>

00000000004027f5 <rio_readinitb>:
  4027f5:	89 37                	mov    %esi,(%rdi)
  4027f7:	c7 47 04 00 00 00 00 	movl   $0x0,0x4(%rdi)
  4027fe:	48 8d 47 10          	lea    0x10(%rdi),%rax
  402802:	48 89 47 08          	mov    %rax,0x8(%rdi)
  402806:	c3                   	ret

0000000000402807 <sigalrm_handler>:
  402807:	f3 0f 1e fa          	endbr64
  40280b:	50                   	push   %rax
  40280c:	58                   	pop    %rax
  40280d:	48 83 ec 08          	sub    $0x8,%rsp
  402811:	b9 00 00 00 00       	mov    $0x0,%ecx
  402816:	48 8d 15 2b 1c 00 00 	lea    0x1c2b(%rip),%rdx        # 404448 <_IO_stdin_used+0x448>
  40281d:	be 02 00 00 00       	mov    $0x2,%esi
  402822:	48 8b 3d b7 3c 00 00 	mov    0x3cb7(%rip),%rdi        # 4064e0 <stderr@GLIBC_2.2.5>
  402829:	b8 00 00 00 00       	mov    $0x0,%eax
  40282e:	e8 1d ec ff ff       	call   401450 <__fprintf_chk@plt>
  402833:	bf 01 00 00 00       	mov    $0x1,%edi
  402838:	e8 f3 eb ff ff       	call   401430 <exit@plt>

000000000040283d <rio_writen>:
  40283d:	41 55                	push   %r13
  40283f:	41 54                	push   %r12
  402841:	55                   	push   %rbp
  402842:	53                   	push   %rbx
  402843:	48 83 ec 08          	sub    $0x8,%rsp
  402847:	41 89 fc             	mov    %edi,%r12d
  40284a:	48 89 f5             	mov    %rsi,%rbp
  40284d:	49 89 d5             	mov    %rdx,%r13
  402850:	48 89 d3             	mov    %rdx,%rbx
  402853:	eb 06                	jmp    40285b <rio_writen+0x1e>
  402855:	48 29 c3             	sub    %rax,%rbx
  402858:	48 01 c5             	add    %rax,%rbp
  40285b:	48 85 db             	test   %rbx,%rbx
  40285e:	74 24                	je     402884 <rio_writen+0x47>
  402860:	48 89 da             	mov    %rbx,%rdx
  402863:	48 89 ee             	mov    %rbp,%rsi
  402866:	44 89 e7             	mov    %r12d,%edi
  402869:	e8 52 ea ff ff       	call   4012c0 <write@plt>
  40286e:	48 85 c0             	test   %rax,%rax
  402871:	7f e2                	jg     402855 <rio_writen+0x18>
  402873:	e8 f8 e9 ff ff       	call   401270 <__errno_location@plt>
  402878:	83 38 04             	cmpl   $0x4,(%rax)
  40287b:	75 15                	jne    402892 <rio_writen+0x55>
  40287d:	b8 00 00 00 00       	mov    $0x0,%eax
  402882:	eb d1                	jmp    402855 <rio_writen+0x18>
  402884:	4c 89 e8             	mov    %r13,%rax
  402887:	48 83 c4 08          	add    $0x8,%rsp
  40288b:	5b                   	pop    %rbx
  40288c:	5d                   	pop    %rbp
  40288d:	41 5c                	pop    %r12
  40288f:	41 5d                	pop    %r13
  402891:	c3                   	ret
  402892:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402899:	eb ec                	jmp    402887 <rio_writen+0x4a>

000000000040289b <rio_read>:
  40289b:	41 55                	push   %r13
  40289d:	41 54                	push   %r12
  40289f:	55                   	push   %rbp
  4028a0:	53                   	push   %rbx
  4028a1:	48 83 ec 08          	sub    $0x8,%rsp
  4028a5:	48 89 fb             	mov    %rdi,%rbx
  4028a8:	49 89 f5             	mov    %rsi,%r13
  4028ab:	49 89 d4             	mov    %rdx,%r12
  4028ae:	eb 0a                	jmp    4028ba <rio_read+0x1f>
  4028b0:	e8 bb e9 ff ff       	call   401270 <__errno_location@plt>
  4028b5:	83 38 04             	cmpl   $0x4,(%rax)
  4028b8:	75 5f                	jne    402919 <rio_read+0x7e>
  4028ba:	8b 6b 04             	mov    0x4(%rbx),%ebp
  4028bd:	85 ed                	test   %ebp,%ebp
  4028bf:	7f 22                	jg     4028e3 <rio_read+0x48>
  4028c1:	48 8d 6b 10          	lea    0x10(%rbx),%rbp
  4028c5:	8b 3b                	mov    (%rbx),%edi
  4028c7:	ba 00 20 00 00       	mov    $0x2000,%edx
  4028cc:	48 89 ee             	mov    %rbp,%rsi
  4028cf:	e8 4c ea ff ff       	call   401320 <read@plt>
  4028d4:	89 43 04             	mov    %eax,0x4(%rbx)
  4028d7:	85 c0                	test   %eax,%eax
  4028d9:	78 d5                	js     4028b0 <rio_read+0x15>
  4028db:	74 45                	je     402922 <rio_read+0x87>
  4028dd:	48 89 6b 08          	mov    %rbp,0x8(%rbx)
  4028e1:	eb d7                	jmp    4028ba <rio_read+0x1f>
  4028e3:	89 e8                	mov    %ebp,%eax
  4028e5:	4c 39 e0             	cmp    %r12,%rax
  4028e8:	72 03                	jb     4028ed <rio_read+0x52>
  4028ea:	44 89 e5             	mov    %r12d,%ebp
  4028ed:	4c 63 e5             	movslq %ebp,%r12
  4028f0:	48 8b 73 08          	mov    0x8(%rbx),%rsi
  4028f4:	4c 89 e2             	mov    %r12,%rdx
  4028f7:	4c 89 ef             	mov    %r13,%rdi
  4028fa:	e8 81 ea ff ff       	call   401380 <memcpy@plt>
  4028ff:	4c 01 63 08          	add    %r12,0x8(%rbx)
  402903:	8b 43 04             	mov    0x4(%rbx),%eax
  402906:	29 e8                	sub    %ebp,%eax
  402908:	89 43 04             	mov    %eax,0x4(%rbx)
  40290b:	4c 89 e0             	mov    %r12,%rax
  40290e:	48 83 c4 08          	add    $0x8,%rsp
  402912:	5b                   	pop    %rbx
  402913:	5d                   	pop    %rbp
  402914:	41 5c                	pop    %r12
  402916:	41 5d                	pop    %r13
  402918:	c3                   	ret
  402919:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402920:	eb ec                	jmp    40290e <rio_read+0x73>
  402922:	b8 00 00 00 00       	mov    $0x0,%eax
  402927:	eb e5                	jmp    40290e <rio_read+0x73>

0000000000402929 <rio_readlineb>:
  402929:	41 55                	push   %r13
  40292b:	41 54                	push   %r12
  40292d:	55                   	push   %rbp
  40292e:	53                   	push   %rbx
  40292f:	48 83 ec 18          	sub    $0x18,%rsp
  402933:	49 89 fd             	mov    %rdi,%r13
  402936:	48 89 f5             	mov    %rsi,%rbp
  402939:	49 89 d4             	mov    %rdx,%r12
  40293c:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402943:	00 00 
  402945:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  40294a:	31 c0                	xor    %eax,%eax
  40294c:	bb 01 00 00 00       	mov    $0x1,%ebx
  402951:	eb 18                	jmp    40296b <rio_readlineb+0x42>
  402953:	85 c0                	test   %eax,%eax
  402955:	75 65                	jne    4029bc <rio_readlineb+0x93>
  402957:	48 83 fb 01          	cmp    $0x1,%rbx
  40295b:	75 3d                	jne    40299a <rio_readlineb+0x71>
  40295d:	b8 00 00 00 00       	mov    $0x0,%eax
  402962:	eb 3d                	jmp    4029a1 <rio_readlineb+0x78>
  402964:	48 83 c3 01          	add    $0x1,%rbx
  402968:	48 89 d5             	mov    %rdx,%rbp
  40296b:	4c 39 e3             	cmp    %r12,%rbx
  40296e:	73 2a                	jae    40299a <rio_readlineb+0x71>
  402970:	48 8d 74 24 07       	lea    0x7(%rsp),%rsi
  402975:	ba 01 00 00 00       	mov    $0x1,%edx
  40297a:	4c 89 ef             	mov    %r13,%rdi
  40297d:	e8 19 ff ff ff       	call   40289b <rio_read>
  402982:	83 f8 01             	cmp    $0x1,%eax
  402985:	75 cc                	jne    402953 <rio_readlineb+0x2a>
  402987:	48 8d 55 01          	lea    0x1(%rbp),%rdx
  40298b:	0f b6 44 24 07       	movzbl 0x7(%rsp),%eax
  402990:	88 45 00             	mov    %al,0x0(%rbp)
  402993:	3c 0a                	cmp    $0xa,%al
  402995:	75 cd                	jne    402964 <rio_readlineb+0x3b>
  402997:	48 89 d5             	mov    %rdx,%rbp
  40299a:	c6 45 00 00          	movb   $0x0,0x0(%rbp)
  40299e:	48 89 d8             	mov    %rbx,%rax
  4029a1:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  4029a6:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  4029ad:	00 00 
  4029af:	75 14                	jne    4029c5 <rio_readlineb+0x9c>
  4029b1:	48 83 c4 18          	add    $0x18,%rsp
  4029b5:	5b                   	pop    %rbx
  4029b6:	5d                   	pop    %rbp
  4029b7:	41 5c                	pop    %r12
  4029b9:	41 5d                	pop    %r13
  4029bb:	c3                   	ret
  4029bc:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  4029c3:	eb dc                	jmp    4029a1 <rio_readlineb+0x78>
  4029c5:	e8 16 e9 ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004029ca <urlencode>:
  4029ca:	41 54                	push   %r12
  4029cc:	55                   	push   %rbp
  4029cd:	53                   	push   %rbx
  4029ce:	48 83 ec 10          	sub    $0x10,%rsp
  4029d2:	48 89 fb             	mov    %rdi,%rbx
  4029d5:	48 89 f5             	mov    %rsi,%rbp
  4029d8:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4029df:	00 00 
  4029e1:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  4029e6:	31 c0                	xor    %eax,%eax
  4029e8:	e8 e3 e8 ff ff       	call   4012d0 <strlen@plt>
  4029ed:	eb 0f                	jmp    4029fe <urlencode+0x34>
  4029ef:	44 88 45 00          	mov    %r8b,0x0(%rbp)
  4029f3:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  4029f7:	48 83 c3 01          	add    $0x1,%rbx
  4029fb:	44 89 e0             	mov    %r12d,%eax
  4029fe:	44 8d 60 ff          	lea    -0x1(%rax),%r12d
  402a02:	85 c0                	test   %eax,%eax
  402a04:	0f 84 a8 00 00 00    	je     402ab2 <urlencode+0xe8>
  402a0a:	44 0f b6 03          	movzbl (%rbx),%r8d
  402a0e:	41 80 f8 2a          	cmp    $0x2a,%r8b
  402a12:	0f 94 c0             	sete   %al
  402a15:	41 80 f8 2d          	cmp    $0x2d,%r8b
  402a19:	0f 94 c2             	sete   %dl
  402a1c:	08 d0                	or     %dl,%al
  402a1e:	75 cf                	jne    4029ef <urlencode+0x25>
  402a20:	41 80 f8 2e          	cmp    $0x2e,%r8b
  402a24:	74 c9                	je     4029ef <urlencode+0x25>
  402a26:	41 80 f8 5f          	cmp    $0x5f,%r8b
  402a2a:	74 c3                	je     4029ef <urlencode+0x25>
  402a2c:	41 8d 40 d0          	lea    -0x30(%r8),%eax
  402a30:	3c 09                	cmp    $0x9,%al
  402a32:	76 bb                	jbe    4029ef <urlencode+0x25>
  402a34:	41 8d 40 bf          	lea    -0x41(%r8),%eax
  402a38:	3c 19                	cmp    $0x19,%al
  402a3a:	76 b3                	jbe    4029ef <urlencode+0x25>
  402a3c:	41 8d 40 9f          	lea    -0x61(%r8),%eax
  402a40:	3c 19                	cmp    $0x19,%al
  402a42:	76 ab                	jbe    4029ef <urlencode+0x25>
  402a44:	41 80 f8 20          	cmp    $0x20,%r8b
  402a48:	74 56                	je     402aa0 <urlencode+0xd6>
  402a4a:	41 8d 40 e0          	lea    -0x20(%r8),%eax
  402a4e:	3c 5f                	cmp    $0x5f,%al
  402a50:	0f 96 c0             	setbe  %al
  402a53:	41 80 f8 09          	cmp    $0x9,%r8b
  402a57:	0f 94 c2             	sete   %dl
  402a5a:	08 d0                	or     %dl,%al
  402a5c:	74 4f                	je     402aad <urlencode+0xe3>
  402a5e:	48 89 e7             	mov    %rsp,%rdi
  402a61:	45 0f b6 c0          	movzbl %r8b,%r8d
  402a65:	48 8d 0d 0d 1d 00 00 	lea    0x1d0d(%rip),%rcx        # 404779 <_IO_stdin_used+0x779>
  402a6c:	ba 08 00 00 00       	mov    $0x8,%edx
  402a71:	be 02 00 00 00       	mov    $0x2,%esi
  402a76:	b8 00 00 00 00       	mov    $0x0,%eax
  402a7b:	e8 f0 e9 ff ff       	call   401470 <__sprintf_chk@plt>
  402a80:	0f b6 04 24          	movzbl (%rsp),%eax
  402a84:	88 45 00             	mov    %al,0x0(%rbp)
  402a87:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
  402a8c:	88 45 01             	mov    %al,0x1(%rbp)
  402a8f:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
  402a94:	88 45 02             	mov    %al,0x2(%rbp)
  402a97:	48 8d 6d 03          	lea    0x3(%rbp),%rbp
  402a9b:	e9 57 ff ff ff       	jmp    4029f7 <urlencode+0x2d>
  402aa0:	c6 45 00 2b          	movb   $0x2b,0x0(%rbp)
  402aa4:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402aa8:	e9 4a ff ff ff       	jmp    4029f7 <urlencode+0x2d>
  402aad:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402ab2:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402ab7:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402abe:	00 00 
  402ac0:	75 09                	jne    402acb <urlencode+0x101>
  402ac2:	48 83 c4 10          	add    $0x10,%rsp
  402ac6:	5b                   	pop    %rbx
  402ac7:	5d                   	pop    %rbp
  402ac8:	41 5c                	pop    %r12
  402aca:	c3                   	ret
  402acb:	e8 10 e8 ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000402ad0 <submitr>:
  402ad0:	f3 0f 1e fa          	endbr64
  402ad4:	41 57                	push   %r15
  402ad6:	41 56                	push   %r14
  402ad8:	41 55                	push   %r13
  402ada:	41 54                	push   %r12
  402adc:	55                   	push   %rbp
  402add:	53                   	push   %rbx
  402ade:	4c 8d 9c 24 00 60 ff 	lea    -0xa000(%rsp),%r11
  402ae5:	ff 
  402ae6:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402aed:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402af2:	4c 39 dc             	cmp    %r11,%rsp
  402af5:	75 ef                	jne    402ae6 <submitr+0x16>
  402af7:	48 83 ec 68          	sub    $0x68,%rsp
  402afb:	48 89 fd             	mov    %rdi,%rbp
  402afe:	41 89 f7             	mov    %esi,%r15d
  402b01:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
  402b06:	48 89 4c 24 10       	mov    %rcx,0x10(%rsp)
  402b0b:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  402b10:	4d 89 cc             	mov    %r9,%r12
  402b13:	4c 8b b4 24 a0 a0 00 	mov    0xa0a0(%rsp),%r14
  402b1a:	00 
  402b1b:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402b22:	00 00 
  402b24:	48 89 84 24 58 a0 00 	mov    %rax,0xa058(%rsp)
  402b2b:	00 
  402b2c:	31 c0                	xor    %eax,%eax
  402b2e:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
  402b35:	00 
  402b36:	ba 00 00 00 00       	mov    $0x0,%edx
  402b3b:	be 01 00 00 00       	mov    $0x1,%esi
  402b40:	bf 02 00 00 00       	mov    $0x2,%edi
  402b45:	e8 36 e9 ff ff       	call   401480 <socket@plt>
  402b4a:	85 c0                	test   %eax,%eax
  402b4c:	0f 88 6a 02 00 00    	js     402dbc <submitr+0x2ec>
  402b52:	89 c3                	mov    %eax,%ebx
  402b54:	48 89 ef             	mov    %rbp,%rdi
  402b57:	e8 f4 e7 ff ff       	call   401350 <gethostbyname@plt>
  402b5c:	48 85 c0             	test   %rax,%rax
  402b5f:	0f 84 a3 02 00 00    	je     402e08 <submitr+0x338>
  402b65:	4c 8d 6c 24 30       	lea    0x30(%rsp),%r13
  402b6a:	66 0f ef c0          	pxor   %xmm0,%xmm0
  402b6e:	0f 29 44 24 30       	movaps %xmm0,0x30(%rsp)
  402b73:	66 c7 44 24 30 02 00 	movw   $0x2,0x30(%rsp)
  402b7a:	48 63 50 14          	movslq 0x14(%rax),%rdx
  402b7e:	48 8b 40 18          	mov    0x18(%rax),%rax
  402b82:	48 8b 30             	mov    (%rax),%rsi
  402b85:	48 8d 7c 24 34       	lea    0x34(%rsp),%rdi
  402b8a:	b9 0c 00 00 00       	mov    $0xc,%ecx
  402b8f:	e8 cc e7 ff ff       	call   401360 <__memmove_chk@plt>
  402b94:	66 41 c1 c7 08       	rol    $0x8,%r15w
  402b99:	66 44 89 7c 24 32    	mov    %r15w,0x32(%rsp)
  402b9f:	ba 10 00 00 00       	mov    $0x10,%edx
  402ba4:	4c 89 ee             	mov    %r13,%rsi
  402ba7:	89 df                	mov    %ebx,%edi
  402ba9:	e8 92 e8 ff ff       	call   401440 <connect@plt>
  402bae:	85 c0                	test   %eax,%eax
  402bb0:	0f 88 b6 02 00 00    	js     402e6c <submitr+0x39c>
  402bb6:	4c 89 e7             	mov    %r12,%rdi
  402bb9:	e8 12 e7 ff ff       	call   4012d0 <strlen@plt>
  402bbe:	49 89 c5             	mov    %rax,%r13
  402bc1:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
  402bc6:	e8 05 e7 ff ff       	call   4012d0 <strlen@plt>
  402bcb:	49 89 c7             	mov    %rax,%r15
  402bce:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  402bd3:	e8 f8 e6 ff ff       	call   4012d0 <strlen@plt>
  402bd8:	49 01 c7             	add    %rax,%r15
  402bdb:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  402be0:	e8 eb e6 ff ff       	call   4012d0 <strlen@plt>
  402be5:	49 01 c7             	add    %rax,%r15
  402be8:	4b 8d 44 6d 00       	lea    0x0(%r13,%r13,2),%rax
  402bed:	49 8d 84 07 80 00 00 	lea    0x80(%r15,%rax,1),%rax
  402bf4:	00 
  402bf5:	48 3d 00 20 00 00    	cmp    $0x2000,%rax
  402bfb:	0f 87 c1 02 00 00    	ja     402ec2 <submitr+0x3f2>
  402c01:	48 8d b4 24 50 40 00 	lea    0x4050(%rsp),%rsi
  402c08:	00 
  402c09:	b9 00 04 00 00       	mov    $0x400,%ecx
  402c0e:	b8 00 00 00 00       	mov    $0x0,%eax
  402c13:	48 89 f7             	mov    %rsi,%rdi
  402c16:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  402c19:	4c 89 e7             	mov    %r12,%rdi
  402c1c:	e8 a9 fd ff ff       	call   4029ca <urlencode>
  402c21:	85 c0                	test   %eax,%eax
  402c23:	0f 88 0b 03 00 00    	js     402f34 <submitr+0x464>
  402c29:	4c 8d ac 24 50 20 00 	lea    0x2050(%rsp),%r13
  402c30:	00 
  402c31:	55                   	push   %rbp
  402c32:	48 8d 84 24 58 40 00 	lea    0x4058(%rsp),%rax
  402c39:	00 
  402c3a:	50                   	push   %rax
  402c3b:	4c 8b 4c 24 18       	mov    0x18(%rsp),%r9
  402c40:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
  402c45:	48 8d 0d 24 18 00 00 	lea    0x1824(%rip),%rcx        # 404470 <_IO_stdin_used+0x470>
  402c4c:	ba 00 20 00 00       	mov    $0x2000,%edx
  402c51:	be 02 00 00 00       	mov    $0x2,%esi
  402c56:	4c 89 ef             	mov    %r13,%rdi
  402c59:	b8 00 00 00 00       	mov    $0x0,%eax
  402c5e:	e8 0d e8 ff ff       	call   401470 <__sprintf_chk@plt>
  402c63:	4c 89 ef             	mov    %r13,%rdi
  402c66:	e8 65 e6 ff ff       	call   4012d0 <strlen@plt>
  402c6b:	48 89 c2             	mov    %rax,%rdx
  402c6e:	4c 89 ee             	mov    %r13,%rsi
  402c71:	89 df                	mov    %ebx,%edi
  402c73:	e8 c5 fb ff ff       	call   40283d <rio_writen>
  402c78:	48 83 c4 10          	add    $0x10,%rsp
  402c7c:	48 85 c0             	test   %rax,%rax
  402c7f:	0f 88 37 03 00 00    	js     402fbc <submitr+0x4ec>
  402c85:	48 8d 6c 24 40       	lea    0x40(%rsp),%rbp
  402c8a:	89 de                	mov    %ebx,%esi
  402c8c:	48 89 ef             	mov    %rbp,%rdi
  402c8f:	e8 61 fb ff ff       	call   4027f5 <rio_readinitb>
  402c94:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402c9b:	00 
  402c9c:	ba 00 20 00 00       	mov    $0x2000,%edx
  402ca1:	48 89 ef             	mov    %rbp,%rdi
  402ca4:	e8 80 fc ff ff       	call   402929 <rio_readlineb>
  402ca9:	48 85 c0             	test   %rax,%rax
  402cac:	0f 8e 76 03 00 00    	jle    403028 <submitr+0x558>
  402cb2:	48 8d 4c 24 2c       	lea    0x2c(%rsp),%rcx
  402cb7:	48 8d 94 24 50 60 00 	lea    0x6050(%rsp),%rdx
  402cbe:	00 
  402cbf:	48 8d bc 24 50 20 00 	lea    0x2050(%rsp),%rdi
  402cc6:	00 
  402cc7:	4c 8d 84 24 50 80 00 	lea    0x8050(%rsp),%r8
  402cce:	00 
  402ccf:	48 8d 35 aa 1a 00 00 	lea    0x1aaa(%rip),%rsi        # 404780 <_IO_stdin_used+0x780>
  402cd6:	b8 00 00 00 00       	mov    $0x0,%eax
  402cdb:	e8 d0 e6 ff ff       	call   4013b0 <__isoc99_sscanf@plt>
  402ce0:	48 8d bc 24 50 20 00 	lea    0x2050(%rsp),%rdi
  402ce7:	00 
  402ce8:	48 8d 35 a8 1a 00 00 	lea    0x1aa8(%rip),%rsi        # 404797 <_IO_stdin_used+0x797>
  402cef:	e8 3c e6 ff ff       	call   401330 <strcmp@plt>
  402cf4:	85 c0                	test   %eax,%eax
  402cf6:	0f 84 ac 03 00 00    	je     4030a8 <submitr+0x5d8>
  402cfc:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402d03:	00 
  402d04:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  402d09:	ba 00 20 00 00       	mov    $0x2000,%edx
  402d0e:	e8 16 fc ff ff       	call   402929 <rio_readlineb>
  402d13:	48 85 c0             	test   %rax,%rax
  402d16:	7f c8                	jg     402ce0 <submitr+0x210>
  402d18:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402d1f:	3a 20 43 
  402d22:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402d29:	20 75 6e 
  402d2c:	49 89 06             	mov    %rax,(%r14)
  402d2f:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402d33:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402d3a:	74 6f 20 
  402d3d:	48 ba 72 65 61 64 20 	movabs $0x6165682064616572,%rdx
  402d44:	68 65 61 
  402d47:	49 89 46 10          	mov    %rax,0x10(%r14)
  402d4b:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402d4f:	48 b8 64 65 72 73 20 	movabs $0x6f72662073726564,%rax
  402d56:	66 72 6f 
  402d59:	48 ba 6d 20 74 68 65 	movabs $0x657220656874206d,%rdx
  402d60:	20 72 65 
  402d63:	49 89 46 20          	mov    %rax,0x20(%r14)
  402d67:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402d6b:	48 b8 65 20 72 65 73 	movabs $0x746c757365722065,%rax
  402d72:	75 6c 74 
  402d75:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  402d7c:	65 72 00 
  402d7f:	49 89 46 2c          	mov    %rax,0x2c(%r14)
  402d83:	49 89 56 34          	mov    %rdx,0x34(%r14)
  402d87:	89 df                	mov    %ebx,%edi
  402d89:	e8 82 e5 ff ff       	call   401310 <close@plt>
  402d8e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402d93:	48 8b 94 24 58 a0 00 	mov    0xa058(%rsp),%rdx
  402d9a:	00 
  402d9b:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402da2:	00 00 
  402da4:	0f 85 4b 04 00 00    	jne    4031f5 <submitr+0x725>
  402daa:	48 81 c4 68 a0 00 00 	add    $0xa068,%rsp
  402db1:	5b                   	pop    %rbx
  402db2:	5d                   	pop    %rbp
  402db3:	41 5c                	pop    %r12
  402db5:	41 5d                	pop    %r13
  402db7:	41 5e                	pop    %r14
  402db9:	41 5f                	pop    %r15
  402dbb:	c3                   	ret
  402dbc:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402dc3:	3a 20 43 
  402dc6:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402dcd:	20 75 6e 
  402dd0:	49 89 06             	mov    %rax,(%r14)
  402dd3:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402dd7:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402dde:	74 6f 20 
  402de1:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  402de8:	65 20 73 
  402deb:	49 89 46 10          	mov    %rax,0x10(%r14)
  402def:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402df3:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  402dfa:	65 74 00 
  402dfd:	49 89 46 1e          	mov    %rax,0x1e(%r14)
  402e01:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402e06:	eb 8b                	jmp    402d93 <submitr+0x2c3>
  402e08:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  402e0f:	3a 20 44 
  402e12:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  402e19:	20 75 6e 
  402e1c:	49 89 06             	mov    %rax,(%r14)
  402e1f:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402e23:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402e2a:	74 6f 20 
  402e2d:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  402e34:	76 65 20 
  402e37:	49 89 46 10          	mov    %rax,0x10(%r14)
  402e3b:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402e3f:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  402e46:	65 72 20 
  402e49:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  402e50:	73 73 00 
  402e53:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  402e57:	49 89 56 27          	mov    %rdx,0x27(%r14)
  402e5b:	89 df                	mov    %ebx,%edi
  402e5d:	e8 ae e4 ff ff       	call   401310 <close@plt>
  402e62:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402e67:	e9 27 ff ff ff       	jmp    402d93 <submitr+0x2c3>
  402e6c:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  402e73:	3a 20 55 
  402e76:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  402e7d:	20 74 6f 
  402e80:	49 89 06             	mov    %rax,(%r14)
  402e83:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402e87:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  402e8e:	65 63 74 
  402e91:	48 ba 20 74 6f 20 74 	movabs $0x20656874206f7420,%rdx
  402e98:	68 65 20 
  402e9b:	49 89 46 10          	mov    %rax,0x10(%r14)
  402e9f:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402ea3:	48 b8 20 73 65 72 76 	movabs $0x72657672657320,%rax
  402eaa:	65 72 00 
  402ead:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  402eb1:	89 df                	mov    %ebx,%edi
  402eb3:	e8 58 e4 ff ff       	call   401310 <close@plt>
  402eb8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402ebd:	e9 d1 fe ff ff       	jmp    402d93 <submitr+0x2c3>
  402ec2:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  402ec9:	3a 20 52 
  402ecc:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  402ed3:	20 73 74 
  402ed6:	49 89 06             	mov    %rax,(%r14)
  402ed9:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402edd:	48 b8 72 69 6e 67 20 	movabs $0x6f6f7420676e6972,%rax
  402ee4:	74 6f 6f 
  402ee7:	48 ba 20 6c 61 72 67 	movabs $0x202e656772616c20,%rdx
  402eee:	65 2e 20 
  402ef1:	49 89 46 10          	mov    %rax,0x10(%r14)
  402ef5:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402ef9:	48 b8 49 6e 63 72 65 	movabs $0x6573616572636e49,%rax
  402f00:	61 73 65 
  402f03:	48 ba 20 53 55 42 4d 	movabs $0x5254494d42555320,%rdx
  402f0a:	49 54 52 
  402f0d:	49 89 46 20          	mov    %rax,0x20(%r14)
  402f11:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402f15:	48 b8 5f 4d 41 58 42 	movabs $0x46554258414d5f,%rax
  402f1c:	55 46 00 
  402f1f:	49 89 46 30          	mov    %rax,0x30(%r14)
  402f23:	89 df                	mov    %ebx,%edi
  402f25:	e8 e6 e3 ff ff       	call   401310 <close@plt>
  402f2a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402f2f:	e9 5f fe ff ff       	jmp    402d93 <submitr+0x2c3>
  402f34:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  402f3b:	3a 20 52 
  402f3e:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  402f45:	20 73 74 
  402f48:	49 89 06             	mov    %rax,(%r14)
  402f4b:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402f4f:	48 b8 72 69 6e 67 20 	movabs $0x6e6f6320676e6972,%rax
  402f56:	63 6f 6e 
  402f59:	48 ba 74 61 69 6e 73 	movabs $0x6e6120736e696174,%rdx
  402f60:	20 61 6e 
  402f63:	49 89 46 10          	mov    %rax,0x10(%r14)
  402f67:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402f6b:	48 b8 20 69 6c 6c 65 	movabs $0x6c6167656c6c6920,%rax
  402f72:	67 61 6c 
  402f75:	48 ba 20 6f 72 20 75 	movabs $0x72706e7520726f20,%rdx
  402f7c:	6e 70 72 
  402f7f:	49 89 46 20          	mov    %rax,0x20(%r14)
  402f83:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402f87:	48 b8 69 6e 74 61 62 	movabs $0x20656c6261746e69,%rax
  402f8e:	6c 65 20 
  402f91:	48 ba 63 68 61 72 61 	movabs $0x6574636172616863,%rdx
  402f98:	63 74 65 
  402f9b:	49 89 46 30          	mov    %rax,0x30(%r14)
  402f9f:	49 89 56 38          	mov    %rdx,0x38(%r14)
  402fa3:	41 c7 46 3f 65 72 2e 	movl   $0x2e7265,0x3f(%r14)
  402faa:	00 
  402fab:	89 df                	mov    %ebx,%edi
  402fad:	e8 5e e3 ff ff       	call   401310 <close@plt>
  402fb2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402fb7:	e9 d7 fd ff ff       	jmp    402d93 <submitr+0x2c3>
  402fbc:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402fc3:	3a 20 43 
  402fc6:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402fcd:	20 75 6e 
  402fd0:	49 89 06             	mov    %rax,(%r14)
  402fd3:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402fd7:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402fde:	74 6f 20 
  402fe1:	48 ba 77 72 69 74 65 	movabs $0x6f74206574697277,%rdx
  402fe8:	20 74 6f 
  402feb:	49 89 46 10          	mov    %rax,0x10(%r14)
  402fef:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402ff3:	48 b8 20 74 68 65 20 	movabs $0x7365722065687420,%rax
  402ffa:	72 65 73 
  402ffd:	48 ba 75 6c 74 20 73 	movabs $0x7672657320746c75,%rdx
  403004:	65 72 76 
  403007:	49 89 46 20          	mov    %rax,0x20(%r14)
  40300b:	49 89 56 28          	mov    %rdx,0x28(%r14)
  40300f:	41 c7 46 2f 76 65 72 	movl   $0x726576,0x2f(%r14)
  403016:	00 
  403017:	89 df                	mov    %ebx,%edi
  403019:	e8 f2 e2 ff ff       	call   401310 <close@plt>
  40301e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403023:	e9 6b fd ff ff       	jmp    402d93 <submitr+0x2c3>
  403028:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  40302f:	3a 20 43 
  403032:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403039:	20 75 6e 
  40303c:	49 89 06             	mov    %rax,(%r14)
  40303f:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403043:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  40304a:	74 6f 20 
  40304d:	48 ba 72 65 61 64 20 	movabs $0x7269662064616572,%rdx
  403054:	66 69 72 
  403057:	49 89 46 10          	mov    %rax,0x10(%r14)
  40305b:	49 89 56 18          	mov    %rdx,0x18(%r14)
  40305f:	48 b8 73 74 20 68 65 	movabs $0x6564616568207473,%rax
  403066:	61 64 65 
  403069:	48 ba 72 20 66 72 6f 	movabs $0x72206d6f72662072,%rdx
  403070:	6d 20 72 
  403073:	49 89 46 20          	mov    %rax,0x20(%r14)
  403077:	49 89 56 28          	mov    %rdx,0x28(%r14)
  40307b:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  403082:	75 6c 74 
  403085:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  40308c:	65 72 00 
  40308f:	49 89 46 2d          	mov    %rax,0x2d(%r14)
  403093:	49 89 56 35          	mov    %rdx,0x35(%r14)
  403097:	89 df                	mov    %ebx,%edi
  403099:	e8 72 e2 ff ff       	call   401310 <close@plt>
  40309e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4030a3:	e9 eb fc ff ff       	jmp    402d93 <submitr+0x2c3>
  4030a8:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  4030af:	00 
  4030b0:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  4030b5:	ba 00 20 00 00       	mov    $0x2000,%edx
  4030ba:	e8 6a f8 ff ff       	call   402929 <rio_readlineb>
  4030bf:	48 85 c0             	test   %rax,%rax
  4030c2:	7e 78                	jle    40313c <submitr+0x66c>
  4030c4:	44 8b 44 24 2c       	mov    0x2c(%rsp),%r8d
  4030c9:	41 81 f8 c8 00 00 00 	cmp    $0xc8,%r8d
  4030d0:	0f 85 e6 00 00 00    	jne    4031bc <submitr+0x6ec>
  4030d6:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  4030dd:	00 
  4030de:	4c 89 f7             	mov    %r14,%rdi
  4030e1:	e8 ba e1 ff ff       	call   4012a0 <strcpy@plt>
  4030e6:	89 df                	mov    %ebx,%edi
  4030e8:	e8 23 e2 ff ff       	call   401310 <close@plt>
  4030ed:	48 8d 35 9d 16 00 00 	lea    0x169d(%rip),%rsi        # 404791 <_IO_stdin_used+0x791>
  4030f4:	4c 89 f7             	mov    %r14,%rdi
  4030f7:	e8 34 e2 ff ff       	call   401330 <strcmp@plt>
  4030fc:	85 c0                	test   %eax,%eax
  4030fe:	0f 84 8f fc ff ff    	je     402d93 <submitr+0x2c3>
  403104:	48 8d 35 8a 16 00 00 	lea    0x168a(%rip),%rsi        # 404795 <_IO_stdin_used+0x795>
  40310b:	4c 89 f7             	mov    %r14,%rdi
  40310e:	e8 1d e2 ff ff       	call   401330 <strcmp@plt>
  403113:	85 c0                	test   %eax,%eax
  403115:	0f 84 78 fc ff ff    	je     402d93 <submitr+0x2c3>
  40311b:	48 8d 35 78 16 00 00 	lea    0x1678(%rip),%rsi        # 40479a <_IO_stdin_used+0x79a>
  403122:	4c 89 f7             	mov    %r14,%rdi
  403125:	e8 06 e2 ff ff       	call   401330 <strcmp@plt>
  40312a:	85 c0                	test   %eax,%eax
  40312c:	0f 84 61 fc ff ff    	je     402d93 <submitr+0x2c3>
  403132:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403137:	e9 57 fc ff ff       	jmp    402d93 <submitr+0x2c3>
  40313c:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403143:	3a 20 43 
  403146:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40314d:	20 75 6e 
  403150:	49 89 06             	mov    %rax,(%r14)
  403153:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403157:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  40315e:	74 6f 20 
  403161:	48 ba 72 65 61 64 20 	movabs $0x6174732064616572,%rdx
  403168:	73 74 61 
  40316b:	49 89 46 10          	mov    %rax,0x10(%r14)
  40316f:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403173:	48 b8 74 75 73 20 6d 	movabs $0x7373656d20737574,%rax
  40317a:	65 73 73 
  40317d:	48 ba 61 67 65 20 66 	movabs $0x6d6f726620656761,%rdx
  403184:	72 6f 6d 
  403187:	49 89 46 20          	mov    %rax,0x20(%r14)
  40318b:	49 89 56 28          	mov    %rdx,0x28(%r14)
  40318f:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  403196:	75 6c 74 
  403199:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  4031a0:	65 72 00 
  4031a3:	49 89 46 2f          	mov    %rax,0x2f(%r14)
  4031a7:	49 89 56 37          	mov    %rdx,0x37(%r14)
  4031ab:	89 df                	mov    %ebx,%edi
  4031ad:	e8 5e e1 ff ff       	call   401310 <close@plt>
  4031b2:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4031b7:	e9 d7 fb ff ff       	jmp    402d93 <submitr+0x2c3>
  4031bc:	4c 8d 8c 24 50 80 00 	lea    0x8050(%rsp),%r9
  4031c3:	00 
  4031c4:	48 8d 0d e5 12 00 00 	lea    0x12e5(%rip),%rcx        # 4044b0 <_IO_stdin_used+0x4b0>
  4031cb:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
  4031d2:	be 02 00 00 00       	mov    $0x2,%esi
  4031d7:	4c 89 f7             	mov    %r14,%rdi
  4031da:	b8 00 00 00 00       	mov    $0x0,%eax
  4031df:	e8 8c e2 ff ff       	call   401470 <__sprintf_chk@plt>
  4031e4:	89 df                	mov    %ebx,%edi
  4031e6:	e8 25 e1 ff ff       	call   401310 <close@plt>
  4031eb:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4031f0:	e9 9e fb ff ff       	jmp    402d93 <submitr+0x2c3>
  4031f5:	e8 e6 e0 ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004031fa <init_timeout>:
  4031fa:	f3 0f 1e fa          	endbr64
  4031fe:	85 ff                	test   %edi,%edi
  403200:	74 26                	je     403228 <init_timeout+0x2e>
  403202:	53                   	push   %rbx
  403203:	89 fb                	mov    %edi,%ebx
  403205:	78 1a                	js     403221 <init_timeout+0x27>
  403207:	48 8d 35 f9 f5 ff ff 	lea    -0xa07(%rip),%rsi        # 402807 <sigalrm_handler>
  40320e:	bf 0e 00 00 00       	mov    $0xe,%edi
  403213:	e8 28 e1 ff ff       	call   401340 <signal@plt>
  403218:	89 df                	mov    %ebx,%edi
  40321a:	e8 e1 e0 ff ff       	call   401300 <alarm@plt>
  40321f:	5b                   	pop    %rbx
  403220:	c3                   	ret
  403221:	bb 00 00 00 00       	mov    $0x0,%ebx
  403226:	eb df                	jmp    403207 <init_timeout+0xd>
  403228:	c3                   	ret

0000000000403229 <init_driver>:
  403229:	f3 0f 1e fa          	endbr64
  40322d:	41 54                	push   %r12
  40322f:	55                   	push   %rbp
  403230:	53                   	push   %rbx
  403231:	48 83 ec 20          	sub    $0x20,%rsp
  403235:	48 89 fd             	mov    %rdi,%rbp
  403238:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  40323f:	00 00 
  403241:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  403246:	31 c0                	xor    %eax,%eax
  403248:	be 01 00 00 00       	mov    $0x1,%esi
  40324d:	bf 0d 00 00 00       	mov    $0xd,%edi
  403252:	e8 e9 e0 ff ff       	call   401340 <signal@plt>
  403257:	be 01 00 00 00       	mov    $0x1,%esi
  40325c:	bf 1d 00 00 00       	mov    $0x1d,%edi
  403261:	e8 da e0 ff ff       	call   401340 <signal@plt>
  403266:	be 01 00 00 00       	mov    $0x1,%esi
  40326b:	bf 1d 00 00 00       	mov    $0x1d,%edi
  403270:	e8 cb e0 ff ff       	call   401340 <signal@plt>
  403275:	ba 00 00 00 00       	mov    $0x0,%edx
  40327a:	be 01 00 00 00       	mov    $0x1,%esi
  40327f:	bf 02 00 00 00       	mov    $0x2,%edi
  403284:	e8 f7 e1 ff ff       	call   401480 <socket@plt>
  403289:	85 c0                	test   %eax,%eax
  40328b:	0f 88 93 00 00 00    	js     403324 <init_driver+0xfb>
  403291:	89 c3                	mov    %eax,%ebx
  403293:	48 8d 3d 03 15 00 00 	lea    0x1503(%rip),%rdi        # 40479d <_IO_stdin_used+0x79d>
  40329a:	e8 b1 e0 ff ff       	call   401350 <gethostbyname@plt>
  40329f:	48 85 c0             	test   %rax,%rax
  4032a2:	0f 84 c9 00 00 00    	je     403371 <init_driver+0x148>
  4032a8:	49 89 e4             	mov    %rsp,%r12
  4032ab:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4032af:	0f 29 04 24          	movaps %xmm0,(%rsp)
  4032b3:	66 c7 04 24 02 00    	movw   $0x2,(%rsp)
  4032b9:	48 63 50 14          	movslq 0x14(%rax),%rdx
  4032bd:	48 8b 40 18          	mov    0x18(%rax),%rax
  4032c1:	48 8b 30             	mov    (%rax),%rsi
  4032c4:	48 8d 7c 24 04       	lea    0x4(%rsp),%rdi
  4032c9:	b9 0c 00 00 00       	mov    $0xc,%ecx
  4032ce:	e8 8d e0 ff ff       	call   401360 <__memmove_chk@plt>
  4032d3:	66 c7 44 24 02 08 3e 	movw   $0x3e08,0x2(%rsp)
  4032da:	ba 10 00 00 00       	mov    $0x10,%edx
  4032df:	4c 89 e6             	mov    %r12,%rsi
  4032e2:	89 df                	mov    %ebx,%edi
  4032e4:	e8 57 e1 ff ff       	call   401440 <connect@plt>
  4032e9:	85 c0                	test   %eax,%eax
  4032eb:	0f 88 e5 00 00 00    	js     4033d6 <init_driver+0x1ad>
  4032f1:	89 df                	mov    %ebx,%edi
  4032f3:	e8 18 e0 ff ff       	call   401310 <close@plt>
  4032f8:	66 c7 45 00 4f 4b    	movw   $0x4b4f,0x0(%rbp)
  4032fe:	c6 45 02 00          	movb   $0x0,0x2(%rbp)
  403302:	b8 00 00 00 00       	mov    $0x0,%eax
  403307:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  40330c:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  403313:	00 00 
  403315:	0f 85 27 01 00 00    	jne    403442 <init_driver+0x219>
  40331b:	48 83 c4 20          	add    $0x20,%rsp
  40331f:	5b                   	pop    %rbx
  403320:	5d                   	pop    %rbp
  403321:	41 5c                	pop    %r12
  403323:	c3                   	ret
  403324:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  40332b:	3a 20 43 
  40332e:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403335:	20 75 6e 
  403338:	48 89 45 00          	mov    %rax,0x0(%rbp)
  40333c:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  403340:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403347:	74 6f 20 
  40334a:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  403351:	65 20 73 
  403354:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403358:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40335c:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  403363:	65 74 00 
  403366:	48 89 45 1e          	mov    %rax,0x1e(%rbp)
  40336a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40336f:	eb 96                	jmp    403307 <init_driver+0xde>
  403371:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  403378:	3a 20 44 
  40337b:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  403382:	20 75 6e 
  403385:	48 89 45 00          	mov    %rax,0x0(%rbp)
  403389:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  40338d:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403394:	74 6f 20 
  403397:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  40339e:	76 65 20 
  4033a1:	48 89 45 10          	mov    %rax,0x10(%rbp)
  4033a5:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4033a9:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  4033b0:	65 72 20 
  4033b3:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  4033ba:	73 73 00 
  4033bd:	48 89 45 1f          	mov    %rax,0x1f(%rbp)
  4033c1:	48 89 55 27          	mov    %rdx,0x27(%rbp)
  4033c5:	89 df                	mov    %ebx,%edi
  4033c7:	e8 44 df ff ff       	call   401310 <close@plt>
  4033cc:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4033d1:	e9 31 ff ff ff       	jmp    403307 <init_driver+0xde>
  4033d6:	48 b8 31 36 35 2e 31 	movabs $0x2e3233312e353631,%rax
  4033dd:	33 32 2e 
  4033e0:	48 ba 31 31 38 2e 32 	movabs $0x3130322e383131,%rdx
  4033e7:	30 31 00 
  4033ea:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4033ee:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4033f2:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  4033f9:	3a 20 55 
  4033fc:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  403403:	20 74 6f 
  403406:	48 89 45 00          	mov    %rax,0x0(%rbp)
  40340a:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  40340e:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  403415:	65 63 74 
  403418:	48 ba 20 74 6f 20 73 	movabs $0x76726573206f7420,%rdx
  40341f:	65 72 76 
  403422:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403426:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40342a:	c7 45 1f 76 65 72 00 	movl   $0x726576,0x1f(%rbp)
  403431:	89 df                	mov    %ebx,%edi
  403433:	e8 d8 de ff ff       	call   401310 <close@plt>
  403438:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40343d:	e9 c5 fe ff ff       	jmp    403307 <init_driver+0xde>
  403442:	e8 99 de ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000403447 <driver_post>:
  403447:	f3 0f 1e fa          	endbr64
  40344b:	53                   	push   %rbx
  40344c:	4c 89 cb             	mov    %r9,%rbx
  40344f:	45 85 c0             	test   %r8d,%r8d
  403452:	75 18                	jne    40346c <driver_post+0x25>
  403454:	48 85 ff             	test   %rdi,%rdi
  403457:	74 05                	je     40345e <driver_post+0x17>
  403459:	80 3f 00             	cmpb   $0x0,(%rdi)
  40345c:	75 37                	jne    403495 <driver_post+0x4e>
  40345e:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  403463:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  403467:	44 89 c0             	mov    %r8d,%eax
  40346a:	5b                   	pop    %rbx
  40346b:	c3                   	ret
  40346c:	48 89 ca             	mov    %rcx,%rdx
  40346f:	48 8d 35 37 13 00 00 	lea    0x1337(%rip),%rsi        # 4047ad <_IO_stdin_used+0x7ad>
  403476:	bf 02 00 00 00       	mov    $0x2,%edi
  40347b:	b8 00 00 00 00       	mov    $0x0,%eax
  403480:	e8 4b df ff ff       	call   4013d0 <__printf_chk@plt>
  403485:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  40348a:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  40348e:	b8 00 00 00 00       	mov    $0x0,%eax
  403493:	eb d5                	jmp    40346a <driver_post+0x23>
  403495:	48 83 ec 08          	sub    $0x8,%rsp
  403499:	41 51                	push   %r9
  40349b:	49 89 c9             	mov    %rcx,%r9
  40349e:	49 89 d0             	mov    %rdx,%r8
  4034a1:	48 89 f9             	mov    %rdi,%rcx
  4034a4:	48 89 f2             	mov    %rsi,%rdx
  4034a7:	be 3e 08 00 00       	mov    $0x83e,%esi
  4034ac:	48 8d 3d ea 12 00 00 	lea    0x12ea(%rip),%rdi        # 40479d <_IO_stdin_used+0x79d>
  4034b3:	e8 18 f6 ff ff       	call   402ad0 <submitr>
  4034b8:	48 83 c4 10          	add    $0x10,%rsp
  4034bc:	eb ac                	jmp    40346a <driver_post+0x23>

00000000004034be <check>:
  4034be:	f3 0f 1e fa          	endbr64
  4034c2:	89 f8                	mov    %edi,%eax
  4034c4:	c1 e8 1c             	shr    $0x1c,%eax
  4034c7:	74 1d                	je     4034e6 <check+0x28>
  4034c9:	b9 00 00 00 00       	mov    $0x0,%ecx
  4034ce:	83 f9 1f             	cmp    $0x1f,%ecx
  4034d1:	7f 0d                	jg     4034e0 <check+0x22>
  4034d3:	89 f8                	mov    %edi,%eax
  4034d5:	d3 e8                	shr    %cl,%eax
  4034d7:	3c 0a                	cmp    $0xa,%al
  4034d9:	74 11                	je     4034ec <check+0x2e>
  4034db:	83 c1 08             	add    $0x8,%ecx
  4034de:	eb ee                	jmp    4034ce <check+0x10>
  4034e0:	b8 01 00 00 00       	mov    $0x1,%eax
  4034e5:	c3                   	ret
  4034e6:	b8 00 00 00 00       	mov    $0x0,%eax
  4034eb:	c3                   	ret
  4034ec:	b8 00 00 00 00       	mov    $0x0,%eax
  4034f1:	c3                   	ret

00000000004034f2 <gencookie>:
  4034f2:	f3 0f 1e fa          	endbr64
  4034f6:	53                   	push   %rbx
  4034f7:	83 c7 01             	add    $0x1,%edi
  4034fa:	e8 81 dd ff ff       	call   401280 <srandom@plt>
  4034ff:	e8 9c de ff ff       	call   4013a0 <random@plt>
  403504:	89 c3                	mov    %eax,%ebx
  403506:	89 c7                	mov    %eax,%edi
  403508:	e8 b1 ff ff ff       	call   4034be <check>
  40350d:	85 c0                	test   %eax,%eax
  40350f:	74 ee                	je     4034ff <gencookie+0xd>
  403511:	89 d8                	mov    %ebx,%eax
  403513:	5b                   	pop    %rbx
  403514:	c3                   	ret

Disassembly of section .fini:

0000000000403518 <_fini>:
  403518:	f3 0f 1e fa          	endbr64
  40351c:	48 83 ec 08          	sub    $0x8,%rsp
  403520:	48 83 c4 08          	add    $0x8,%rsp
  403524:	c3                   	ret
