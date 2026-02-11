
rtarget:     file format elf64-x86-64


Disassembly of section .init:

0000000000401000 <_init>:
  401000:	f3 0f 1e fa          	endbr64
  401004:	48 83 ec 08          	sub    $0x8,%rsp
  401008:	48 8b 05 d1 5f 00 00 	mov    0x5fd1(%rip),%rax        # 406fe0 <__gmon_start__@Base>
  40100f:	48 85 c0             	test   %rax,%rax
  401012:	74 02                	je     401016 <_init+0x16>
  401014:	ff d0                	call   *%rax
  401016:	48 83 c4 08          	add    $0x8,%rsp
  40101a:	c3                   	ret

Disassembly of section .plt:

0000000000401020 <.plt>:
  401020:	ff 35 ca 5f 00 00    	push   0x5fca(%rip)        # 406ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
  401026:	ff 25 cc 5f 00 00    	jmp    *0x5fcc(%rip)        # 406ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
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
  401264:	ff 25 96 5d 00 00    	jmp    *0x5d96(%rip)        # 407000 <strcasecmp@GLIBC_2.2.5>
  40126a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401270 <__errno_location@plt>:
  401270:	f3 0f 1e fa          	endbr64
  401274:	ff 25 8e 5d 00 00    	jmp    *0x5d8e(%rip)        # 407008 <__errno_location@GLIBC_2.2.5>
  40127a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401280 <srandom@plt>:
  401280:	f3 0f 1e fa          	endbr64
  401284:	ff 25 86 5d 00 00    	jmp    *0x5d86(%rip)        # 407010 <srandom@GLIBC_2.2.5>
  40128a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401290 <strncmp@plt>:
  401290:	f3 0f 1e fa          	endbr64
  401294:	ff 25 7e 5d 00 00    	jmp    *0x5d7e(%rip)        # 407018 <strncmp@GLIBC_2.2.5>
  40129a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012a0 <strcpy@plt>:
  4012a0:	f3 0f 1e fa          	endbr64
  4012a4:	ff 25 76 5d 00 00    	jmp    *0x5d76(%rip)        # 407020 <strcpy@GLIBC_2.2.5>
  4012aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012b0 <puts@plt>:
  4012b0:	f3 0f 1e fa          	endbr64
  4012b4:	ff 25 6e 5d 00 00    	jmp    *0x5d6e(%rip)        # 407028 <puts@GLIBC_2.2.5>
  4012ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012c0 <write@plt>:
  4012c0:	f3 0f 1e fa          	endbr64
  4012c4:	ff 25 66 5d 00 00    	jmp    *0x5d66(%rip)        # 407030 <write@GLIBC_2.2.5>
  4012ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012d0 <strlen@plt>:
  4012d0:	f3 0f 1e fa          	endbr64
  4012d4:	ff 25 5e 5d 00 00    	jmp    *0x5d5e(%rip)        # 407038 <strlen@GLIBC_2.2.5>
  4012da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012e0 <__stack_chk_fail@plt>:
  4012e0:	f3 0f 1e fa          	endbr64
  4012e4:	ff 25 56 5d 00 00    	jmp    *0x5d56(%rip)        # 407040 <__stack_chk_fail@GLIBC_2.4>
  4012ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004012f0 <mmap@plt>:
  4012f0:	f3 0f 1e fa          	endbr64
  4012f4:	ff 25 4e 5d 00 00    	jmp    *0x5d4e(%rip)        # 407048 <mmap@GLIBC_2.2.5>
  4012fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401300 <alarm@plt>:
  401300:	f3 0f 1e fa          	endbr64
  401304:	ff 25 46 5d 00 00    	jmp    *0x5d46(%rip)        # 407050 <alarm@GLIBC_2.2.5>
  40130a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401310 <close@plt>:
  401310:	f3 0f 1e fa          	endbr64
  401314:	ff 25 3e 5d 00 00    	jmp    *0x5d3e(%rip)        # 407058 <close@GLIBC_2.2.5>
  40131a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401320 <read@plt>:
  401320:	f3 0f 1e fa          	endbr64
  401324:	ff 25 36 5d 00 00    	jmp    *0x5d36(%rip)        # 407060 <read@GLIBC_2.2.5>
  40132a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401330 <strcmp@plt>:
  401330:	f3 0f 1e fa          	endbr64
  401334:	ff 25 2e 5d 00 00    	jmp    *0x5d2e(%rip)        # 407068 <strcmp@GLIBC_2.2.5>
  40133a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401340 <signal@plt>:
  401340:	f3 0f 1e fa          	endbr64
  401344:	ff 25 26 5d 00 00    	jmp    *0x5d26(%rip)        # 407070 <signal@GLIBC_2.2.5>
  40134a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401350 <gethostbyname@plt>:
  401350:	f3 0f 1e fa          	endbr64
  401354:	ff 25 1e 5d 00 00    	jmp    *0x5d1e(%rip)        # 407078 <gethostbyname@GLIBC_2.2.5>
  40135a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401360 <__memmove_chk@plt>:
  401360:	f3 0f 1e fa          	endbr64
  401364:	ff 25 16 5d 00 00    	jmp    *0x5d16(%rip)        # 407080 <__memmove_chk@GLIBC_2.3.4>
  40136a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401370 <strtol@plt>:
  401370:	f3 0f 1e fa          	endbr64
  401374:	ff 25 0e 5d 00 00    	jmp    *0x5d0e(%rip)        # 407088 <strtol@GLIBC_2.2.5>
  40137a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401380 <memcpy@plt>:
  401380:	f3 0f 1e fa          	endbr64
  401384:	ff 25 06 5d 00 00    	jmp    *0x5d06(%rip)        # 407090 <memcpy@GLIBC_2.14>
  40138a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401390 <time@plt>:
  401390:	f3 0f 1e fa          	endbr64
  401394:	ff 25 fe 5c 00 00    	jmp    *0x5cfe(%rip)        # 407098 <time@GLIBC_2.2.5>
  40139a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013a0 <random@plt>:
  4013a0:	f3 0f 1e fa          	endbr64
  4013a4:	ff 25 f6 5c 00 00    	jmp    *0x5cf6(%rip)        # 4070a0 <random@GLIBC_2.2.5>
  4013aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013b0 <__isoc99_sscanf@plt>:
  4013b0:	f3 0f 1e fa          	endbr64
  4013b4:	ff 25 ee 5c 00 00    	jmp    *0x5cee(%rip)        # 4070a8 <__isoc99_sscanf@GLIBC_2.7>
  4013ba:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013c0 <munmap@plt>:
  4013c0:	f3 0f 1e fa          	endbr64
  4013c4:	ff 25 e6 5c 00 00    	jmp    *0x5ce6(%rip)        # 4070b0 <munmap@GLIBC_2.2.5>
  4013ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013d0 <__printf_chk@plt>:
  4013d0:	f3 0f 1e fa          	endbr64
  4013d4:	ff 25 de 5c 00 00    	jmp    *0x5cde(%rip)        # 4070b8 <__printf_chk@GLIBC_2.3.4>
  4013da:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013e0 <fopen@plt>:
  4013e0:	f3 0f 1e fa          	endbr64
  4013e4:	ff 25 d6 5c 00 00    	jmp    *0x5cd6(%rip)        # 4070c0 <fopen@GLIBC_2.2.5>
  4013ea:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

00000000004013f0 <getopt@plt>:
  4013f0:	f3 0f 1e fa          	endbr64
  4013f4:	ff 25 ce 5c 00 00    	jmp    *0x5cce(%rip)        # 4070c8 <getopt@GLIBC_2.2.5>
  4013fa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401400 <strtoul@plt>:
  401400:	f3 0f 1e fa          	endbr64
  401404:	ff 25 c6 5c 00 00    	jmp    *0x5cc6(%rip)        # 4070d0 <strtoul@GLIBC_2.2.5>
  40140a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401410 <gethostname@plt>:
  401410:	f3 0f 1e fa          	endbr64
  401414:	ff 25 be 5c 00 00    	jmp    *0x5cbe(%rip)        # 4070d8 <gethostname@GLIBC_2.2.5>
  40141a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401420 <__memset_chk@plt>:
  401420:	f3 0f 1e fa          	endbr64
  401424:	ff 25 b6 5c 00 00    	jmp    *0x5cb6(%rip)        # 4070e0 <__memset_chk@GLIBC_2.3.4>
  40142a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401430 <exit@plt>:
  401430:	f3 0f 1e fa          	endbr64
  401434:	ff 25 ae 5c 00 00    	jmp    *0x5cae(%rip)        # 4070e8 <exit@GLIBC_2.2.5>
  40143a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401440 <connect@plt>:
  401440:	f3 0f 1e fa          	endbr64
  401444:	ff 25 a6 5c 00 00    	jmp    *0x5ca6(%rip)        # 4070f0 <connect@GLIBC_2.2.5>
  40144a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401450 <__fprintf_chk@plt>:
  401450:	f3 0f 1e fa          	endbr64
  401454:	ff 25 9e 5c 00 00    	jmp    *0x5c9e(%rip)        # 4070f8 <__fprintf_chk@GLIBC_2.3.4>
  40145a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401460 <getc@plt>:
  401460:	f3 0f 1e fa          	endbr64
  401464:	ff 25 96 5c 00 00    	jmp    *0x5c96(%rip)        # 407100 <getc@GLIBC_2.2.5>
  40146a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401470 <__sprintf_chk@plt>:
  401470:	f3 0f 1e fa          	endbr64
  401474:	ff 25 8e 5c 00 00    	jmp    *0x5c8e(%rip)        # 407108 <__sprintf_chk@GLIBC_2.3.4>
  40147a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000401480 <socket@plt>:
  401480:	f3 0f 1e fa          	endbr64
  401484:	ff 25 86 5c 00 00    	jmp    *0x5c86(%rip)        # 407110 <socket@GLIBC_2.2.5>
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
  4014af:	ff 15 23 5b 00 00    	call   *0x5b23(%rip)        # 406fd8 <__libc_start_main@GLIBC_2.34>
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
  4014d0:	b8 98 74 40 00       	mov    $0x407498,%eax
  4014d5:	48 3d 98 74 40 00    	cmp    $0x407498,%rax
  4014db:	74 13                	je     4014f0 <deregister_tm_clones+0x20>
  4014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  4014e2:	48 85 c0             	test   %rax,%rax
  4014e5:	74 09                	je     4014f0 <deregister_tm_clones+0x20>
  4014e7:	bf 98 74 40 00       	mov    $0x407498,%edi
  4014ec:	ff e0                	jmp    *%rax
  4014ee:	66 90                	xchg   %ax,%ax
  4014f0:	c3                   	ret
  4014f1:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  4014f8:	00 00 00 00 
  4014fc:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401500 <register_tm_clones>:
  401500:	be 98 74 40 00       	mov    $0x407498,%esi
  401505:	48 81 ee 98 74 40 00 	sub    $0x407498,%rsi
  40150c:	48 89 f0             	mov    %rsi,%rax
  40150f:	48 c1 ee 3f          	shr    $0x3f,%rsi
  401513:	48 c1 f8 03          	sar    $0x3,%rax
  401517:	48 01 c6             	add    %rax,%rsi
  40151a:	48 d1 fe             	sar    $1,%rsi
  40151d:	74 11                	je     401530 <register_tm_clones+0x30>
  40151f:	b8 00 00 00 00       	mov    $0x0,%eax
  401524:	48 85 c0             	test   %rax,%rax
  401527:	74 07                	je     401530 <register_tm_clones+0x30>
  401529:	bf 98 74 40 00       	mov    $0x407498,%edi
  40152e:	ff e0                	jmp    *%rax
  401530:	c3                   	ret
  401531:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
  401538:	00 00 00 00 
  40153c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401540 <__do_global_dtors_aux>:
  401540:	f3 0f 1e fa          	endbr64
  401544:	80 3d 9d 5f 00 00 00 	cmpb   $0x0,0x5f9d(%rip)        # 4074e8 <completed.0>
  40154b:	75 13                	jne    401560 <__do_global_dtors_aux+0x20>
  40154d:	55                   	push   %rbp
  40154e:	48 89 e5             	mov    %rsp,%rbp
  401551:	e8 7a ff ff ff       	call   4014d0 <deregister_tm_clones>
  401556:	c6 05 8b 5f 00 00 01 	movb   $0x1,0x5f8b(%rip)        # 4074e8 <completed.0>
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
  40157f:	83 3d aa 5f 00 00 00 	cmpl   $0x0,0x5faa(%rip)        # 407530 <is_checker>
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
  40164a:	89 3d d0 5e 00 00    	mov    %edi,0x5ed0(%rip)        # 407520 <check_level>
  401650:	8b 3d da 5a 00 00    	mov    0x5ada(%rip),%edi        # 407130 <target_id>
  401656:	e8 69 20 00 00       	call   4036c4 <gencookie>
  40165b:	89 c7                	mov    %eax,%edi
  40165d:	89 05 c9 5e 00 00    	mov    %eax,0x5ec9(%rip)        # 40752c <cookie>
  401663:	e8 5c 20 00 00       	call   4036c4 <gencookie>
  401668:	89 05 ba 5e 00 00    	mov    %eax,0x5eba(%rip)        # 407528 <authkey>
  40166e:	8b 05 bc 5a 00 00    	mov    0x5abc(%rip),%eax        # 407130 <target_id>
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
  4016a1:	48 89 05 e8 5d 00 00 	mov    %rax,0x5de8(%rip)        # 407490 <buf_offset>
  4016a8:	c6 05 3a 5e 00 00 72 	movb   $0x72,0x5e3a(%rip)        # 4074e9 <target_prefix>
  4016af:	83 3d d2 5d 00 00 00 	cmpl   $0x0,0x5dd2(%rip)        # 407488 <notify>
  4016b6:	74 09                	je     4016c1 <initialize_target+0xad>
  4016b8:	83 3d 71 5e 00 00 00 	cmpl   $0x0,0x5e71(%rip)        # 407530 <is_checker>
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
  401712:	48 8d 15 47 5a 00 00 	lea    0x5a47(%rip),%rdx        # 407160 <host_table>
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
  40175a:	e8 9c 1c 00 00       	call   4033fb <init_driver>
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
  4017c8:	ba 00 00 00 00       	mov    $0x0,%edx
  4017cd:	48 8d 35 83 2d 00 00 	lea    0x2d83(%rip),%rsi        # 404557 <_IO_stdin_used+0x557>
  4017d4:	bf 02 00 00 00       	mov    $0x2,%edi
  4017d9:	b8 00 00 00 00       	mov    $0x0,%eax
  4017de:	e8 ed fb ff ff       	call   4013d0 <__printf_chk@plt>
  4017e3:	48 c7 c6 09 27 40 00 	mov    $0x402709,%rsi
  4017ea:	bf 0b 00 00 00       	mov    $0xb,%edi
  4017ef:	e8 4c fb ff ff       	call   401340 <signal@plt>
  4017f4:	48 c7 c6 af 26 40 00 	mov    $0x4026af,%rsi
  4017fb:	bf 07 00 00 00       	mov    $0x7,%edi
  401800:	e8 3b fb ff ff       	call   401340 <signal@plt>
  401805:	48 c7 c6 63 27 40 00 	mov    $0x402763,%rsi
  40180c:	bf 04 00 00 00       	mov    $0x4,%edi
  401811:	e8 2a fb ff ff       	call   401340 <signal@plt>
  401816:	83 3d 13 5d 00 00 00 	cmpl   $0x0,0x5d13(%rip)        # 407530 <is_checker>
  40181d:	75 26                	jne    401845 <main+0x8e>
  40181f:	4c 8d 25 24 2d 00 00 	lea    0x2d24(%rip),%r12        # 40454a <_IO_stdin_used+0x54a>
  401826:	48 8b 05 73 5c 00 00 	mov    0x5c73(%rip),%rax        # 4074a0 <stdin@GLIBC_2.2.5>
  40182d:	48 89 05 e4 5c 00 00 	mov    %rax,0x5ce4(%rip)        # 407518 <infile>
  401834:	41 bd 00 00 00 00    	mov    $0x0,%r13d
  40183a:	41 be 00 00 00 00    	mov    $0x0,%r14d
  401840:	e9 8d 00 00 00       	jmp    4018d2 <main+0x11b>
  401845:	48 c7 c6 bd 27 40 00 	mov    $0x4027bd,%rsi
  40184c:	bf 0e 00 00 00       	mov    $0xe,%edi
  401851:	e8 ea fa ff ff       	call   401340 <signal@plt>
  401856:	bf 05 00 00 00       	mov    $0x5,%edi
  40185b:	e8 a0 fa ff ff       	call   401300 <alarm@plt>
  401860:	4c 8d 25 e8 2c 00 00 	lea    0x2ce8(%rip),%r12        # 40454f <_IO_stdin_used+0x54f>
  401867:	eb bd                	jmp    401826 <main+0x6f>
  401869:	48 8b 3b             	mov    (%rbx),%rdi
  40186c:	e8 05 fd ff ff       	call   401576 <usage>
  401871:	48 8d 35 94 2e 00 00 	lea    0x2e94(%rip),%rsi        # 40470c <_IO_stdin_used+0x70c>
  401878:	48 8b 3d 41 5c 00 00 	mov    0x5c41(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
  40187f:	e8 5c fb ff ff       	call   4013e0 <fopen@plt>
  401884:	48 89 05 8d 5c 00 00 	mov    %rax,0x5c8d(%rip)        # 407518 <infile>
  40188b:	48 85 c0             	test   %rax,%rax
  40188e:	75 42                	jne    4018d2 <main+0x11b>
  401890:	48 8b 0d 29 5c 00 00 	mov    0x5c29(%rip),%rcx        # 4074c0 <optarg@GLIBC_2.2.5>
  401897:	48 8d 15 c6 2c 00 00 	lea    0x2cc6(%rip),%rdx        # 404564 <_IO_stdin_used+0x564>
  40189e:	be 02 00 00 00       	mov    $0x2,%esi
  4018a3:	48 8b 3d 36 5c 00 00 	mov    0x5c36(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  4018aa:	e8 a1 fb ff ff       	call   401450 <__fprintf_chk@plt>
  4018af:	b8 01 00 00 00       	mov    $0x1,%eax
  4018b4:	e9 da 00 00 00       	jmp    401993 <main+0x1dc>
  4018b9:	ba 10 00 00 00       	mov    $0x10,%edx
  4018be:	be 00 00 00 00       	mov    $0x0,%esi
  4018c3:	48 8b 3d f6 5b 00 00 	mov    0x5bf6(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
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
  401909:	48 8b 3d b0 5b 00 00 	mov    0x5bb0(%rip),%rdi        # 4074c0 <optarg@GLIBC_2.2.5>
  401910:	e8 5b fa ff ff       	call   401370 <strtol@plt>
  401915:	41 89 c5             	mov    %eax,%r13d
  401918:	eb b8                	jmp    4018d2 <main+0x11b>
  40191a:	c7 05 64 5b 00 00 00 	movl   $0x0,0x5b64(%rip)        # 407488 <notify>
  401921:	00 00 00 
  401924:	eb ac                	jmp    4018d2 <main+0x11b>
  401926:	0f be d0             	movsbl %al,%edx
  401929:	48 8d 35 51 2c 00 00 	lea    0x2c51(%rip),%rsi        # 404581 <_IO_stdin_used+0x581>
  401930:	bf 02 00 00 00       	mov    $0x2,%edi
  401935:	b8 00 00 00 00       	mov    $0x0,%eax
  40193a:	e8 91 fa ff ff       	call   4013d0 <__printf_chk@plt>
  40193f:	48 8b 3b             	mov    (%rbx),%rdi
  401942:	e8 2f fc ff ff       	call   401576 <usage>
  401947:	be 01 00 00 00       	mov    $0x1,%esi
  40194c:	44 89 ef             	mov    %r13d,%edi
  40194f:	e8 c0 fc ff ff       	call   401614 <initialize_target>
  401954:	83 3d d5 5b 00 00 00 	cmpl   $0x0,0x5bd5(%rip)        # 407530 <is_checker>
  40195b:	74 09                	je     401966 <main+0x1af>
  40195d:	44 39 35 c4 5b 00 00 	cmp    %r14d,0x5bc4(%rip)        # 407528 <authkey>
  401964:	75 36                	jne    40199c <main+0x1e5>
  401966:	8b 15 c0 5b 00 00    	mov    0x5bc0(%rip),%edx        # 40752c <cookie>
  40196c:	48 8d 35 21 2c 00 00 	lea    0x2c21(%rip),%rsi        # 404594 <_IO_stdin_used+0x594>
  401973:	bf 02 00 00 00       	mov    $0x2,%edi
  401978:	b8 00 00 00 00       	mov    $0x0,%eax
  40197d:	e8 4e fa ff ff       	call   4013d0 <__printf_chk@plt>
  401982:	48 8b 3d 07 5b 00 00 	mov    0x5b07(%rip),%rdi        # 407490 <buf_offset>
  401989:	e8 8c 0e 00 00       	call   40281a <launch>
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
  4019ba:	e8 30 09 00 00       	call   4022ef <check_fail>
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
  401ea0:	e8 88 04 00 00       	call   40232d <Gets>
  401ea5:	b8 01 00 00 00       	mov    $0x1,%eax
  401eaa:	48 83 c4 38          	add    $0x38,%rsp
  401eae:	c3                   	ret

0000000000401eaf <touch1>:
  401eaf:	f3 0f 1e fa          	endbr64
  401eb3:	50                   	push   %rax
  401eb4:	58                   	pop    %rax
  401eb5:	48 83 ec 08          	sub    $0x8,%rsp
  401eb9:	c7 05 61 56 00 00 01 	movl   $0x1,0x5661(%rip)        # 407524 <vlevel>
  401ec0:	00 00 00 
  401ec3:	48 8d 3d 5e 27 00 00 	lea    0x275e(%rip),%rdi        # 404628 <_IO_stdin_used+0x628>
  401eca:	e8 e1 f3 ff ff       	call   4012b0 <puts@plt>
  401ecf:	bf 01 00 00 00       	mov    $0x1,%edi
  401ed4:	e8 d6 06 00 00       	call   4025af <validate>
  401ed9:	bf 00 00 00 00       	mov    $0x0,%edi
  401ede:	e8 4d f5 ff ff       	call   401430 <exit@plt>

0000000000401ee3 <touch2>:
  401ee3:	f3 0f 1e fa          	endbr64
  401ee7:	50                   	push   %rax
  401ee8:	58                   	pop    %rax
  401ee9:	48 83 ec 08          	sub    $0x8,%rsp
  401eed:	89 fa                	mov    %edi,%edx
  401eef:	c7 05 2b 56 00 00 02 	movl   $0x2,0x562b(%rip)        # 407524 <vlevel>
  401ef6:	00 00 00 
  401ef9:	39 3d 2d 56 00 00    	cmp    %edi,0x562d(%rip)        # 40752c <cookie>
  401eff:	74 2a                	je     401f2b <touch2+0x48>
  401f01:	48 8d 35 d8 22 00 00 	lea    0x22d8(%rip),%rsi        # 4041e0 <_IO_stdin_used+0x1e0>
  401f08:	bf 02 00 00 00       	mov    $0x2,%edi
  401f0d:	b8 00 00 00 00       	mov    $0x0,%eax
  401f12:	e8 b9 f4 ff ff       	call   4013d0 <__printf_chk@plt>
  401f17:	bf 02 00 00 00       	mov    $0x2,%edi
  401f1c:	e8 62 07 00 00       	call   402683 <fail>
  401f21:	bf 00 00 00 00       	mov    $0x0,%edi
  401f26:	e8 05 f5 ff ff       	call   401430 <exit@plt>
  401f2b:	48 8d 35 86 22 00 00 	lea    0x2286(%rip),%rsi        # 4041b8 <_IO_stdin_used+0x1b8>
  401f32:	bf 02 00 00 00       	mov    $0x2,%edi
  401f37:	b8 00 00 00 00       	mov    $0x0,%eax
  401f3c:	e8 8f f4 ff ff       	call   4013d0 <__printf_chk@plt>
  401f41:	bf 02 00 00 00       	mov    $0x2,%edi
  401f46:	e8 64 06 00 00       	call   4025af <validate>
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
  402011:	c7 05 09 55 00 00 03 	movl   $0x3,0x5509(%rip)        # 407524 <vlevel>
  402018:	00 00 00 
  40201b:	48 89 fe             	mov    %rdi,%rsi
  40201e:	8b 3d 08 55 00 00    	mov    0x5508(%rip),%edi        # 40752c <cookie>
  402024:	e8 24 ff ff ff       	call   401f4d <hexmatch>
  402029:	85 c0                	test   %eax,%eax
  40202b:	74 2d                	je     40205a <touch3+0x51>
  40202d:	48 89 da             	mov    %rbx,%rdx
  402030:	48 8d 35 d1 21 00 00 	lea    0x21d1(%rip),%rsi        # 404208 <_IO_stdin_used+0x208>
  402037:	bf 02 00 00 00       	mov    $0x2,%edi
  40203c:	b8 00 00 00 00       	mov    $0x0,%eax
  402041:	e8 8a f3 ff ff       	call   4013d0 <__printf_chk@plt>
  402046:	bf 03 00 00 00       	mov    $0x3,%edi
  40204b:	e8 5f 05 00 00       	call   4025af <validate>
  402050:	bf 00 00 00 00       	mov    $0x0,%edi
  402055:	e8 d6 f3 ff ff       	call   401430 <exit@plt>
  40205a:	48 89 da             	mov    %rbx,%rdx
  40205d:	48 8d 35 cc 21 00 00 	lea    0x21cc(%rip),%rsi        # 404230 <_IO_stdin_used+0x230>
  402064:	bf 02 00 00 00       	mov    $0x2,%edi
  402069:	b8 00 00 00 00       	mov    $0x0,%eax
  40206e:	e8 5d f3 ff ff       	call   4013d0 <__printf_chk@plt>
  402073:	bf 03 00 00 00       	mov    $0x3,%edi
  402078:	e8 06 06 00 00       	call   402683 <fail>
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

00000000004020ae <start_farm>:
  4020ae:	f3 0f 1e fa          	endbr64
  4020b2:	b8 01 00 00 00       	mov    $0x1,%eax
  4020b7:	c3                   	ret

00000000004020b8 <getval_473>:
  4020b8:	f3 0f 1e fa          	endbr64
  4020bc:	b8 cf 50 90 90       	mov    $0x909050cf,%eax
  4020c1:	c3                   	ret

00000000004020c2 <addval_292>:
  4020c2:	f3 0f 1e fa          	endbr64
  4020c6:	8d 87 48 89 c7 c3    	lea    -0x3c3876b8(%rdi),%eax
  4020cc:	c3                   	ret

00000000004020cd <setval_474>:
  4020cd:	f3 0f 1e fa          	endbr64
  4020d1:	c7 07 34 48 89 c7    	movl   $0xc7894834,(%rdi)
  4020d7:	c3                   	ret

00000000004020d8 <getval_136>:
  4020d8:	f3 0f 1e fa          	endbr64
  4020dc:	b8 08 89 c7 c3       	mov    $0xc3c78908,%eax
  4020e1:	c3                   	ret

00000000004020e2 <setval_123>:
  4020e2:	f3 0f 1e fa          	endbr64
  4020e6:	c7 07 f8 38 58 c2    	movl   $0xc25838f8,(%rdi)
  4020ec:	c3                   	ret

00000000004020ed <addval_351>:
  4020ed:	f3 0f 1e fa          	endbr64
  4020f1:	8d 87 28 45 c3 58    	lea    0x58c34528(%rdi),%eax
  4020f7:	c3                   	ret

00000000004020f8 <setval_286>:
  4020f8:	f3 0f 1e fa          	endbr64
  4020fc:	c7 07 58 90 90 90    	movl   $0x90909058,(%rdi)
  402102:	c3                   	ret

0000000000402103 <addval_410>:
  402103:	f3 0f 1e fa          	endbr64
  402107:	8d 87 6f 4c 89 c7    	lea    -0x3876b391(%rdi),%eax
  40210d:	c3                   	ret

000000000040210e <mid_farm>:
  40210e:	f3 0f 1e fa          	endbr64
  402112:	b8 01 00 00 00       	mov    $0x1,%eax
  402117:	c3                   	ret

0000000000402118 <add_xy>:
  402118:	f3 0f 1e fa          	endbr64
  40211c:	48 8d 04 37          	lea    (%rdi,%rsi,1),%rax
  402120:	c3                   	ret

0000000000402121 <setval_120>:
  402121:	f3 0f 1e fa          	endbr64
  402125:	c7 07 89 d6 90 c3    	movl   $0xc390d689,(%rdi)
  40212b:	c3                   	ret

000000000040212c <getval_425>:
  40212c:	f3 0f 1e fa          	endbr64
  402130:	b8 ec 89 ca 90       	mov    $0x90ca89ec,%eax
  402135:	c3                   	ret

0000000000402136 <addval_154>:
  402136:	f3 0f 1e fa          	endbr64
  40213a:	8d 87 89 ca 94 db    	lea    -0x246b3577(%rdi),%eax
  402140:	c3                   	ret

0000000000402141 <getval_322>:
  402141:	f3 0f 1e fa          	endbr64
  402145:	b8 a3 89 d6 94       	mov    $0x94d689a3,%eax
  40214a:	c3                   	ret

000000000040214b <setval_337>:
  40214b:	f3 0f 1e fa          	endbr64
  40214f:	c7 07 48 89 e0 c7    	movl   $0xc7e08948,(%rdi)
  402155:	c3                   	ret

0000000000402156 <setval_167>:
  402156:	f3 0f 1e fa          	endbr64
  40215a:	c7 07 89 ca 38 db    	movl   $0xdb38ca89,(%rdi)
  402160:	c3                   	ret

0000000000402161 <addval_356>:
  402161:	f3 0f 1e fa          	endbr64
  402165:	8d 87 8d c1 38 c9    	lea    -0x36c73e73(%rdi),%eax
  40216b:	c3                   	ret

000000000040216c <setval_101>:
  40216c:	f3 0f 1e fa          	endbr64
  402170:	c7 07 89 c1 c4 db    	movl   $0xdbc4c189,(%rdi)
  402176:	c3                   	ret

0000000000402177 <addval_498>:
  402177:	f3 0f 1e fa          	endbr64
  40217b:	8d 87 89 c1 20 c0    	lea    -0x3fdf3e77(%rdi),%eax
  402181:	c3                   	ret

0000000000402182 <getval_415>:
  402182:	f3 0f 1e fa          	endbr64
  402186:	b8 2f 89 d6 c1       	mov    $0xc1d6892f,%eax
  40218b:	c3                   	ret

000000000040218c <setval_173>:
  40218c:	f3 0f 1e fa          	endbr64
  402190:	c7 07 63 09 d6 90    	movl   $0x90d60963,(%rdi)
  402196:	c3                   	ret

0000000000402197 <setval_279>:
  402197:	f3 0f 1e fa          	endbr64
  40219b:	c7 07 48 89 e0 c1    	movl   $0xc1e08948,(%rdi)
  4021a1:	c3                   	ret

00000000004021a2 <getval_207>:
  4021a2:	f3 0f 1e fa          	endbr64
  4021a6:	b8 89 d6 84 db       	mov    $0xdb84d689,%eax
  4021ab:	c3                   	ret

00000000004021ac <setval_282>:
  4021ac:	f3 0f 1e fa          	endbr64
  4021b0:	c7 07 39 89 ca 91    	movl   $0x91ca8939,(%rdi)
  4021b6:	c3                   	ret

00000000004021b7 <addval_208>:
  4021b7:	f3 0f 1e fa          	endbr64
  4021bb:	8d 87 40 89 e0 c3    	lea    -0x3c1f76c0(%rdi),%eax
  4021c1:	c3                   	ret

00000000004021c2 <getval_250>:
  4021c2:	f3 0f 1e fa          	endbr64
  4021c6:	b8 48 89 e0 94       	mov    $0x94e08948,%eax
  4021cb:	c3                   	ret

00000000004021cc <setval_323>:
  4021cc:	f3 0f 1e fa          	endbr64
  4021d0:	c7 07 89 ca c1 dc    	movl   $0xdcc1ca89,(%rdi)
  4021d6:	c3                   	ret

00000000004021d7 <getval_316>:
  4021d7:	f3 0f 1e fa          	endbr64
  4021db:	b8 48 8d e0 c3       	mov    $0xc3e08d48,%eax
  4021e0:	c3                   	ret

00000000004021e1 <addval_289>:
  4021e1:	f3 0f 1e fa          	endbr64
  4021e5:	8d 87 89 c1 90 c3    	lea    -0x3c6f3e77(%rdi),%eax
  4021eb:	c3                   	ret

00000000004021ec <getval_342>:
  4021ec:	f3 0f 1e fa          	endbr64
  4021f0:	b8 81 ca 08 d2       	mov    $0xd208ca81,%eax
  4021f5:	c3                   	ret

00000000004021f6 <addval_295>:
  4021f6:	f3 0f 1e fa          	endbr64
  4021fa:	8d 87 89 ca 94 d2    	lea    -0x2d6b3577(%rdi),%eax
  402200:	c3                   	ret

0000000000402201 <getval_240>:
  402201:	f3 0f 1e fa          	endbr64
  402205:	b8 89 d6 94 c9       	mov    $0xc994d689,%eax
  40220a:	c3                   	ret

000000000040220b <addval_396>:
  40220b:	f3 0f 1e fa          	endbr64
  40220f:	8d 87 89 c1 00 c0    	lea    -0x3fff3e77(%rdi),%eax
  402215:	c3                   	ret

0000000000402216 <getval_153>:
  402216:	f3 0f 1e fa          	endbr64
  40221a:	b8 48 89 e0 c3       	mov    $0xc3e08948,%eax
  40221f:	c3                   	ret

0000000000402220 <setval_463>:
  402220:	f3 0f 1e fa          	endbr64
  402224:	c7 07 a9 d6 08 db    	movl   $0xdb08d6a9,(%rdi)
  40222a:	c3                   	ret

000000000040222b <setval_152>:
  40222b:	f3 0f 1e fa          	endbr64
  40222f:	c7 07 8d ca 38 db    	movl   $0xdb38ca8d,(%rdi)
  402235:	c3                   	ret

0000000000402236 <getval_298>:
  402236:	f3 0f 1e fa          	endbr64
  40223a:	b8 48 89 e0 c3       	mov    $0xc3e08948,%eax
  40223f:	c3                   	ret

0000000000402240 <addval_124>:
  402240:	f3 0f 1e fa          	endbr64
  402244:	8d 87 89 c1 90 c7    	lea    -0x386f3e77(%rdi),%eax
  40224a:	c3                   	ret

000000000040224b <setval_370>:
  40224b:	f3 0f 1e fa          	endbr64
  40224f:	c7 07 89 c1 18 db    	movl   $0xdb18c189,(%rdi)
  402255:	c3                   	ret

0000000000402256 <getval_435>:
  402256:	f3 0f 1e fa          	endbr64
  40225a:	b8 89 c1 78 d2       	mov    $0xd278c189,%eax
  40225f:	c3                   	ret

0000000000402260 <setval_394>:
  402260:	f3 0f 1e fa          	endbr64
  402264:	c7 07 89 d6 94 c3    	movl   $0xc394d689,(%rdi)
  40226a:	c3                   	ret

000000000040226b <addval_392>:
  40226b:	f3 0f 1e fa          	endbr64
  40226f:	8d 87 4a 89 e0 c3    	lea    -0x3c1f76b6(%rdi),%eax
  402275:	c3                   	ret

0000000000402276 <end_farm>:
  402276:	f3 0f 1e fa          	endbr64
  40227a:	b8 01 00 00 00       	mov    $0x1,%eax
  40227f:	c3                   	ret

0000000000402280 <save_char>:
  402280:	8b 05 be 5e 00 00    	mov    0x5ebe(%rip),%eax        # 408144 <gets_cnt>
  402286:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  40228b:	7f 4a                	jg     4022d7 <save_char+0x57>
  40228d:	89 f9                	mov    %edi,%ecx
  40228f:	c0 e9 04             	shr    $0x4,%cl
  402292:	8d 14 40             	lea    (%rax,%rax,2),%edx
  402295:	4c 8d 05 74 25 00 00 	lea    0x2574(%rip),%r8        # 404810 <trans_char>
  40229c:	83 e1 0f             	and    $0xf,%ecx
  40229f:	45 0f b6 0c 08       	movzbl (%r8,%rcx,1),%r9d
  4022a4:	48 8d 0d 95 52 00 00 	lea    0x5295(%rip),%rcx        # 407540 <gets_buf>
  4022ab:	48 63 f2             	movslq %edx,%rsi
  4022ae:	44 88 0c 31          	mov    %r9b,(%rcx,%rsi,1)
  4022b2:	8d 72 01             	lea    0x1(%rdx),%esi
  4022b5:	83 e7 0f             	and    $0xf,%edi
  4022b8:	41 0f b6 3c 38       	movzbl (%r8,%rdi,1),%edi
  4022bd:	48 63 f6             	movslq %esi,%rsi
  4022c0:	40 88 3c 31          	mov    %dil,(%rcx,%rsi,1)
  4022c4:	83 c2 02             	add    $0x2,%edx
  4022c7:	48 63 d2             	movslq %edx,%rdx
  4022ca:	c6 04 11 20          	movb   $0x20,(%rcx,%rdx,1)
  4022ce:	83 c0 01             	add    $0x1,%eax
  4022d1:	89 05 6d 5e 00 00    	mov    %eax,0x5e6d(%rip)        # 408144 <gets_cnt>
  4022d7:	c3                   	ret

00000000004022d8 <save_term>:
  4022d8:	8b 05 66 5e 00 00    	mov    0x5e66(%rip),%eax        # 408144 <gets_cnt>
  4022de:	8d 04 40             	lea    (%rax,%rax,2),%eax
  4022e1:	48 98                	cltq
  4022e3:	48 8d 15 56 52 00 00 	lea    0x5256(%rip),%rdx        # 407540 <gets_buf>
  4022ea:	c6 04 02 00          	movb   $0x0,(%rdx,%rax,1)
  4022ee:	c3                   	ret

00000000004022ef <check_fail>:
  4022ef:	f3 0f 1e fa          	endbr64
  4022f3:	50                   	push   %rax
  4022f4:	58                   	pop    %rax
  4022f5:	48 83 ec 08          	sub    $0x8,%rsp
  4022f9:	0f be 15 e9 51 00 00 	movsbl 0x51e9(%rip),%edx        # 4074e9 <target_prefix>
  402300:	4c 8d 05 39 52 00 00 	lea    0x5239(%rip),%r8        # 407540 <gets_buf>
  402307:	8b 0d 13 52 00 00    	mov    0x5213(%rip),%ecx        # 407520 <check_level>
  40230d:	48 8d 35 36 23 00 00 	lea    0x2336(%rip),%rsi        # 40464a <_IO_stdin_used+0x64a>
  402314:	bf 02 00 00 00       	mov    $0x2,%edi
  402319:	b8 00 00 00 00       	mov    $0x0,%eax
  40231e:	e8 ad f0 ff ff       	call   4013d0 <__printf_chk@plt>
  402323:	bf 01 00 00 00       	mov    $0x1,%edi
  402328:	e8 03 f1 ff ff       	call   401430 <exit@plt>

000000000040232d <Gets>:
  40232d:	f3 0f 1e fa          	endbr64
  402331:	41 54                	push   %r12
  402333:	55                   	push   %rbp
  402334:	53                   	push   %rbx
  402335:	49 89 fc             	mov    %rdi,%r12
  402338:	c7 05 02 5e 00 00 00 	movl   $0x0,0x5e02(%rip)        # 408144 <gets_cnt>
  40233f:	00 00 00 
  402342:	48 89 fb             	mov    %rdi,%rbx
  402345:	eb 11                	jmp    402358 <Gets+0x2b>
  402347:	48 8d 6b 01          	lea    0x1(%rbx),%rbp
  40234b:	88 03                	mov    %al,(%rbx)
  40234d:	0f b6 f8             	movzbl %al,%edi
  402350:	e8 2b ff ff ff       	call   402280 <save_char>
  402355:	48 89 eb             	mov    %rbp,%rbx
  402358:	48 8b 3d b9 51 00 00 	mov    0x51b9(%rip),%rdi        # 407518 <infile>
  40235f:	e8 fc f0 ff ff       	call   401460 <getc@plt>
  402364:	83 f8 ff             	cmp    $0xffffffff,%eax
  402367:	74 05                	je     40236e <Gets+0x41>
  402369:	83 f8 0a             	cmp    $0xa,%eax
  40236c:	75 d9                	jne    402347 <Gets+0x1a>
  40236e:	c6 03 00             	movb   $0x0,(%rbx)
  402371:	b8 00 00 00 00       	mov    $0x0,%eax
  402376:	e8 5d ff ff ff       	call   4022d8 <save_term>
  40237b:	4c 89 e0             	mov    %r12,%rax
  40237e:	5b                   	pop    %rbx
  40237f:	5d                   	pop    %rbp
  402380:	41 5c                	pop    %r12
  402382:	c3                   	ret

0000000000402383 <notify_server>:
  402383:	f3 0f 1e fa          	endbr64
  402387:	55                   	push   %rbp
  402388:	53                   	push   %rbx
  402389:	4c 8d 9c 24 00 c0 ff 	lea    -0x4000(%rsp),%r11
  402390:	ff 
  402391:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402398:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  40239d:	4c 39 dc             	cmp    %r11,%rsp
  4023a0:	75 ef                	jne    402391 <notify_server+0xe>
  4023a2:	48 83 ec 18          	sub    $0x18,%rsp
  4023a6:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4023ad:	00 00 
  4023af:	48 89 84 24 08 40 00 	mov    %rax,0x4008(%rsp)
  4023b6:	00 
  4023b7:	31 c0                	xor    %eax,%eax
  4023b9:	83 3d 70 51 00 00 00 	cmpl   $0x0,0x5170(%rip)        # 407530 <is_checker>
  4023c0:	0f 85 35 01 00 00    	jne    4024fb <notify_server+0x178>
  4023c6:	89 fb                	mov    %edi,%ebx
  4023c8:	81 3d 72 5d 00 00 9c 	cmpl   $0x1f9c,0x5d72(%rip)        # 408144 <gets_cnt>
  4023cf:	1f 00 00 
  4023d2:	0f 8f be 00 00 00    	jg     402496 <notify_server+0x113>
  4023d8:	0f be 05 0a 51 00 00 	movsbl 0x510a(%rip),%eax        # 4074e9 <target_prefix>
  4023df:	83 3d a2 50 00 00 00 	cmpl   $0x0,0x50a2(%rip)        # 407488 <notify>
  4023e6:	0f 84 c5 00 00 00    	je     4024b1 <notify_server+0x12e>
  4023ec:	8b 15 36 51 00 00    	mov    0x5136(%rip),%edx        # 407528 <authkey>
  4023f2:	85 db                	test   %ebx,%ebx
  4023f4:	0f 84 c1 00 00 00    	je     4024bb <notify_server+0x138>
  4023fa:	48 8d 2d 5f 22 00 00 	lea    0x225f(%rip),%rbp        # 404660 <_IO_stdin_used+0x660>
  402401:	48 89 e7             	mov    %rsp,%rdi
  402404:	48 8d 0d 35 51 00 00 	lea    0x5135(%rip),%rcx        # 407540 <gets_buf>
  40240b:	51                   	push   %rcx
  40240c:	56                   	push   %rsi
  40240d:	50                   	push   %rax
  40240e:	52                   	push   %rdx
  40240f:	49 89 e9             	mov    %rbp,%r9
  402412:	44 8b 05 17 4d 00 00 	mov    0x4d17(%rip),%r8d        # 407130 <target_id>
  402419:	48 8d 0d 4a 22 00 00 	lea    0x224a(%rip),%rcx        # 40466a <_IO_stdin_used+0x66a>
  402420:	ba 00 20 00 00       	mov    $0x2000,%edx
  402425:	be 02 00 00 00       	mov    $0x2,%esi
  40242a:	b8 00 00 00 00       	mov    $0x0,%eax
  40242f:	e8 3c f0 ff ff       	call   401470 <__sprintf_chk@plt>
  402434:	48 83 c4 20          	add    $0x20,%rsp
  402438:	83 3d 49 50 00 00 00 	cmpl   $0x0,0x5049(%rip)        # 407488 <notify>
  40243f:	0f 84 d7 00 00 00    	je     40251c <notify_server+0x199>
  402445:	85 db                	test   %ebx,%ebx
  402447:	0f 84 a2 00 00 00    	je     4024ef <notify_server+0x16c>
  40244d:	48 89 e1             	mov    %rsp,%rcx
  402450:	4c 8d 8c 24 00 20 00 	lea    0x2000(%rsp),%r9
  402457:	00 
  402458:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40245e:	48 8b 15 e3 4c 00 00 	mov    0x4ce3(%rip),%rdx        # 407148 <lab>
  402465:	48 8b 35 14 50 00 00 	mov    0x5014(%rip),%rsi        # 407480 <course>
  40246c:	48 8b 3d cd 4c 00 00 	mov    0x4ccd(%rip),%rdi        # 407140 <user_id>
  402473:	e8 a1 11 00 00       	call   403619 <driver_post>
  402478:	85 c0                	test   %eax,%eax
  40247a:	78 4b                	js     4024c7 <notify_server+0x144>
  40247c:	48 8d 3d 2d 1e 00 00 	lea    0x1e2d(%rip),%rdi        # 4042b0 <_IO_stdin_used+0x2b0>
  402483:	e8 28 ee ff ff       	call   4012b0 <puts@plt>
  402488:	48 8d 3d 03 22 00 00 	lea    0x2203(%rip),%rdi        # 404692 <_IO_stdin_used+0x692>
  40248f:	e8 1c ee ff ff       	call   4012b0 <puts@plt>
  402494:	eb 65                	jmp    4024fb <notify_server+0x178>
  402496:	48 8d 35 e3 1d 00 00 	lea    0x1de3(%rip),%rsi        # 404280 <_IO_stdin_used+0x280>
  40249d:	bf 02 00 00 00       	mov    $0x2,%edi
  4024a2:	e8 29 ef ff ff       	call   4013d0 <__printf_chk@plt>
  4024a7:	bf 01 00 00 00       	mov    $0x1,%edi
  4024ac:	e8 7f ef ff ff       	call   401430 <exit@plt>
  4024b1:	ba ff ff ff ff       	mov    $0xffffffff,%edx
  4024b6:	e9 37 ff ff ff       	jmp    4023f2 <notify_server+0x6f>
  4024bb:	48 8d 2d a3 21 00 00 	lea    0x21a3(%rip),%rbp        # 404665 <_IO_stdin_used+0x665>
  4024c2:	e9 3a ff ff ff       	jmp    402401 <notify_server+0x7e>
  4024c7:	48 8d 94 24 00 20 00 	lea    0x2000(%rsp),%rdx
  4024ce:	00 
  4024cf:	48 8d 35 b0 21 00 00 	lea    0x21b0(%rip),%rsi        # 404686 <_IO_stdin_used+0x686>
  4024d6:	bf 02 00 00 00       	mov    $0x2,%edi
  4024db:	b8 00 00 00 00       	mov    $0x0,%eax
  4024e0:	e8 eb ee ff ff       	call   4013d0 <__printf_chk@plt>
  4024e5:	bf 01 00 00 00       	mov    $0x1,%edi
  4024ea:	e8 41 ef ff ff       	call   401430 <exit@plt>
  4024ef:	48 8d 3d a6 21 00 00 	lea    0x21a6(%rip),%rdi        # 40469c <_IO_stdin_used+0x69c>
  4024f6:	e8 b5 ed ff ff       	call   4012b0 <puts@plt>
  4024fb:	48 8b 84 24 08 40 00 	mov    0x4008(%rsp),%rax
  402502:	00 
  402503:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  40250a:	00 00 
  40250c:	0f 85 98 00 00 00    	jne    4025aa <notify_server+0x227>
  402512:	48 81 c4 18 40 00 00 	add    $0x4018,%rsp
  402519:	5b                   	pop    %rbx
  40251a:	5d                   	pop    %rbp
  40251b:	c3                   	ret
  40251c:	48 89 ea             	mov    %rbp,%rdx
  40251f:	48 8d 35 c2 1d 00 00 	lea    0x1dc2(%rip),%rsi        # 4042e8 <_IO_stdin_used+0x2e8>
  402526:	bf 02 00 00 00       	mov    $0x2,%edi
  40252b:	b8 00 00 00 00       	mov    $0x0,%eax
  402530:	e8 9b ee ff ff       	call   4013d0 <__printf_chk@plt>
  402535:	48 8b 15 04 4c 00 00 	mov    0x4c04(%rip),%rdx        # 407140 <user_id>
  40253c:	48 8d 35 60 21 00 00 	lea    0x2160(%rip),%rsi        # 4046a3 <_IO_stdin_used+0x6a3>
  402543:	bf 02 00 00 00       	mov    $0x2,%edi
  402548:	b8 00 00 00 00       	mov    $0x0,%eax
  40254d:	e8 7e ee ff ff       	call   4013d0 <__printf_chk@plt>
  402552:	48 8b 15 27 4f 00 00 	mov    0x4f27(%rip),%rdx        # 407480 <course>
  402559:	48 8d 35 50 21 00 00 	lea    0x2150(%rip),%rsi        # 4046b0 <_IO_stdin_used+0x6b0>
  402560:	bf 02 00 00 00       	mov    $0x2,%edi
  402565:	b8 00 00 00 00       	mov    $0x0,%eax
  40256a:	e8 61 ee ff ff       	call   4013d0 <__printf_chk@plt>
  40256f:	48 8b 15 d2 4b 00 00 	mov    0x4bd2(%rip),%rdx        # 407148 <lab>
  402576:	48 8d 35 3f 21 00 00 	lea    0x213f(%rip),%rsi        # 4046bc <_IO_stdin_used+0x6bc>
  40257d:	bf 02 00 00 00       	mov    $0x2,%edi
  402582:	b8 00 00 00 00       	mov    $0x0,%eax
  402587:	e8 44 ee ff ff       	call   4013d0 <__printf_chk@plt>
  40258c:	48 89 e2             	mov    %rsp,%rdx
  40258f:	48 8d 35 2f 21 00 00 	lea    0x212f(%rip),%rsi        # 4046c5 <_IO_stdin_used+0x6c5>
  402596:	bf 02 00 00 00       	mov    $0x2,%edi
  40259b:	b8 00 00 00 00       	mov    $0x0,%eax
  4025a0:	e8 2b ee ff ff       	call   4013d0 <__printf_chk@plt>
  4025a5:	e9 51 ff ff ff       	jmp    4024fb <notify_server+0x178>
  4025aa:	e8 31 ed ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004025af <validate>:
  4025af:	f3 0f 1e fa          	endbr64
  4025b3:	53                   	push   %rbx
  4025b4:	89 fb                	mov    %edi,%ebx
  4025b6:	83 3d 73 4f 00 00 00 	cmpl   $0x0,0x4f73(%rip)        # 407530 <is_checker>
  4025bd:	74 72                	je     402631 <validate+0x82>
  4025bf:	39 3d 5f 4f 00 00    	cmp    %edi,0x4f5f(%rip)        # 407524 <vlevel>
  4025c5:	75 32                	jne    4025f9 <validate+0x4a>
  4025c7:	8b 15 53 4f 00 00    	mov    0x4f53(%rip),%edx        # 407520 <check_level>
  4025cd:	39 fa                	cmp    %edi,%edx
  4025cf:	75 3e                	jne    40260f <validate+0x60>
  4025d1:	0f be 15 11 4f 00 00 	movsbl 0x4f11(%rip),%edx        # 4074e9 <target_prefix>
  4025d8:	4c 8d 05 61 4f 00 00 	lea    0x4f61(%rip),%r8        # 407540 <gets_buf>
  4025df:	89 f9                	mov    %edi,%ecx
  4025e1:	48 8d 35 07 21 00 00 	lea    0x2107(%rip),%rsi        # 4046ef <_IO_stdin_used+0x6ef>
  4025e8:	bf 02 00 00 00       	mov    $0x2,%edi
  4025ed:	b8 00 00 00 00       	mov    $0x0,%eax
  4025f2:	e8 d9 ed ff ff       	call   4013d0 <__printf_chk@plt>
  4025f7:	5b                   	pop    %rbx
  4025f8:	c3                   	ret
  4025f9:	48 8d 3d d1 20 00 00 	lea    0x20d1(%rip),%rdi        # 4046d1 <_IO_stdin_used+0x6d1>
  402600:	e8 ab ec ff ff       	call   4012b0 <puts@plt>
  402605:	b8 00 00 00 00       	mov    $0x0,%eax
  40260a:	e8 e0 fc ff ff       	call   4022ef <check_fail>
  40260f:	89 f9                	mov    %edi,%ecx
  402611:	48 8d 35 f8 1c 00 00 	lea    0x1cf8(%rip),%rsi        # 404310 <_IO_stdin_used+0x310>
  402618:	bf 02 00 00 00       	mov    $0x2,%edi
  40261d:	b8 00 00 00 00       	mov    $0x0,%eax
  402622:	e8 a9 ed ff ff       	call   4013d0 <__printf_chk@plt>
  402627:	b8 00 00 00 00       	mov    $0x0,%eax
  40262c:	e8 be fc ff ff       	call   4022ef <check_fail>
  402631:	39 3d ed 4e 00 00    	cmp    %edi,0x4eed(%rip)        # 407524 <vlevel>
  402637:	74 1a                	je     402653 <validate+0xa4>
  402639:	48 8d 3d 91 20 00 00 	lea    0x2091(%rip),%rdi        # 4046d1 <_IO_stdin_used+0x6d1>
  402640:	e8 6b ec ff ff       	call   4012b0 <puts@plt>
  402645:	89 de                	mov    %ebx,%esi
  402647:	bf 00 00 00 00       	mov    $0x0,%edi
  40264c:	e8 32 fd ff ff       	call   402383 <notify_server>
  402651:	eb a4                	jmp    4025f7 <validate+0x48>
  402653:	0f be 0d 8f 4e 00 00 	movsbl 0x4e8f(%rip),%ecx        # 4074e9 <target_prefix>
  40265a:	89 fa                	mov    %edi,%edx
  40265c:	48 8d 35 d5 1c 00 00 	lea    0x1cd5(%rip),%rsi        # 404338 <_IO_stdin_used+0x338>
  402663:	bf 02 00 00 00       	mov    $0x2,%edi
  402668:	b8 00 00 00 00       	mov    $0x0,%eax
  40266d:	e8 5e ed ff ff       	call   4013d0 <__printf_chk@plt>
  402672:	89 de                	mov    %ebx,%esi
  402674:	bf 01 00 00 00       	mov    $0x1,%edi
  402679:	e8 05 fd ff ff       	call   402383 <notify_server>
  40267e:	e9 74 ff ff ff       	jmp    4025f7 <validate+0x48>

0000000000402683 <fail>:
  402683:	f3 0f 1e fa          	endbr64
  402687:	48 83 ec 08          	sub    $0x8,%rsp
  40268b:	83 3d 9e 4e 00 00 00 	cmpl   $0x0,0x4e9e(%rip)        # 407530 <is_checker>
  402692:	75 11                	jne    4026a5 <fail+0x22>
  402694:	89 fe                	mov    %edi,%esi
  402696:	bf 00 00 00 00       	mov    $0x0,%edi
  40269b:	e8 e3 fc ff ff       	call   402383 <notify_server>
  4026a0:	48 83 c4 08          	add    $0x8,%rsp
  4026a4:	c3                   	ret
  4026a5:	b8 00 00 00 00       	mov    $0x0,%eax
  4026aa:	e8 40 fc ff ff       	call   4022ef <check_fail>

00000000004026af <bushandler>:
  4026af:	f3 0f 1e fa          	endbr64
  4026b3:	50                   	push   %rax
  4026b4:	58                   	pop    %rax
  4026b5:	48 83 ec 08          	sub    $0x8,%rsp
  4026b9:	83 3d 70 4e 00 00 00 	cmpl   $0x0,0x4e70(%rip)        # 407530 <is_checker>
  4026c0:	74 16                	je     4026d8 <bushandler+0x29>
  4026c2:	48 8d 3d 3b 20 00 00 	lea    0x203b(%rip),%rdi        # 404704 <_IO_stdin_used+0x704>
  4026c9:	e8 e2 eb ff ff       	call   4012b0 <puts@plt>
  4026ce:	b8 00 00 00 00       	mov    $0x0,%eax
  4026d3:	e8 17 fc ff ff       	call   4022ef <check_fail>
  4026d8:	48 8d 3d 91 1c 00 00 	lea    0x1c91(%rip),%rdi        # 404370 <_IO_stdin_used+0x370>
  4026df:	e8 cc eb ff ff       	call   4012b0 <puts@plt>
  4026e4:	48 8d 3d 23 20 00 00 	lea    0x2023(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  4026eb:	e8 c0 eb ff ff       	call   4012b0 <puts@plt>
  4026f0:	be 00 00 00 00       	mov    $0x0,%esi
  4026f5:	bf 00 00 00 00       	mov    $0x0,%edi
  4026fa:	e8 84 fc ff ff       	call   402383 <notify_server>
  4026ff:	bf 01 00 00 00       	mov    $0x1,%edi
  402704:	e8 27 ed ff ff       	call   401430 <exit@plt>

0000000000402709 <seghandler>:
  402709:	f3 0f 1e fa          	endbr64
  40270d:	50                   	push   %rax
  40270e:	58                   	pop    %rax
  40270f:	48 83 ec 08          	sub    $0x8,%rsp
  402713:	83 3d 16 4e 00 00 00 	cmpl   $0x0,0x4e16(%rip)        # 407530 <is_checker>
  40271a:	74 16                	je     402732 <seghandler+0x29>
  40271c:	48 8d 3d 01 20 00 00 	lea    0x2001(%rip),%rdi        # 404724 <_IO_stdin_used+0x724>
  402723:	e8 88 eb ff ff       	call   4012b0 <puts@plt>
  402728:	b8 00 00 00 00       	mov    $0x0,%eax
  40272d:	e8 bd fb ff ff       	call   4022ef <check_fail>
  402732:	48 8d 3d 57 1c 00 00 	lea    0x1c57(%rip),%rdi        # 404390 <_IO_stdin_used+0x390>
  402739:	e8 72 eb ff ff       	call   4012b0 <puts@plt>
  40273e:	48 8d 3d c9 1f 00 00 	lea    0x1fc9(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  402745:	e8 66 eb ff ff       	call   4012b0 <puts@plt>
  40274a:	be 00 00 00 00       	mov    $0x0,%esi
  40274f:	bf 00 00 00 00       	mov    $0x0,%edi
  402754:	e8 2a fc ff ff       	call   402383 <notify_server>
  402759:	bf 01 00 00 00       	mov    $0x1,%edi
  40275e:	e8 cd ec ff ff       	call   401430 <exit@plt>

0000000000402763 <illegalhandler>:
  402763:	f3 0f 1e fa          	endbr64
  402767:	50                   	push   %rax
  402768:	58                   	pop    %rax
  402769:	48 83 ec 08          	sub    $0x8,%rsp
  40276d:	83 3d bc 4d 00 00 00 	cmpl   $0x0,0x4dbc(%rip)        # 407530 <is_checker>
  402774:	74 16                	je     40278c <illegalhandler+0x29>
  402776:	48 8d 3d ba 1f 00 00 	lea    0x1fba(%rip),%rdi        # 404737 <_IO_stdin_used+0x737>
  40277d:	e8 2e eb ff ff       	call   4012b0 <puts@plt>
  402782:	b8 00 00 00 00       	mov    $0x0,%eax
  402787:	e8 63 fb ff ff       	call   4022ef <check_fail>
  40278c:	48 8d 3d 25 1c 00 00 	lea    0x1c25(%rip),%rdi        # 4043b8 <_IO_stdin_used+0x3b8>
  402793:	e8 18 eb ff ff       	call   4012b0 <puts@plt>
  402798:	48 8d 3d 6f 1f 00 00 	lea    0x1f6f(%rip),%rdi        # 40470e <_IO_stdin_used+0x70e>
  40279f:	e8 0c eb ff ff       	call   4012b0 <puts@plt>
  4027a4:	be 00 00 00 00       	mov    $0x0,%esi
  4027a9:	bf 00 00 00 00       	mov    $0x0,%edi
  4027ae:	e8 d0 fb ff ff       	call   402383 <notify_server>
  4027b3:	bf 01 00 00 00       	mov    $0x1,%edi
  4027b8:	e8 73 ec ff ff       	call   401430 <exit@plt>

00000000004027bd <sigalrmhandler>:
  4027bd:	f3 0f 1e fa          	endbr64
  4027c1:	50                   	push   %rax
  4027c2:	58                   	pop    %rax
  4027c3:	48 83 ec 08          	sub    $0x8,%rsp
  4027c7:	83 3d 62 4d 00 00 00 	cmpl   $0x0,0x4d62(%rip)        # 407530 <is_checker>
  4027ce:	74 16                	je     4027e6 <sigalrmhandler+0x29>
  4027d0:	48 8d 3d 74 1f 00 00 	lea    0x1f74(%rip),%rdi        # 40474b <_IO_stdin_used+0x74b>
  4027d7:	e8 d4 ea ff ff       	call   4012b0 <puts@plt>
  4027dc:	b8 00 00 00 00       	mov    $0x0,%eax
  4027e1:	e8 09 fb ff ff       	call   4022ef <check_fail>
  4027e6:	ba 05 00 00 00       	mov    $0x5,%edx
  4027eb:	48 8d 35 f6 1b 00 00 	lea    0x1bf6(%rip),%rsi        # 4043e8 <_IO_stdin_used+0x3e8>
  4027f2:	bf 02 00 00 00       	mov    $0x2,%edi
  4027f7:	b8 00 00 00 00       	mov    $0x0,%eax
  4027fc:	e8 cf eb ff ff       	call   4013d0 <__printf_chk@plt>
  402801:	be 00 00 00 00       	mov    $0x0,%esi
  402806:	bf 00 00 00 00       	mov    $0x0,%edi
  40280b:	e8 73 fb ff ff       	call   402383 <notify_server>
  402810:	bf 01 00 00 00       	mov    $0x1,%edi
  402815:	e8 16 ec ff ff       	call   401430 <exit@plt>

000000000040281a <launch>:
  40281a:	f3 0f 1e fa          	endbr64
  40281e:	55                   	push   %rbp
  40281f:	48 89 e5             	mov    %rsp,%rbp
  402822:	48 83 ec 10          	sub    $0x10,%rsp
  402826:	48 89 fa             	mov    %rdi,%rdx
  402829:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402830:	00 00 
  402832:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  402836:	31 c0                	xor    %eax,%eax
  402838:	48 8d 47 17          	lea    0x17(%rdi),%rax
  40283c:	48 89 c6             	mov    %rax,%rsi
  40283f:	48 83 e6 f0          	and    $0xfffffffffffffff0,%rsi
  402843:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
  402849:	48 89 e1             	mov    %rsp,%rcx
  40284c:	48 29 c1             	sub    %rax,%rcx
  40284f:	48 39 cc             	cmp    %rcx,%rsp
  402852:	74 12                	je     402866 <launch+0x4c>
  402854:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  40285b:	48 83 8c 24 f8 0f 00 	orq    $0x0,0xff8(%rsp)
  402862:	00 00 
  402864:	eb e9                	jmp    40284f <launch+0x35>
  402866:	48 89 f0             	mov    %rsi,%rax
  402869:	25 ff 0f 00 00       	and    $0xfff,%eax
  40286e:	48 29 c4             	sub    %rax,%rsp
  402871:	48 85 c0             	test   %rax,%rax
  402874:	74 06                	je     40287c <launch+0x62>
  402876:	48 83 4c 04 f8 00    	orq    $0x0,-0x8(%rsp,%rax,1)
  40287c:	48 8d 7c 24 0f       	lea    0xf(%rsp),%rdi
  402881:	48 83 e7 f0          	and    $0xfffffffffffffff0,%rdi
  402885:	48 89 d1             	mov    %rdx,%rcx
  402888:	be f4 00 00 00       	mov    $0xf4,%esi
  40288d:	e8 8e eb ff ff       	call   401420 <__memset_chk@plt>
  402892:	48 8b 05 07 4c 00 00 	mov    0x4c07(%rip),%rax        # 4074a0 <stdin@GLIBC_2.2.5>
  402899:	48 39 05 78 4c 00 00 	cmp    %rax,0x4c78(%rip)        # 407518 <infile>
  4028a0:	74 3a                	je     4028dc <launch+0xc2>
  4028a2:	c7 05 78 4c 00 00 00 	movl   $0x0,0x4c78(%rip)        # 407524 <vlevel>
  4028a9:	00 00 00 
  4028ac:	b8 00 00 00 00       	mov    $0x0,%eax
  4028b1:	e8 c9 f7 ff ff       	call   40207f <test>
  4028b6:	83 3d 73 4c 00 00 00 	cmpl   $0x0,0x4c73(%rip)        # 407530 <is_checker>
  4028bd:	75 35                	jne    4028f4 <launch+0xda>
  4028bf:	48 8d 3d a5 1e 00 00 	lea    0x1ea5(%rip),%rdi        # 40476b <_IO_stdin_used+0x76b>
  4028c6:	e8 e5 e9 ff ff       	call   4012b0 <puts@plt>
  4028cb:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4028cf:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4028d6:	00 00 
  4028d8:	75 30                	jne    40290a <launch+0xf0>
  4028da:	c9                   	leave
  4028db:	c3                   	ret
  4028dc:	48 8d 35 70 1e 00 00 	lea    0x1e70(%rip),%rsi        # 404753 <_IO_stdin_used+0x753>
  4028e3:	bf 02 00 00 00       	mov    $0x2,%edi
  4028e8:	b8 00 00 00 00       	mov    $0x0,%eax
  4028ed:	e8 de ea ff ff       	call   4013d0 <__printf_chk@plt>
  4028f2:	eb ae                	jmp    4028a2 <launch+0x88>
  4028f4:	48 8d 3d 65 1e 00 00 	lea    0x1e65(%rip),%rdi        # 404760 <_IO_stdin_used+0x760>
  4028fb:	e8 b0 e9 ff ff       	call   4012b0 <puts@plt>
  402900:	b8 00 00 00 00       	mov    $0x0,%eax
  402905:	e8 e5 f9 ff ff       	call   4022ef <check_fail>
  40290a:	e8 d1 e9 ff ff       	call   4012e0 <__stack_chk_fail@plt>

000000000040290f <stable_launch>:
  40290f:	f3 0f 1e fa          	endbr64
  402913:	53                   	push   %rbx
  402914:	48 89 3d f5 4b 00 00 	mov    %rdi,0x4bf5(%rip)        # 407510 <global_offset>
  40291b:	41 b9 00 00 00 00    	mov    $0x0,%r9d
  402921:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  402927:	b9 32 01 00 00       	mov    $0x132,%ecx
  40292c:	ba 07 00 00 00       	mov    $0x7,%edx
  402931:	be 00 00 10 00       	mov    $0x100000,%esi
  402936:	bf 00 60 58 55       	mov    $0x55586000,%edi
  40293b:	e8 b0 e9 ff ff       	call   4012f0 <mmap@plt>
  402940:	48 89 c3             	mov    %rax,%rbx
  402943:	48 3d 00 60 58 55    	cmp    $0x55586000,%rax
  402949:	75 43                	jne    40298e <stable_launch+0x7f>
  40294b:	48 8d 90 f8 ff 0f 00 	lea    0xffff8(%rax),%rdx
  402952:	48 89 15 af 4b 00 00 	mov    %rdx,0x4baf(%rip)        # 407508 <stack_top>
  402959:	48 89 e0             	mov    %rsp,%rax
  40295c:	48 89 d4             	mov    %rdx,%rsp
  40295f:	48 89 c2             	mov    %rax,%rdx
  402962:	48 89 15 97 4b 00 00 	mov    %rdx,0x4b97(%rip)        # 407500 <global_save_stack>
  402969:	48 8b 3d a0 4b 00 00 	mov    0x4ba0(%rip),%rdi        # 407510 <global_offset>
  402970:	e8 a5 fe ff ff       	call   40281a <launch>
  402975:	48 8b 05 84 4b 00 00 	mov    0x4b84(%rip),%rax        # 407500 <global_save_stack>
  40297c:	48 89 c4             	mov    %rax,%rsp
  40297f:	be 00 00 10 00       	mov    $0x100000,%esi
  402984:	48 89 df             	mov    %rbx,%rdi
  402987:	e8 34 ea ff ff       	call   4013c0 <munmap@plt>
  40298c:	5b                   	pop    %rbx
  40298d:	c3                   	ret
  40298e:	be 00 00 10 00       	mov    $0x100000,%esi
  402993:	48 89 c7             	mov    %rax,%rdi
  402996:	e8 25 ea ff ff       	call   4013c0 <munmap@plt>
  40299b:	b9 00 60 58 55       	mov    $0x55586000,%ecx
  4029a0:	48 8d 15 79 1a 00 00 	lea    0x1a79(%rip),%rdx        # 404420 <_IO_stdin_used+0x420>
  4029a7:	be 02 00 00 00       	mov    $0x2,%esi
  4029ac:	48 8b 3d 2d 4b 00 00 	mov    0x4b2d(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  4029b3:	b8 00 00 00 00       	mov    $0x0,%eax
  4029b8:	e8 93 ea ff ff       	call   401450 <__fprintf_chk@plt>
  4029bd:	bf 01 00 00 00       	mov    $0x1,%edi
  4029c2:	e8 69 ea ff ff       	call   401430 <exit@plt>

00000000004029c7 <rio_readinitb>:
  4029c7:	89 37                	mov    %esi,(%rdi)
  4029c9:	c7 47 04 00 00 00 00 	movl   $0x0,0x4(%rdi)
  4029d0:	48 8d 47 10          	lea    0x10(%rdi),%rax
  4029d4:	48 89 47 08          	mov    %rax,0x8(%rdi)
  4029d8:	c3                   	ret

00000000004029d9 <sigalrm_handler>:
  4029d9:	f3 0f 1e fa          	endbr64
  4029dd:	50                   	push   %rax
  4029de:	58                   	pop    %rax
  4029df:	48 83 ec 08          	sub    $0x8,%rsp
  4029e3:	b9 00 00 00 00       	mov    $0x0,%ecx
  4029e8:	48 8d 15 59 1a 00 00 	lea    0x1a59(%rip),%rdx        # 404448 <_IO_stdin_used+0x448>
  4029ef:	be 02 00 00 00       	mov    $0x2,%esi
  4029f4:	48 8b 3d e5 4a 00 00 	mov    0x4ae5(%rip),%rdi        # 4074e0 <stderr@GLIBC_2.2.5>
  4029fb:	b8 00 00 00 00       	mov    $0x0,%eax
  402a00:	e8 4b ea ff ff       	call   401450 <__fprintf_chk@plt>
  402a05:	bf 01 00 00 00       	mov    $0x1,%edi
  402a0a:	e8 21 ea ff ff       	call   401430 <exit@plt>

0000000000402a0f <rio_writen>:
  402a0f:	41 55                	push   %r13
  402a11:	41 54                	push   %r12
  402a13:	55                   	push   %rbp
  402a14:	53                   	push   %rbx
  402a15:	48 83 ec 08          	sub    $0x8,%rsp
  402a19:	41 89 fc             	mov    %edi,%r12d
  402a1c:	48 89 f5             	mov    %rsi,%rbp
  402a1f:	49 89 d5             	mov    %rdx,%r13
  402a22:	48 89 d3             	mov    %rdx,%rbx
  402a25:	eb 06                	jmp    402a2d <rio_writen+0x1e>
  402a27:	48 29 c3             	sub    %rax,%rbx
  402a2a:	48 01 c5             	add    %rax,%rbp
  402a2d:	48 85 db             	test   %rbx,%rbx
  402a30:	74 24                	je     402a56 <rio_writen+0x47>
  402a32:	48 89 da             	mov    %rbx,%rdx
  402a35:	48 89 ee             	mov    %rbp,%rsi
  402a38:	44 89 e7             	mov    %r12d,%edi
  402a3b:	e8 80 e8 ff ff       	call   4012c0 <write@plt>
  402a40:	48 85 c0             	test   %rax,%rax
  402a43:	7f e2                	jg     402a27 <rio_writen+0x18>
  402a45:	e8 26 e8 ff ff       	call   401270 <__errno_location@plt>
  402a4a:	83 38 04             	cmpl   $0x4,(%rax)
  402a4d:	75 15                	jne    402a64 <rio_writen+0x55>
  402a4f:	b8 00 00 00 00       	mov    $0x0,%eax
  402a54:	eb d1                	jmp    402a27 <rio_writen+0x18>
  402a56:	4c 89 e8             	mov    %r13,%rax
  402a59:	48 83 c4 08          	add    $0x8,%rsp
  402a5d:	5b                   	pop    %rbx
  402a5e:	5d                   	pop    %rbp
  402a5f:	41 5c                	pop    %r12
  402a61:	41 5d                	pop    %r13
  402a63:	c3                   	ret
  402a64:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402a6b:	eb ec                	jmp    402a59 <rio_writen+0x4a>

0000000000402a6d <rio_read>:
  402a6d:	41 55                	push   %r13
  402a6f:	41 54                	push   %r12
  402a71:	55                   	push   %rbp
  402a72:	53                   	push   %rbx
  402a73:	48 83 ec 08          	sub    $0x8,%rsp
  402a77:	48 89 fb             	mov    %rdi,%rbx
  402a7a:	49 89 f5             	mov    %rsi,%r13
  402a7d:	49 89 d4             	mov    %rdx,%r12
  402a80:	eb 0a                	jmp    402a8c <rio_read+0x1f>
  402a82:	e8 e9 e7 ff ff       	call   401270 <__errno_location@plt>
  402a87:	83 38 04             	cmpl   $0x4,(%rax)
  402a8a:	75 5f                	jne    402aeb <rio_read+0x7e>
  402a8c:	8b 6b 04             	mov    0x4(%rbx),%ebp
  402a8f:	85 ed                	test   %ebp,%ebp
  402a91:	7f 22                	jg     402ab5 <rio_read+0x48>
  402a93:	48 8d 6b 10          	lea    0x10(%rbx),%rbp
  402a97:	8b 3b                	mov    (%rbx),%edi
  402a99:	ba 00 20 00 00       	mov    $0x2000,%edx
  402a9e:	48 89 ee             	mov    %rbp,%rsi
  402aa1:	e8 7a e8 ff ff       	call   401320 <read@plt>
  402aa6:	89 43 04             	mov    %eax,0x4(%rbx)
  402aa9:	85 c0                	test   %eax,%eax
  402aab:	78 d5                	js     402a82 <rio_read+0x15>
  402aad:	74 45                	je     402af4 <rio_read+0x87>
  402aaf:	48 89 6b 08          	mov    %rbp,0x8(%rbx)
  402ab3:	eb d7                	jmp    402a8c <rio_read+0x1f>
  402ab5:	89 e8                	mov    %ebp,%eax
  402ab7:	4c 39 e0             	cmp    %r12,%rax
  402aba:	72 03                	jb     402abf <rio_read+0x52>
  402abc:	44 89 e5             	mov    %r12d,%ebp
  402abf:	4c 63 e5             	movslq %ebp,%r12
  402ac2:	48 8b 73 08          	mov    0x8(%rbx),%rsi
  402ac6:	4c 89 e2             	mov    %r12,%rdx
  402ac9:	4c 89 ef             	mov    %r13,%rdi
  402acc:	e8 af e8 ff ff       	call   401380 <memcpy@plt>
  402ad1:	4c 01 63 08          	add    %r12,0x8(%rbx)
  402ad5:	8b 43 04             	mov    0x4(%rbx),%eax
  402ad8:	29 e8                	sub    %ebp,%eax
  402ada:	89 43 04             	mov    %eax,0x4(%rbx)
  402add:	4c 89 e0             	mov    %r12,%rax
  402ae0:	48 83 c4 08          	add    $0x8,%rsp
  402ae4:	5b                   	pop    %rbx
  402ae5:	5d                   	pop    %rbp
  402ae6:	41 5c                	pop    %r12
  402ae8:	41 5d                	pop    %r13
  402aea:	c3                   	ret
  402aeb:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402af2:	eb ec                	jmp    402ae0 <rio_read+0x73>
  402af4:	b8 00 00 00 00       	mov    $0x0,%eax
  402af9:	eb e5                	jmp    402ae0 <rio_read+0x73>

0000000000402afb <rio_readlineb>:
  402afb:	41 55                	push   %r13
  402afd:	41 54                	push   %r12
  402aff:	55                   	push   %rbp
  402b00:	53                   	push   %rbx
  402b01:	48 83 ec 18          	sub    $0x18,%rsp
  402b05:	49 89 fd             	mov    %rdi,%r13
  402b08:	48 89 f5             	mov    %rsi,%rbp
  402b0b:	49 89 d4             	mov    %rdx,%r12
  402b0e:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402b15:	00 00 
  402b17:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  402b1c:	31 c0                	xor    %eax,%eax
  402b1e:	bb 01 00 00 00       	mov    $0x1,%ebx
  402b23:	eb 18                	jmp    402b3d <rio_readlineb+0x42>
  402b25:	85 c0                	test   %eax,%eax
  402b27:	75 65                	jne    402b8e <rio_readlineb+0x93>
  402b29:	48 83 fb 01          	cmp    $0x1,%rbx
  402b2d:	75 3d                	jne    402b6c <rio_readlineb+0x71>
  402b2f:	b8 00 00 00 00       	mov    $0x0,%eax
  402b34:	eb 3d                	jmp    402b73 <rio_readlineb+0x78>
  402b36:	48 83 c3 01          	add    $0x1,%rbx
  402b3a:	48 89 d5             	mov    %rdx,%rbp
  402b3d:	4c 39 e3             	cmp    %r12,%rbx
  402b40:	73 2a                	jae    402b6c <rio_readlineb+0x71>
  402b42:	48 8d 74 24 07       	lea    0x7(%rsp),%rsi
  402b47:	ba 01 00 00 00       	mov    $0x1,%edx
  402b4c:	4c 89 ef             	mov    %r13,%rdi
  402b4f:	e8 19 ff ff ff       	call   402a6d <rio_read>
  402b54:	83 f8 01             	cmp    $0x1,%eax
  402b57:	75 cc                	jne    402b25 <rio_readlineb+0x2a>
  402b59:	48 8d 55 01          	lea    0x1(%rbp),%rdx
  402b5d:	0f b6 44 24 07       	movzbl 0x7(%rsp),%eax
  402b62:	88 45 00             	mov    %al,0x0(%rbp)
  402b65:	3c 0a                	cmp    $0xa,%al
  402b67:	75 cd                	jne    402b36 <rio_readlineb+0x3b>
  402b69:	48 89 d5             	mov    %rdx,%rbp
  402b6c:	c6 45 00 00          	movb   $0x0,0x0(%rbp)
  402b70:	48 89 d8             	mov    %rbx,%rax
  402b73:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402b78:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402b7f:	00 00 
  402b81:	75 14                	jne    402b97 <rio_readlineb+0x9c>
  402b83:	48 83 c4 18          	add    $0x18,%rsp
  402b87:	5b                   	pop    %rbx
  402b88:	5d                   	pop    %rbp
  402b89:	41 5c                	pop    %r12
  402b8b:	41 5d                	pop    %r13
  402b8d:	c3                   	ret
  402b8e:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
  402b95:	eb dc                	jmp    402b73 <rio_readlineb+0x78>
  402b97:	e8 44 e7 ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000402b9c <urlencode>:
  402b9c:	41 54                	push   %r12
  402b9e:	55                   	push   %rbp
  402b9f:	53                   	push   %rbx
  402ba0:	48 83 ec 10          	sub    $0x10,%rsp
  402ba4:	48 89 fb             	mov    %rdi,%rbx
  402ba7:	48 89 f5             	mov    %rsi,%rbp
  402baa:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402bb1:	00 00 
  402bb3:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
  402bb8:	31 c0                	xor    %eax,%eax
  402bba:	e8 11 e7 ff ff       	call   4012d0 <strlen@plt>
  402bbf:	eb 0f                	jmp    402bd0 <urlencode+0x34>
  402bc1:	44 88 45 00          	mov    %r8b,0x0(%rbp)
  402bc5:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402bc9:	48 83 c3 01          	add    $0x1,%rbx
  402bcd:	44 89 e0             	mov    %r12d,%eax
  402bd0:	44 8d 60 ff          	lea    -0x1(%rax),%r12d
  402bd4:	85 c0                	test   %eax,%eax
  402bd6:	0f 84 a8 00 00 00    	je     402c84 <urlencode+0xe8>
  402bdc:	44 0f b6 03          	movzbl (%rbx),%r8d
  402be0:	41 80 f8 2a          	cmp    $0x2a,%r8b
  402be4:	0f 94 c0             	sete   %al
  402be7:	41 80 f8 2d          	cmp    $0x2d,%r8b
  402beb:	0f 94 c2             	sete   %dl
  402bee:	08 d0                	or     %dl,%al
  402bf0:	75 cf                	jne    402bc1 <urlencode+0x25>
  402bf2:	41 80 f8 2e          	cmp    $0x2e,%r8b
  402bf6:	74 c9                	je     402bc1 <urlencode+0x25>
  402bf8:	41 80 f8 5f          	cmp    $0x5f,%r8b
  402bfc:	74 c3                	je     402bc1 <urlencode+0x25>
  402bfe:	41 8d 40 d0          	lea    -0x30(%r8),%eax
  402c02:	3c 09                	cmp    $0x9,%al
  402c04:	76 bb                	jbe    402bc1 <urlencode+0x25>
  402c06:	41 8d 40 bf          	lea    -0x41(%r8),%eax
  402c0a:	3c 19                	cmp    $0x19,%al
  402c0c:	76 b3                	jbe    402bc1 <urlencode+0x25>
  402c0e:	41 8d 40 9f          	lea    -0x61(%r8),%eax
  402c12:	3c 19                	cmp    $0x19,%al
  402c14:	76 ab                	jbe    402bc1 <urlencode+0x25>
  402c16:	41 80 f8 20          	cmp    $0x20,%r8b
  402c1a:	74 56                	je     402c72 <urlencode+0xd6>
  402c1c:	41 8d 40 e0          	lea    -0x20(%r8),%eax
  402c20:	3c 5f                	cmp    $0x5f,%al
  402c22:	0f 96 c0             	setbe  %al
  402c25:	41 80 f8 09          	cmp    $0x9,%r8b
  402c29:	0f 94 c2             	sete   %dl
  402c2c:	08 d0                	or     %dl,%al
  402c2e:	74 4f                	je     402c7f <urlencode+0xe3>
  402c30:	48 89 e7             	mov    %rsp,%rdi
  402c33:	45 0f b6 c0          	movzbl %r8b,%r8d
  402c37:	48 8d 0d 3b 1b 00 00 	lea    0x1b3b(%rip),%rcx        # 404779 <_IO_stdin_used+0x779>
  402c3e:	ba 08 00 00 00       	mov    $0x8,%edx
  402c43:	be 02 00 00 00       	mov    $0x2,%esi
  402c48:	b8 00 00 00 00       	mov    $0x0,%eax
  402c4d:	e8 1e e8 ff ff       	call   401470 <__sprintf_chk@plt>
  402c52:	0f b6 04 24          	movzbl (%rsp),%eax
  402c56:	88 45 00             	mov    %al,0x0(%rbp)
  402c59:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
  402c5e:	88 45 01             	mov    %al,0x1(%rbp)
  402c61:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
  402c66:	88 45 02             	mov    %al,0x2(%rbp)
  402c69:	48 8d 6d 03          	lea    0x3(%rbp),%rbp
  402c6d:	e9 57 ff ff ff       	jmp    402bc9 <urlencode+0x2d>
  402c72:	c6 45 00 2b          	movb   $0x2b,0x0(%rbp)
  402c76:	48 8d 6d 01          	lea    0x1(%rbp),%rbp
  402c7a:	e9 4a ff ff ff       	jmp    402bc9 <urlencode+0x2d>
  402c7f:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402c84:	48 8b 54 24 08       	mov    0x8(%rsp),%rdx
  402c89:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402c90:	00 00 
  402c92:	75 09                	jne    402c9d <urlencode+0x101>
  402c94:	48 83 c4 10          	add    $0x10,%rsp
  402c98:	5b                   	pop    %rbx
  402c99:	5d                   	pop    %rbp
  402c9a:	41 5c                	pop    %r12
  402c9c:	c3                   	ret
  402c9d:	e8 3e e6 ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000402ca2 <submitr>:
  402ca2:	f3 0f 1e fa          	endbr64
  402ca6:	41 57                	push   %r15
  402ca8:	41 56                	push   %r14
  402caa:	41 55                	push   %r13
  402cac:	41 54                	push   %r12
  402cae:	55                   	push   %rbp
  402caf:	53                   	push   %rbx
  402cb0:	4c 8d 9c 24 00 60 ff 	lea    -0xa000(%rsp),%r11
  402cb7:	ff 
  402cb8:	48 81 ec 00 10 00 00 	sub    $0x1000,%rsp
  402cbf:	48 83 0c 24 00       	orq    $0x0,(%rsp)
  402cc4:	4c 39 dc             	cmp    %r11,%rsp
  402cc7:	75 ef                	jne    402cb8 <submitr+0x16>
  402cc9:	48 83 ec 68          	sub    $0x68,%rsp
  402ccd:	48 89 fd             	mov    %rdi,%rbp
  402cd0:	41 89 f7             	mov    %esi,%r15d
  402cd3:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
  402cd8:	48 89 4c 24 10       	mov    %rcx,0x10(%rsp)
  402cdd:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
  402ce2:	4d 89 cc             	mov    %r9,%r12
  402ce5:	4c 8b b4 24 a0 a0 00 	mov    0xa0a0(%rsp),%r14
  402cec:	00 
  402ced:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  402cf4:	00 00 
  402cf6:	48 89 84 24 58 a0 00 	mov    %rax,0xa058(%rsp)
  402cfd:	00 
  402cfe:	31 c0                	xor    %eax,%eax
  402d00:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
  402d07:	00 
  402d08:	ba 00 00 00 00       	mov    $0x0,%edx
  402d0d:	be 01 00 00 00       	mov    $0x1,%esi
  402d12:	bf 02 00 00 00       	mov    $0x2,%edi
  402d17:	e8 64 e7 ff ff       	call   401480 <socket@plt>
  402d1c:	85 c0                	test   %eax,%eax
  402d1e:	0f 88 6a 02 00 00    	js     402f8e <submitr+0x2ec>
  402d24:	89 c3                	mov    %eax,%ebx
  402d26:	48 89 ef             	mov    %rbp,%rdi
  402d29:	e8 22 e6 ff ff       	call   401350 <gethostbyname@plt>
  402d2e:	48 85 c0             	test   %rax,%rax
  402d31:	0f 84 a3 02 00 00    	je     402fda <submitr+0x338>
  402d37:	4c 8d 6c 24 30       	lea    0x30(%rsp),%r13
  402d3c:	66 0f ef c0          	pxor   %xmm0,%xmm0
  402d40:	0f 29 44 24 30       	movaps %xmm0,0x30(%rsp)
  402d45:	66 c7 44 24 30 02 00 	movw   $0x2,0x30(%rsp)
  402d4c:	48 63 50 14          	movslq 0x14(%rax),%rdx
  402d50:	48 8b 40 18          	mov    0x18(%rax),%rax
  402d54:	48 8b 30             	mov    (%rax),%rsi
  402d57:	48 8d 7c 24 34       	lea    0x34(%rsp),%rdi
  402d5c:	b9 0c 00 00 00       	mov    $0xc,%ecx
  402d61:	e8 fa e5 ff ff       	call   401360 <__memmove_chk@plt>
  402d66:	66 41 c1 c7 08       	rol    $0x8,%r15w
  402d6b:	66 44 89 7c 24 32    	mov    %r15w,0x32(%rsp)
  402d71:	ba 10 00 00 00       	mov    $0x10,%edx
  402d76:	4c 89 ee             	mov    %r13,%rsi
  402d79:	89 df                	mov    %ebx,%edi
  402d7b:	e8 c0 e6 ff ff       	call   401440 <connect@plt>
  402d80:	85 c0                	test   %eax,%eax
  402d82:	0f 88 b6 02 00 00    	js     40303e <submitr+0x39c>
  402d88:	4c 89 e7             	mov    %r12,%rdi
  402d8b:	e8 40 e5 ff ff       	call   4012d0 <strlen@plt>
  402d90:	49 89 c5             	mov    %rax,%r13
  402d93:	48 8b 7c 24 08       	mov    0x8(%rsp),%rdi
  402d98:	e8 33 e5 ff ff       	call   4012d0 <strlen@plt>
  402d9d:	49 89 c7             	mov    %rax,%r15
  402da0:	48 8b 7c 24 10       	mov    0x10(%rsp),%rdi
  402da5:	e8 26 e5 ff ff       	call   4012d0 <strlen@plt>
  402daa:	49 01 c7             	add    %rax,%r15
  402dad:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  402db2:	e8 19 e5 ff ff       	call   4012d0 <strlen@plt>
  402db7:	49 01 c7             	add    %rax,%r15
  402dba:	4b 8d 44 6d 00       	lea    0x0(%r13,%r13,2),%rax
  402dbf:	49 8d 84 07 80 00 00 	lea    0x80(%r15,%rax,1),%rax
  402dc6:	00 
  402dc7:	48 3d 00 20 00 00    	cmp    $0x2000,%rax
  402dcd:	0f 87 c1 02 00 00    	ja     403094 <submitr+0x3f2>
  402dd3:	48 8d b4 24 50 40 00 	lea    0x4050(%rsp),%rsi
  402dda:	00 
  402ddb:	b9 00 04 00 00       	mov    $0x400,%ecx
  402de0:	b8 00 00 00 00       	mov    $0x0,%eax
  402de5:	48 89 f7             	mov    %rsi,%rdi
  402de8:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  402deb:	4c 89 e7             	mov    %r12,%rdi
  402dee:	e8 a9 fd ff ff       	call   402b9c <urlencode>
  402df3:	85 c0                	test   %eax,%eax
  402df5:	0f 88 0b 03 00 00    	js     403106 <submitr+0x464>
  402dfb:	4c 8d ac 24 50 20 00 	lea    0x2050(%rsp),%r13
  402e02:	00 
  402e03:	55                   	push   %rbp
  402e04:	48 8d 84 24 58 40 00 	lea    0x4058(%rsp),%rax
  402e0b:	00 
  402e0c:	50                   	push   %rax
  402e0d:	4c 8b 4c 24 18       	mov    0x18(%rsp),%r9
  402e12:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
  402e17:	48 8d 0d 52 16 00 00 	lea    0x1652(%rip),%rcx        # 404470 <_IO_stdin_used+0x470>
  402e1e:	ba 00 20 00 00       	mov    $0x2000,%edx
  402e23:	be 02 00 00 00       	mov    $0x2,%esi
  402e28:	4c 89 ef             	mov    %r13,%rdi
  402e2b:	b8 00 00 00 00       	mov    $0x0,%eax
  402e30:	e8 3b e6 ff ff       	call   401470 <__sprintf_chk@plt>
  402e35:	4c 89 ef             	mov    %r13,%rdi
  402e38:	e8 93 e4 ff ff       	call   4012d0 <strlen@plt>
  402e3d:	48 89 c2             	mov    %rax,%rdx
  402e40:	4c 89 ee             	mov    %r13,%rsi
  402e43:	89 df                	mov    %ebx,%edi
  402e45:	e8 c5 fb ff ff       	call   402a0f <rio_writen>
  402e4a:	48 83 c4 10          	add    $0x10,%rsp
  402e4e:	48 85 c0             	test   %rax,%rax
  402e51:	0f 88 37 03 00 00    	js     40318e <submitr+0x4ec>
  402e57:	48 8d 6c 24 40       	lea    0x40(%rsp),%rbp
  402e5c:	89 de                	mov    %ebx,%esi
  402e5e:	48 89 ef             	mov    %rbp,%rdi
  402e61:	e8 61 fb ff ff       	call   4029c7 <rio_readinitb>
  402e66:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402e6d:	00 
  402e6e:	ba 00 20 00 00       	mov    $0x2000,%edx
  402e73:	48 89 ef             	mov    %rbp,%rdi
  402e76:	e8 80 fc ff ff       	call   402afb <rio_readlineb>
  402e7b:	48 85 c0             	test   %rax,%rax
  402e7e:	0f 8e 76 03 00 00    	jle    4031fa <submitr+0x558>
  402e84:	48 8d 4c 24 2c       	lea    0x2c(%rsp),%rcx
  402e89:	48 8d 94 24 50 60 00 	lea    0x6050(%rsp),%rdx
  402e90:	00 
  402e91:	48 8d bc 24 50 20 00 	lea    0x2050(%rsp),%rdi
  402e98:	00 
  402e99:	4c 8d 84 24 50 80 00 	lea    0x8050(%rsp),%r8
  402ea0:	00 
  402ea1:	48 8d 35 d8 18 00 00 	lea    0x18d8(%rip),%rsi        # 404780 <_IO_stdin_used+0x780>
  402ea8:	b8 00 00 00 00       	mov    $0x0,%eax
  402ead:	e8 fe e4 ff ff       	call   4013b0 <__isoc99_sscanf@plt>
  402eb2:	48 8d bc 24 50 20 00 	lea    0x2050(%rsp),%rdi
  402eb9:	00 
  402eba:	48 8d 35 d6 18 00 00 	lea    0x18d6(%rip),%rsi        # 404797 <_IO_stdin_used+0x797>
  402ec1:	e8 6a e4 ff ff       	call   401330 <strcmp@plt>
  402ec6:	85 c0                	test   %eax,%eax
  402ec8:	0f 84 ac 03 00 00    	je     40327a <submitr+0x5d8>
  402ece:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  402ed5:	00 
  402ed6:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  402edb:	ba 00 20 00 00       	mov    $0x2000,%edx
  402ee0:	e8 16 fc ff ff       	call   402afb <rio_readlineb>
  402ee5:	48 85 c0             	test   %rax,%rax
  402ee8:	7f c8                	jg     402eb2 <submitr+0x210>
  402eea:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402ef1:	3a 20 43 
  402ef4:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402efb:	20 75 6e 
  402efe:	49 89 06             	mov    %rax,(%r14)
  402f01:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402f05:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402f0c:	74 6f 20 
  402f0f:	48 ba 72 65 61 64 20 	movabs $0x6165682064616572,%rdx
  402f16:	68 65 61 
  402f19:	49 89 46 10          	mov    %rax,0x10(%r14)
  402f1d:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402f21:	48 b8 64 65 72 73 20 	movabs $0x6f72662073726564,%rax
  402f28:	66 72 6f 
  402f2b:	48 ba 6d 20 74 68 65 	movabs $0x657220656874206d,%rdx
  402f32:	20 72 65 
  402f35:	49 89 46 20          	mov    %rax,0x20(%r14)
  402f39:	49 89 56 28          	mov    %rdx,0x28(%r14)
  402f3d:	48 b8 65 20 72 65 73 	movabs $0x746c757365722065,%rax
  402f44:	75 6c 74 
  402f47:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  402f4e:	65 72 00 
  402f51:	49 89 46 2c          	mov    %rax,0x2c(%r14)
  402f55:	49 89 56 34          	mov    %rdx,0x34(%r14)
  402f59:	89 df                	mov    %ebx,%edi
  402f5b:	e8 b0 e3 ff ff       	call   401310 <close@plt>
  402f60:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402f65:	48 8b 94 24 58 a0 00 	mov    0xa058(%rsp),%rdx
  402f6c:	00 
  402f6d:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  402f74:	00 00 
  402f76:	0f 85 4b 04 00 00    	jne    4033c7 <submitr+0x725>
  402f7c:	48 81 c4 68 a0 00 00 	add    $0xa068,%rsp
  402f83:	5b                   	pop    %rbx
  402f84:	5d                   	pop    %rbp
  402f85:	41 5c                	pop    %r12
  402f87:	41 5d                	pop    %r13
  402f89:	41 5e                	pop    %r14
  402f8b:	41 5f                	pop    %r15
  402f8d:	c3                   	ret
  402f8e:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  402f95:	3a 20 43 
  402f98:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  402f9f:	20 75 6e 
  402fa2:	49 89 06             	mov    %rax,(%r14)
  402fa5:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402fa9:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402fb0:	74 6f 20 
  402fb3:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  402fba:	65 20 73 
  402fbd:	49 89 46 10          	mov    %rax,0x10(%r14)
  402fc1:	49 89 56 18          	mov    %rdx,0x18(%r14)
  402fc5:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  402fcc:	65 74 00 
  402fcf:	49 89 46 1e          	mov    %rax,0x1e(%r14)
  402fd3:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402fd8:	eb 8b                	jmp    402f65 <submitr+0x2c3>
  402fda:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  402fe1:	3a 20 44 
  402fe4:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  402feb:	20 75 6e 
  402fee:	49 89 06             	mov    %rax,(%r14)
  402ff1:	49 89 56 08          	mov    %rdx,0x8(%r14)
  402ff5:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  402ffc:	74 6f 20 
  402fff:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  403006:	76 65 20 
  403009:	49 89 46 10          	mov    %rax,0x10(%r14)
  40300d:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403011:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  403018:	65 72 20 
  40301b:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  403022:	73 73 00 
  403025:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  403029:	49 89 56 27          	mov    %rdx,0x27(%r14)
  40302d:	89 df                	mov    %ebx,%edi
  40302f:	e8 dc e2 ff ff       	call   401310 <close@plt>
  403034:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403039:	e9 27 ff ff ff       	jmp    402f65 <submitr+0x2c3>
  40303e:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  403045:	3a 20 55 
  403048:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  40304f:	20 74 6f 
  403052:	49 89 06             	mov    %rax,(%r14)
  403055:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403059:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  403060:	65 63 74 
  403063:	48 ba 20 74 6f 20 74 	movabs $0x20656874206f7420,%rdx
  40306a:	68 65 20 
  40306d:	49 89 46 10          	mov    %rax,0x10(%r14)
  403071:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403075:	48 b8 20 73 65 72 76 	movabs $0x72657672657320,%rax
  40307c:	65 72 00 
  40307f:	49 89 46 1f          	mov    %rax,0x1f(%r14)
  403083:	89 df                	mov    %ebx,%edi
  403085:	e8 86 e2 ff ff       	call   401310 <close@plt>
  40308a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40308f:	e9 d1 fe ff ff       	jmp    402f65 <submitr+0x2c3>
  403094:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  40309b:	3a 20 52 
  40309e:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  4030a5:	20 73 74 
  4030a8:	49 89 06             	mov    %rax,(%r14)
  4030ab:	49 89 56 08          	mov    %rdx,0x8(%r14)
  4030af:	48 b8 72 69 6e 67 20 	movabs $0x6f6f7420676e6972,%rax
  4030b6:	74 6f 6f 
  4030b9:	48 ba 20 6c 61 72 67 	movabs $0x202e656772616c20,%rdx
  4030c0:	65 2e 20 
  4030c3:	49 89 46 10          	mov    %rax,0x10(%r14)
  4030c7:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4030cb:	48 b8 49 6e 63 72 65 	movabs $0x6573616572636e49,%rax
  4030d2:	61 73 65 
  4030d5:	48 ba 20 53 55 42 4d 	movabs $0x5254494d42555320,%rdx
  4030dc:	49 54 52 
  4030df:	49 89 46 20          	mov    %rax,0x20(%r14)
  4030e3:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4030e7:	48 b8 5f 4d 41 58 42 	movabs $0x46554258414d5f,%rax
  4030ee:	55 46 00 
  4030f1:	49 89 46 30          	mov    %rax,0x30(%r14)
  4030f5:	89 df                	mov    %ebx,%edi
  4030f7:	e8 14 e2 ff ff       	call   401310 <close@plt>
  4030fc:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403101:	e9 5f fe ff ff       	jmp    402f65 <submitr+0x2c3>
  403106:	48 b8 45 72 72 6f 72 	movabs $0x52203a726f727245,%rax
  40310d:	3a 20 52 
  403110:	48 ba 65 73 75 6c 74 	movabs $0x747320746c757365,%rdx
  403117:	20 73 74 
  40311a:	49 89 06             	mov    %rax,(%r14)
  40311d:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403121:	48 b8 72 69 6e 67 20 	movabs $0x6e6f6320676e6972,%rax
  403128:	63 6f 6e 
  40312b:	48 ba 74 61 69 6e 73 	movabs $0x6e6120736e696174,%rdx
  403132:	20 61 6e 
  403135:	49 89 46 10          	mov    %rax,0x10(%r14)
  403139:	49 89 56 18          	mov    %rdx,0x18(%r14)
  40313d:	48 b8 20 69 6c 6c 65 	movabs $0x6c6167656c6c6920,%rax
  403144:	67 61 6c 
  403147:	48 ba 20 6f 72 20 75 	movabs $0x72706e7520726f20,%rdx
  40314e:	6e 70 72 
  403151:	49 89 46 20          	mov    %rax,0x20(%r14)
  403155:	49 89 56 28          	mov    %rdx,0x28(%r14)
  403159:	48 b8 69 6e 74 61 62 	movabs $0x20656c6261746e69,%rax
  403160:	6c 65 20 
  403163:	48 ba 63 68 61 72 61 	movabs $0x6574636172616863,%rdx
  40316a:	63 74 65 
  40316d:	49 89 46 30          	mov    %rax,0x30(%r14)
  403171:	49 89 56 38          	mov    %rdx,0x38(%r14)
  403175:	41 c7 46 3f 65 72 2e 	movl   $0x2e7265,0x3f(%r14)
  40317c:	00 
  40317d:	89 df                	mov    %ebx,%edi
  40317f:	e8 8c e1 ff ff       	call   401310 <close@plt>
  403184:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403189:	e9 d7 fd ff ff       	jmp    402f65 <submitr+0x2c3>
  40318e:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403195:	3a 20 43 
  403198:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40319f:	20 75 6e 
  4031a2:	49 89 06             	mov    %rax,(%r14)
  4031a5:	49 89 56 08          	mov    %rdx,0x8(%r14)
  4031a9:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  4031b0:	74 6f 20 
  4031b3:	48 ba 77 72 69 74 65 	movabs $0x6f74206574697277,%rdx
  4031ba:	20 74 6f 
  4031bd:	49 89 46 10          	mov    %rax,0x10(%r14)
  4031c1:	49 89 56 18          	mov    %rdx,0x18(%r14)
  4031c5:	48 b8 20 74 68 65 20 	movabs $0x7365722065687420,%rax
  4031cc:	72 65 73 
  4031cf:	48 ba 75 6c 74 20 73 	movabs $0x7672657320746c75,%rdx
  4031d6:	65 72 76 
  4031d9:	49 89 46 20          	mov    %rax,0x20(%r14)
  4031dd:	49 89 56 28          	mov    %rdx,0x28(%r14)
  4031e1:	41 c7 46 2f 76 65 72 	movl   $0x726576,0x2f(%r14)
  4031e8:	00 
  4031e9:	89 df                	mov    %ebx,%edi
  4031eb:	e8 20 e1 ff ff       	call   401310 <close@plt>
  4031f0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4031f5:	e9 6b fd ff ff       	jmp    402f65 <submitr+0x2c3>
  4031fa:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403201:	3a 20 43 
  403204:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40320b:	20 75 6e 
  40320e:	49 89 06             	mov    %rax,(%r14)
  403211:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403215:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  40321c:	74 6f 20 
  40321f:	48 ba 72 65 61 64 20 	movabs $0x7269662064616572,%rdx
  403226:	66 69 72 
  403229:	49 89 46 10          	mov    %rax,0x10(%r14)
  40322d:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403231:	48 b8 73 74 20 68 65 	movabs $0x6564616568207473,%rax
  403238:	61 64 65 
  40323b:	48 ba 72 20 66 72 6f 	movabs $0x72206d6f72662072,%rdx
  403242:	6d 20 72 
  403245:	49 89 46 20          	mov    %rax,0x20(%r14)
  403249:	49 89 56 28          	mov    %rdx,0x28(%r14)
  40324d:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  403254:	75 6c 74 
  403257:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  40325e:	65 72 00 
  403261:	49 89 46 2d          	mov    %rax,0x2d(%r14)
  403265:	49 89 56 35          	mov    %rdx,0x35(%r14)
  403269:	89 df                	mov    %ebx,%edi
  40326b:	e8 a0 e0 ff ff       	call   401310 <close@plt>
  403270:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403275:	e9 eb fc ff ff       	jmp    402f65 <submitr+0x2c3>
  40327a:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  403281:	00 
  403282:	48 8d 7c 24 40       	lea    0x40(%rsp),%rdi
  403287:	ba 00 20 00 00       	mov    $0x2000,%edx
  40328c:	e8 6a f8 ff ff       	call   402afb <rio_readlineb>
  403291:	48 85 c0             	test   %rax,%rax
  403294:	7e 78                	jle    40330e <submitr+0x66c>
  403296:	44 8b 44 24 2c       	mov    0x2c(%rsp),%r8d
  40329b:	41 81 f8 c8 00 00 00 	cmp    $0xc8,%r8d
  4032a2:	0f 85 e6 00 00 00    	jne    40338e <submitr+0x6ec>
  4032a8:	48 8d b4 24 50 20 00 	lea    0x2050(%rsp),%rsi
  4032af:	00 
  4032b0:	4c 89 f7             	mov    %r14,%rdi
  4032b3:	e8 e8 df ff ff       	call   4012a0 <strcpy@plt>
  4032b8:	89 df                	mov    %ebx,%edi
  4032ba:	e8 51 e0 ff ff       	call   401310 <close@plt>
  4032bf:	48 8d 35 cb 14 00 00 	lea    0x14cb(%rip),%rsi        # 404791 <_IO_stdin_used+0x791>
  4032c6:	4c 89 f7             	mov    %r14,%rdi
  4032c9:	e8 62 e0 ff ff       	call   401330 <strcmp@plt>
  4032ce:	85 c0                	test   %eax,%eax
  4032d0:	0f 84 8f fc ff ff    	je     402f65 <submitr+0x2c3>
  4032d6:	48 8d 35 b8 14 00 00 	lea    0x14b8(%rip),%rsi        # 404795 <_IO_stdin_used+0x795>
  4032dd:	4c 89 f7             	mov    %r14,%rdi
  4032e0:	e8 4b e0 ff ff       	call   401330 <strcmp@plt>
  4032e5:	85 c0                	test   %eax,%eax
  4032e7:	0f 84 78 fc ff ff    	je     402f65 <submitr+0x2c3>
  4032ed:	48 8d 35 a6 14 00 00 	lea    0x14a6(%rip),%rsi        # 40479a <_IO_stdin_used+0x79a>
  4032f4:	4c 89 f7             	mov    %r14,%rdi
  4032f7:	e8 34 e0 ff ff       	call   401330 <strcmp@plt>
  4032fc:	85 c0                	test   %eax,%eax
  4032fe:	0f 84 61 fc ff ff    	je     402f65 <submitr+0x2c3>
  403304:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403309:	e9 57 fc ff ff       	jmp    402f65 <submitr+0x2c3>
  40330e:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  403315:	3a 20 43 
  403318:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  40331f:	20 75 6e 
  403322:	49 89 06             	mov    %rax,(%r14)
  403325:	49 89 56 08          	mov    %rdx,0x8(%r14)
  403329:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403330:	74 6f 20 
  403333:	48 ba 72 65 61 64 20 	movabs $0x6174732064616572,%rdx
  40333a:	73 74 61 
  40333d:	49 89 46 10          	mov    %rax,0x10(%r14)
  403341:	49 89 56 18          	mov    %rdx,0x18(%r14)
  403345:	48 b8 74 75 73 20 6d 	movabs $0x7373656d20737574,%rax
  40334c:	65 73 73 
  40334f:	48 ba 61 67 65 20 66 	movabs $0x6d6f726620656761,%rdx
  403356:	72 6f 6d 
  403359:	49 89 46 20          	mov    %rax,0x20(%r14)
  40335d:	49 89 56 28          	mov    %rdx,0x28(%r14)
  403361:	48 b8 6d 20 72 65 73 	movabs $0x746c75736572206d,%rax
  403368:	75 6c 74 
  40336b:	48 ba 20 73 65 72 76 	movabs $0x72657672657320,%rdx
  403372:	65 72 00 
  403375:	49 89 46 2f          	mov    %rax,0x2f(%r14)
  403379:	49 89 56 37          	mov    %rdx,0x37(%r14)
  40337d:	89 df                	mov    %ebx,%edi
  40337f:	e8 8c df ff ff       	call   401310 <close@plt>
  403384:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403389:	e9 d7 fb ff ff       	jmp    402f65 <submitr+0x2c3>
  40338e:	4c 8d 8c 24 50 80 00 	lea    0x8050(%rsp),%r9
  403395:	00 
  403396:	48 8d 0d 13 11 00 00 	lea    0x1113(%rip),%rcx        # 4044b0 <_IO_stdin_used+0x4b0>
  40339d:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
  4033a4:	be 02 00 00 00       	mov    $0x2,%esi
  4033a9:	4c 89 f7             	mov    %r14,%rdi
  4033ac:	b8 00 00 00 00       	mov    $0x0,%eax
  4033b1:	e8 ba e0 ff ff       	call   401470 <__sprintf_chk@plt>
  4033b6:	89 df                	mov    %ebx,%edi
  4033b8:	e8 53 df ff ff       	call   401310 <close@plt>
  4033bd:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4033c2:	e9 9e fb ff ff       	jmp    402f65 <submitr+0x2c3>
  4033c7:	e8 14 df ff ff       	call   4012e0 <__stack_chk_fail@plt>

00000000004033cc <init_timeout>:
  4033cc:	f3 0f 1e fa          	endbr64
  4033d0:	85 ff                	test   %edi,%edi
  4033d2:	74 26                	je     4033fa <init_timeout+0x2e>
  4033d4:	53                   	push   %rbx
  4033d5:	89 fb                	mov    %edi,%ebx
  4033d7:	78 1a                	js     4033f3 <init_timeout+0x27>
  4033d9:	48 8d 35 f9 f5 ff ff 	lea    -0xa07(%rip),%rsi        # 4029d9 <sigalrm_handler>
  4033e0:	bf 0e 00 00 00       	mov    $0xe,%edi
  4033e5:	e8 56 df ff ff       	call   401340 <signal@plt>
  4033ea:	89 df                	mov    %ebx,%edi
  4033ec:	e8 0f df ff ff       	call   401300 <alarm@plt>
  4033f1:	5b                   	pop    %rbx
  4033f2:	c3                   	ret
  4033f3:	bb 00 00 00 00       	mov    $0x0,%ebx
  4033f8:	eb df                	jmp    4033d9 <init_timeout+0xd>
  4033fa:	c3                   	ret

00000000004033fb <init_driver>:
  4033fb:	f3 0f 1e fa          	endbr64
  4033ff:	41 54                	push   %r12
  403401:	55                   	push   %rbp
  403402:	53                   	push   %rbx
  403403:	48 83 ec 20          	sub    $0x20,%rsp
  403407:	48 89 fd             	mov    %rdi,%rbp
  40340a:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  403411:	00 00 
  403413:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  403418:	31 c0                	xor    %eax,%eax
  40341a:	be 01 00 00 00       	mov    $0x1,%esi
  40341f:	bf 0d 00 00 00       	mov    $0xd,%edi
  403424:	e8 17 df ff ff       	call   401340 <signal@plt>
  403429:	be 01 00 00 00       	mov    $0x1,%esi
  40342e:	bf 1d 00 00 00       	mov    $0x1d,%edi
  403433:	e8 08 df ff ff       	call   401340 <signal@plt>
  403438:	be 01 00 00 00       	mov    $0x1,%esi
  40343d:	bf 1d 00 00 00       	mov    $0x1d,%edi
  403442:	e8 f9 de ff ff       	call   401340 <signal@plt>
  403447:	ba 00 00 00 00       	mov    $0x0,%edx
  40344c:	be 01 00 00 00       	mov    $0x1,%esi
  403451:	bf 02 00 00 00       	mov    $0x2,%edi
  403456:	e8 25 e0 ff ff       	call   401480 <socket@plt>
  40345b:	85 c0                	test   %eax,%eax
  40345d:	0f 88 93 00 00 00    	js     4034f6 <init_driver+0xfb>
  403463:	89 c3                	mov    %eax,%ebx
  403465:	48 8d 3d 31 13 00 00 	lea    0x1331(%rip),%rdi        # 40479d <_IO_stdin_used+0x79d>
  40346c:	e8 df de ff ff       	call   401350 <gethostbyname@plt>
  403471:	48 85 c0             	test   %rax,%rax
  403474:	0f 84 c9 00 00 00    	je     403543 <init_driver+0x148>
  40347a:	49 89 e4             	mov    %rsp,%r12
  40347d:	66 0f ef c0          	pxor   %xmm0,%xmm0
  403481:	0f 29 04 24          	movaps %xmm0,(%rsp)
  403485:	66 c7 04 24 02 00    	movw   $0x2,(%rsp)
  40348b:	48 63 50 14          	movslq 0x14(%rax),%rdx
  40348f:	48 8b 40 18          	mov    0x18(%rax),%rax
  403493:	48 8b 30             	mov    (%rax),%rsi
  403496:	48 8d 7c 24 04       	lea    0x4(%rsp),%rdi
  40349b:	b9 0c 00 00 00       	mov    $0xc,%ecx
  4034a0:	e8 bb de ff ff       	call   401360 <__memmove_chk@plt>
  4034a5:	66 c7 44 24 02 08 3e 	movw   $0x3e08,0x2(%rsp)
  4034ac:	ba 10 00 00 00       	mov    $0x10,%edx
  4034b1:	4c 89 e6             	mov    %r12,%rsi
  4034b4:	89 df                	mov    %ebx,%edi
  4034b6:	e8 85 df ff ff       	call   401440 <connect@plt>
  4034bb:	85 c0                	test   %eax,%eax
  4034bd:	0f 88 e5 00 00 00    	js     4035a8 <init_driver+0x1ad>
  4034c3:	89 df                	mov    %ebx,%edi
  4034c5:	e8 46 de ff ff       	call   401310 <close@plt>
  4034ca:	66 c7 45 00 4f 4b    	movw   $0x4b4f,0x0(%rbp)
  4034d0:	c6 45 02 00          	movb   $0x0,0x2(%rbp)
  4034d4:	b8 00 00 00 00       	mov    $0x0,%eax
  4034d9:	48 8b 54 24 18       	mov    0x18(%rsp),%rdx
  4034de:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  4034e5:	00 00 
  4034e7:	0f 85 27 01 00 00    	jne    403614 <init_driver+0x219>
  4034ed:	48 83 c4 20          	add    $0x20,%rsp
  4034f1:	5b                   	pop    %rbx
  4034f2:	5d                   	pop    %rbp
  4034f3:	41 5c                	pop    %r12
  4034f5:	c3                   	ret
  4034f6:	48 b8 45 72 72 6f 72 	movabs $0x43203a726f727245,%rax
  4034fd:	3a 20 43 
  403500:	48 ba 6c 69 65 6e 74 	movabs $0x6e7520746e65696c,%rdx
  403507:	20 75 6e 
  40350a:	48 89 45 00          	mov    %rax,0x0(%rbp)
  40350e:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  403512:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403519:	74 6f 20 
  40351c:	48 ba 63 72 65 61 74 	movabs $0x7320657461657263,%rdx
  403523:	65 20 73 
  403526:	48 89 45 10          	mov    %rax,0x10(%rbp)
  40352a:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40352e:	48 b8 20 73 6f 63 6b 	movabs $0x74656b636f7320,%rax
  403535:	65 74 00 
  403538:	48 89 45 1e          	mov    %rax,0x1e(%rbp)
  40353c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  403541:	eb 96                	jmp    4034d9 <init_driver+0xde>
  403543:	48 b8 45 72 72 6f 72 	movabs $0x44203a726f727245,%rax
  40354a:	3a 20 44 
  40354d:	48 ba 4e 53 20 69 73 	movabs $0x6e7520736920534e,%rdx
  403554:	20 75 6e 
  403557:	48 89 45 00          	mov    %rax,0x0(%rbp)
  40355b:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  40355f:	48 b8 61 62 6c 65 20 	movabs $0x206f7420656c6261,%rax
  403566:	74 6f 20 
  403569:	48 ba 72 65 73 6f 6c 	movabs $0x2065766c6f736572,%rdx
  403570:	76 65 20 
  403573:	48 89 45 10          	mov    %rax,0x10(%rbp)
  403577:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40357b:	48 b8 20 73 65 72 76 	movabs $0x2072657672657320,%rax
  403582:	65 72 20 
  403585:	48 ba 61 64 64 72 65 	movabs $0x73736572646461,%rdx
  40358c:	73 73 00 
  40358f:	48 89 45 1f          	mov    %rax,0x1f(%rbp)
  403593:	48 89 55 27          	mov    %rdx,0x27(%rbp)
  403597:	89 df                	mov    %ebx,%edi
  403599:	e8 72 dd ff ff       	call   401310 <close@plt>
  40359e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4035a3:	e9 31 ff ff ff       	jmp    4034d9 <init_driver+0xde>
  4035a8:	48 b8 31 36 35 2e 31 	movabs $0x2e3233312e353631,%rax
  4035af:	33 32 2e 
  4035b2:	48 ba 31 31 38 2e 32 	movabs $0x3130322e383131,%rdx
  4035b9:	30 31 00 
  4035bc:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4035c0:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4035c4:	48 b8 45 72 72 6f 72 	movabs $0x55203a726f727245,%rax
  4035cb:	3a 20 55 
  4035ce:	48 ba 6e 61 62 6c 65 	movabs $0x6f7420656c62616e,%rdx
  4035d5:	20 74 6f 
  4035d8:	48 89 45 00          	mov    %rax,0x0(%rbp)
  4035dc:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4035e0:	48 b8 20 63 6f 6e 6e 	movabs $0x7463656e6e6f6320,%rax
  4035e7:	65 63 74 
  4035ea:	48 ba 20 74 6f 20 73 	movabs $0x76726573206f7420,%rdx
  4035f1:	65 72 76 
  4035f4:	48 89 45 10          	mov    %rax,0x10(%rbp)
  4035f8:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4035fc:	c7 45 1f 76 65 72 00 	movl   $0x726576,0x1f(%rbp)
  403603:	89 df                	mov    %ebx,%edi
  403605:	e8 06 dd ff ff       	call   401310 <close@plt>
  40360a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40360f:	e9 c5 fe ff ff       	jmp    4034d9 <init_driver+0xde>
  403614:	e8 c7 dc ff ff       	call   4012e0 <__stack_chk_fail@plt>

0000000000403619 <driver_post>:
  403619:	f3 0f 1e fa          	endbr64
  40361d:	53                   	push   %rbx
  40361e:	4c 89 cb             	mov    %r9,%rbx
  403621:	45 85 c0             	test   %r8d,%r8d
  403624:	75 18                	jne    40363e <driver_post+0x25>
  403626:	48 85 ff             	test   %rdi,%rdi
  403629:	74 05                	je     403630 <driver_post+0x17>
  40362b:	80 3f 00             	cmpb   $0x0,(%rdi)
  40362e:	75 37                	jne    403667 <driver_post+0x4e>
  403630:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  403635:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  403639:	44 89 c0             	mov    %r8d,%eax
  40363c:	5b                   	pop    %rbx
  40363d:	c3                   	ret
  40363e:	48 89 ca             	mov    %rcx,%rdx
  403641:	48 8d 35 65 11 00 00 	lea    0x1165(%rip),%rsi        # 4047ad <_IO_stdin_used+0x7ad>
  403648:	bf 02 00 00 00       	mov    $0x2,%edi
  40364d:	b8 00 00 00 00       	mov    $0x0,%eax
  403652:	e8 79 dd ff ff       	call   4013d0 <__printf_chk@plt>
  403657:	66 c7 03 4f 4b       	movw   $0x4b4f,(%rbx)
  40365c:	c6 43 02 00          	movb   $0x0,0x2(%rbx)
  403660:	b8 00 00 00 00       	mov    $0x0,%eax
  403665:	eb d5                	jmp    40363c <driver_post+0x23>
  403667:	48 83 ec 08          	sub    $0x8,%rsp
  40366b:	41 51                	push   %r9
  40366d:	49 89 c9             	mov    %rcx,%r9
  403670:	49 89 d0             	mov    %rdx,%r8
  403673:	48 89 f9             	mov    %rdi,%rcx
  403676:	48 89 f2             	mov    %rsi,%rdx
  403679:	be 3e 08 00 00       	mov    $0x83e,%esi
  40367e:	48 8d 3d 18 11 00 00 	lea    0x1118(%rip),%rdi        # 40479d <_IO_stdin_used+0x79d>
  403685:	e8 18 f6 ff ff       	call   402ca2 <submitr>
  40368a:	48 83 c4 10          	add    $0x10,%rsp
  40368e:	eb ac                	jmp    40363c <driver_post+0x23>

0000000000403690 <check>:
  403690:	f3 0f 1e fa          	endbr64
  403694:	89 f8                	mov    %edi,%eax
  403696:	c1 e8 1c             	shr    $0x1c,%eax
  403699:	74 1d                	je     4036b8 <check+0x28>
  40369b:	b9 00 00 00 00       	mov    $0x0,%ecx
  4036a0:	83 f9 1f             	cmp    $0x1f,%ecx
  4036a3:	7f 0d                	jg     4036b2 <check+0x22>
  4036a5:	89 f8                	mov    %edi,%eax
  4036a7:	d3 e8                	shr    %cl,%eax
  4036a9:	3c 0a                	cmp    $0xa,%al
  4036ab:	74 11                	je     4036be <check+0x2e>
  4036ad:	83 c1 08             	add    $0x8,%ecx
  4036b0:	eb ee                	jmp    4036a0 <check+0x10>
  4036b2:	b8 01 00 00 00       	mov    $0x1,%eax
  4036b7:	c3                   	ret
  4036b8:	b8 00 00 00 00       	mov    $0x0,%eax
  4036bd:	c3                   	ret
  4036be:	b8 00 00 00 00       	mov    $0x0,%eax
  4036c3:	c3                   	ret

00000000004036c4 <gencookie>:
  4036c4:	f3 0f 1e fa          	endbr64
  4036c8:	53                   	push   %rbx
  4036c9:	83 c7 01             	add    $0x1,%edi
  4036cc:	e8 af db ff ff       	call   401280 <srandom@plt>
  4036d1:	e8 ca dc ff ff       	call   4013a0 <random@plt>
  4036d6:	89 c3                	mov    %eax,%ebx
  4036d8:	89 c7                	mov    %eax,%edi
  4036da:	e8 b1 ff ff ff       	call   403690 <check>
  4036df:	85 c0                	test   %eax,%eax
  4036e1:	74 ee                	je     4036d1 <gencookie+0xd>
  4036e3:	89 d8                	mov    %ebx,%eax
  4036e5:	5b                   	pop    %rbx
  4036e6:	c3                   	ret

Disassembly of section .fini:

00000000004036e8 <_fini>:
  4036e8:	f3 0f 1e fa          	endbr64
  4036ec:	48 83 ec 08          	sub    $0x8,%rsp
  4036f0:	48 83 c4 08          	add    $0x8,%rsp
  4036f4:	c3                   	ret
