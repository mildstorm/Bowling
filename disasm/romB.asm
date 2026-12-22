; Disassembly of rom\romB_27128.bin at base 0x0000 (linear sweep)
; Labels Lxxxx = jump/call targets inside this ROM.

    0000  C3 68 00              JP 0x0068    ; RESET

    ; 0003-0037  empty (FF x 53)

    0038  ED 4D                 RETI

    ; 003A-0067  empty (FF x 46)


L0068:  ; === RESET ===
    0068  F3                    DI
    0069  31 F0 5F              LD SP,0x5ff0
    006C  AF                    XOR A
    006D  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    0070  21 00 D0              LD HL,0xd000    ; RTC_REG0
    0073  11 0C 42              LD DE,0x420c
    0076  01 06 00              LD BC,6
    0079  ED B0                 LDIR
    007B  32 0E D0              LD (0xd00e),A
    007E  32 0F D0              LD (0xd00f),A
    0081  3C                    INC A
    0082  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    0085  32 0A D0              LD (0xd00a),A
    0088  AF                    XOR A
    0089  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    008C  11 00 D0              LD DE,0xd000    ; RTC_REG0
    008F  21 0C 42              LD HL,0x420c
    0092  01 06 00              LD BC,6
    0095  ED B0                 LDIR
    0097  3E 08                 LD A,8
    0099  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    009C  AF                    XOR A
    009D  32 00 40              LD (0x4000),A
    00A0  CD F5 00              CALL 0x00f5
    00A3  CD 2C 01              CALL 0x012c
    00A6  3A F3 40              LD A,(0x40f3)
    00A9  FE 12                 CP 0x12
    00AB  20 07                 JR nz,0x00b4
    00AD  3A F2 40              LD A,(0x40f2)
    00B0  FE 34                 CP 0x34
    00B2  28 10                 JR z,0x00c4

L00B4:
    00B4  3E 12                 LD A,0x12
    00B6  32 F3 40              LD (0x40f3),A
    00B9  32 F1 40              LD (0x40f1),A
    00BC  3E 34                 LD A,0x34
    00BE  32 F2 40              LD (0x40f2),A
    00C1  32 F0 40              LD (0x40f0),A

L00C4:
    00C4  CD B0 01              CALL 0x01b0    ; DRAW_MAIN_SCREEN
    00C7  CD 92 04              CALL 0x0492
    00CA  CD 1D 05              CALL 0x051d
    00CD  CD 7E 05              CALL 0x057e    ; SCAN_TABLE_SWITCHES
    00D0  3E FF                 LD A,0xff
    00D2  21 06 42              LD HL,0x4206
    00D5  77                    LD (HL),A
    00D6  11 07 42              LD DE,0x4207
    00D9  01 05 00              LD BC,5
    00DC  ED B0                 LDIR
    00DE  AF                    XOR A
    00DF  21 A0 45              LD HL,0x45a0
    00E2  77                    LD (HL),A
    00E3  11 A1 45              LD DE,0x45a1
    00E6  01 17 00              LD BC,0x17
    00E9  ED B0                 LDIR
    00EB  3E FF                 LD A,0xff
    00ED  32 00 40              LD (0x4000),A

L00F0:  ; === MAIN_LOOP ===
    00F0  CD F4 06              CALL 0x06f4    ; MENU
    00F3  18 FB                 JR 0x00f0    ; MAIN_LOOP

L00F5:  ; <- called x1
    00F5  3E 30                 LD A,0x30
    00F7  32 7B 46              LD (0x467b),A
    00FA  32 FB 46              LD (0x46fb),A
    00FD  AF                    XOR A
    00FE  32 FB 45              LD (0x45fb),A
    0101  CD 2C 01              CALL 0x012c
    0104  DD 21 1C 01           LD IX,0x11c
    0108  06 10                 LD B,0x10
    010A  AF                    XOR A
    010B  4F                    LD C,A

L010C:
    010C  79                    LD A,C
    010D  32 00 C0              LD (0xc000),A
    0110  DD 7E 00              LD A,(IX)
    0113  32 01 C0              LD (0xc001),A
    0116  DD 23                 INC IX
    0118  0C                    INC C
    0119  10 F1                 DJNZ 0x010c
    011B  C9                    RET
    011C  7B                    LD A,E
    011D  50                    LD D,B
    011E  60                    LD H,B
    011F  3F                    CCF
    0120  1B                    DEC DE
    0121  0E 15                 LD C,0x15
    0123  19                    ADD HL,DE
    0124  00                    NOP
    0125  09                    ADD HL,BC
    0126  E0                    RET po
    0127  08                    EX AF,AF'
    0128  00                    NOP
    0129  00                    NOP
    012A  04                    INC B
    012B  00                    NOP

L012C:  ; <- called x4
    012C  AF                    XOR A
    012D  32 7B 44              LD (0x447b),A
    0130  32 FB 44              LD (0x44fb),A
    0133  CD 52 01              CALL 0x0152
    0136  AF                    XOR A
    0137  4F                    LD C,A
    0138  18 07                 JR 0x0141

L013A:  ; <- called x9
    013A  3A 7B 44              LD A,(0x447b)
    013D  4F                    LD C,A
    013E  3A FB 44              LD A,(0x44fb)

L0141:
    0141  F5                    PUSH AF
    0142  CD 55 01              CALL 0x0155
    0145  CD 78 01              CALL 0x0178
    0148  0E 00                 LD C,0
    014A  F1                    POP AF
    014B  3C                    INC A
    014C  FE 18                 CP 0x18
    014E  38 F1                 JR c,0x0141
    0150  18 00                 JR 0x0152

L0152:  ; <- called x2
    0152  3A FB 44              LD A,(0x44fb)

L0155:  ; <- called x1
    0155  57                    LD D,A
    0156  CB 27                 SLA A
    0158  CB 27                 SLA A
    015A  82                    ADD A,D
    015B  21 FB 45              LD HL,0x45fb
    015E  86                    ADD A,(HL)
    015F  57                    LD D,A
    0160  CB 3F                 SRL A
    0162  CB 3F                 SRL A
    0164  CB 3F                 SRL A
    0166  CB 3F                 SRL A
    0168  32 FB 43              LD (0x43fb),A
    016B  7A                    LD A,D
    016C  CB 27                 SLA A
    016E  CB 27                 SLA A
    0170  CB 27                 SLA A
    0172  CB 27                 SLA A
    0174  32 7B 43              LD (0x437b),A
    0177  C9                    RET

L0178:  ; <- called x1
    0178  3E A0                 LD A,0xa0
    017A  CD 84 01              CALL 0x0184
    017D  0C                    INC C
    017E  79                    LD A,C
    017F  FE 50                 CP 0x50
    0181  38 F5                 JR c,0x0178
    0183  C9                    RET

L0184:  ; <- called x1
    0184  CB 27                 SLA A
    0186  47                    LD B,A
    0187  3A FB 46              LD A,(0x46fb)
    018A  CB 3F                 SRL A
    018C  CB 18                 RR B
    018E  CD 9A 01              CALL 0x019a
    0191  7B                    LD A,E
    0192  E6 01                 AND 1
    0194  C6 80                 ADD A,0x80
    0196  67                    LD H,A
    0197  6A                    LD L,D
    0198  70                    LD (HL),B
    0199  C9                    RET

L019A:  ; <- called x1
    019A  3A 7B 43              LD A,(0x437b)
    019D  81                    ADD A,C
    019E  57                    LD D,A
    019F  3A FB 43              LD A,(0x43fb)
    01A2  CE 00                 ADC A,0
    01A4  5F                    LD E,A
    01A5  CB 27                 SLA A
    01A7  E6 0C                 AND 12
    01A9  21 00 C0              LD HL,0xc000
    01AC  85                    ADD A,L
    01AD  6F                    LD L,A
    01AE  7E                    LD A,(HL)
    01AF  C9                    RET

L01B0:  ; === DRAW_MAIN_SCREEN ===  ; <- called x2
    01B0  CD 2C 01              CALL 0x012c
    01B3  AF                    XOR A
    01B4  32 60 40              LD (0x4060),A    ; CUR_X
    01B7  32 61 40              LD (0x4061),A    ; CUR_Y
    01BA  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    01BD  20 20 20 20 20 20 ..  DB "                     \xE2\xD1 \x66\x67 \xA6\xA7 \x78\x79 \x62\x63   \x6E\x6F \x72\x73 \x76\x77 \x7A\x7B \x7E\x7F \x82\x83 ",0
    01F6  AF                    XOR A
    01F7  32 60 40              LD (0x4060),A    ; CUR_X
    01FA  3E 01                 LD A,1
    01FC  32 61 40              LD (0x4061),A    ; CUR_Y
    01FF  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0202  20 20 20 41 4D 20 ..  DB "   AM 00:00·00       \xE3\xD3 \x68\x69 \xC4\xC5 \xC4\xC5 \x64\x65   \x70\x71 \x74\x75 \x70\x71 \x7C\x7D \x80\x81 \x84\x85        (02)  924-3545",0
    0250  AF                    XOR A
    0251  32 60 40              LD (0x4060),A    ; CUR_X
    0254  3E 02                 LD A,2
    0256  32 61 40              LD (0x4061),A    ; CUR_Y
    0259  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    025C  16 1A 1A 1E 1A 1A ..  DB "┌──┬────┬──────┬──────┬────┬──┬──────┬─┐┌──┬────┬──────┬──────┬────┬──┬──────┬─┐",0
    02AD  AF                    XOR A
    02AE  32 60 40              LD (0x4060),A    ; CUR_X
    02B1  3E 03                 LD A,3
    02B3  32 61 40              LD (0x4061),A    ; CUR_Y
    02B6  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    02B9  15 53 54 15 20 FF ..  DB "│No│ \xFF  │ 시  작 │ 종  료 │시  간│수 │ 계  산 │M││No│ \xFF  │ 시  작 │ 종  료 │시  간│수 │ 계  산 │M│",0
    030A  AF                    XOR A
    030B  32 60 40              LD (0x4060),A    ; CUR_X
    030E  3E 04                 LD A,4
    0310  32 61 40              LD (0x4061),A    ; CUR_Y
    0313  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0316  17 1A 1A 1F 1A 1A ..  DB "├──┼────┼──────┼──────┼────┼──┼──────┼─┤├──┼────┼──────┼──────┼────┼──┼──────┼─┤",0
    0367  0E 12                 LD C,0x12

L0369:
    0369  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    036C  15 20 20 15 20 20 ..  DB "│  │    │      │      │    │  │      │ │",0
    0395  0D                    DEC C
    0396  20 D1                 JR nz,0x0369
    0398  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    039B  13 1A 1A 1B 1A 1A ..  DB "·──┴────┴──────┴──────┴────┴──┴──────┴─┘·──┴────┴──────┴──────┴────┴──┴──────┴─┘",0
    03EC  C9                    RET

L03ED:  ; === PRINT_INLINE ===  ; <- called x45
    03ED  AF                    XOR A
    03EE  32 73 40              LD (0x4073),A
    03F1  E1                    POP HL

L03F2:
    03F2  7E                    LD A,(HL)
    03F3  A7                    AND A
    03F4  20 03                 JR nz,0x03f9
    03F6  23                    INC HL
    03F7  E5                    PUSH HL
    03F8  C9                    RET

L03F9:
    03F9  CD FF 03              CALL 0x03ff    ; PUTCHAR
    03FC  23                    INC HL
    03FD  18 F3                 JR 0x03f2

L03FF:  ; === PUTCHAR ===  ; <- called x57
    03FF  F5                    PUSH AF
    0400  32 62 40              LD (0x4062),A
    0403  C5                    PUSH BC
    0404  D5                    PUSH DE
    0405  E5                    PUSH HL
    0406  DD E5                 PUSH IX
    0408  FD E5                 PUSH IY
    040A  3A 60 40              LD A,(0x4060)    ; CUR_X
    040D  FE 50                 CP 0x50
    040F  38 14                 JR c,0x0425
    0411  AF                    XOR A
    0412  32 60 40              LD (0x4060),A    ; CUR_X
    0415  3A 61 40              LD A,(0x4061)    ; CUR_Y
    0418  3C                    INC A
    0419  32 61 40              LD (0x4061),A    ; CUR_Y
    041C  FE 14                 CP 0x14
    041E  38 05                 JR c,0x0425
    0420  3E 14                 LD A,0x14
    0422  32 61 40              LD (0x4061),A    ; CUR_Y

L0425:
    0425  AF                    XOR A
    0426  32 63 40              LD (0x4063),A
    0429  47                    LD B,A
    042A  3A 61 40              LD A,(0x4061)    ; CUR_Y
    042D  CB 27                 SLA A
    042F  CB 10                 RL B
    0431  CB 27                 SLA A
    0433  CB 10                 RL B
    0435  CB 27                 SLA A
    0437  CB 10                 RL B
    0439  CB 27                 SLA A
    043B  CB 10                 RL B
    043D  50                    LD D,B
    043E  5F                    LD E,A
    043F  CB 27                 SLA A
    0441  CB 10                 RL B
    0443  CB 27                 SLA A
    0445  CB 10                 RL B
    0447  83                    ADD A,E
    0448  5F                    LD E,A
    0449  78                    LD A,B
    044A  8A                    ADC A,D
    044B  57                    LD D,A
    044C  3A 60 40              LD A,(0x4060)    ; CUR_X
    044F  83                    ADD A,E
    0450  5F                    LD E,A
    0451  30 01                 JR nc,0x0454
    0453  14                    INC D

L0454:
    0454  3A FB 45              LD A,(0x45fb)
    0457  0F                    RRCA
    0458  0F                    RRCA
    0459  0F                    RRCA
    045A  0F                    RRCA
    045B  47                    LD B,A
    045C  E6 F0                 AND 0xf0
    045E  83                    ADD A,E
    045F  5F                    LD E,A
    0460  30 06                 JR nc,0x0468
    0462  78                    LD A,B
    0463  E6 0F                 AND 15
    0465  3C                    INC A
    0466  18 03                 JR 0x046b

L0468:
    0468  78                    LD A,B
    0469  E6 0F                 AND 15

L046B:
    046B  82                    ADD A,D
    046C  57                    LD D,A
    046D  CB 27                 SLA A
    046F  E6 0C                 AND 12
    0471  21 00 C0              LD HL,0xc000
    0474  85                    ADD A,L
    0475  6F                    LD L,A
    0476  7E                    LD A,(HL)
    0477  7A                    LD A,D
    0478  E6 01                 AND 1
    047A  C6 80                 ADD A,0x80
    047C  67                    LD H,A
    047D  6B                    LD L,E
    047E  3A 62 40              LD A,(0x4062)
    0481  77                    LD (HL),A
    0482  21 60 40              LD HL,0x4060    ; CUR_X
    0485  34                    INC (HL)
    0486  CD 00 28              CALL 0x2800    ; POLL
    0489  FD E1                 POP IY
    048B  DD E1                 POP IX
    048D  E1                    POP HL
    048E  D1                    POP DE
    048F  C1                    POP BC
    0490  F1                    POP AF
    0491  C9                    RET

L0492:  ; <- called x2
    0492  06 09                 LD B,9
    0494  0E 05                 LD C,5
    0496  DD 21 C8 04           LD IX,0x4c8

L049A:
    049A  3E 01                 LD A,1
    049C  32 60 40              LD (0x4060),A    ; CUR_X
    049F  79                    LD A,C
    04A0  32 61 40              LD (0x4061),A    ; CUR_Y
    04A3  DD 7E 00              LD A,(IX)
    04A6  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    04A9  DD 23                 INC IX
    04AB  0C                    INC C
    04AC  10 EC                 DJNZ 0x049a
    04AE  06 09                 LD B,9
    04B0  0E 05                 LD C,5

L04B2:
    04B2  3E 29                 LD A,0x29
    04B4  32 60 40              LD (0x4060),A    ; CUR_X
    04B7  79                    LD A,C
    04B8  32 61 40              LD (0x4061),A    ; CUR_Y
    04BB  DD 7E 00              LD A,(IX)
    04BE  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    04C1  DD 23                 INC IX
    04C3  0C                    INC C
    04C4  10 EC                 DJNZ 0x04b2
    04C6  C9                    RET
    04C7  00                    NOP
    04C8  01 02 03              LD BC,0x302
    04CB  04                    INC B
    04CC  05                    DEC B
    04CD  06 07                 LD B,7
    04CF  08                    EX AF,AF'
    04D0  09                    ADD HL,BC
    04D1  10 11                 DJNZ 0x04e4
    04D3  12                    LD (DE),A
    04D4  13                    INC DE
    04D5  14                    INC D
    04D6  15                    DEC D
    04D7  16 17                 LD D,0x17
    04D9  18 19                 JR 0x04f4
    04DB  20 21                 JR nz,0x04fe
    04DD  22 23 24              LD (0x2423),HL
    04E0  25                    DEC H
    04E1  26 27                 LD H,0x27
    04E3  28 29                 JR z,0x050e
    04E5  30 31                 JR nc,0x0518
    04E7  32 33 34              LD (0x3433),A
    04EA  35                    DEC (HL)
    04EB  36 37                 LD (HL),0x37
    04ED  38 39                 JR c,0x0528
    04EF  40                    LD B,B
    04F0  41                    LD B,C
    04F1  42                    LD B,D
    04F2  43                    LD B,E
    04F3  44                    LD B,H

L04F4:
    04F4  45                    LD B,L
    04F5  46                    LD B,(HL)
    04F6  47                    LD B,A
    04F7  48                    LD C,B
    04F8  49                    LD C,C
    04F9  50                    LD D,B
    04FA  51                    LD D,C
    04FB  52                    LD D,D
    04FC  53                    LD D,E
    04FD  54                    LD D,H

L04FE:
    04FE  55                    LD D,L
    04FF  56                    LD D,(HL)
    0500  57                    LD D,A
    0501  58                    LD E,B
    0502  59                    LD E,C

L0503:  ; === PRINT_HEX2 ===  ; <- called x31
    0503  F5                    PUSH AF
    0504  CB 3F                 SRL A
    0506  CB 3F                 SRL A
    0508  CB 3F                 SRL A
    050A  CB 3F                 SRL A
    050C  CD 12 05              CALL 0x0512
    050F  F1                    POP AF
    0510  E6 0F                 AND 15

L0512:  ; <- called x1
    0512  F6 30                 OR 0x30
    0514  FE BA                 CP 0xba
    0516  38 02                 JR c,0x051a

L0518:
    0518  C6 07                 ADD A,7

L051A:
    051A  C3 FF 03              JP 0x03ff    ; PUTCHAR

L051D:  ; <- called x2
    051D  0E 00                 LD C,0
    051F  06 12                 LD B,0x12
    0521  DD 21 80 46           LD IX,0x4680

L0525:
    0525  79                    LD A,C
    0526  32 68 40              LD (0x4068),A
    0529  CD 61 05              CALL 0x0561
    052C  3A 60 40              LD A,(0x4060)    ; CUR_X
    052F  C6 03                 ADD A,3
    0531  32 60 40              LD (0x4060),A    ; CUR_X
    0534  DD 7E 20              LD A,(IX+0x20)
    0537  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    053A  3E 30                 LD A,0x30
    053C  CD FF 03              CALL 0x03ff    ; PUTCHAR
    053F  3E 30                 LD A,0x30
    0541  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0544  3A 60 40              LD A,(0x4060)    ; CUR_X
    0547  C6 14                 ADD A,0x14
    0549  32 60 40              LD (0x4060),A    ; CUR_X
    054C  DD 7E 00              LD A,(IX)
    054F  21 C7 04              LD HL,0x4c7
    0552  85                    ADD A,L
    0553  6F                    LD L,A
    0554  30 01                 JR nc,0x0557
    0556  24                    INC H

L0557:
    0557  7E                    LD A,(HL)
    0558  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    055B  DD 23                 INC IX
    055D  0C                    INC C
    055E  10 C5                 DJNZ 0x0525
    0560  C9                    RET

L0561:  ; <- called x6
    0561  F5                    PUSH AF
    0562  E5                    PUSH HL
    0563  3E 01                 LD A,1
    0565  32 60 40              LD (0x4060),A    ; CUR_X
    0568  3A 68 40              LD A,(0x4068)
    056B  FE 09                 CP 9
    056D  38 07                 JR c,0x0576
    056F  D6 09                 SUB 9
    0571  21 60 40              LD HL,0x4060    ; CUR_X
    0574  36 29                 LD (HL),0x29

L0576:
    0576  C6 05                 ADD A,5
    0578  32 61 40              LD (0x4061),A    ; CUR_Y
    057B  E1                    POP HL
    057C  F1                    POP AF
    057D  C9                    RET

L057E:  ; === SCAN_TABLE_SWITCHES ===  ; <- called x1
    057E  3A 1A 42              LD A,(0x421a)
    0581  32 70 42              LD (0x4270),A
    0584  3A 1B 42              LD A,(0x421b)
    0587  32 71 42              LD (0x4271),A
    058A  3A 1C 42              LD A,(0x421c)
    058D  32 72 42              LD (0x4272),A
    0590  06 00                 LD B,0
    0592  0E 08                 LD C,8
    0594  DB 01                 IN A,(0x0001)
    0596  FE FF                 CP 0xff
    0598  28 19                 JR z,0x05b3
    059A  57                    LD D,A
    059B  3E 64                 LD A,0x64
    059D  CD FD 05              CALL 0x05fd
    05A0  DB 01                 IN A,(0x0001)
    05A2  BA                    CP D
    05A3  20 0E                 JR nz,0x05b3
    05A5  2F                    CPL
    05A6  21 70 42              LD HL,0x4270
    05A9  A6                    AND (HL)
    05AA  28 07                 JR z,0x05b3
    05AC  32 1A 42              LD (0x421a),A
    05AF  5F                    LD E,A
    05B0  CD 06 06              CALL 0x0606

L05B3:
    05B3  06 08                 LD B,8
    05B5  0E 10                 LD C,0x10
    05B7  DB 02                 IN A,(0x0002)
    05B9  FE FF                 CP 0xff
    05BB  28 19                 JR z,0x05d6
    05BD  57                    LD D,A
    05BE  3E 64                 LD A,0x64
    05C0  CD FD 05              CALL 0x05fd
    05C3  DB 02                 IN A,(0x0002)
    05C5  BA                    CP D
    05C6  20 0E                 JR nz,0x05d6
    05C8  2F                    CPL
    05C9  21 71 42              LD HL,0x4271
    05CC  A6                    AND (HL)
    05CD  28 07                 JR z,0x05d6
    05CF  32 1B 42              LD (0x421b),A
    05D2  5F                    LD E,A
    05D3  CD 06 06              CALL 0x0606

L05D6:
    05D6  06 10                 LD B,0x10
    05D8  0E 18                 LD C,0x18
    05DA  DB 03                 IN A,(0x0003)
    05DC  E6 03                 AND 3
    05DE  FE 03                 CP 3
    05E0  C8                    RET z
    05E1  57                    LD D,A
    05E2  3E 64                 LD A,0x64
    05E4  CD FD 05              CALL 0x05fd
    05E7  DB 03                 IN A,(0x0003)
    05E9  E6 03                 AND 3
    05EB  BA                    CP D
    05EC  C0                    RET nz
    05ED  2F                    CPL
    05EE  21 72 42              LD HL,0x4272
    05F1  A6                    AND (HL)
    05F2  E6 03                 AND 3
    05F4  C8                    RET z
    05F5  32 1C 42              LD (0x421c),A
    05F8  5F                    LD E,A
    05F9  CD 06 06              CALL 0x0606
    05FC  C9                    RET

L05FD:  ; <- called x3
    05FD  F5                    PUSH AF

L05FE:
    05FE  3D                    DEC A
    05FF  20 FD                 JR nz,0x05fe
    0601  F1                    POP AF
    0602  3D                    DEC A
    0603  20 F8                 JR nz,0x05fd
    0605  C9                    RET

L0606:  ; <- called x3
    0606  CB 3B                 SRL E
    0608  38 06                 JR c,0x0610

L060A:
    060A  04                    INC B
    060B  78                    LD A,B
    060C  B9                    CP C
    060D  20 F7                 JR nz,0x0606
    060F  C9                    RET

L0610:
    0610  D5                    PUSH DE
    0611  C5                    PUSH BC
    0612  78                    LD A,B
    0613  32 68 40              LD (0x4068),A
    0616  CD 61 05              CALL 0x0561
    0619  3A 68 40              LD A,(0x4068)
    061C  21 C8 04              LD HL,0x4c8
    061F  85                    ADD A,L
    0620  6F                    LD L,A
    0621  30 01                 JR nc,0x0624
    0623  24                    INC H

L0624:
    0624  7E                    LD A,(HL)
    0625  CB 3F                 SRL A
    0627  CB 3F                 SRL A
    0629  CB 3F                 SRL A
    062B  CB 3F                 SRL A
    062D  F6 B0                 OR 0xb0
    062F  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0632  7E                    LD A,(HL)
    0633  E6 0F                 AND 15
    0635  F6 B0                 OR 0xb0
    0637  CD FF 03              CALL 0x03ff    ; PUTCHAR
    063A  3A 60 40              LD A,(0x4060)    ; CUR_X
    063D  C6 06                 ADD A,6
    063F  32 60 40              LD (0x4060),A    ; CUR_X
    0642  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    0645  DD 2A 6B 40           LD IX,(0x406b)
    0649  DD 7E 00              LD A,(IX)
    064C  6F                    LD L,A
    064D  FE 12                 CP 0x12
    064F  38 1A                 JR c,0x066b
    0651  3E 50                 LD A,0x50
    0653  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0656  7D                    LD A,L
    0657  FE 12                 CP 0x12
    0659  28 1B                 JR z,0x0676
    065B  E6 0F                 AND 15
    065D  FE 02                 CP 2
    065F  38 05                 JR c,0x0666
    0661  7D                    LD A,L
    0662  D6 12                 SUB 0x12
    0664  18 10                 JR 0x0676

L0666:
    0666  7D                    LD A,L
    0667  D6 18                 SUB 0x18
    0669  18 0B                 JR 0x0676

L066B:
    066B  3E 41                 LD A,0x41
    066D  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0670  7D                    LD A,L
    0671  A7                    AND A
    0672  20 02                 JR nz,0x0676
    0674  3E 12                 LD A,0x12

L0676:
    0676  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    0679  3E 3A                 LD A,0x3a
    067B  CD FF 03              CALL 0x03ff    ; PUTCHAR
    067E  DD 7E 01              LD A,(IX+1)
    0681  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    0684  C1                    POP BC
    0685  D1                    POP DE
    0686  C3 0A 06              JP 0x060a

L0689:  ; === GAME_REC_PTR ===  ; <- called x8
    0689  F5                    PUSH AF
    068A  C5                    PUSH BC
    068B  D5                    PUSH DE
    068C  E5                    PUSH HL
    068D  3A 68 40              LD A,(0x4068)
    0690  CB 27                 SLA A
    0692  21 D0 06              LD HL,0x6d0
    0695  85                    ADD A,L
    0696  6F                    LD L,A
    0697  30 01                 JR nc,0x069a
    0699  24                    INC H

L069A:
    069A  4E                    LD C,(HL)
    069B  23                    INC HL
    069C  46                    LD B,(HL)
    069D  3A 68 40              LD A,(0x4068)
    06A0  21 80 46              LD HL,0x4680
    06A3  85                    ADD A,L
    06A4  6F                    LD L,A
    06A5  7E                    LD A,(HL)
    06A6  FE 26                 CP 0x26
    06A8  38 02                 JR c,0x06ac
    06AA  3E 26                 LD A,0x26

L06AC:
    06AC  5F                    LD E,A
    06AD  26 00                 LD H,0
    06AF  6F                    LD L,A
    06B0  CB 25                 SLA L
    06B2  CB 14                 RL H
    06B4  CB 25                 SLA L
    06B6  CB 14                 RL H
    06B8  CB 25                 SLA L
    06BA  CB 14                 RL H
    06BC  7B                    LD A,E
    06BD  85                    ADD A,L
    06BE  6F                    LD L,A
    06BF  30 01                 JR nc,0x06c2
    06C1  24                    INC H

L06C2:
    06C2  09                    ADD HL,BC
    06C3  7C                    LD A,H
    06C4  32 6C 40              LD (0x406c),A
    06C7  7D                    LD A,L
    06C8  32 6B 40              LD (0x406b),A
    06CB  E1                    POP HL
    06CC  D1                    POP DE
    06CD  C1                    POP BC
    06CE  F1                    POP AF
    06CF  C9                    RET
    06D0  00                    NOP
    06D1  47                    LD B,A
    06D2  60                    LD H,B
    06D3  48                    LD C,B
    06D4  C0                    RET nz
    06D5  49                    LD C,C
    06D6  20 4B                 JR nz,0x0723
    06D8  80                    ADD A,B
    06D9  4C                    LD C,H
    06DA  E0                    RET po
    06DB  4D                    LD C,L
    06DC  40                    LD B,B
    06DD  4F                    LD C,A
    06DE  A0                    AND B
    06DF  50                    LD D,B
    06E0  00                    NOP
    06E1  52                    LD D,D
    06E2  60                    LD H,B
    06E3  53                    LD D,E
    06E4  C0                    RET nz
    06E5  54                    LD D,H
    06E6  20 56                 JR nz,0x073e
    06E8  80                    ADD A,B
    06E9  57                    LD D,A
    06EA  E0                    RET po
    06EB  58                    LD E,B
    06EC  40                    LD B,B
    06ED  5A                    LD E,D
    06EE  A0                    AND B
    06EF  5B                    LD E,E
    06F0  00                    NOP
    06F1  5D                    LD E,L
    06F2  60                    LD H,B
    06F3  5E                    LD E,(HL)

L06F4:  ; === MENU ===  ; <- called x2
    06F4  3E 0F                 LD A,15
    06F6  32 61 40              LD (0x4061),A    ; CUR_Y
    06F9  32 FB 44              LD (0x44fb),A
    06FC  AF                    XOR A
    06FD  32 7B 44              LD (0x447b),A
    0700  CD 3A 01              CALL 0x013a
    0703  3E 10                 LD A,0x10
    0705  32 61 40              LD (0x4061),A    ; CUR_Y
    0708  3E 01                 LD A,1
    070A  32 60 40              LD (0x4060),A    ; CUR_X
    070D  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0710  C9 D1 20 D4 BB 20 ..  DB "\xC9\xD1 \xD4\xBB \xFB  \xF1 \xBE\xBF\x96\x97\x9A\x9B\x9E\x9F  \xF3 \xA2\xA3\x9A\x9B\x9E\x9F  \xF5 \xC9\xD1 \xC2\xC3  \xF7 \xA6\xA7\xAA\xAB\xAE\xAF\xCC\xC8  \xF9 \x7A\x7B\xBE\xBF\xAE\xAF\xCC\xC8 ",0
    0750  21 61 40              LD HL,0x4061    ; CUR_Y
    0753  34                    INC (HL)
    0754  3E 01                 LD A,1
    0756  32 60 40              LD (0x4060),A    ; CUR_X
    0759  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    075C  D2 D3 20 BC BD 20 ..  DB "\xD2\xD3 \xBC\xBD \xFB  \xF2 [_]\xD5\x98\x99\x9C\x9D\xFC\xA1  \xF4 \xA4\xA5\x9C\x9D\xFC\xA1  \xF6 \xD2\xD3 \xC4\xC5  \xF8 \xA8\xA9\xAC\xAD\xCA\xCB\xCE\xCF  \xFA \x7C\x7D\xE4\xE5\xCA\xCB\xCE\xCF ",0
    079C  21 61 40              LD HL,0x4061    ; CUR_Y
    079F  34                    INC (HL)
    07A0  34                    INC (HL)
    07A1  3E 01                 LD A,1
    07A3  32 60 40              LD (0x4060),A    ; CUR_X
    07A6  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    07A9  C9 D1 20 D4 BB 20 ..  DB "\xC9\xD1 \xD4\xBB \xE6\xE7\xEA\xEB \xEE\xEF",0
    07B7  21 61 40              LD HL,0x4061    ; CUR_Y
    07BA  34                    INC (HL)
    07BB  7E                    LD A,(HL)
    07BC  32 FB 44              LD (0x44fb),A
    07BF  3E 01                 LD A,1
    07C1  32 60 40              LD (0x4060),A    ; CUR_X
    07C4  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    07C7  D2 D3 20 BC BD 20 ..  DB "\xD2\xD3 \xBC\xBD \xE8\xE9\xEC\xED \xF0 ",0
    07D5  3E 0E                 LD A,14
    07D7  32 7B 44              LD (0x447b),A

L07DA:
    07DA  CD D1 08              CALL 0x08d1    ; GETKEY
    07DD  FE 30                 CP 0x30
    07DF  28 F9                 JR z,0x07da
    07E1  FE 36                 CP 0x36
    07E3  38 0C                 JR c,0x07f1    ; MENU_DISPATCH
    07E5  FE 47                 CP 0x47
    07E7  CA 24 08              JP z,0x0824    ; KEY_G_SET_PASSWORD
    07EA  FE 46                 CP 0x46
    07EC  20 EC                 JR nz,0x07da
    07EE  C3 DE 09              JP 0x09de    ; KEY_F_CLEAR_ALL

L07F1:  ; === MENU_DISPATCH ===
    07F1  3E 0F                 LD A,15
    07F3  32 FB 44              LD (0x44fb),A
    07F6  AF                    XOR A
    07F7  32 7B 44              LD (0x447b),A
    07FA  CD 3A 01              CALL 0x013a
    07FD  3A 67 40              LD A,(0x4067)
    0800  E6 0F                 AND 15
    0802  3D                    DEC A
    0803  CB 27                 SLA A
    0805  21 1A 08              LD HL,0x81a
    0808  85                    ADD A,L
    0809  6F                    LD L,A
    080A  30 01                 JR nc,0x080d
    080C  24                    INC H

L080D:
    080D  7E                    LD A,(HL)
    080E  32 6B 40              LD (0x406b),A
    0811  23                    INC HL
    0812  7E                    LD A,(HL)
    0813  32 6C 40              LD (0x406c),A
    0816  2A 6B 40              LD HL,(0x406b)
    0819  E9                    JP (HL)
    081A  D8                    RET c
    081B  1E 26                 LD E,0x26
    081D  16 EB                 LD D,0xeb
    081F  0F                    RRCA
    0820  0A                    LD A,(BC)
    0821  0E 97                 LD C,0x97
    0823  0B                    DEC BC

L0824:  ; === KEY_G_SET_PASSWORD ===
    0824  CD 01 0B              CALL 0x0b01    ; ASK_PASSWORD
    0827  3E 11                 LD A,0x11
    0829  32 61 40              LD (0x4061),A    ; CUR_Y
    082C  32 FB 44              LD (0x44fb),A
    082F  3E 0A                 LD A,10
    0831  32 60 40              LD (0x4060),A    ; CUR_X
    0834  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0837  55 20 44 20 2E 20 ..  DB "새 암 호 를  입 력 하 시 요  !",0
    084D  3E 20                 LD A,0x20
    084F  32 7B 44              LD (0x447b),A

L0852:
    0852  CD D1 08              CALL 0x08d1    ; GETKEY
    0855  FE 42                 CP 0x42
    0857  C8                    RET z
    0858  FE 3A                 CP 0x3a
    085A  30 F6                 JR nc,0x0852
    085C  F6 80                 OR 0x80
    085E  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0861  CB 27                 SLA A
    0863  CB 27                 SLA A
    0865  CB 27                 SLA A
    0867  CB 27                 SLA A
    0869  32 F5 40              LD (0x40f5),A
    086C  21 7B 44              LD HL,0x447b
    086F  34                    INC (HL)

L0870:
    0870  CD D1 08              CALL 0x08d1    ; GETKEY
    0873  FE 42                 CP 0x42
    0875  C8                    RET z
    0876  FE 3A                 CP 0x3a
    0878  30 F6                 JR nc,0x0870
    087A  F6 80                 OR 0x80
    087C  CD FF 03              CALL 0x03ff    ; PUTCHAR
    087F  E6 0F                 AND 15
    0881  21 F5 40              LD HL,0x40f5
    0884  B6                    OR (HL)
    0885  77                    LD (HL),A
    0886  21 7B 44              LD HL,0x447b
    0889  34                    INC (HL)

L088A:
    088A  CD D1 08              CALL 0x08d1    ; GETKEY
    088D  FE 42                 CP 0x42
    088F  C8                    RET z
    0890  FE 3A                 CP 0x3a
    0892  30 F6                 JR nc,0x088a
    0894  F6 80                 OR 0x80
    0896  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0899  CB 27                 SLA A
    089B  CB 27                 SLA A
    089D  CB 27                 SLA A
    089F  CB 27                 SLA A
    08A1  32 F4 40              LD (0x40f4),A
    08A4  21 7B 44              LD HL,0x447b
    08A7  34                    INC (HL)

L08A8:
    08A8  CD D1 08              CALL 0x08d1    ; GETKEY
    08AB  FE 42                 CP 0x42
    08AD  C8                    RET z
    08AE  FE 3A                 CP 0x3a
    08B0  30 F6                 JR nc,0x08a8
    08B2  F6 80                 OR 0x80
    08B4  CD FF 03              CALL 0x03ff    ; PUTCHAR
    08B7  E6 0F                 AND 15
    08B9  21 F4 40              LD HL,0x40f4
    08BC  B6                    OR (HL)
    08BD  77                    LD (HL),A
    08BE  CD C1 0A              CALL 0x0ac1    ; ASK_YES_NO
    08C1  FE 45                 CP 0x45
    08C3  C0                    RET nz
    08C4  3A F4 40              LD A,(0x40f4)
    08C7  32 F0 40              LD (0x40f0),A
    08CA  3A F5 40              LD A,(0x40f5)
    08CD  32 F1 40              LD (0x40f1),A
    08D0  C9                    RET

L08D1:  ; === GETKEY ===  ; <- called x36
    08D1  CD 52 01              CALL 0x0152
    08D4  CD 03 09              CALL 0x0903

L08D7:
    08D7  CD 23 09              CALL 0x0923    ; SCAN_KEYPAD
    08DA  CD 00 28              CALL 0x2800    ; POLL
    08DD  A7                    AND A
    08DE  28 F7                 JR z,0x08d7
    08E0  32 67 40              LD (0x4067),A

L08E3:
    08E3  CD 23 09              CALL 0x0923    ; SCAN_KEYPAD
    08E6  CD 00 28              CALL 0x2800    ; POLL
    08E9  A7                    AND A
    08EA  20 F7                 JR nz,0x08e3
    08EC  C5                    PUSH BC
    08ED  06 80                 LD B,0x80

L08EF:
    08EF  3A 00 E0              LD A,(0xe000)
    08F2  3E 04                 LD A,4

L08F4:
    08F4  F5                    PUSH AF

L08F5:
    08F5  3D                    DEC A
    08F6  20 FD                 JR nz,0x08f5
    08F8  F1                    POP AF
    08F9  3D                    DEC A
    08FA  20 F8                 JR nz,0x08f4
    08FC  10 F1                 DJNZ 0x08ef
    08FE  C1                    POP BC
    08FF  3A 67 40              LD A,(0x4067)
    0902  C9                    RET

L0903:  ; <- called x1
    0903  3E 0F                 LD A,15
    0905  32 00 C0              LD (0xc000),A
    0908  3A 7B 44              LD A,(0x447b)
    090B  FE 50                 CP 0x50
    090D  D0                    RET nc
    090E  21 7B 43              LD HL,0x437b
    0911  86                    ADD A,(HL)
    0912  32 01 C0              LD (0xc001),A
    0915  3E 0E                 LD A,14
    0917  32 00 C0              LD (0xc000),A
    091A  3A FB 43              LD A,(0x43fb)
    091D  CE 00                 ADC A,0
    091F  32 01 C0              LD (0xc001),A
    0922  C9                    RET

L0923:  ; === SCAN_KEYPAD ===  ; <- called x2
    0923  3E 0E                 LD A,14
    0925  32 00 F0              LD (0xf000),A
    0928  00                    NOP
    0929  00                    NOP
    092A  00                    NOP
    092B  C5                    PUSH BC

L092C:
    092C  DB 00                 IN A,(0x0000)
    092E  47                    LD B,A
    092F  DB 00                 IN A,(0x0000)
    0931  B8                    CP B
    0932  20 F8                 JR nz,0x092c
    0934  C1                    POP BC
    0935  CB 47                 BIT 0,A
    0937  20 03                 JR nz,0x093c
    0939  3E 37                 LD A,0x37
    093B  C9                    RET

L093C:
    093C  CB 4F                 BIT 1,A
    093E  20 03                 JR nz,0x0943
    0940  3E 34                 LD A,0x34
    0942  C9                    RET

L0943:
    0943  CB 57                 BIT 2,A
    0945  20 03                 JR nz,0x094a
    0947  3E 31                 LD A,0x31
    0949  C9                    RET

L094A:
    094A  CB 5F                 BIT 3,A
    094C  20 03                 JR nz,0x0951
    094E  3E 42                 LD A,0x42
    0950  C9                    RET

L0951:
    0951  3E 0D                 LD A,13
    0953  32 00 F0              LD (0xf000),A
    0956  00                    NOP
    0957  00                    NOP
    0958  00                    NOP
    0959  C5                    PUSH BC

L095A:
    095A  DB 00                 IN A,(0x0000)
    095C  47                    LD B,A
    095D  DB 00                 IN A,(0x0000)
    095F  B8                    CP B
    0960  20 F8                 JR nz,0x095a
    0962  C1                    POP BC
    0963  CB 47                 BIT 0,A
    0965  20 03                 JR nz,0x096a
    0967  3E 38                 LD A,0x38
    0969  C9                    RET

L096A:
    096A  CB 4F                 BIT 1,A
    096C  20 03                 JR nz,0x0971
    096E  3E 35                 LD A,0x35
    0970  C9                    RET

L0971:
    0971  CB 57                 BIT 2,A
    0973  20 03                 JR nz,0x0978
    0975  3E 32                 LD A,0x32
    0977  C9                    RET

L0978:
    0978  CB 5F                 BIT 3,A
    097A  20 03                 JR nz,0x097f
    097C  3E 30                 LD A,0x30
    097E  C9                    RET

L097F:
    097F  3E 0B                 LD A,11
    0981  32 00 F0              LD (0xf000),A
    0984  00                    NOP
    0985  00                    NOP
    0986  00                    NOP
    0987  C5                    PUSH BC

L0988:
    0988  DB 00                 IN A,(0x0000)
    098A  47                    LD B,A
    098B  DB 00                 IN A,(0x0000)
    098D  B8                    CP B
    098E  20 F8                 JR nz,0x0988
    0990  C1                    POP BC
    0991  CB 47                 BIT 0,A
    0993  20 03                 JR nz,0x0998
    0995  3E 39                 LD A,0x39
    0997  C9                    RET

L0998:
    0998  CB 4F                 BIT 1,A
    099A  20 03                 JR nz,0x099f
    099C  3E 36                 LD A,0x36
    099E  C9                    RET

L099F:
    099F  CB 57                 BIT 2,A
    09A1  20 03                 JR nz,0x09a6
    09A3  3E 33                 LD A,0x33
    09A5  C9                    RET

L09A6:
    09A6  CB 5F                 BIT 3,A
    09A8  20 03                 JR nz,0x09ad
    09AA  3E 45                 LD A,0x45
    09AC  C9                    RET

L09AD:
    09AD  3E 07                 LD A,7
    09AF  32 00 F0              LD (0xf000),A
    09B2  00                    NOP
    09B3  00                    NOP
    09B4  00                    NOP
    09B5  C5                    PUSH BC

L09B6:
    09B6  DB 00                 IN A,(0x0000)
    09B8  47                    LD B,A
    09B9  DB 00                 IN A,(0x0000)
    09BB  B8                    CP B
    09BC  20 F8                 JR nz,0x09b6
    09BE  C1                    POP BC
    09BF  CB 47                 BIT 0,A
    09C1  20 03                 JR nz,0x09c6
    09C3  3E 46                 LD A,0x46
    09C5  C9                    RET

L09C6:
    09C6  CB 4F                 BIT 1,A
    09C8  20 03                 JR nz,0x09cd
    09CA  3E 47                 LD A,0x47
    09CC  C9                    RET

L09CD:
    09CD  CB 57                 BIT 2,A
    09CF  20 03                 JR nz,0x09d4
    09D1  3E 00                 LD A,0
    09D3  C9                    RET

L09D4:
    09D4  CB 5F                 BIT 3,A
    09D6  20 03                 JR nz,0x09db
    09D8  3E 00                 LD A,0
    09DA  C9                    RET

L09DB:
    09DB  3E 00                 LD A,0
    09DD  C9                    RET

L09DE:  ; === KEY_F_CLEAR_ALL ===
    09DE  CD 01 0B              CALL 0x0b01    ; ASK_PASSWORD
    09E1  00                    NOP
    09E2  CD C1 0A              CALL 0x0ac1    ; ASK_YES_NO
    09E5  FE 45                 CP 0x45
    09E7  C0                    RET nz
    09E8  F3                    DI
    09E9  31 F0 5F              LD SP,0x5ff0
    09EC  AF                    XOR A
    09ED  32 00 40              LD (0x4000),A
    09F0  CD 2C 01              CALL 0x012c
    09F3  3E 07                 LD A,7
    09F5  32 61 40              LD (0x4061),A    ; CUR_Y
    09F8  3E 20                 LD A,0x20
    09FA  32 60 40              LD (0x4060),A    ; CUR_X
    09FD  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0A00  39 33 30 31 31 35 ..  DB "930115",0
    0A07  3E 0C                 LD A,12
    0A09  32 61 40              LD (0x4061),A    ; CUR_Y
    0A0C  3E 1A                 LD A,0x1a
    0A0E  32 60 40              LD (0x4060),A    ; CUR_X
    0A11  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0A14  2A 20 2B 20 C7 20 ..  DB "테 이 블  스 위 치 를  내 리 시 오",0
    0A2C  3E 14                 LD A,0x14
    0A2E  32 61 40              LD (0x4061),A    ; CUR_Y
    0A31  3E 1A                 LD A,0x1a
    0A33  32 60 40              LD (0x4060),A    ; CUR_X
    0A36  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0A39  30 30 30 30 30 30 ..  DB "00000000000000000000",0

L0A4E:
    0A4E  DB 01                 IN A,(0x0001)
    0A50  EE FF                 XOR 0xff
    0A52  20 FA                 JR nz,0x0a4e
    0A54  DB 02                 IN A,(0x0002)
    0A56  EE FF                 XOR 0xff
    0A58  20 F4                 JR nz,0x0a4e
    0A5A  DB 03                 IN A,(0x0003)
    0A5C  EE FF                 XOR 0xff
    0A5E  20 EE                 JR nz,0x0a4e
    0A60  CD B0 01              CALL 0x01b0    ; DRAW_MAIN_SCREEN
    0A63  CD 92 04              CALL 0x0492
    0A66  21 00 45              LD HL,0x4500
    0A69  11 01 45              LD DE,0x4501
    0A6C  36 00                 LD (HL),0
    0A6E  01 47 00              LD BC,0x47
    0A71  ED B0                 LDIR
    0A73  21 1A 42              LD HL,0x421a
    0A76  11 1B 42              LD DE,0x421b
    0A79  36 00                 LD (HL),0
    0A7B  01 05 00              LD BC,5
    0A7E  ED B0                 LDIR
    0A80  21 06 42              LD HL,0x4206
    0A83  11 07 42              LD DE,0x4207
    0A86  36 00                 LD (HL),0
    0A88  01 05 00              LD BC,5
    0A8B  ED B0                 LDIR
    0A8D  21 80 46              LD HL,0x4680
    0A90  11 81 46              LD DE,0x4681
    0A93  36 00                 LD (HL),0
    0A95  01 17 00              LD BC,0x17
    0A98  ED B0                 LDIR
    0A9A  21 A0 45              LD HL,0x45a0
    0A9D  11 A1 45              LD DE,0x45a1
    0AA0  36 00                 LD (HL),0
    0AA2  01 17 00              LD BC,0x17
    0AA5  ED B0                 LDIR
    0AA7  21 00 47              LD HL,0x4700
    0AAA  11 01 47              LD DE,0x4701
    0AAD  36 00                 LD (HL),0
    0AAF  01 80 18              LD BC,0x1880
    0AB2  ED B0                 LDIR
    0AB4  CD 1D 05              CALL 0x051d
    0AB7  3E FF                 LD A,0xff
    0AB9  32 00 40              LD (0x4000),A

L0ABC:
    0ABC  CD F4 06              CALL 0x06f4    ; MENU
    0ABF  18 FB                 JR 0x0abc

L0AC1:  ; === ASK_YES_NO ===  ; <- called x5
    0AC1  3E 14                 LD A,0x14
    0AC3  32 61 40              LD (0x4061),A    ; CUR_Y
    0AC6  32 FB 44              LD (0x44fb),A
    0AC9  3E 05                 LD A,5
    0ACB  32 60 40              LD (0x4060),A    ; CUR_X
    0ACE  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0AD1  56 20 57 20 FD 20 ..  DB "진 행 ( Y e s )  정 지 ( N o ) !",0
    0AEE  3E 21                 LD A,0x21
    0AF0  32 7B 44              LD (0x447b),A

L0AF3:
    0AF3  CD D1 08              CALL 0x08d1    ; GETKEY
    0AF6  FE C9                 CP 0xc9
    0AF8  C8                    RET z
    0AF9  FE 45                 CP 0x45
    0AFB  C8                    RET z
    0AFC  FE 42                 CP 0x42
    0AFE  C8                    RET z
    0AFF  18 F2                 JR 0x0af3

L0B01:  ; === ASK_PASSWORD ===  ; <- called x3
    0B01  3E 0F                 LD A,15
    0B03  32 FB 44              LD (0x44fb),A
    0B06  3E 00                 LD A,0
    0B08  32 7B 44              LD (0x447b),A
    0B0B  CD 3A 01              CALL 0x013a
    0B0E  3E 11                 LD A,0x11
    0B10  32 61 40              LD (0x4061),A    ; CUR_Y
    0B13  32 FB 44              LD (0x44fb),A
    0B16  3E 0A                 LD A,10
    0B18  32 60 40              LD (0x4060),A    ; CUR_X
    0B1B  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0B1E  44 20 2E 20 2F 20 ..  DB "암 호 를  입 력 하 시 요 !",0
    0B31  3E 28                 LD A,0x28
    0B33  32 7B 44              LD (0x447b),A
    0B36  CD D1 08              CALL 0x08d1    ; GETKEY
    0B39  FE 3A                 CP 0x3a
    0B3B  30 4B                 JR nc,0x0b88
    0B3D  CB 27                 SLA A
    0B3F  CB 27                 SLA A
    0B41  CB 27                 SLA A
    0B43  CB 27                 SLA A
    0B45  32 F5 40              LD (0x40f5),A
    0B48  CD D1 08              CALL 0x08d1    ; GETKEY
    0B4B  FE 3A                 CP 0x3a
    0B4D  30 39                 JR nc,0x0b88
    0B4F  E6 0F                 AND 15
    0B51  47                    LD B,A
    0B52  3A F5 40              LD A,(0x40f5)
    0B55  B0                    OR B
    0B56  32 F5 40              LD (0x40f5),A
    0B59  CD D1 08              CALL 0x08d1    ; GETKEY
    0B5C  FE 3A                 CP 0x3a
    0B5E  30 28                 JR nc,0x0b88
    0B60  CB 27                 SLA A
    0B62  CB 27                 SLA A
    0B64  CB 27                 SLA A
    0B66  CB 27                 SLA A
    0B68  32 F4 40              LD (0x40f4),A
    0B6B  CD D1 08              CALL 0x08d1    ; GETKEY
    0B6E  FE 3A                 CP 0x3a
    0B70  30 16                 JR nc,0x0b88
    0B72  E6 0F                 AND 15
    0B74  47                    LD B,A
    0B75  3A F4 40              LD A,(0x40f4)
    0B78  B0                    OR B
    0B79  21 F0 40              LD HL,0x40f0
    0B7C  BE                    CP (HL)
    0B7D  20 09                 JR nz,0x0b88
    0B7F  3A F5 40              LD A,(0x40f5)
    0B82  21 F1 40              LD HL,0x40f1
    0B85  BE                    CP (HL)
    0B86  28 01                 JR z,0x0b89

L0B88:
    0B88  F1                    POP AF

L0B89:
    0B89  3E 0F                 LD A,15
    0B8B  32 FB 44              LD (0x44fb),A
    0B8E  3E 00                 LD A,0
    0B90  32 7B 44              LD (0x447b),A
    0B93  CD 3A 01              CALL 0x013a
    0B96  C9                    RET

L0B97:  ; === MENU5_SET_TIME ===
    0B97  CD 01 0B              CALL 0x0b01    ; ASK_PASSWORD
    0B9A  3E 0F                 LD A,15
    0B9C  32 61 40              LD (0x4061),A    ; CUR_Y
    0B9F  3E 01                 LD A,1
    0BA1  32 60 40              LD (0x4060),A    ; CUR_X
    0BA4  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0BA7  22 20 26 20 06 20 ..  DB "시 간 조 정 :   오 전 ( 0 ) 오 후 ( 1 ) !",0

L0BC9:
    0BC9  3E 0F                 LD A,15
    0BCB  32 FB 44              LD (0x44fb),A
    0BCE  32 61 40              LD (0x4061),A    ; CUR_Y
    0BD1  3E 22                 LD A,0x22
    0BD3  32 60 40              LD (0x4060),A    ; CUR_X
    0BD6  32 7B 44              LD (0x447b),A

L0BD9:
    0BD9  CD D1 08              CALL 0x08d1    ; GETKEY
    0BDC  FE 30                 CP 0x30
    0BDE  28 13                 JR z,0x0bf3
    0BE0  FE 31                 CP 0x31
    0BE2  28 05                 JR z,0x0be9
    0BE4  FE 42                 CP 0x42
    0BE6  20 F1                 JR nz,0x0bd9
    0BE8  C9                    RET

L0BE9:
    0BE9  32 12 42              LD (0x4212),A
    0BEC  3E 50                 LD A,0x50
    0BEE  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0BF1  18 08                 JR 0x0bfb

L0BF3:
    0BF3  32 12 42              LD (0x4212),A
    0BF6  3E 41                 LD A,0x41
    0BF8  CD FF 03              CALL 0x03ff    ; PUTCHAR

L0BFB:
    0BFB  3E 4D                 LD A,0x4d
    0BFD  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0C00  3E 10                 LD A,0x10
    0C02  32 61 40              LD (0x4061),A    ; CUR_Y
    0C05  3E 01                 LD A,1
    0C07  32 60 40              LD (0x4060),A    ; CUR_X
    0C0A  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0C0D  20 20 20 20 20 20 ..  DB "            시 간  ( 0 1 - 1 2 ) !",0
    0C2E  3E 10                 LD A,0x10
    0C30  32 61 40              LD (0x4061),A    ; CUR_Y
    0C33  32 FB 44              LD (0x44fb),A
    0C36  3E 21                 LD A,0x21
    0C38  32 60 40              LD (0x4060),A    ; CUR_X
    0C3B  32 7B 44              LD (0x447b),A

L0C3E:
    0C3E  CD D1 08              CALL 0x08d1    ; GETKEY
    0C41  FE 30                 CP 0x30
    0C43  28 09                 JR z,0x0c4e
    0C45  FE 31                 CP 0x31
    0C47  28 05                 JR z,0x0c4e
    0C49  FE 42                 CP 0x42
    0C4B  20 F1                 JR nz,0x0c3e
    0C4D  C9                    RET

L0C4E:
    0C4E  32 11 42              LD (0x4211),A
    0C51  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0C54  21 7B 44              LD HL,0x447b
    0C57  34                    INC (HL)

L0C58:
    0C58  CD D1 08              CALL 0x08d1    ; GETKEY
    0C5B  FE 42                 CP 0x42
    0C5D  C8                    RET z
    0C5E  FE 3A                 CP 0x3a
    0C60  30 F6                 JR nc,0x0c58
    0C62  32 10 42              LD (0x4210),A
    0C65  3A 11 42              LD A,(0x4211)
    0C68  FE 30                 CP 0x30
    0C6A  28 09                 JR z,0x0c75
    0C6C  3A 10 42              LD A,(0x4210)
    0C6F  FE 33                 CP 0x33
    0C71  30 E5                 JR nc,0x0c58
    0C73  18 07                 JR 0x0c7c

L0C75:
    0C75  3A 10 42              LD A,(0x4210)
    0C78  FE 30                 CP 0x30
    0C7A  28 DC                 JR z,0x0c58

L0C7C:
    0C7C  3A 10 42              LD A,(0x4210)
    0C7F  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0C82  3E 11                 LD A,0x11
    0C84  32 61 40              LD (0x4061),A    ; CUR_Y
    0C87  3E 01                 LD A,1
    0C89  32 60 40              LD (0x4060),A    ; CUR_X
    0C8C  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0C8F  20 20 20 20 20 20 ..  DB "            분    ( 0 0 - 5 9 ) !",0
    0CB0  3E 11                 LD A,0x11
    0CB2  32 61 40              LD (0x4061),A    ; CUR_Y
    0CB5  32 FB 44              LD (0x44fb),A
    0CB8  3E 21                 LD A,0x21
    0CBA  32 60 40              LD (0x4060),A    ; CUR_X
    0CBD  32 7B 44              LD (0x447b),A

L0CC0:
    0CC0  CD D1 08              CALL 0x08d1    ; GETKEY
    0CC3  FE 42                 CP 0x42
    0CC5  C8                    RET z
    0CC6  FE 36                 CP 0x36
    0CC8  30 F6                 JR nc,0x0cc0
    0CCA  32 0F 42              LD (0x420f),A
    0CCD  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0CD0  21 7B 44              LD HL,0x447b
    0CD3  34                    INC (HL)

L0CD4:
    0CD4  CD D1 08              CALL 0x08d1    ; GETKEY
    0CD7  FE 42                 CP 0x42
    0CD9  C8                    RET z
    0CDA  FE 41                 CP 0x41
    0CDC  30 F6                 JR nc,0x0cd4
    0CDE  32 0E 42              LD (0x420e),A
    0CE1  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0CE4  3E 12                 LD A,0x12
    0CE6  32 61 40              LD (0x4061),A    ; CUR_Y
    0CE9  3E 01                 LD A,1
    0CEB  32 60 40              LD (0x4060),A    ; CUR_X
    0CEE  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0CF1  20 20 20 20 20 20 ..  DB "            초    ( 0 0 - 5 9 ) !",0
    0D12  3E 12                 LD A,0x12
    0D14  32 61 40              LD (0x4061),A    ; CUR_Y
    0D17  32 FB 44              LD (0x44fb),A
    0D1A  3E 21                 LD A,0x21
    0D1C  32 60 40              LD (0x4060),A    ; CUR_X
    0D1F  32 7B 44              LD (0x447b),A

L0D22:
    0D22  CD D1 08              CALL 0x08d1    ; GETKEY
    0D25  FE 42                 CP 0x42
    0D27  C8                    RET z
    0D28  FE 36                 CP 0x36
    0D2A  30 F6                 JR nc,0x0d22
    0D2C  32 0D 42              LD (0x420d),A
    0D2F  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0D32  21 7B 44              LD HL,0x447b
    0D35  34                    INC (HL)

L0D36:
    0D36  CD D1 08              CALL 0x08d1    ; GETKEY
    0D39  FE 42                 CP 0x42
    0D3B  C8                    RET z
    0D3C  FE 41                 CP 0x41
    0D3E  30 F6                 JR nc,0x0d36
    0D40  32 0C 42              LD (0x420c),A
    0D43  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0D46  3A 11 42              LD A,(0x4211)
    0D49  CB 27                 SLA A
    0D4B  CB 27                 SLA A
    0D4D  CB 27                 SLA A
    0D4F  CB 27                 SLA A
    0D51  6F                    LD L,A
    0D52  3A 10 42              LD A,(0x4210)
    0D55  E6 0F                 AND 15
    0D57  B5                    OR L
    0D58  32 13 42              LD (0x4213),A
    0D5B  3A 12 42              LD A,(0x4212)
    0D5E  FE 30                 CP 0x30
    0D60  20 11                 JR nz,0x0d73
    0D62  3A 13 42              LD A,(0x4213)
    0D65  FE 12                 CP 0x12
    0D67  20 2E                 JR nz,0x0d97
    0D69  3E 30                 LD A,0x30
    0D6B  32 10 42              LD (0x4210),A
    0D6E  32 11 42              LD (0x4211),A
    0D71  18 24                 JR 0x0d97

L0D73:
    0D73  3A 13 42              LD A,(0x4213)
    0D76  FE 12                 CP 0x12
    0D78  28 1D                 JR z,0x0d97
    0D7A  C6 12                 ADD A,0x12
    0D7C  27                    DAA
    0D7D  32 13 42              LD (0x4213),A
    0D80  E6 0F                 AND 15
    0D82  F6 30                 OR 0x30
    0D84  32 10 42              LD (0x4210),A
    0D87  3A 13 42              LD A,(0x4213)
    0D8A  CB 3F                 SRL A
    0D8C  CB 3F                 SRL A
    0D8E  CB 3F                 SRL A
    0D90  CB 3F                 SRL A
    0D92  F6 30                 OR 0x30
    0D94  32 11 42              LD (0x4211),A

L0D97:
    0D97  3E 14                 LD A,0x14
    0D99  32 61 40              LD (0x4061),A    ; CUR_Y
    0D9C  32 FB 44              LD (0x44fb),A
    0D9F  3E 01                 LD A,1
    0DA1  32 60 40              LD (0x4060),A    ; CUR_X
    0DA4  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0DA7  20 20 20 20 20 20 ..  DB "            진 행 ( Y e s )   정 지 ( N o ) !",0
    0DD1  3E 2A                 LD A,0x2a
    0DD3  32 7B 44              LD (0x447b),A

L0DD6:
    0DD6  CD D1 08              CALL 0x08d1    ; GETKEY
    0DD9  FE 45                 CP 0x45
    0DDB  28 0A                 JR z,0x0de7
    0DDD  FE 42                 CP 0x42
    0DDF  C8                    RET z
    0DE0  FE 41                 CP 0x41
    0DE2  20 F2                 JR nz,0x0dd6
    0DE4  C3 C9 0B              JP 0x0bc9

L0DE7:
    0DE7  3E 01                 LD A,1
    0DE9  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    0DEC  32 0A D0              LD (0xd00a),A
    0DEF  AF                    XOR A
    0DF0  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    0DF3  32 0E D0              LD (0xd00e),A
    0DF6  32 0F D0              LD (0xd00f),A
    0DF9  21 0C 42              LD HL,0x420c
    0DFC  11 00 D0              LD DE,0xd000    ; RTC_REG0
    0DFF  01 06 00              LD BC,6
    0E02  ED B0                 LDIR
    0E04  3E 08                 LD A,8
    0E06  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    0E09  C9                    RET

L0E0A:  ; === MENU4_SET_RATE ===
    0E0A  3E 10                 LD A,0x10
    0E0C  32 61 40              LD (0x4061),A    ; CUR_Y
    0E0F  32 FB 44              LD (0x44fb),A
    0E12  3E 01                 LD A,1
    0E14  32 60 40              LD (0x4060),A    ; CUR_X
    0E17  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0E1A  3D 20 0A 20 06 20 ..  DB "요 금 조 정      보 통  ( 0 )  특 대  ( 1 ) !",0
    0E40  3E 26                 LD A,0x26
    0E42  32 60 40              LD (0x4060),A    ; CUR_X
    0E45  32 7B 44              LD (0x447b),A

L0E48:
    0E48  CD D1 08              CALL 0x08d1    ; GETKEY
    0E4B  FE 42                 CP 0x42
    0E4D  C8                    RET z
    0E4E  FE 30                 CP 0x30
    0E50  28 41                 JR z,0x0e93
    0E52  FE 31                 CP 0x31
    0E54  20 F2                 JR nz,0x0e48
    0E56  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0E59  47 20 4E 20 00        DB "특 대 ",0
    0E5E  3E 11                 LD A,0x11
    0E60  32 61 40              LD (0x4061),A    ; CUR_Y
    0E63  32 FB 44              LD (0x44fb),A
    0E66  3E 05                 LD A,5
    0E68  32 60 40              LD (0x4060),A    ; CUR_X
    0E6B  CD C1 0E              CALL 0x0ec1    ; ASK_TABLE_NO
    0E6E  FE 42                 CP 0x42
    0E70  C8                    RET z
    0E71  CD 71 0F              CALL 0x0f71    ; ASK_AMOUNT
    0E74  FE 42                 CP 0x42
    0E76  C8                    RET z
    0E77  CD C1 0A              CALL 0x0ac1    ; ASK_YES_NO
    0E7A  FE 45                 CP 0x45
    0E7C  28 06                 JR z,0x0e84
    0E7E  FE 41                 CP 0x41
    0E80  CA 0A 0E              JP z,0x0e0a    ; MENU4_SET_RATE
    0E83  C9                    RET

L0E84:
    0E84  21 A0 46              LD HL,0x46a0
    0E87  3A 68 40              LD A,(0x4068)
    0E8A  85                    ADD A,L
    0E8B  6F                    LD L,A
    0E8C  3A B9 46              LD A,(0x46b9)
    0E8F  77                    LD (HL),A
    0E90  C3 1D 05              JP 0x051d

L0E93:
    0E93  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0E96  45 20 46 20 00        DB "보 통 ",0
    0E9B  CD 71 0F              CALL 0x0f71    ; ASK_AMOUNT
    0E9E  FE 42                 CP 0x42
    0EA0  28 0D                 JR z,0x0eaf
    0EA2  CD C1 0A              CALL 0x0ac1    ; ASK_YES_NO
    0EA5  FE 45                 CP 0x45
    0EA7  28 06                 JR z,0x0eaf
    0EA9  FE 41                 CP 0x41
    0EAB  CA 0A 0E              JP z,0x0e0a    ; MENU4_SET_RATE
    0EAE  C9                    RET

L0EAF:
    0EAF  3A B9 46              LD A,(0x46b9)
    0EB2  21 A0 46              LD HL,0x46a0
    0EB5  77                    LD (HL),A
    0EB6  11 A1 46              LD DE,0x46a1
    0EB9  01 17 00              LD BC,0x17
    0EBC  ED B0                 LDIR
    0EBE  C3 1D 05              JP 0x051d

L0EC1:  ; === ASK_TABLE_NO ===  ; <- called x3
    0EC1  3E 01                 LD A,1
    0EC3  32 60 40              LD (0x4060),A    ; CUR_X
    0EC6  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0EC9  20 20 20 20 20 20 ..  DB "             테 이 블  번 호 를  입 력  하 시 요 ( 01 - 18 ) !",0
    0EFD  3E 34                 LD A,0x34
    0EFF  32 60 40              LD (0x4060),A    ; CUR_X
    0F02  32 7B 44              LD (0x447b),A

L0F05:
    0F05  CD D1 08              CALL 0x08d1    ; GETKEY
    0F08  FE 42                 CP 0x42
    0F0A  C8                    RET z
    0F0B  FE 32                 CP 0x32
    0F0D  30 F6                 JR nc,0x0f05
    0F0F  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0F12  CB 27                 SLA A
    0F14  CB 27                 SLA A
    0F16  CB 27                 SLA A
    0F18  CB 27                 SLA A
    0F1A  32 68 40              LD (0x4068),A
    0F1D  21 7B 44              LD HL,0x447b
    0F20  34                    INC (HL)

L0F21:
    0F21  CD D1 08              CALL 0x08d1    ; GETKEY
    0F24  FE 42                 CP 0x42
    0F26  C8                    RET z
    0F27  FE 30                 CP 0x30
    0F29  20 09                 JR nz,0x0f34
    0F2B  21 68 40              LD HL,0x4068
    0F2E  34                    INC (HL)
    0F2F  35                    DEC (HL)
    0F30  28 EF                 JR z,0x0f21
    0F32  18 17                 JR 0x0f4b

L0F34:
    0F34  FE 39                 CP 0x39
    0F36  30 06                 JR nc,0x0f3e
    0F38  FE 3A                 CP 0x3a
    0F3A  30 E5                 JR nc,0x0f21
    0F3C  18 0D                 JR 0x0f4b

L0F3E:
    0F3E  FE 3A                 CP 0x3a
    0F40  30 DF                 JR nc,0x0f21
    0F42  6F                    LD L,A
    0F43  3A 68 40              LD A,(0x4068)
    0F46  FE 10                 CP 0x10
    0F48  28 D7                 JR z,0x0f21
    0F4A  7D                    LD A,L

L0F4B:
    0F4B  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0F4E  E6 0F                 AND 15
    0F50  6F                    LD L,A
    0F51  3A 68 40              LD A,(0x4068)
    0F54  A7                    AND A
    0F55  28 10                 JR z,0x0f67
    0F57  FE 10                 CP 0x10
    0F59  28 07                 JR z,0x0f62
    0F5B  3E 14                 LD A,0x14
    0F5D  32 68 40              LD (0x4068),A
    0F60  18 05                 JR 0x0f67

L0F62:
    0F62  3E 0A                 LD A,10
    0F64  32 68 40              LD (0x4068),A

L0F67:
    0F67  3A 68 40              LD A,(0x4068)
    0F6A  85                    ADD A,L
    0F6B  3D                    DEC A
    0F6C  32 68 40              LD (0x4068),A
    0F6F  3C                    INC A
    0F70  C9                    RET

L0F71:  ; === ASK_AMOUNT ===  ; <- called x2
    0F71  3E 12                 LD A,0x12
    0F73  32 61 40              LD (0x4061),A    ; CUR_Y
    0F76  32 FB 44              LD (0x44fb),A
    0F79  3E 01                 LD A,1
    0F7B  32 60 40              LD (0x4060),A    ; CUR_X
    0F7E  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    0F81  20 20 20 20 20 20 ..  DB "             요 금 입 력  ( 0000 - 9900 ) ! 0000",0
    0FAE  3E 29                 LD A,0x29
    0FB0  32 60 40              LD (0x4060),A    ; CUR_X
    0FB3  32 7B 44              LD (0x447b),A

L0FB6:
    0FB6  CD D1 08              CALL 0x08d1    ; GETKEY
    0FB9  FE 42                 CP 0x42
    0FBB  C8                    RET z
    0FBC  FE 3A                 CP 0x3a
    0FBE  30 F6                 JR nc,0x0fb6
    0FC0  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0FC3  CB 27                 SLA A
    0FC5  CB 27                 SLA A
    0FC7  CB 27                 SLA A
    0FC9  CB 27                 SLA A
    0FCB  32 B9 46              LD (0x46b9),A
    0FCE  21 7B 44              LD HL,0x447b
    0FD1  34                    INC (HL)

L0FD2:
    0FD2  CD D1 08              CALL 0x08d1    ; GETKEY
    0FD5  FE 42                 CP 0x42
    0FD7  C8                    RET z
    0FD8  FE 3A                 CP 0x3a
    0FDA  30 F6                 JR nc,0x0fd2
    0FDC  CD FF 03              CALL 0x03ff    ; PUTCHAR
    0FDF  E6 0F                 AND 15
    0FE1  6F                    LD L,A
    0FE2  3A B9 46              LD A,(0x46b9)
    0FE5  B5                    OR L
    0FE6  32 B9 46              LD (0x46b9),A
    0FE9  AF                    XOR A
    0FEA  C9                    RET

L0FEB:  ; === MENU3_MEMO ===
    0FEB  3E 0F                 LD A,15
    0FED  32 61 40              LD (0x4061),A    ; CUR_Y
    0FF0  32 FB 44              LD (0x44fb),A
    0FF3  3E 05                 LD A,5
    0FF5  32 60 40              LD (0x4060),A    ; CUR_X
    0FF8  CD C1 0E              CALL 0x0ec1    ; ASK_TABLE_NO
    0FFB  FE 42                 CP 0x42
    0FFD  C8                    RET z
    0FFE  3E 10                 LD A,0x10
    1000  32 61 40              LD (0x4061),A    ; CUR_Y
    1003  3E 01                 LD A,1
    1005  32 60 40              LD (0x4060),A    ; CUR_X
    1008  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    100B  0E 20 20 8F 20 20 ..  DB "메  \x8F            1 - 일? 반? ( C? )          2 - 저? 녁? ( B? )",0
    1040  3E 11                 LD A,0x11
    1042  32 61 40              LD (0x4061),A    ; CUR_Y
    1045  3E 01                 LD A,1
    1047  32 60 40              LD (0x4060),A    ; CUR_X
    104A  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    104D  20 20 20 20 20 20 ..  DB "                3 - 시 대 ( A? )          ",0
    1075  21 61 40              LD HL,0x4061    ; CUR_Y
    1078  34                    INC (HL)
    1079  7E                    LD A,(HL)
    107A  32 FB 44              LD (0x44fb),A
    107D  3E 01                 LD A,1
    107F  32 60 40              LD (0x4060),A    ; CUR_X
    1082  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1085  20 20 20 20 20 20 ..  DB "                메 뉴 선 택  ( 1 - 3) !",0
    10A9  3E 24                 LD A,0x24
    10AB  32 7B 44              LD (0x447b),A

L10AE:
    10AE  CD D1 08              CALL 0x08d1    ; GETKEY
    10B1  FE 36                 CP 0x36
    10B3  38 05                 JR c,0x10ba
    10B5  FE 42                 CP 0x42
    10B7  20 F5                 JR nz,0x10ae
    10B9  C9                    RET

L10BA:
    10BA  32 00 41              LD (0x4100),A
    10BD  FE 31                 CP 0x31
    10BF  C2 55 11              JP nz,0x1155
    10C2  3E 00                 LD A,0
    10C4  32 60 40              LD (0x4060),A    ; CUR_X
    10C7  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    10CA  20 20 20 24 20 3F ..  DB "   종 합 일? 반? 요 금 ",0
    10DA  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    10DD  DD 2A 6B 40           LD IX,(0x406b)
    10E1  DD 7E 06              LD A,(IX+6)
    10E4  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    10E7  AF                    XOR A
    10E8  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    10EB  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    10EE  20 20 20 20 4B 20 ..  DB "    일? 반? 요 금 입 력 ( 0000 - 9900 ) ! 0000",0
    1115  3A 60 40              LD A,(0x4060)    ; CUR_X
    1118  D6 04                 SUB 4
    111A  32 60 40              LD (0x4060),A    ; CUR_X
    111D  3E 35                 LD A,0x35
    111F  32 7B 44              LD (0x447b),A

L1122:
    1122  CD D1 08              CALL 0x08d1    ; GETKEY
    1125  FE 42                 CP 0x42
    1127  C8                    RET z
    1128  FE 3A                 CP 0x3a
    112A  30 F6                 JR nc,0x1122
    112C  CD FF 03              CALL 0x03ff    ; PUTCHAR
    112F  CB 27                 SLA A
    1131  CB 27                 SLA A
    1133  CB 27                 SLA A
    1135  CB 27                 SLA A
    1137  32 80 40              LD (0x4080),A
    113A  21 7B 44              LD HL,0x447b
    113D  34                    INC (HL)

L113E:
    113E  CD D1 08              CALL 0x08d1    ; GETKEY
    1141  FE 42                 CP 0x42
    1143  C8                    RET z
    1144  FE 3A                 CP 0x3a
    1146  30 F6                 JR nc,0x113e
    1148  CD FF 03              CALL 0x03ff    ; PUTCHAR
    114B  E6 0F                 AND 15
    114D  21 80 40              LD HL,0x4080
    1150  B6                    OR (HL)
    1151  77                    LD (HL),A
    1152  C3 48 13              JP 0x1348

L1155:
    1155  FE 32                 CP 0x32
    1157  C2 EE 11              JP nz,0x11ee
    115A  3E 00                 LD A,0
    115C  32 60 40              LD (0x4060),A    ; CUR_X
    115F  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1162  20 20 20 24 20 3F ..  DB "   종 합 저? 녁? 요 금 ",0
    1172  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    1175  DD 2A 6B 40           LD IX,(0x406b)
    1179  DD 7E 07              LD A,(IX+7)
    117C  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    117F  3E 00                 LD A,0
    1181  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    1184  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1187  20 20 20 20 C6 20 ..  DB "    입 력 저? 녁? 요 금 ( 0000 - 9900 ) ! 0000",0
    11AE  3A 60 40              LD A,(0x4060)    ; CUR_X
    11B1  D6 04                 SUB 4
    11B3  32 60 40              LD (0x4060),A    ; CUR_X
    11B6  3E 35                 LD A,0x35
    11B8  32 7B 44              LD (0x447b),A

L11BB:
    11BB  CD D1 08              CALL 0x08d1    ; GETKEY
    11BE  FE 42                 CP 0x42
    11C0  C8                    RET z
    11C1  FE 3A                 CP 0x3a
    11C3  30 F6                 JR nc,0x11bb
    11C5  CD FF 03              CALL 0x03ff    ; PUTCHAR
    11C8  CB 27                 SLA A
    11CA  CB 27                 SLA A
    11CC  CB 27                 SLA A
    11CE  CB 27                 SLA A
    11D0  32 80 40              LD (0x4080),A
    11D3  21 7B 44              LD HL,0x447b
    11D6  34                    INC (HL)

L11D7:
    11D7  CD D1 08              CALL 0x08d1    ; GETKEY
    11DA  FE 42                 CP 0x42
    11DC  C8                    RET z
    11DD  FE 3A                 CP 0x3a
    11DF  30 F6                 JR nc,0x11d7
    11E1  CD FF 03              CALL 0x03ff    ; PUTCHAR
    11E4  E6 0F                 AND 15
    11E6  21 80 40              LD HL,0x4080
    11E9  B6                    OR (HL)
    11EA  77                    LD (HL),A
    11EB  C3 48 13              JP 0x1348

L11EE:
    11EE  FE 33                 CP 0x33
    11F0  C2 87 12              JP nz,0x1287
    11F3  3E 00                 LD A,0
    11F5  32 60 40              LD (0x4060),A    ; CUR_X
    11F8  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    11FB  20 20 20 24 20 3F ..  DB "   종 합 시 대 요 금 ",0
    120B  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    120E  DD 2A 6B 40           LD IX,(0x406b)
    1212  DD 7E 08              LD A,(IX+8)
    1215  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    1218  3E 00                 LD A,0
    121A  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    121D  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1220  20 20 20 20 4A 20 ..  DB "    시 대 요 금 입 력 ( 0000 - 9900 ) ! 0000",0
    1247  3E 35                 LD A,0x35
    1249  32 7B 44              LD (0x447b),A
    124C  3A 60 40              LD A,(0x4060)    ; CUR_X
    124F  D6 04                 SUB 4
    1251  32 60 40              LD (0x4060),A    ; CUR_X

L1254:
    1254  CD D1 08              CALL 0x08d1    ; GETKEY
    1257  FE 42                 CP 0x42
    1259  C8                    RET z
    125A  FE 3A                 CP 0x3a
    125C  30 F6                 JR nc,0x1254
    125E  CD FF 03              CALL 0x03ff    ; PUTCHAR
    1261  CB 27                 SLA A
    1263  CB 27                 SLA A
    1265  CB 27                 SLA A
    1267  CB 27                 SLA A
    1269  32 80 40              LD (0x4080),A
    126C  21 7B 44              LD HL,0x447b
    126F  34                    INC (HL)

L1270:
    1270  CD D1 08              CALL 0x08d1    ; GETKEY
    1273  FE 42                 CP 0x42
    1275  C8                    RET z
    1276  FE 3A                 CP 0x3a
    1278  30 F6                 JR nc,0x1270
    127A  CD FF 03              CALL 0x03ff    ; PUTCHAR
    127D  E6 0F                 AND 15
    127F  21 80 40              LD HL,0x4080
    1282  B6                    OR (HL)
    1283  77                    LD (HL),A
    1284  C3 48 13              JP 0x1348

L1287:
    1287  C9                    RET
    1288  3E 3F                 LD A,0x3f
    128A  32 7B 44              LD (0x447b),A

L128D:
    128D  CD D1 08              CALL 0x08d1    ; GETKEY
    1290  FE 42                 CP 0x42
    1292  C8                    RET z
    1293  FE 30                 CP 0x30
    1295  28 22                 JR z,0x12b9
    1297  FE 31                 CP 0x31
    1299  20 F2                 JR nz,0x128d
    129B  CD FF 03              CALL 0x03ff    ; PUTCHAR
    129E  21 7B 44              LD HL,0x447b
    12A1  34                    INC (HL)

L12A2:
    12A2  CD D1 08              CALL 0x08d1    ; GETKEY
    12A5  FE 42                 CP 0x42
    12A7  C8                    RET z
    12A8  FE 39                 CP 0x39
    12AA  30 F6                 JR nc,0x12a2
    12AC  CD FF 03              CALL 0x03ff    ; PUTCHAR
    12AF  E6 0F                 AND 15
    12B1  C6 0A                 ADD A,10
    12B3  32 80 40              LD (0x4080),A
    12B6  C3 48 13              JP 0x1348

L12B9:
    12B9  CD FF 03              CALL 0x03ff    ; PUTCHAR
    12BC  21 7B 44              LD HL,0x447b
    12BF  34                    INC (HL)

L12C0:
    12C0  CD D1 08              CALL 0x08d1    ; GETKEY
    12C3  FE 42                 CP 0x42
    12C5  C8                    RET z
    12C6  FE 3A                 CP 0x3a
    12C8  30 F6                 JR nc,0x12c0
    12CA  FE 30                 CP 0x30
    12CC  28 F2                 JR z,0x12c0
    12CE  CD FF 03              CALL 0x03ff    ; PUTCHAR
    12D1  E6 0F                 AND 15
    12D3  32 80 40              LD (0x4080),A
    12D6  C3 48 13              JP 0x1348
    12D9  FE 35                 CP 0x35
    12DB  C2 AE 10              JP nz,0x10ae
    12DE  3E 00                 LD A,0
    12E0  32 60 40              LD (0x4060),A    ; CUR_X
    12E3  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    12E6  20 20 20 20 20 20 ..  DB "      행\x68\x69\x63\x68 \x64\x6F \x79\x6F\x75 \x77\x61\x6E\x74 A\x2C게\x2C임 계A요7\x2C게요8\x2C임요9산합 :",0
    1315  3E 2E                 LD A,0x2e
    1317  32 7B 44              LD (0x447b),A

L131A:
    131A  CD D1 08              CALL 0x08d1    ; GETKEY
    131D  FE 42                 CP 0x42
    131F  C8                    RET z
    1320  FE 37                 CP 0x37
    1322  28 12                 JR z,0x1336
    1324  FE 38                 CP 0x38
    1326  28 18                 JR z,0x1340
    1328  FE 39                 CP 0x39
    132A  20 EE                 JR nz,0x131a
    132C  32 80 40              LD (0x4080),A
    132F  3E 43                 LD A,0x43
    1331  CD FF 03              CALL 0x03ff    ; PUTCHAR
    1334  18 12                 JR 0x1348

L1336:
    1336  32 80 40              LD (0x4080),A
    1339  3E 41                 LD A,0x41
    133B  CD FF 03              CALL 0x03ff    ; PUTCHAR
    133E  18 08                 JR 0x1348

L1340:
    1340  32 80 40              LD (0x4080),A
    1343  3E 42                 LD A,0x42
    1345  CD FF 03              CALL 0x03ff    ; PUTCHAR

L1348:
    1348  CD C1 0A              CALL 0x0ac1    ; ASK_YES_NO
    134B  FE 42                 CP 0x42
    134D  C8                    RET z
    134E  FE 45                 CP 0x45
    1350  C2 EB 0F              JP nz,0x0feb    ; MENU3_MEMO
    1353  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    1356  DD 2A 6B 40           LD IX,(0x406b)
    135A  3A 00 41              LD A,(0x4100)
    135D  FE 31                 CP 0x31
    135F  28 1F                 JR z,0x1380
    1361  FE 32                 CP 0x32
    1363  28 38                 JR z,0x139d
    1365  FE 33                 CP 0x33
    1367  28 51                 JR z,0x13ba
    1369  FE 34                 CP 0x34
    136B  CA E5 13              JP z,0x13e5
    136E  3A 80 40              LD A,(0x4080)
    1371  E6 0F                 AND 15
    1373  6F                    LD L,A
    1374  DD 7E 05              LD A,(IX+5)
    1377  E6 F0                 AND 0xf0
    1379  B5                    OR L
    137A  DD 77 05              LD (IX+5),A
    137D  C3 D4 13              JP 0x13d4

L1380:
    1380  DD 7E 06              LD A,(IX+6)
    1383  FE 00                 CP 0
    1385  28 0D                 JR z,0x1394
    1387  3A 80 40              LD A,(0x4080)
    138A  DD 86 06              ADD A,(IX+6)
    138D  27                    DAA
    138E  DD 77 06              LD (IX+6),A
    1391  C3 D4 13              JP 0x13d4

L1394:
    1394  3A 80 40              LD A,(0x4080)
    1397  DD 77 06              LD (IX+6),A
    139A  C3 D4 13              JP 0x13d4

L139D:
    139D  DD 7E 07              LD A,(IX+7)
    13A0  FE 00                 CP 0
    13A2  28 0D                 JR z,0x13b1
    13A4  3A 80 40              LD A,(0x4080)
    13A7  DD 86 07              ADD A,(IX+7)
    13AA  27                    DAA
    13AB  DD 77 07              LD (IX+7),A
    13AE  C3 D4 13              JP 0x13d4

L13B1:
    13B1  3A 80 40              LD A,(0x4080)
    13B4  DD 77 07              LD (IX+7),A
    13B7  C3 D4 13              JP 0x13d4

L13BA:
    13BA  DD 7E 08              LD A,(IX+8)
    13BD  FE 00                 CP 0
    13BF  28 0D                 JR z,0x13ce
    13C1  3A 80 40              LD A,(0x4080)
    13C4  DD 86 08              ADD A,(IX+8)
    13C7  27                    DAA
    13C8  DD 77 08              LD (IX+8),A
    13CB  C3 D4 13              JP 0x13d4

L13CE:
    13CE  3A 80 40              LD A,(0x4080)
    13D1  DD 77 08              LD (IX+8),A

L13D4:
    13D4  CD 61 05              CALL 0x0561
    13D7  3A 60 40              LD A,(0x4060)    ; CUR_X
    13DA  C6 25                 ADD A,0x25
    13DC  32 60 40              LD (0x4060),A    ; CUR_X
    13DF  3E 4D                 LD A,0x4d
    13E1  CD FF 03              CALL 0x03ff    ; PUTCHAR
    13E4  C9                    RET

L13E5:
    13E5  3A 80 40              LD A,(0x4080)
    13E8  3D                    DEC A
    13E9  21 68 40              LD HL,0x4068
    13EC  BE                    CP (HL)
    13ED  CA 57 14              JP z,0x1457
    13F0  CD CF 15              CALL 0x15cf
    13F3  3A 80 40              LD A,(0x4080)
    13F6  FE 09                 CP 9
    13F8  30 0E                 JR nc,0x1408
    13FA  47                    LD B,A
    13FB  3A 1A 42              LD A,(0x421a)

L13FE:
    13FE  CB 3F                 SRL A
    1400  05                    DEC B
    1401  20 FB                 JR nz,0x13fe
    1403  DA 36 14              JP c,0x1436
    1406  18 27                 JR 0x142f

L1408:
    1408  FE 11                 CP 0x11
    140A  30 10                 JR nc,0x141c
    140C  D6 08                 SUB 8
    140E  47                    LD B,A
    140F  3A 1B 42              LD A,(0x421b)

L1412:
    1412  CB 3F                 SRL A
    1414  05                    DEC B
    1415  20 FB                 JR nz,0x1412
    1417  DA 36 14              JP c,0x1436
    141A  18 13                 JR 0x142f

L141C:
    141C  20 0A                 JR nz,0x1428
    141E  3A 1C 42              LD A,(0x421c)
    1421  CB 47                 BIT 0,A
    1423  C2 36 14              JP nz,0x1436
    1426  18 07                 JR 0x142f

L1428:
    1428  3A 1C 42              LD A,(0x421c)
    142B  CB 4F                 BIT 1,A
    142D  20 07                 JR nz,0x1436

L142F:
    142F  3E 00                 LD A,0
    1431  32 89 40              LD (0x4089),A
    1434  18 05                 JR 0x143b

L1436:
    1436  3E FF                 LD A,0xff
    1438  32 89 40              LD (0x4089),A

L143B:
    143B  CD 94 14              CALL 0x1494
    143E  78                    LD A,B
    143F  FE 00                 CP 0
    1441  28 14                 JR z,0x1457
    1443  21 80 46              LD HL,0x4680
    1446  3A 80 40              LD A,(0x4080)
    1449  3D                    DEC A
    144A  85                    ADD A,L
    144B  6F                    LD L,A
    144C  7E                    LD A,(HL)
    144D  4F                    LD C,A
    144E  80                    ADD A,B
    144F  FE 25                 CP 0x25
    1451  30 04                 JR nc,0x1457
    1453  CD D6 14              CALL 0x14d6
    1456  C9                    RET

L1457:
    1457  3E 14                 LD A,0x14
    1459  32 61 40              LD (0x4061),A    ; CUR_Y
    145C  32 FB 44              LD (0x44fb),A
    145F  3E 05                 LD A,5
    1461  32 60 40              LD (0x4060),A    ; CUR_X
    1464  3E 28                 LD A,0x28
    1466  32 7B 44              LD (0x447b),A
    1469  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    146C  21 21 20 45 52 52 ..  DB "   보ssYs       P\x6C\x65\x61\x73\x65 \x70\x72\x65\x73\x73 \x61\x6E\x79 \x6B\x65\x79",0
    1490  CD D1 08              CALL 0x08d1    ; GETKEY
    1493  C9                    RET

L1494:  ; <- called x1
    1494  21 80 46              LD HL,0x4680
    1497  3A 68 40              LD A,(0x4068)
    149A  85                    ADD A,L
    149B  6F                    LD L,A
    149C  7E                    LD A,(HL)
    149D  57                    LD D,A
    149E  06 00                 LD B,0
    14A0  AF                    XOR A
    14A1  32 6D 40              LD (0x406d),A
    14A4  CD 86 18              CALL 0x1886
    14A7  DD 2A 6B 40           LD IX,(0x406b)
    14AB  DD 22 87 40           LD (0x4087),IX
    14AF  3A 6D 40              LD A,(0x406d)
    14B2  BA                    CP D
    14B3  C8                    RET z

L14B4:
    14B4  BA                    CP D
    14B5  28 1E                 JR z,0x14d5
    14B7  04                    INC B
    14B8  CD 86 18              CALL 0x1886
    14BB  DD 2A 6B 40           LD IX,(0x406b)
    14BF  DD 7E 05              LD A,(IX+5)
    14C2  E6 F0                 AND 0xf0
    14C4  28 06                 JR z,0x14cc
    14C6  DD 22 87 40           LD (0x4087),IX
    14CA  06 01                 LD B,1

L14CC:
    14CC  3A 6D 40              LD A,(0x406d)
    14CF  3C                    INC A
    14D0  32 6D 40              LD (0x406d),A
    14D3  18 DF                 JR 0x14b4

L14D5:
    14D5  C9                    RET

L14D6:  ; <- called x1
    14D6  79                    LD A,C
    14D7  32 6D 40              LD (0x406d),A
    14DA  21 80 46              LD HL,0x4680
    14DD  3A 68 40              LD A,(0x4068)
    14E0  32 8A 40              LD (0x408a),A
    14E3  85                    ADD A,L
    14E4  6F                    LD L,A
    14E5  7E                    LD A,(HL)
    14E6  90                    SUB B
    14E7  77                    LD (HL),A
    14E8  21 80 46              LD HL,0x4680
    14EB  3A 80 40              LD A,(0x4080)
    14EE  3D                    DEC A
    14EF  85                    ADD A,L
    14F0  6F                    LD L,A
    14F1  78                    LD A,B
    14F2  86                    ADD A,(HL)
    14F3  F5                    PUSH AF
    14F4  E5                    PUSH HL
    14F5  C5                    PUSH BC
    14F6  3A 80 40              LD A,(0x4080)
    14F9  3D                    DEC A
    14FA  32 68 40              LD (0x4068),A
    14FD  CD 86 18              CALL 0x1886
    1500  2A 6B 40              LD HL,(0x406b)
    1503  11 90 40              LD DE,0x4090
    1506  01 09 00              LD BC,9
    1509  ED B0                 LDIR
    150B  C1                    POP BC
    150C  ED 5B 6B 40           LD DE,(0x406b)
    1510  2A 87 40              LD HL,(0x4087)
    1513  78                    LD A,B
    1514  CB 27                 SLA A
    1516  CB 27                 SLA A
    1518  CB 27                 SLA A
    151A  80                    ADD A,B
    151B  4F                    LD C,A
    151C  06 00                 LD B,0
    151E  32 86 40              LD (0x4086),A
    1521  ED B0                 LDIR
    1523  3A 89 40              LD A,(0x4089)
    1526  FE 00                 CP 0
    1528  28 08                 JR z,0x1532
    152A  21 90 40              LD HL,0x4090
    152D  01 09 00              LD BC,9
    1530  ED B0                 LDIR

L1532:
    1532  2A 87 40              LD HL,(0x4087)
    1535  36 00                 LD (HL),0
    1537  ED 5B 87 40           LD DE,(0x4087)
    153B  13                    INC DE
    153C  06 00                 LD B,0
    153E  3A 86 40              LD A,(0x4086)
    1541  3D                    DEC A
    1542  4F                    LD C,A
    1543  ED B0                 LDIR
    1545  DD 2A 87 40           LD IX,(0x4087)
    1549  3E F0                 LD A,0xf0
    154B  DD 77 05              LD (IX+5),A
    154E  DD 2A 6B 40           LD IX,(0x406b)
    1552  DD 7E 05              LD A,(IX+5)
    1555  F6 F0                 OR 0xf0
    1557  DD 77 05              LD (IX+5),A
    155A  E1                    POP HL
    155B  F1                    POP AF
    155C  77                    LD (HL),A
    155D  3A 8A 40              LD A,(0x408a)
    1560  32 68 40              LD (0x4068),A
    1563  CD 61 05              CALL 0x0561
    1566  3A 60 40              LD A,(0x4060)    ; CUR_X
    1569  C6 1C                 ADD A,0x1c
    156B  32 60 40              LD (0x4060),A    ; CUR_X
    156E  3A 68 40              LD A,(0x4068)
    1571  21 80 46              LD HL,0x4680
    1574  85                    ADD A,L
    1575  6F                    LD L,A
    1576  7E                    LD A,(HL)
    1577  21 C7 04              LD HL,0x4c7
    157A  85                    ADD A,L
    157B  6F                    LD L,A
    157C  30 01                 JR nc,0x157f
    157E  24                    INC H

L157F:
    157F  7E                    LD A,(HL)
    1580  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    1583  3A 80 40              LD A,(0x4080)
    1586  3D                    DEC A
    1587  32 68 40              LD (0x4068),A
    158A  CD 61 05              CALL 0x0561
    158D  3A 60 40              LD A,(0x4060)    ; CUR_X
    1590  C6 1E                 ADD A,0x1e
    1592  32 60 40              LD (0x4060),A    ; CUR_X
    1595  3A 68 40              LD A,(0x4068)
    1598  21 80 46              LD HL,0x4680
    159B  85                    ADD A,L
    159C  6F                    LD L,A
    159D  7E                    LD A,(HL)
    159E  21 C7 04              LD HL,0x4c7
    15A1  85                    ADD A,L
    15A2  6F                    LD L,A
    15A3  30 01                 JR nc,0x15a6
    15A5  24                    INC H

L15A6:
    15A6  7E                    LD A,(HL)
    15A7  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    15AA  3A A0 40              LD A,(0x40a0)
    15AD  FE 00                 CP 0
    15AF  C8                    RET z
    15B0  3A 8A 40              LD A,(0x408a)
    15B3  32 68 40              LD (0x4068),A
    15B6  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    15B9  21 A1 40              LD HL,0x40a1
    15BC  ED 5B 6B 40           LD DE,(0x406b)
    15C0  01 09 00              LD BC,9
    15C3  ED B0                 LDIR
    15C5  DD 2A 6B 40           LD IX,(0x406b)
    15C9  3E F0                 LD A,0xf0
    15CB  DD 77 05              LD (IX+5),A
    15CE  C9                    RET

L15CF:  ; <- called x1
    15CF  3A 68 40              LD A,(0x4068)
    15D2  3C                    INC A
    15D3  FE 09                 CP 9
    15D5  30 0E                 JR nc,0x15e5
    15D7  47                    LD B,A
    15D8  3A 1A 42              LD A,(0x421a)

L15DB:
    15DB  CB 3F                 SRL A
    15DD  05                    DEC B
    15DE  20 FB                 JR nz,0x15db
    15E0  DA 12 16              JP c,0x1612
    15E3  18 27                 JR 0x160c

L15E5:
    15E5  FE 11                 CP 0x11
    15E7  30 10                 JR nc,0x15f9
    15E9  D6 08                 SUB 8
    15EB  47                    LD B,A
    15EC  3A 1B 42              LD A,(0x421b)

L15EF:
    15EF  CB 3F                 SRL A
    15F1  05                    DEC B
    15F2  20 FB                 JR nz,0x15ef
    15F4  DA 12 16              JP c,0x1612
    15F7  18 13                 JR 0x160c

L15F9:
    15F9  20 0A                 JR nz,0x1605
    15FB  3A 1C 42              LD A,(0x421c)
    15FE  CB 47                 BIT 0,A
    1600  C2 12 16              JP nz,0x1612
    1603  18 07                 JR 0x160c

L1605:
    1605  3A 1C 42              LD A,(0x421c)
    1608  CB 4F                 BIT 1,A
    160A  20 06                 JR nz,0x1612

L160C:
    160C  3E 00                 LD A,0
    160E  32 A0 40              LD (0x40a0),A
    1611  C9                    RET

L1612:
    1612  3E FF                 LD A,0xff
    1614  32 A0 40              LD (0x40a0),A
    1617  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    161A  2A 6B 40              LD HL,(0x406b)
    161D  11 A1 40              LD DE,0x40a1
    1620  01 09 00              LD BC,9
    1623  ED B0                 LDIR
    1625  C9                    RET

L1626:  ; === MENU2_TOTALS ===
    1626  3E 0F                 LD A,15
    1628  32 61 40              LD (0x4061),A    ; CUR_Y
    162B  3E 05                 LD A,5
    162D  32 60 40              LD (0x4060),A    ; CUR_X
    1630  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1633  2A 20 2B 20 C7 20 ..  DB "테 이 블    게 임       각 대 합 계               테 이 블   게 임       각 대 합 계",0

L1676:
    1676  3E FF                 LD A,0xff
    1678  32 6E 40              LD (0x406e),A
    167B  AF                    XOR A
    167C  32 68 40              LD (0x4068),A
    167F  32 17 41              LD (0x4117),A
    1682  32 18 41              LD (0x4118),A
    1685  32 19 41              LD (0x4119),A
    1688  32 1A 41              LD (0x411a),A

L168B:
    168B  FE 12                 CP 0x12
    168D  28 66                 JR z,0x16f5
    168F  CD 54 17              CALL 0x1754
    1692  3A 6E 40              LD A,(0x406e)
    1695  FE FF                 CP 0xff
    1697  20 15                 JR nz,0x16ae
    1699  CD 80 17              CALL 0x1780
    169C  FE 45                 CP 0x45
    169E  C0                    RET nz
    169F  3E 10                 LD A,0x10
    16A1  32 FB 44              LD (0x44fb),A
    16A4  AF                    XOR A
    16A5  32 7B 44              LD (0x447b),A
    16A8  CD 3A 01              CALL 0x013a
    16AB  CD 54 17              CALL 0x1754

L16AE:
    16AE  3A 60 40              LD A,(0x4060)    ; CUR_X
    16B1  C6 06                 ADD A,6
    16B3  32 60 40              LD (0x4060),A    ; CUR_X
    16B6  21 C8 04              LD HL,0x4c8
    16B9  3A 68 40              LD A,(0x4068)
    16BC  85                    ADD A,L
    16BD  6F                    LD L,A
    16BE  30 01                 JR nc,0x16c1
    16C0  24                    INC H

L16C1:
    16C1  7E                    LD A,(HL)
    16C2  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    16C5  3A 60 40              LD A,(0x4060)    ; CUR_X
    16C8  C6 05                 ADD A,5
    16CA  32 60 40              LD (0x4060),A    ; CUR_X
    16CD  21 80 46              LD HL,0x4680
    16D0  3A 68 40              LD A,(0x4068)
    16D3  85                    ADD A,L
    16D4  6F                    LD L,A
    16D5  7E                    LD A,(HL)
    16D6  21 C7 04              LD HL,0x4c7
    16D9  85                    ADD A,L
    16DA  6F                    LD L,A
    16DB  30 01                 JR nc,0x16de
    16DD  24                    INC H

L16DE:
    16DE  7E                    LD A,(HL)
    16DF  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    16E2  3A 60 40              LD A,(0x4060)    ; CUR_X
    16E5  C6 03                 ADD A,3
    16E7  32 60 40              LD (0x4060),A    ; CUR_X
    16EA  CD C4 17              CALL 0x17c4
    16ED  21 68 40              LD HL,0x4068
    16F0  34                    INC (HL)
    16F1  7E                    LD A,(HL)
    16F2  C3 8B 16              JP 0x168b

L16F5:
    16F5  3A 1A 41              LD A,(0x411a)
    16F8  32 20 41              LD (0x4120),A
    16FB  3A 19 41              LD A,(0x4119)
    16FE  32 21 41              LD (0x4121),A
    1701  3A 18 41              LD A,(0x4118)
    1704  32 22 41              LD (0x4122),A
    1707  3A 17 41              LD A,(0x4117)
    170A  32 23 41              LD (0x4123),A
    170D  3E FF                 LD A,0xff
    170F  32 3D 41              LD (0x413d),A
    1712  3E 04                 LD A,4
    1714  CD 66 1A              CALL 0x1a66
    1717  3E 14                 LD A,0x14
    1719  32 61 40              LD (0x4061),A    ; CUR_Y
    171C  3E 28                 LD A,0x28
    171E  32 60 40              LD (0x4060),A    ; CUR_X
    1721  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1724  40 20 3F 20 28 20 ..  DB "총 합 계 ",0
    172B  21 24 41              LD HL,0x4124
    172E  06 0D                 LD B,13

L1730:
    1730  7E                    LD A,(HL)
    1731  D6 80                 SUB 0x80
    1733  CD FF 03              CALL 0x03ff    ; PUTCHAR
    1736  23                    INC HL
    1737  10 F7                 DJNZ 0x1730
    1739  3E 30                 LD A,0x30
    173B  CD FF 03              CALL 0x03ff    ; PUTCHAR
    173E  23                    INC HL
    173F  CD 80 17              CALL 0x1780
    1742  FE 45                 CP 0x45
    1744  C0                    RET nz
    1745  3E 10                 LD A,0x10
    1747  32 FB 44              LD (0x44fb),A
    174A  AF                    XOR A
    174B  32 7B 44              LD (0x447b),A
    174E  CD 3A 01              CALL 0x013a
    1751  C3 76 16              JP 0x1676

L1754:  ; <- called x2
    1754  F5                    PUSH AF
    1755  E5                    PUSH HL
    1756  3A 6E 40              LD A,(0x406e)
    1759  3C                    INC A
    175A  FE 08                 CP 8
    175C  20 07                 JR nz,0x1765
    175E  3E FF                 LD A,0xff
    1760  32 6E 40              LD (0x406e),A
    1763  18 18                 JR 0x177d

L1765:
    1765  32 6E 40              LD (0x406e),A
    1768  21 60 40              LD HL,0x4060    ; CUR_X
    176B  36 01                 LD (HL),1
    176D  FE 04                 CP 4
    176F  38 07                 JR c,0x1778
    1771  D6 04                 SUB 4
    1773  21 60 40              LD HL,0x4060    ; CUR_X
    1776  36 29                 LD (HL),0x29

L1778:
    1778  C6 10                 ADD A,0x10
    177A  32 61 40              LD (0x4061),A    ; CUR_Y

L177D:
    177D  E1                    POP HL
    177E  F1                    POP AF
    177F  C9                    RET

L1780:  ; <- called x4
    1780  3E 14                 LD A,0x14
    1782  32 61 40              LD (0x4061),A    ; CUR_Y
    1785  32 FB 44              LD (0x44fb),A
    1788  3E 03                 LD A,3
    178A  32 60 40              LD (0x4060),A    ; CUR_X
    178D  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1790  56 20 57 20 FD 20 ..  DB "진 행 ( Y e s )   정 지 ( N o ) !",0
    17AE  3E 20                 LD A,0x20
    17B0  32 7B 44              LD (0x447b),A

L17B3:
    17B3  CD D1 08              CALL 0x08d1    ; GETKEY
    17B6  FE 36                 CP 0x36
    17B8  C8                    RET z
    17B9  FE 42                 CP 0x42
    17BB  C8                    RET z
    17BC  FE 41                 CP 0x41
    17BE  C8                    RET z
    17BF  FE 45                 CP 0x45
    17C1  C8                    RET z
    17C2  18 EF                 JR 0x17b3

L17C4:  ; <- called x1
    17C4  AF                    XOR A
    17C5  32 6D 40              LD (0x406d),A
    17C8  21 00 45              LD HL,0x4500
    17CB  3A 68 40              LD A,(0x4068)
    17CE  4F                    LD C,A
    17CF  CB 27                 SLA A
    17D1  81                    ADD A,C
    17D2  85                    ADD A,L
    17D3  6F                    LD L,A
    17D4  7E                    LD A,(HL)
    17D5  32 13 41              LD (0x4113),A
    17D8  23                    INC HL
    17D9  7E                    LD A,(HL)
    17DA  32 14 41              LD (0x4114),A
    17DD  23                    INC HL
    17DE  7E                    LD A,(HL)
    17DF  32 15 41              LD (0x4115),A
    17E2  3A 6D 40              LD A,(0x406d)

L17E5:
    17E5  57                    LD D,A
    17E6  21 80 46              LD HL,0x4680
    17E9  3A 68 40              LD A,(0x4068)
    17EC  85                    ADD A,L
    17ED  6F                    LD L,A
    17EE  7A                    LD A,D
    17EF  BE                    CP (HL)
    17F0  28 22                 JR z,0x1814
    17F2  CD 33 18              CALL 0x1833
    17F5  3A 38 41              LD A,(0x4138)
    17F8  21 13 41              LD HL,0x4113
    17FB  86                    ADD A,(HL)
    17FC  77                    LD (HL),A
    17FD  3A 39 41              LD A,(0x4139)
    1800  23                    INC HL
    1801  8E                    ADC A,(HL)
    1802  77                    LD (HL),A
    1803  3A 15 41              LD A,(0x4115)
    1806  CE 00                 ADC A,0
    1808  32 15 41              LD (0x4115),A
    180B  3A 6D 40              LD A,(0x406d)
    180E  3C                    INC A
    180F  32 6D 40              LD (0x406d),A
    1812  18 D1                 JR 0x17e5

L1814:
    1814  3A 13 41              LD A,(0x4113)
    1817  21 17 41              LD HL,0x4117
    181A  86                    ADD A,(HL)
    181B  77                    LD (HL),A
    181C  3A 14 41              LD A,(0x4114)
    181F  23                    INC HL
    1820  8E                    ADC A,(HL)
    1821  77                    LD (HL),A
    1822  3A 15 41              LD A,(0x4115)
    1825  23                    INC HL
    1826  8E                    ADC A,(HL)
    1827  77                    LD (HL),A
    1828  3A 1A 41              LD A,(0x411a)
    182B  CE 00                 ADC A,0
    182D  32 1A 41              LD (0x411a),A
    1830  C3 A8 20              JP 0x20a8

L1833:  ; <- called x3
    1833  CD 86 18              CALL 0x1886
    1836  DD 2A 6B 40           LD IX,(0x406b)
    183A  DD 7E 00              LD A,(IX)
    183D  32 01 41              LD (0x4101),A
    1840  32 08 41              LD (0x4108),A
    1843  DD 7E 01              LD A,(IX+1)
    1846  32 02 41              LD (0x4102),A
    1849  32 09 41              LD (0x4109),A
    184C  DD 7E 02              LD A,(IX+2)
    184F  32 03 41              LD (0x4103),A
    1852  32 0A 41              LD (0x410a),A
    1855  DD 7E 03              LD A,(IX+3)
    1858  32 04 41              LD (0x4104),A
    185B  32 0B 41              LD (0x410b),A
    185E  DD 7E 04              LD A,(IX+4)
    1861  32 81 40              LD (0x4081),A
    1864  DD 7E 05              LD A,(IX+5)
    1867  32 82 40              LD (0x4082),A
    186A  DD 7E 06              LD A,(IX+6)
    186D  32 83 40              LD (0x4083),A
    1870  DD 7E 07              LD A,(IX+7)
    1873  32 84 40              LD (0x4084),A
    1876  DD 7E 08              LD A,(IX+8)
    1879  32 85 40              LD (0x4085),A
    187C  CD CA 18              CALL 0x18ca
    187F  CD A4 19              CALL 0x19a4
    1882  CD 00 28              CALL 0x2800    ; POLL
    1885  C9                    RET

L1886:  ; <- called x4
    1886  F5                    PUSH AF
    1887  C5                    PUSH BC
    1888  D5                    PUSH DE
    1889  E5                    PUSH HL
    188A  3A 68 40              LD A,(0x4068)
    188D  CB 27                 SLA A
    188F  21 D0 06              LD HL,0x6d0
    1892  85                    ADD A,L
    1893  6F                    LD L,A
    1894  30 01                 JR nc,0x1897
    1896  24                    INC H

L1897:
    1897  4E                    LD C,(HL)
    1898  23                    INC HL
    1899  46                    LD B,(HL)
    189A  3A 68 40              LD A,(0x4068)
    189D  3A 6D 40              LD A,(0x406d)
    18A0  FE 26                 CP 0x26
    18A2  38 02                 JR c,0x18a6
    18A4  3E 26                 LD A,0x26

L18A6:
    18A6  5F                    LD E,A
    18A7  26 00                 LD H,0
    18A9  6F                    LD L,A
    18AA  CB 25                 SLA L
    18AC  CB 14                 RL H
    18AE  CB 25                 SLA L
    18B0  CB 14                 RL H
    18B2  CB 25                 SLA L
    18B4  CB 14                 RL H
    18B6  7B                    LD A,E
    18B7  85                    ADD A,L
    18B8  6F                    LD L,A
    18B9  30 01                 JR nc,0x18bc
    18BB  24                    INC H

L18BC:
    18BC  09                    ADD HL,BC
    18BD  7C                    LD A,H
    18BE  32 6C 40              LD (0x406c),A
    18C1  7D                    LD A,L
    18C2  32 6B 40              LD (0x406b),A
    18C5  E1                    POP HL
    18C6  D1                    POP DE
    18C7  C1                    POP BC
    18C8  F1                    POP AF
    18C9  C9                    RET

L18CA:  ; <- called x1
    18CA  3A 03 41              LD A,(0x4103)
    18CD  21 01 41              LD HL,0x4101
    18D0  BE                    CP (HL)
    18D1  30 06                 JR nc,0x18d9
    18D3  C6 24                 ADD A,0x24
    18D5  27                    DAA
    18D6  32 03 41              LD (0x4103),A

L18D9:
    18D9  3A 04 41              LD A,(0x4104)
    18DC  21 02 41              LD HL,0x4102
    18DF  BE                    CP (HL)
    18E0  30 1A                 JR nc,0x18fc
    18E2  C6 60                 ADD A,0x60
    18E4  32 04 41              LD (0x4104),A
    18E7  3A 03 41              LD A,(0x4103)
    18EA  E6 0F                 AND 15
    18EC  20 0A                 JR nz,0x18f8
    18EE  3A 03 41              LD A,(0x4103)
    18F1  D6 07                 SUB 7
    18F3  32 03 41              LD (0x4103),A
    18F6  18 04                 JR 0x18fc

L18F8:
    18F8  21 03 41              LD HL,0x4103
    18FB  35                    DEC (HL)

L18FC:
    18FC  3A 02 41              LD A,(0x4102)
    18FF  E6 0F                 AND 15
    1901  47                    LD B,A
    1902  3A 04 41              LD A,(0x4104)
    1905  E6 0F                 AND 15
    1907  B8                    CP B
    1908  30 0E                 JR nc,0x1918
    190A  3A 04 41              LD A,(0x4104)
    190D  21 02 41              LD HL,0x4102
    1910  96                    SUB (HL)
    1911  D6 06                 SUB 6
    1913  32 06 41              LD (0x4106),A
    1916  18 0A                 JR 0x1922

L1918:
    1918  21 02 41              LD HL,0x4102
    191B  3A 04 41              LD A,(0x4104)
    191E  96                    SUB (HL)
    191F  32 06 41              LD (0x4106),A

L1922:
    1922  3A 01 41              LD A,(0x4101)
    1925  E6 0F                 AND 15
    1927  47                    LD B,A
    1928  3A 03 41              LD A,(0x4103)
    192B  E6 0F                 AND 15
    192D  B8                    CP B
    192E  30 0E                 JR nc,0x193e
    1930  3A 03 41              LD A,(0x4103)
    1933  21 01 41              LD HL,0x4101
    1936  96                    SUB (HL)
    1937  D6 06                 SUB 6
    1939  32 05 41              LD (0x4105),A
    193C  18 0A                 JR 0x1948

L193E:
    193E  21 01 41              LD HL,0x4101
    1941  3A 03 41              LD A,(0x4103)
    1944  96                    SUB (HL)
    1945  32 05 41              LD (0x4105),A

L1948:
    1948  3E FF                 LD A,0xff
    194A  32 07 41              LD (0x4107),A
    194D  3A 05 41              LD A,(0x4105)
    1950  A7                    AND A
    1951  20 17                 JR nz,0x196a
    1953  3A 06 41              LD A,(0x4106)
    1956  FE 10                 CP 0x10
    1958  30 10                 JR nc,0x196a
    195A  FE 03                 CP 3
    195C  30 06                 JR nc,0x1964
    195E  3E 00                 LD A,0
    1960  32 07 41              LD (0x4107),A
    1963  C9                    RET

L1964:
    1964  3E 10                 LD A,0x10
    1966  32 06 41              LD (0x4106),A
    1969  C9                    RET

L196A:
    196A  3A 06 41              LD A,(0x4106)
    196D  E6 0F                 AND 15
    196F  FE 01                 CP 1
    1971  30 09                 JR nc,0x197c
    1973  3A 06 41              LD A,(0x4106)
    1976  E6 F0                 AND 0xf0
    1978  32 06 41              LD (0x4106),A
    197B  C9                    RET

L197C:
    197C  FE 09                 CP 9
    197E  30 07                 JR nc,0x1987
    1980  3A 06 41              LD A,(0x4106)
    1983  32 06 41              LD (0x4106),A
    1986  C9                    RET

L1987:
    1987  3A 06 41              LD A,(0x4106)
    198A  E6 F0                 AND 0xf0
    198C  C6 10                 ADD A,0x10
    198E  FE 60                 CP 0x60
    1990  30 04                 JR nc,0x1996
    1992  32 06 41              LD (0x4106),A
    1995  C9                    RET

L1996:
    1996  AF                    XOR A
    1997  32 06 41              LD (0x4106),A
    199A  3A 05 41              LD A,(0x4105)
    199D  C6 01                 ADD A,1
    199F  27                    DAA
    19A0  32 05 41              LD (0x4105),A
    19A3  C9                    RET

L19A4:  ; <- called x1
    19A4  3E 41                 LD A,0x41
    19A6  32 70 40              LD (0x4070),A
    19A9  3E 0C                 LD A,12
    19AB  32 6F 40              LD (0x406f),A
    19AE  3A 05 41              LD A,(0x4105)
    19B1  CB 3F                 SRL A
    19B3  CB 3F                 SRL A
    19B5  CB 3F                 SRL A
    19B7  CB 3F                 SRL A
    19B9  F6 B0                 OR 0xb0
    19BB  32 0C 41              LD (0x410c),A
    19BE  3A 05 41              LD A,(0x4105)
    19C1  E6 0F                 AND 15
    19C3  F6 B0                 OR 0xb0
    19C5  32 0D 41              LD (0x410d),A
    19C8  AF                    XOR A
    19C9  32 0E 41              LD (0x410e),A
    19CC  3E 06                 LD A,6
    19CE  CD 66 1A              CALL 0x1a66
    19D1  3A 20 41              LD A,(0x4120)
    19D4  32 33 41              LD (0x4133),A
    19D7  3E 3C                 LD A,0x3c
    19D9  32 36 41              LD (0x4136),A
    19DC  AF                    XOR A
    19DD  32 34 41              LD (0x4134),A
    19E0  32 35 41              LD (0x4135),A
    19E3  32 37 41              LD (0x4137),A
    19E6  3E 05                 LD A,5
    19E8  CD 66 1A              CALL 0x1a66
    19EB  3A 06 41              LD A,(0x4106)
    19EE  CB 3F                 SRL A
    19F0  CB 3F                 SRL A
    19F2  CB 3F                 SRL A
    19F4  CB 3F                 SRL A
    19F6  F6 B0                 OR 0xb0
    19F8  32 0C 41              LD (0x410c),A
    19FB  3A 06 41              LD A,(0x4106)
    19FE  E6 0F                 AND 15
    1A00  F6 B0                 OR 0xb0
    1A02  32 0D 41              LD (0x410d),A
    1A05  AF                    XOR A
    1A06  32 0E 41              LD (0x410e),A
    1A09  3E 06                 LD A,6
    1A0B  CD 66 1A              CALL 0x1a66
    1A0E  3A 20 41              LD A,(0x4120)
    1A11  21 38 41              LD HL,0x4138
    1A14  86                    ADD A,(HL)
    1A15  32 33 41              LD (0x4133),A
    1A18  3A 39 41              LD A,(0x4139)
    1A1B  CE 00                 ADC A,0
    1A1D  32 34 41              LD (0x4134),A
    1A20  3A 81 40              LD A,(0x4081)
    1A23  6F                    LD L,A
    1A24  CB 3F                 SRL A
    1A26  CB 3F                 SRL A
    1A28  CB 3F                 SRL A
    1A2A  CB 3F                 SRL A
    1A2C  F6 B0                 OR 0xb0
    1A2E  32 0C 41              LD (0x410c),A
    1A31  7D                    LD A,L
    1A32  E6 0F                 AND 15
    1A34  F6 B0                 OR 0xb0
    1A36  32 0D 41              LD (0x410d),A
    1A39  AF                    XOR A
    1A3A  32 0E 41              LD (0x410e),A
    1A3D  3E 06                 LD A,6
    1A3F  CD 66 1A              CALL 0x1a66
    1A42  3A 20 41              LD A,(0x4120)
    1A45  32 36 41              LD (0x4136),A
    1A48  3E 05                 LD A,5
    1A4A  CD 66 1A              CALL 0x1a66
    1A4D  3A 39 41              LD A,(0x4139)
    1A50  32 20 41              LD (0x4120),A
    1A53  3A 38 41              LD A,(0x4138)
    1A56  32 21 41              LD (0x4121),A
    1A59  AF                    XOR A
    1A5A  32 3D 41              LD (0x413d),A
    1A5D  3E 02                 LD A,2
    1A5F  CD 66 1A              CALL 0x1a66
    1A62  CD 03 1E              CALL 0x1e03
    1A65  C9                    RET

L1A66:  ; <- called x11
    1A66  FE 00                 CP 0
    1A68  CA 99 1A              JP z,0x1a99
    1A6B  FE 05                 CP 5
    1A6D  CA E0 1A              JP z,0x1ae0
    1A70  FE 01                 CP 1
    1A72  CA 30 1B              JP z,0x1b30
    1A75  FE 02                 CP 2
    1A77  CA 35 1B              JP z,0x1b35
    1A7A  FE 03                 CP 3
    1A7C  CA 3A 1B              JP z,0x1b3a
    1A7F  FE 04                 CP 4
    1A81  CA 3F 1B              JP z,0x1b3f
    1A84  FE 06                 CP 6
    1A86  CA 41 1C              JP z,0x1c41
    1A89  FE 07                 CP 7
    1A8B  CA 9C 1D              JP z,0x1d9c
    1A8E  FE 08                 CP 8
    1A90  CA F3 1D              JP z,0x1df3
    1A93  FE 09                 CP 9
    1A95  CA 02 1E              JP z,0x1e02
    1A98  C9                    RET

L1A99:
    1A99  3A 44 41              LD A,(0x4144)
    1A9C  21 46 41              LD HL,0x4146
    1A9F  BE                    CP (HL)
    1AA0  38 06                 JR c,0x1aa8
    1AA2  3E FF                 LD A,0xff
    1AA4  32 71 40              LD (0x4071),A
    1AA7  C9                    RET

L1AA8:
    1AA8  3E 08                 LD A,8
    1AAA  32 71 40              LD (0x4071),A
    1AAD  DD 21 44 41           LD IX,0x4144
    1AB1  DD CB 01 3E           SRL (IX+1)
    1AB5  DD CB 00 16           RL (IX)

L1AB9:
    1AB9  DD 7E 00              LD A,(IX)
    1ABC  38 08                 JR c,0x1ac6
    1ABE  DD BE 02              CP (IX+2)
    1AC1  30 03                 JR nc,0x1ac6
    1AC3  3F                    CCF
    1AC4  18 07                 JR 0x1acd

L1AC6:
    1AC6  DD 96 02              SUB (IX+2)
    1AC9  DD 77 00              LD (IX),A
    1ACC  37                    SCF

L1ACD:
    1ACD  DD CB 01 16           RL (IX+1)
    1AD1  DD CB 00 16           RL (IX)
    1AD5  21 71 40              LD HL,0x4071
    1AD8  35                    DEC (HL)
    1AD9  20 DE                 JR nz,0x1ab9
    1ADB  DD CB 00 1E           RR (IX)
    1ADF  C9                    RET

L1AE0:
    1AE0  21 38 41              LD HL,0x4138
    1AE3  36 00                 LD (HL),0
    1AE5  11 39 41              LD DE,0x4139
    1AE8  01 04 00              LD BC,4
    1AEB  ED B0                 LDIR
    1AED  AF                    XOR A
    1AEE  32 31 41              LD (0x4131),A
    1AF1  32 32 41              LD (0x4132),A
    1AF4  06 10                 LD B,0x10
    1AF6  DD 21 30 41           LD IX,0x4130

L1AFA:
    1AFA  DD CB 05 3E           SRL (IX+5)
    1AFE  DD CB 04 1E           RR (IX+4)
    1B02  DD CB 03 1E           RR (IX+3)
    1B06  DD CB 02 1E           RR (IX+2)
    1B0A  DD CB 01 1E           RR (IX+1)
    1B0E  DD CB 06 26           SLA (IX+6)
    1B12  DD CB 07 16           RL (IX+7)
    1B16  30 15                 JR nc,0x1b2d
    1B18  21 38 41              LD HL,0x4138
    1B1B  FD 21 31 41           LD IY,0x4131
    1B1F  0E 05                 LD C,5
    1B21  3F                    CCF

L1B22:
    1B22  7E                    LD A,(HL)
    1B23  FD 8E 00              ADC A,(IY)
    1B26  77                    LD (HL),A
    1B27  23                    INC HL
    1B28  FD 23                 INC IY
    1B2A  0D                    DEC C
    1B2B  20 F5                 JR nz,0x1b22

L1B2D:
    1B2D  10 CB                 DJNZ 0x1afa
    1B2F  C9                    RET

L1B30:
    1B30  CD 54 1B              CALL 0x1b54
    1B33  18 0D                 JR 0x1b42

L1B35:
    1B35  CD 58 1B              CALL 0x1b58
    1B38  18 08                 JR 0x1b42

L1B3A:
    1B3A  CD 5C 1B              CALL 0x1b5c
    1B3D  18 03                 JR 0x1b42

L1B3F:
    1B3F  CD 60 1B              CALL 0x1b60

L1B42:
    1B42  CD C2 1B              CALL 0x1bc2
    1B45  CD FA 1B              CALL 0x1bfa
    1B48  CD E8 1B              CALL 0x1be8
    1B4B  3A 3D 41              LD A,(0x413d)
    1B4E  CB 7F                 BIT 7,A
    1B50  C8                    RET z
    1B51  C3 0A 1C              JP 0x1c0a

L1B54:  ; <- called x1
    1B54  06 08                 LD B,8
    1B56  18 0A                 JR 0x1b62

L1B58:  ; <- called x1
    1B58  06 10                 LD B,0x10
    1B5A  18 06                 JR 0x1b62

L1B5C:  ; <- called x1
    1B5C  06 18                 LD B,0x18
    1B5E  18 02                 JR 0x1b62

L1B60:  ; <- called x1
    1B60  06 20                 LD B,0x20

L1B62:
    1B62  AF                    XOR A
    1B63  32 1B 41              LD (0x411b),A
    1B66  32 1C 41              LD (0x411c),A
    1B69  32 1D 41              LD (0x411d),A
    1B6C  32 1E 41              LD (0x411e),A
    1B6F  32 1F 41              LD (0x411f),A
    1B72  DD 21 1B 41           LD IX,0x411b

L1B76:
    1B76  21 1F 41              LD HL,0x411f
    1B79  0E 05                 LD C,5

L1B7B:
    1B7B  7E                    LD A,(HL)
    1B7C  E6 0F                 AND 15
    1B7E  FE 05                 CP 5
    1B80  38 0D                 JR c,0x1b8f
    1B82  7E                    LD A,(HL)
    1B83  FE 50                 CP 0x50
    1B85  38 04                 JR c,0x1b8b
    1B87  C6 33                 ADD A,0x33
    1B89  18 0B                 JR 0x1b96

L1B8B:
    1B8B  C6 03                 ADD A,3
    1B8D  18 07                 JR 0x1b96

L1B8F:
    1B8F  7E                    LD A,(HL)
    1B90  FE 50                 CP 0x50
    1B92  38 02                 JR c,0x1b96
    1B94  C6 30                 ADD A,0x30

L1B96:
    1B96  77                    LD (HL),A
    1B97  2B                    DEC HL
    1B98  0D                    DEC C
    1B99  20 E0                 JR nz,0x1b7b
    1B9B  DD CB 08 26           SLA (IX+8)
    1B9F  DD CB 07 16           RL (IX+7)
    1BA3  DD CB 06 16           RL (IX+6)
    1BA7  DD CB 05 16           RL (IX+5)
    1BAB  DD CB 04 16           RL (IX+4)
    1BAF  DD CB 03 16           RL (IX+3)
    1BB3  DD CB 02 16           RL (IX+2)
    1BB7  DD CB 01 16           RL (IX+1)
    1BBB  DD CB 00 16           RL (IX)
    1BBF  10 B5                 DJNZ 0x1b76
    1BC1  C9                    RET

L1BC2:  ; <- called x1
    1BC2  DD 21 1B 41           LD IX,0x411b
    1BC6  21 24 41              LD HL,0x4124
    1BC9  06 05                 LD B,5

L1BCB:
    1BCB  DD 7E 00              LD A,(IX)
    1BCE  CB 3F                 SRL A
    1BD0  CB 3F                 SRL A
    1BD2  CB 3F                 SRL A
    1BD4  CB 3F                 SRL A
    1BD6  F6 B0                 OR 0xb0
    1BD8  77                    LD (HL),A
    1BD9  DD 7E 00              LD A,(IX)
    1BDC  E6 0F                 AND 15
    1BDE  F6 B0                 OR 0xb0
    1BE0  23                    INC HL
    1BE1  77                    LD (HL),A
    1BE2  23                    INC HL
    1BE3  DD 23                 INC IX
    1BE5  10 E4                 DJNZ 0x1bcb
    1BE7  C9                    RET

L1BE8:  ; <- called x1
    1BE8  21 24 41              LD HL,0x4124
    1BEB  06 0A                 LD B,10

L1BED:
    1BED  7E                    LD A,(HL)
    1BEE  FE A0                 CP 0xa0
    1BF0  C0                    RET nz
    1BF1  23                    INC HL
    1BF2  10 F9                 DJNZ 0x1bed
    1BF4  3E B0                 LD A,0xb0
    1BF6  32 2D 41              LD (0x412d),A
    1BF9  C9                    RET

L1BFA:  ; <- called x1
    1BFA  21 24 41              LD HL,0x4124
    1BFD  06 0A                 LD B,10

L1BFF:
    1BFF  7E                    LD A,(HL)
    1C00  FE B0                 CP 0xb0
    1C02  C0                    RET nz
    1C03  3E A0                 LD A,0xa0
    1C05  77                    LD (HL),A
    1C06  23                    INC HL
    1C07  10 F6                 DJNZ 0x1bff
    1C09  C9                    RET

L1C0A:
    1C0A  DD 21 2D 41           LD IX,0x412d
    1C0E  21 30 41              LD HL,0x4130
    1C11  0E 0D                 LD C,13
    1C13  06 0A                 LD B,10
    1C15  16 02                 LD D,2

L1C17:
    1C17  DD 7E 00              LD A,(IX)
    1C1A  FE A0                 CP 0xa0
    1C1C  20 11                 JR nz,0x1c2f
    1C1E  23                    INC HL
    1C1F  0C                    INC C
    1C20  7E                    LD A,(HL)
    1C21  FE AC                 CP 0xac
    1C23  28 02                 JR z,0x1c27
    1C25  2B                    DEC HL
    1C26  0D                    DEC C

L1C27:
    1C27  3E A0                 LD A,0xa0

L1C29:
    1C29  77                    LD (HL),A
    1C2A  2B                    DEC HL
    1C2B  0D                    DEC C
    1C2C  20 FB                 JR nz,0x1c29
    1C2E  C9                    RET

L1C2F:
    1C2F  77                    LD (HL),A
    1C30  15                    DEC D
    1C31  20 07                 JR nz,0x1c3a
    1C33  2B                    DEC HL
    1C34  0D                    DEC C
    1C35  3E AC                 LD A,0xac
    1C37  77                    LD (HL),A
    1C38  16 03                 LD D,3

L1C3A:
    1C3A  2B                    DEC HL
    1C3B  0D                    DEC C
    1C3C  DD 2B                 DEC IX
    1C3E  10 D7                 DJNZ 0x1c17
    1C40  C9                    RET

L1C41:
    1C41  CD 79 1C              CALL 0x1c79
    1C44  30 07                 JR nc,0x1c4d
    1C46  AF                    XOR A
    1C47  32 20 41              LD (0x4120),A
    1C4A  3E 01                 LD A,1
    1C4C  C9                    RET

L1C4D:
    1C4D  32 71 40              LD (0x4071),A
    1C50  CD D3 1C              CALL 0x1cd3
    1C53  CD 11 1D              CALL 0x1d11

L1C56:
    1C56  3A 20 41              LD A,(0x4120)
    1C59  A7                    AND A
    1C5A  20 19                 JR nz,0x1c75
    1C5C  3A 21 41              LD A,(0x4121)
    1C5F  32 20 41              LD (0x4120),A
    1C62  3A 22 41              LD A,(0x4122)
    1C65  32 21 41              LD (0x4121),A
    1C68  3A 23 41              LD A,(0x4123)
    1C6B  32 22 41              LD (0x4122),A
    1C6E  21 44 41              LD HL,0x4144
    1C71  35                    DEC (HL)
    1C72  20 E2                 JR nz,0x1c56
    1C74  34                    INC (HL)

L1C75:
    1C75  3A 44 41              LD A,(0x4144)
    1C78  C9                    RET

L1C79:  ; <- called x1
    1C79  DD 2A 6F 40           LD IX,(0x406f)
    1C7D  06 00                 LD B,0

L1C7F:
    1C7F  DD 7E 00              LD A,(IX)
    1C82  FE BA                 CP 0xba
    1C84  30 0C                 JR nc,0x1c92
    1C86  FE B0                 CP 0xb0
    1C88  38 08                 JR c,0x1c92
    1C8A  DD 23                 INC IX
    1C8C  04                    INC B
    1C8D  78                    LD A,B
    1C8E  FE 0A                 CP 10
    1C90  20 ED                 JR nz,0x1c7f

L1C92:
    1C92  78                    LD A,B
    1C93  FE 00                 CP 0
    1C95  20 02                 JR nz,0x1c99
    1C97  37                    SCF
    1C98  C9                    RET

L1C99:
    1C99  78                    LD A,B
    1C9A  4F                    LD C,A
    1C9B  CB 3F                 SRL A
    1C9D  38 17                 JR c,0x1cb6
    1C9F  DD 2B                 DEC IX
    1CA1  05                    DEC B
    1CA2  21 24 41              LD HL,0x4124
    1CA5  78                    LD A,B
    1CA6  85                    ADD A,L
    1CA7  6F                    LD L,A
    1CA8  04                    INC B

L1CA9:
    1CA9  DD 7E 00              LD A,(IX)
    1CAC  77                    LD (HL),A
    1CAD  DD 2B                 DEC IX
    1CAF  2B                    DEC HL
    1CB0  10 F7                 DJNZ 0x1ca9
    1CB2  79                    LD A,C
    1CB3  37                    SCF
    1CB4  3F                    CCF
    1CB5  C9                    RET

L1CB6:
    1CB6  DD 2B                 DEC IX
    1CB8  05                    DEC B
    1CB9  21 25 41              LD HL,0x4125
    1CBC  78                    LD A,B
    1CBD  85                    ADD A,L
    1CBE  6F                    LD L,A
    1CBF  04                    INC B

L1CC0:
    1CC0  DD 7E 00              LD A,(IX)
    1CC3  77                    LD (HL),A
    1CC4  DD 2B                 DEC IX
    1CC6  2B                    DEC HL
    1CC7  10 F7                 DJNZ 0x1cc0
    1CC9  3E B0                 LD A,0xb0
    1CCB  32 24 41              LD (0x4124),A
    1CCE  79                    LD A,C
    1CCF  3C                    INC A
    1CD0  37                    SCF
    1CD1  3F                    CCF
    1CD2  C9                    RET

L1CD3:  ; <- called x1
    1CD3  3A 71 40              LD A,(0x4071)
    1CD6  3D                    DEC A
    1CD7  47                    LD B,A
    1CD8  21 23 41              LD HL,0x4123
    1CDB  85                    ADD A,L
    1CDC  6F                    LD L,A
    1CDD  DD 21 1F 41           LD IX,0x411f
    1CE1  0E 04                 LD C,4

L1CE3:
    1CE3  7E                    LD A,(HL)
    1CE4  CB 27                 SLA A
    1CE6  CB 27                 SLA A
    1CE8  CB 27                 SLA A
    1CEA  CB 27                 SLA A
    1CEC  32 44 41              LD (0x4144),A
    1CEF  57                    LD D,A
    1CF0  23                    INC HL
    1CF1  7E                    LD A,(HL)
    1CF2  2B                    DEC HL
    1CF3  E6 0F                 AND 15
    1CF5  B2                    OR D
    1CF6  DD 77 00              LD (IX),A
    1CF9  DD 2B                 DEC IX
    1CFB  0D                    DEC C
    1CFC  2B                    DEC HL
    1CFD  2B                    DEC HL
    1CFE  05                    DEC B
    1CFF  05                    DEC B
    1D00  F2 E3 1C              JP p,0x1ce3
    1D03  79                    LD A,C
    1D04  FE 00                 CP 0
    1D06  F8                    RET m
    1D07  AF                    XOR A

L1D08:
    1D08  DD 77 00              LD (IX),A
    1D0B  DD 2B                 DEC IX
    1D0D  0D                    DEC C
    1D0E  F8                    RET m
    1D0F  18 F7                 JR 0x1d08

L1D11:  ; <- called x1
    1D11  3A 71 40              LD A,(0x4071)
    1D14  3D                    DEC A
    1D15  CB 27                 SLA A
    1D17  21 88 1D              LD HL,0x1d88
    1D1A  85                    ADD A,L
    1D1B  6F                    LD L,A
    1D1C  30 01                 JR nc,0x1d1f
    1D1E  24                    INC H

L1D1F:
    1D1F  7E                    LD A,(HL)
    1D20  32 44 41              LD (0x4144),A
    1D23  23                    INC HL
    1D24  7E                    LD A,(HL)
    1D25  32 71 40              LD (0x4071),A
    1D28  AF                    XOR A
    1D29  32 20 41              LD (0x4120),A
    1D2C  32 21 41              LD (0x4121),A
    1D2F  32 22 41              LD (0x4122),A
    1D32  32 23 41              LD (0x4123),A
    1D35  DD 21 1B 41           LD IX,0x411b

L1D39:
    1D39  DD CB 00 3E           SRL (IX)
    1D3D  DD CB 01 1E           RR (IX+1)
    1D41  DD CB 02 1E           RR (IX+2)
    1D45  DD CB 03 1E           RR (IX+3)
    1D49  DD CB 04 1E           RR (IX+4)
    1D4D  DD CB 05 1E           RR (IX+5)
    1D51  DD CB 06 1E           RR (IX+6)
    1D55  DD CB 07 1E           RR (IX+7)
    1D59  DD CB 08 1E           RR (IX+8)
    1D5D  21 1F 41              LD HL,0x411f
    1D60  06 05                 LD B,5

L1D62:
    1D62  7E                    LD A,(HL)
    1D63  E6 0F                 AND 15
    1D65  FE 08                 CP 8
    1D67  38 0D                 JR c,0x1d76
    1D69  7E                    LD A,(HL)
    1D6A  FE 80                 CP 0x80
    1D6C  38 04                 JR c,0x1d72
    1D6E  D6 33                 SUB 0x33
    1D70  18 0B                 JR 0x1d7d

L1D72:
    1D72  D6 03                 SUB 3
    1D74  18 07                 JR 0x1d7d

L1D76:
    1D76  7E                    LD A,(HL)
    1D77  FE 80                 CP 0x80
    1D79  38 02                 JR c,0x1d7d
    1D7B  D6 30                 SUB 0x30

L1D7D:
    1D7D  77                    LD (HL),A
    1D7E  2B                    DEC HL
    1D7F  10 E1                 DJNZ 0x1d62
    1D81  21 71 40              LD HL,0x4071
    1D84  35                    DEC (HL)
    1D85  20 B2                 JR nz,0x1d39
    1D87  C9                    RET
    1D88  01 08 01              LD BC,0x108
    1D8B  08                    EX AF,AF'
    1D8C  02                    LD (BC),A
    1D8D  10 02                 DJNZ 0x1d91
    1D8F  10 03                 DJNZ 0x1d94

L1D91:
    1D91  18 03                 JR 0x1d96
    1D93  18 03                 JR 0x1d98
    1D95  18 04                 JR 0x1d9b
    1D97  20 04                 JR nz,0x1d9d
    1D99  20 04                 JR nz,0x1d9f

L1D9B:
    1D9B  20 3A                 JR nz,0x1dd7

L1D9D:
    1D9D  3E 41                 LD A,0x41

L1D9F:
    1D9F  21 42 41              LD HL,0x4142
    1DA2  BE                    CP (HL)
    1DA3  38 06                 JR c,0x1dab
    1DA5  3E FF                 LD A,0xff
    1DA7  32 71 40              LD (0x4071),A
    1DAA  C9                    RET

L1DAB:
    1DAB  3E 18                 LD A,0x18
    1DAD  32 71 40              LD (0x4071),A
    1DB0  DD 21 3E 41           LD IX,0x413e
    1DB4  DD CB 03 3E           SRL (IX+3)
    1DB8  DD CB 02 16           RL (IX+2)
    1DBC  DD CB 01 16           RL (IX+1)
    1DC0  DD CB 00 16           RL (IX)

L1DC4:
    1DC4  3A 3E 41              LD A,(0x413e)
    1DC7  38 08                 JR c,0x1dd1
    1DC9  DD BE 04              CP (IX+4)
    1DCC  30 03                 JR nc,0x1dd1
    1DCE  3F                    CCF
    1DCF  18 07                 JR 0x1dd8

L1DD1:
    1DD1  DD 96 04              SUB (IX+4)
    1DD4  32 3E 41              LD (0x413e),A

L1DD7:
    1DD7  37                    SCF

L1DD8:
    1DD8  DD CB 03 16           RL (IX+3)
    1DDC  DD CB 02 16           RL (IX+2)
    1DE0  DD CB 01 16           RL (IX+1)
    1DE4  DD CB 00 16           RL (IX)
    1DE8  21 71 40              LD HL,0x4071
    1DEB  35                    DEC (HL)
    1DEC  20 D6                 JR nz,0x1dc4
    1DEE  DD CB 00 1E           RR (IX)
    1DF2  C9                    RET

L1DF3:
    1DF3  E5                    PUSH HL
    1DF4  F5                    PUSH AF
    1DF5  47                    LD B,A

L1DF6:
    1DF6  2A 6F 40              LD HL,(0x406f)
    1DF9  7E                    LD A,(HL)
    1DFA  2F                    CPL
    1DFB  77                    LD (HL),A
    1DFC  23                    INC HL
    1DFD  10 F7                 DJNZ 0x1df6
    1DFF  F1                    POP AF
    1E00  E1                    POP HL
    1E01  C9                    RET

L1E02:
    1E02  C9                    RET

L1E03:  ; <- called x1
    1E03  06 05                 LD B,5
    1E05  DD 21 47 41           LD IX,0x4147
    1E09  21 29 41              LD HL,0x4129

L1E0C:
    1E0C  7E                    LD A,(HL)
    1E0D  E6 0F                 AND 15
    1E0F  F6 B0                 OR 0xb0
    1E11  DD 77 00              LD (IX),A
    1E14  23                    INC HL
    1E15  DD 23                 INC IX
    1E17  10 F3                 DJNZ 0x1e0c
    1E19  3A 2D 41              LD A,(0x412d)
    1E1C  E6 0F                 AND 15
    1E1E  FE 05                 CP 5
    1E20  30 0B                 JR nc,0x1e2d
    1E22  3E B0                 LD A,0xb0
    1E24  32 2D 41              LD (0x412d),A
    1E27  32 4B 41              LD (0x414b),A
    1E2A  C3 A9 1E              JP 0x1ea9

L1E2D:
    1E2D  3E B0                 LD A,0xb0
    1E2F  32 2D 41              LD (0x412d),A
    1E32  32 4B 41              LD (0x414b),A
    1E35  3A 2C 41              LD A,(0x412c)
    1E38  E6 0F                 AND 15
    1E3A  FE 09                 CP 9
    1E3C  28 0C                 JR z,0x1e4a
    1E3E  3C                    INC A
    1E3F  F6 B0                 OR 0xb0
    1E41  32 2C 41              LD (0x412c),A
    1E44  32 4A 41              LD (0x414a),A
    1E47  C3 A9 1E              JP 0x1ea9

L1E4A:
    1E4A  3E B0                 LD A,0xb0
    1E4C  32 2C 41              LD (0x412c),A
    1E4F  32 4A 41              LD (0x414a),A
    1E52  3A 2B 41              LD A,(0x412b)
    1E55  E6 0F                 AND 15
    1E57  FE 09                 CP 9
    1E59  28 0C                 JR z,0x1e67
    1E5B  3C                    INC A
    1E5C  F6 B0                 OR 0xb0
    1E5E  32 2B 41              LD (0x412b),A
    1E61  32 49 41              LD (0x4149),A
    1E64  C3 A9 1E              JP 0x1ea9

L1E67:
    1E67  3E B0                 LD A,0xb0
    1E69  32 2B 41              LD (0x412b),A
    1E6C  32 49 41              LD (0x4149),A
    1E6F  3A 2A 41              LD A,(0x412a)
    1E72  E6 0F                 AND 15
    1E74  FE 09                 CP 9
    1E76  28 0C                 JR z,0x1e84
    1E78  3C                    INC A
    1E79  F6 B0                 OR 0xb0
    1E7B  32 2A 41              LD (0x412a),A
    1E7E  32 48 41              LD (0x4148),A
    1E81  C3 A9 1E              JP 0x1ea9

L1E84:
    1E84  3E B0                 LD A,0xb0
    1E86  32 2A 41              LD (0x412a),A
    1E89  32 48 41              LD (0x4148),A
    1E8C  3A 29 41              LD A,(0x4129)
    1E8F  E6 0F                 AND 15
    1E91  FE 09                 CP 9
    1E93  28 0C                 JR z,0x1ea1
    1E95  3C                    INC A
    1E96  F6 B0                 OR 0xb0
    1E98  32 29 41              LD (0x4129),A
    1E9B  32 47 41              LD (0x4147),A
    1E9E  C3 A9 1E              JP 0x1ea9

L1EA1:
    1EA1  3E B0                 LD A,0xb0
    1EA3  32 29 41              LD (0x4129),A
    1EA6  32 47 41              LD (0x4147),A

L1EA9:
    1EA9  AF                    XOR A
    1EAA  32 4C 41              LD (0x414c),A
    1EAD  3E 47                 LD A,0x47
    1EAF  32 6F 40              LD (0x406f),A
    1EB2  3E 41                 LD A,0x41
    1EB4  32 70 40              LD (0x4070),A
    1EB7  3E 06                 LD A,6
    1EB9  CD 66 1A              CALL 0x1a66
    1EBC  FE 02                 CP 2
    1EBE  28 0B                 JR z,0x1ecb
    1EC0  AF                    XOR A
    1EC1  32 39 41              LD (0x4139),A
    1EC4  3A 20 41              LD A,(0x4120)
    1EC7  32 38 41              LD (0x4138),A
    1ECA  C9                    RET

L1ECB:
    1ECB  3A 21 41              LD A,(0x4121)
    1ECE  32 38 41              LD (0x4138),A
    1ED1  3A 20 41              LD A,(0x4120)
    1ED4  32 39 41              LD (0x4139),A
    1ED7  C9                    RET

L1ED8:  ; === MENU1_TABLE_DETAIL ===
    1ED8  3E 0F                 LD A,15
    1EDA  32 61 40              LD (0x4061),A    ; CUR_Y
    1EDD  32 FB 44              LD (0x44fb),A
    1EE0  3E 05                 LD A,5
    1EE2  32 60 40              LD (0x4060),A    ; CUR_X
    1EE5  CD C1 0E              CALL 0x0ec1    ; ASK_TABLE_NO
    1EE8  FE 42                 CP 0x42
    1EEA  C8                    RET z
    1EEB  3E 0F                 LD A,15
    1EED  32 61 40              LD (0x4061),A    ; CUR_Y
    1EF0  3E 4D                 LD A,0x4d
    1EF2  32 60 40              LD (0x4060),A    ; CUR_X
    1EF5  21 C8 04              LD HL,0x4c8
    1EF8  3A 68 40              LD A,(0x4068)
    1EFB  85                    ADD A,L
    1EFC  6F                    LD L,A
    1EFD  30 01                 JR nc,0x1f00
    1EFF  24                    INC H

L1F00:
    1F00  7E                    LD A,(HL)
    1F01  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    1F04  3E 0F                 LD A,15
    1F06  32 61 40              LD (0x4061),A    ; CUR_Y
    1F09  32 FB 44              LD (0x44fb),A
    1F0C  3E 00                 LD A,0
    1F0E  32 60 40              LD (0x4060),A    ; CUR_X
    1F11  32 7B 44              LD (0x447b),A
    1F14  CD 3A 01              CALL 0x013a
    1F17  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    1F1A  20 20 20 20 27 20 ..  DB "    수   시 작    종 료    시 간    요 금      \x0B        일? 반?   저? 녁?        시 대    번 호 !    ",0
    1F6B  3E 0F                 LD A,15
    1F6D  32 61 40              LD (0x4061),A    ; CUR_Y
    1F70  3E 4D                 LD A,0x4d
    1F72  32 60 40              LD (0x4060),A    ; CUR_X
    1F75  21 C8 04              LD HL,0x4c8
    1F78  3A 68 40              LD A,(0x4068)
    1F7B  85                    ADD A,L
    1F7C  6F                    LD L,A
    1F7D  30 01                 JR nc,0x1f80
    1F7F  24                    INC H

L1F80:
    1F80  7E                    LD A,(HL)
    1F81  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    1F84  3E FF                 LD A,0xff
    1F86  32 6E 40              LD (0x406e),A
    1F89  AF                    XOR A
    1F8A  32 99 46              LD (0x4699),A
    1F8D  32 6D 40              LD (0x406d),A
    1F90  3A 68 40              LD A,(0x4068)
    1F93  6F                    LD L,A
    1F94  CB 27                 SLA A
    1F96  85                    ADD A,L
    1F97  21 00 45              LD HL,0x4500
    1F9A  85                    ADD A,L
    1F9B  6F                    LD L,A
    1F9C  7E                    LD A,(HL)
    1F9D  32 13 41              LD (0x4113),A
    1FA0  23                    INC HL
    1FA1  7E                    LD A,(HL)
    1FA2  32 14 41              LD (0x4114),A
    1FA5  23                    INC HL
    1FA6  7E                    LD A,(HL)
    1FA7  32 15 41              LD (0x4115),A

L1FAA:
    1FAA  47                    LD B,A
    1FAB  3A 68 40              LD A,(0x4068)
    1FAE  21 80 46              LD HL,0x4680
    1FB1  85                    ADD A,L
    1FB2  6F                    LD L,A
    1FB3  78                    LD A,B
    1FB4  BE                    CP (HL)
    1FB5  20 40                 JR nz,0x1ff7
    1FB7  7E                    LD A,(HL)
    1FB8  A7                    AND A
    1FB9  28 03                 JR z,0x1fbe
    1FBB  CD D9 20              CALL 0x20d9

L1FBE:
    1FBE  CD 80 17              CALL 0x1780
    1FC1  FE 36                 CP 0x36
    1FC3  20 20                 JR nz,0x1fe5
    1FC5  CD 89 06              CALL 0x0689    ; GAME_REC_PTR
    1FC8  DD 2A 6B 40           LD IX,(0x406b)
    1FCC  DD 7E 05              LD A,(IX+5)
    1FCF  F6 F0                 OR 0xf0
    1FD1  DD 77 05              LD (IX+5),A
    1FD4  CD 61 05              CALL 0x0561
    1FD7  3A 60 40              LD A,(0x4060)    ; CUR_X
    1FDA  C6 25                 ADD A,0x25
    1FDC  32 60 40              LD (0x4060),A    ; CUR_X
    1FDF  3E 93                 LD A,0x93
    1FE1  CD FF 03              CALL 0x03ff    ; PUTCHAR
    1FE4  C9                    RET

L1FE5:
    1FE5  FE 45                 CP 0x45
    1FE7  C0                    RET nz
    1FE8  3E 0F                 LD A,15
    1FEA  32 FB 44              LD (0x44fb),A
    1FED  AF                    XOR A
    1FEE  32 7B 44              LD (0x447b),A
    1FF1  CD 3A 01              CALL 0x013a
    1FF4  C3 D8 1E              JP 0x1ed8    ; MENU1_TABLE_DETAIL

L1FF7:
    1FF7  CD 72 20              CALL 0x2072
    1FFA  21 60 40              LD HL,0x4060    ; CUR_X
    1FFD  35                    DEC (HL)
    1FFE  3A 6E 40              LD A,(0x406e)
    2001  FE FF                 CP 0xff
    2003  20 20                 JR nz,0x2025

L2005:
    2005  CD 80 17              CALL 0x1780
    2008  FE 45                 CP 0x45
    200A  28 06                 JR z,0x2012
    200C  FE 42                 CP 0x42
    200E  C8                    RET z
    200F  C3 05 20              JP 0x2005

L2012:
    2012  CD 72 20              CALL 0x2072
    2015  21 60 40              LD HL,0x4060    ; CUR_X
    2018  35                    DEC (HL)
    2019  3E 10                 LD A,0x10
    201B  32 FB 44              LD (0x44fb),A
    201E  AF                    XOR A
    201F  32 7B 44              LD (0x447b),A
    2022  CD 3A 01              CALL 0x013a

L2025:
    2025  3A 6D 40              LD A,(0x406d)
    2028  21 C8 04              LD HL,0x4c8
    202B  85                    ADD A,L
    202C  6F                    LD L,A
    202D  30 01                 JR nc,0x2030
    202F  24                    INC H

L2030:
    2030  7E                    LD A,(HL)
    2031  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2034  21 60 40              LD HL,0x4060    ; CUR_X
    2037  34                    INC (HL)
    2038  34                    INC (HL)
    2039  CD 33 18              CALL 0x1833
    203C  3A 82 40              LD A,(0x4082)
    203F  E6 F0                 AND 0xf0
    2041  28 06                 JR z,0x2049
    2043  3A 6D 40              LD A,(0x406d)
    2046  32 99 46              LD (0x4699),A

L2049:
    2049  CD 82 21              CALL 0x2182
    204C  CD C9 21              CALL 0x21c9
    204F  CD F6 21              CALL 0x21f6
    2052  3A 38 41              LD A,(0x4138)
    2055  21 13 41              LD HL,0x4113
    2058  86                    ADD A,(HL)
    2059  77                    LD (HL),A
    205A  3A 39 41              LD A,(0x4139)
    205D  21 14 41              LD HL,0x4114
    2060  8E                    ADC A,(HL)
    2061  77                    LD (HL),A
    2062  3A 15 41              LD A,(0x4115)
    2065  CE 00                 ADC A,0
    2067  32 15 41              LD (0x4115),A
    206A  21 6D 40              LD HL,0x406d
    206D  34                    INC (HL)
    206E  7E                    LD A,(HL)
    206F  C3 AA 1F              JP 0x1faa

L2072:  ; <- called x2
    2072  F5                    PUSH AF
    2073  E5                    PUSH HL
    2074  3A 6E 40              LD A,(0x406e)
    2077  3C                    INC A
    2078  FE 04                 CP 4
    207A  20 07                 JR nz,0x2083
    207C  3E FF                 LD A,0xff
    207E  32 6E 40              LD (0x406e),A
    2081  18 0D                 JR 0x2090

L2083:
    2083  32 6E 40              LD (0x406e),A
    2086  21 60 40              LD HL,0x4060    ; CUR_X
    2089  36 05                 LD (HL),5
    208B  C6 10                 ADD A,0x10
    208D  32 61 40              LD (0x4061),A    ; CUR_Y

L2090:
    2090  E1                    POP HL
    2091  F1                    POP AF
    2092  C9                    RET
    2093  3E 14                 LD A,0x14
    2095  32 61 40              LD (0x4061),A    ; CUR_Y
    2098  3E 1E                 LD A,0x1e
    209A  32 60 40              LD (0x4060),A    ; CUR_X
    209D  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    20A0  40 20 3F 30 28 20 ..  DB "총 합0계 !",0

L20A8:
    20A8  3A 15 41              LD A,(0x4115)
    20AB  32 20 41              LD (0x4120),A
    20AE  3A 14 41              LD A,(0x4114)
    20B1  32 21 41              LD (0x4121),A
    20B4  3A 13 41              LD A,(0x4113)
    20B7  32 22 41              LD (0x4122),A
    20BA  3E FF                 LD A,0xff
    20BC  32 3D 41              LD (0x413d),A
    20BF  3E 03                 LD A,3
    20C1  CD 66 1A              CALL 0x1a66
    20C4  21 27 41              LD HL,0x4127
    20C7  06 0A                 LD B,10

L20C9:
    20C9  7E                    LD A,(HL)
    20CA  D6 80                 SUB 0x80
    20CC  CD FF 03              CALL 0x03ff    ; PUTCHAR
    20CF  23                    INC HL
    20D0  10 F7                 DJNZ 0x20c9
    20D2  3E 30                 LD A,0x30
    20D4  CD FF 03              CALL 0x03ff    ; PUTCHAR
    20D7  23                    INC HL
    20D8  C9                    RET

L20D9:  ; <- called x1
    20D9  3A 99 46              LD A,(0x4699)
    20DC  32 6D 40              LD (0x406d),A
    20DF  3E 14                 LD A,0x14
    20E1  32 61 40              LD (0x4061),A    ; CUR_Y
    20E4  3E 32                 LD A,0x32
    20E6  32 60 40              LD (0x4060),A    ; CUR_X
    20E9  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    20EC  95 20 4E 20 3F 20 ..  DB "각 대 합 계  !  ",0
    20F9  AF                    XOR A
    20FA  32 13 41              LD (0x4113),A
    20FD  32 14 41              LD (0x4114),A
    2100  32 15 41              LD (0x4115),A
    2103  3A 6D 40              LD A,(0x406d)

L2106:
    2106  57                    LD D,A
    2107  21 80 46              LD HL,0x4680
    210A  3A 68 40              LD A,(0x4068)
    210D  85                    ADD A,L
    210E  6F                    LD L,A
    210F  7A                    LD A,D
    2110  BE                    CP (HL)
    2111  28 22                 JR z,0x2135
    2113  CD 33 18              CALL 0x1833
    2116  3A 38 41              LD A,(0x4138)
    2119  21 13 41              LD HL,0x4113
    211C  86                    ADD A,(HL)
    211D  77                    LD (HL),A
    211E  3A 39 41              LD A,(0x4139)
    2121  23                    INC HL
    2122  8E                    ADC A,(HL)
    2123  77                    LD (HL),A
    2124  3A 15 41              LD A,(0x4115)
    2127  CE 00                 ADC A,0
    2129  32 15 41              LD (0x4115),A
    212C  3A 6D 40              LD A,(0x406d)
    212F  3C                    INC A
    2130  32 6D 40              LD (0x406d),A
    2133  18 D1                 JR 0x2106

L2135:
    2135  3A 13 41              LD A,(0x4113)
    2138  21 17 41              LD HL,0x4117
    213B  86                    ADD A,(HL)
    213C  77                    LD (HL),A
    213D  3A 14 41              LD A,(0x4114)
    2140  23                    INC HL
    2141  8E                    ADC A,(HL)
    2142  77                    LD (HL),A
    2143  3A 15 41              LD A,(0x4115)
    2146  23                    INC HL
    2147  8E                    ADC A,(HL)
    2148  77                    LD (HL),A
    2149  3A 1A 41              LD A,(0x411a)
    214C  CE 00                 ADC A,0
    214E  32 1A 41              LD (0x411a),A
    2151  3A 15 41              LD A,(0x4115)
    2154  32 20 41              LD (0x4120),A
    2157  3A 14 41              LD A,(0x4114)
    215A  32 21 41              LD (0x4121),A
    215D  3A 13 41              LD A,(0x4113)
    2160  32 22 41              LD (0x4122),A
    2163  3E FF                 LD A,0xff
    2165  32 3D 41              LD (0x413d),A
    2168  3E 03                 LD A,3
    216A  CD 66 1A              CALL 0x1a66
    216D  21 27 41              LD HL,0x4127
    2170  06 0A                 LD B,10

L2172:
    2172  7E                    LD A,(HL)
    2173  D6 80                 SUB 0x80
    2175  CD FF 03              CALL 0x03ff    ; PUTCHAR
    2178  23                    INC HL
    2179  10 F7                 DJNZ 0x2172
    217B  3E 30                 LD A,0x30
    217D  CD FF 03              CALL 0x03ff    ; PUTCHAR
    2180  23                    INC HL
    2181  C9                    RET

L2182:  ; <- called x1
    2182  3A 08 41              LD A,(0x4108)
    2185  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2188  3E 3A                 LD A,0x3a
    218A  CD FF 03              CALL 0x03ff    ; PUTCHAR
    218D  3A 09 41              LD A,(0x4109)
    2190  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2193  21 60 40              LD HL,0x4060    ; CUR_X
    2196  34                    INC (HL)
    2197  34                    INC (HL)
    2198  3A 0A 41              LD A,(0x410a)
    219B  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    219E  3E 3A                 LD A,0x3a
    21A0  CD FF 03              CALL 0x03ff    ; PUTCHAR
    21A3  3A 0B 41              LD A,(0x410b)
    21A6  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    21A9  21 60 40              LD HL,0x4060    ; CUR_X
    21AC  34                    INC (HL)
    21AD  34                    INC (HL)
    21AE  3A 05 41              LD A,(0x4105)
    21B1  E6 0F                 AND 15
    21B3  F6 30                 OR 0x30
    21B5  CD FF 03              CALL 0x03ff    ; PUTCHAR
    21B8  3E 3A                 LD A,0x3a
    21BA  CD FF 03              CALL 0x03ff    ; PUTCHAR
    21BD  3A 06 41              LD A,(0x4106)
    21C0  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    21C3  21 60 40              LD HL,0x4060    ; CUR_X
    21C6  34                    INC (HL)
    21C7  34                    INC (HL)
    21C8  C9                    RET

L21C9:  ; <- called x1
    21C9  3A 39 41              LD A,(0x4139)
    21CC  32 20 41              LD (0x4120),A
    21CF  3A 38 41              LD A,(0x4138)
    21D2  32 21 41              LD (0x4121),A
    21D5  AF                    XOR A
    21D6  32 3D 41              LD (0x413d),A
    21D9  3E 02                 LD A,2
    21DB  CD 66 1A              CALL 0x1a66
    21DE  21 29 41              LD HL,0x4129
    21E1  06 05                 LD B,5

L21E3:
    21E3  7E                    LD A,(HL)
    21E4  D6 80                 SUB 0x80
    21E6  CD FF 03              CALL 0x03ff    ; PUTCHAR
    21E9  23                    INC HL
    21EA  10 F7                 DJNZ 0x21e3
    21EC  3E 30                 LD A,0x30
    21EE  CD FF 03              CALL 0x03ff    ; PUTCHAR
    21F1  21 60 40              LD HL,0x4060    ; CUR_X
    21F4  34                    INC (HL)
    21F5  C9                    RET

L21F6:  ; <- called x1
    21F6  3E 26                 LD A,0x26
    21F8  32 60 40              LD (0x4060),A    ; CUR_X
    21FB  3A 82 40              LD A,(0x4082)
    21FE  E6 F0                 AND 0xf0
    2200  28 08                 JR z,0x220a
    2202  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    2205  0B 20 20 20 00        DB "\x0B   ",0

L220A:
    220A  3E 2C                 LD A,0x2c
    220C  32 60 40              LD (0x4060),A    ; CUR_X
    220F  3A 82 40              LD A,(0x4082)
    2212  E6 0F                 AND 15
    2214  FE 07                 CP 7
    2216  20 07                 JR nz,0x221f
    2218  3E 41                 LD A,0x41
    221A  CD FF 03              CALL 0x03ff    ; PUTCHAR
    221D  18 14                 JR 0x2233

L221F:
    221F  FE 08                 CP 8
    2221  20 07                 JR nz,0x222a
    2223  3E 42                 LD A,0x42
    2225  CD FF 03              CALL 0x03ff    ; PUTCHAR
    2228  18 09                 JR 0x2233

L222A:
    222A  FE 09                 CP 9
    222C  20 05                 JR nz,0x2233
    222E  3E 43                 LD A,0x43
    2230  CD FF 03              CALL 0x03ff    ; PUTCHAR

L2233:
    2233  3E 2F                 LD A,0x2f
    2235  32 60 40              LD (0x4060),A    ; CUR_X
    2238  3A 83 40              LD A,(0x4083)
    223B  A7                    AND A
    223C  28 07                 JR z,0x2245
    223E  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2241  AF                    XOR A
    2242  CD 03 05              CALL 0x0503    ; PRINT_HEX2

L2245:
    2245  3E 35                 LD A,0x35
    2247  32 60 40              LD (0x4060),A    ; CUR_X
    224A  3A 84 40              LD A,(0x4084)
    224D  A7                    AND A
    224E  28 07                 JR z,0x2257
    2250  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2253  AF                    XOR A
    2254  CD 03 05              CALL 0x0503    ; PRINT_HEX2

L2257:
    2257  3E 40                 LD A,0x40
    2259  32 60 40              LD (0x4060),A    ; CUR_X
    225C  3A 85 40              LD A,(0x4085)
    225F  FE 00                 CP 0
    2261  C8                    RET z
    2262  E6 F0                 AND 0xf0
    2264  28 0C                 JR z,0x2272
    2266  3A 85 40              LD A,(0x4085)
    2269  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    226C  3E 00                 LD A,0
    226E  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2271  C9                    RET

L2272:
    2272  3E 20                 LD A,0x20
    2274  CD FF 03              CALL 0x03ff    ; PUTCHAR
    2277  3A 85 40              LD A,(0x4085)
    227A  E6 0F                 AND 15
    227C  F6 30                 OR 0x30
    227E  CD FF 03              CALL 0x03ff    ; PUTCHAR
    2281  3E 00                 LD A,0
    2283  CD 03 05              CALL 0x0503    ; PRINT_HEX2
    2286  C9                    RET

    ; 2287-27FF  empty (FF x 1401)


L2800:  ; === POLL ===  ; <- called x4
    2800  F5                    PUSH AF
    2801  C5                    PUSH BC
    2802  D5                    PUSH DE
    2803  E5                    PUSH HL
    2804  DD E5                 PUSH IX
    2806  FD E5                 PUSH IY
    2808  3A 00 40              LD A,(0x4000)
    280B  A7                    AND A
    280C  28 09                 JR z,0x2817
    280E  CD 20 28              CALL 0x2820    ; CLOCK_UPDATE
    2811  CD 92 29              CALL 0x2992    ; SCAN_CALL_BUTTONS
    2814  CD 0D 2B              CALL 0x2b0d    ; SCAN_SWITCHES

L2817:
    2817  FD E1                 POP IY
    2819  DD E1                 POP IX
    281B  E1                    POP HL
    281C  D1                    POP DE
    281D  C1                    POP BC
    281E  F1                    POP AF
    281F  C9                    RET

L2820:  ; === CLOCK_UPDATE ===  ; <- called x2
    2820  AF                    XOR A
    2821  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    2824  DD 21 00 D0           LD IX,0xd000    ; RTC_REG0
    2828  21 00 42              LD HL,0x4200
    282B  06 06                 LD B,6

L282D:
    282D  DD 7E 00              LD A,(IX)
    2830  E6 0F                 AND 15
    2832  77                    LD (HL),A
    2833  23                    INC HL
    2834  DD 23                 INC IX
    2836  10 F5                 DJNZ 0x282d
    2838  3E 08                 LD A,8
    283A  32 0D D0              LD (0xd00d),A    ; RTC_MODE
    283D  3A 03 42              LD A,(0x4203)
    2840  21 02 42              LD HL,0x4202
    2843  CB 27                 SLA A
    2845  CB 27                 SLA A
    2847  CB 27                 SLA A
    2849  CB 27                 SLA A
    284B  B6                    OR (HL)
    284C  32 15 42              LD (0x4215),A
    284F  3E 01                 LD A,1
    2851  32 03 40              LD (0x4003),A
    2854  06 04                 LD B,4
    2856  DD 21 00 42           LD IX,0x4200
    285A  FD 21 E4 28           LD IY,0x28e4
    285E  21 06 42              LD HL,0x4206

L2861:
    2861  DD 7E 00              LD A,(IX)
    2864  BE                    CP (HL)
    2865  28 0F                 JR z,0x2876
    2867  77                    LD (HL),A
    2868  FD 7E 00              LD A,(IY)
    286B  32 04 40              LD (0x4004),A
    286E  7E                    LD A,(HL)
    286F  E6 0F                 AND 15
    2871  F6 30                 OR 0x30
    2873  CD E8 28              CALL 0x28e8

L2876:
    2876  DD 23                 INC IX
    2878  FD 23                 INC IY
    287A  23                    INC HL
    287B  10 E4                 DJNZ 0x2861
    287D  21 0A 42              LD HL,0x420a
    2880  3A 04 42              LD A,(0x4204)
    2883  BE                    CP (HL)
    2884  20 06                 JR nz,0x288c
    2886  23                    INC HL
    2887  3A 05 42              LD A,(0x4205)
    288A  BE                    CP (HL)
    288B  C8                    RET z

L288C:
    288C  3E 03                 LD A,3
    288E  32 04 40              LD (0x4004),A
    2891  3A 04 42              LD A,(0x4204)
    2894  32 0A 42              LD (0x420a),A
    2897  6F                    LD L,A
    2898  3A 05 42              LD A,(0x4205)
    289B  32 0B 42              LD (0x420b),A
    289E  CB 27                 SLA A
    28A0  CB 27                 SLA A
    28A2  CB 27                 SLA A
    28A4  CB 27                 SLA A
    28A6  B5                    OR L
    28A7  6F                    LD L,A
    28A8  32 14 42              LD (0x4214),A
    28AB  FE 12                 CP 0x12
    28AD  38 21                 JR c,0x28d0
    28AF  3E 50                 LD A,0x50
    28B1  CD E8 28              CALL 0x28e8
    28B4  3E 06                 LD A,6
    28B6  32 04 40              LD (0x4004),A
    28B9  7D                    LD A,L
    28BA  FE 12                 CP 0x12
    28BC  28 0E                 JR z,0x28cc
    28BE  E6 0F                 AND 15
    28C0  FE 02                 CP 2
    28C2  30 05                 JR nc,0x28c9
    28C4  7D                    LD A,L
    28C5  D6 18                 SUB 0x18
    28C7  18 03                 JR 0x28cc

L28C9:
    28C9  7D                    LD A,L
    28CA  D6 12                 SUB 0x12

L28CC:
    28CC  CD 78 29              CALL 0x2978
    28CF  C9                    RET

L28D0:
    28D0  3E 41                 LD A,0x41
    28D2  CD E8 28              CALL 0x28e8
    28D5  3E 06                 LD A,6
    28D7  32 04 40              LD (0x4004),A
    28DA  7D                    LD A,L
    28DB  A7                    AND A
    28DC  20 02                 JR nz,0x28e0
    28DE  3E 12                 LD A,0x12

L28E0:
    28E0  CD 78 29              CALL 0x2978
    28E3  C9                    RET
    28E4  0D                    DEC C
    28E5  0C                    INC C
    28E6  0A                    LD A,(BC)
    28E7  09                    ADD HL,BC

L28E8:  ; <- called x43
    28E8  F5                    PUSH AF
    28E9  32 05 40              LD (0x4005),A
    28EC  C5                    PUSH BC
    28ED  D5                    PUSH DE
    28EE  E5                    PUSH HL
    28EF  DD E5                 PUSH IX
    28F1  FD E5                 PUSH IY
    28F3  3A 04 40              LD A,(0x4004)
    28F6  FE 50                 CP 0x50
    28F8  38 14                 JR c,0x290e
    28FA  AF                    XOR A
    28FB  32 04 40              LD (0x4004),A
    28FE  3A 03 40              LD A,(0x4003)
    2901  3C                    INC A
    2902  32 03 40              LD (0x4003),A
    2905  FE 14                 CP 0x14
    2907  38 05                 JR c,0x290e
    2909  3E 14                 LD A,0x14
    290B  32 03 40              LD (0x4003),A

L290E:
    290E  AF                    XOR A
    290F  32 06 40              LD (0x4006),A
    2912  47                    LD B,A
    2913  3A 03 40              LD A,(0x4003)
    2916  CB 27                 SLA A
    2918  CB 10                 RL B
    291A  CB 27                 SLA A
    291C  CB 10                 RL B
    291E  CB 27                 SLA A
    2920  CB 10                 RL B
    2922  CB 27                 SLA A
    2924  CB 10                 RL B
    2926  50                    LD D,B
    2927  5F                    LD E,A
    2928  CB 27                 SLA A
    292A  CB 10                 RL B
    292C  CB 27                 SLA A
    292E  CB 10                 RL B
    2930  83                    ADD A,E
    2931  5F                    LD E,A
    2932  78                    LD A,B
    2933  8A                    ADC A,D
    2934  57                    LD D,A
    2935  3A 04 40              LD A,(0x4004)
    2938  83                    ADD A,E
    2939  5F                    LD E,A
    293A  30 01                 JR nc,0x293d
    293C  14                    INC D

L293D:
    293D  3A FB 45              LD A,(0x45fb)
    2940  0F                    RRCA
    2941  0F                    RRCA
    2942  0F                    RRCA
    2943  0F                    RRCA
    2944  47                    LD B,A
    2945  E6 F0                 AND 0xf0
    2947  83                    ADD A,E
    2948  5F                    LD E,A
    2949  30 06                 JR nc,0x2951
    294B  78                    LD A,B
    294C  E6 0F                 AND 15
    294E  3C                    INC A
    294F  18 03                 JR 0x2954

L2951:
    2951  78                    LD A,B
    2952  E6 0F                 AND 15

L2954:
    2954  82                    ADD A,D
    2955  57                    LD D,A
    2956  CB 27                 SLA A
    2958  E6 0C                 AND 12
    295A  21 00 C0              LD HL,0xc000
    295D  85                    ADD A,L
    295E  6F                    LD L,A
    295F  7E                    LD A,(HL)
    2960  7A                    LD A,D
    2961  E6 01                 AND 1
    2963  C6 80                 ADD A,0x80
    2965  67                    LD H,A
    2966  6B                    LD L,E
    2967  3A 05 40              LD A,(0x4005)
    296A  77                    LD (HL),A
    296B  21 04 40              LD HL,0x4004
    296E  34                    INC (HL)
    296F  FD E1                 POP IY
    2971  DD E1                 POP IX
    2973  E1                    POP HL
    2974  D1                    POP DE
    2975  C1                    POP BC
    2976  F1                    POP AF
    2977  C9                    RET

L2978:  ; <- called x9
    2978  F5                    PUSH AF
    2979  CB 3F                 SRL A
    297B  CB 3F                 SRL A
    297D  CB 3F                 SRL A
    297F  CB 3F                 SRL A
    2981  CD 87 29              CALL 0x2987
    2984  F1                    POP AF
    2985  E6 0F                 AND 15

L2987:  ; <- called x1
    2987  F6 30                 OR 0x30
    2989  FE 3A                 CP 0x3a
    298B  38 02                 JR c,0x298f
    298D  C6 07                 ADD A,7

L298F:
    298F  C3 E8 28              JP 0x28e8

L2992:  ; === SCAN_CALL_BUTTONS ===  ; <- called x1
    2992  06 00                 LD B,0
    2994  0E 08                 LD C,8
    2996  DB 04                 IN A,(0x0004)
    2998  FE FF                 CP 0xff
    299A  28 10                 JR z,0x29ac
    299C  57                    LD D,A
    299D  3E 64                 LD A,0x64
    299F  CD E5 29              CALL 0x29e5
    29A2  DB 04                 IN A,(0x0004)
    29A4  BA                    CP D
    29A5  20 05                 JR nz,0x29ac
    29A7  2F                    CPL
    29A8  5F                    LD E,A
    29A9  CD EE 29              CALL 0x29ee

L29AC:
    29AC  06 08                 LD B,8
    29AE  0E 10                 LD C,0x10
    29B0  DB 05                 IN A,(0x0005)
    29B2  FE FF                 CP 0xff
    29B4  28 10                 JR z,0x29c6
    29B6  57                    LD D,A
    29B7  3E 64                 LD A,0x64
    29B9  CD E5 29              CALL 0x29e5
    29BC  DB 05                 IN A,(0x0005)
    29BE  BA                    CP D
    29BF  20 05                 JR nz,0x29c6
    29C1  2F                    CPL
    29C2  5F                    LD E,A
    29C3  CD EE 29              CALL 0x29ee

L29C6:
    29C6  06 10                 LD B,0x10
    29C8  0E 18                 LD C,0x18
    29CA  DB 06                 IN A,(0x0006)
    29CC  E6 03                 AND 3
    29CE  FE 03                 CP 3
    29D0  C8                    RET z
    29D1  57                    LD D,A
    29D2  3E 64                 LD A,0x64
    29D4  CD E5 29              CALL 0x29e5
    29D7  DB 06                 IN A,(0x0006)
    29D9  E6 03                 AND 3
    29DB  BA                    CP D
    29DC  C0                    RET nz
    29DD  2F                    CPL
    29DE  E6 03                 AND 3
    29E0  5F                    LD E,A
    29E1  CD EE 29              CALL 0x29ee
    29E4  C9                    RET

L29E5:  ; <- called x7
    29E5  F5                    PUSH AF

L29E6:
    29E6  3D                    DEC A
    29E7  20 FD                 JR nz,0x29e6
    29E9  F1                    POP AF
    29EA  3D                    DEC A
    29EB  20 F8                 JR nz,0x29e5
    29ED  C9                    RET

L29EE:  ; <- called x3
    29EE  CB 3B                 SRL E
    29F0  38 06                 JR c,0x29f8

L29F2:
    29F2  04                    INC B
    29F3  78                    LD A,B
    29F4  B9                    CP C
    29F5  20 F7                 JR nz,0x29ee
    29F7  C9                    RET

L29F8:
    29F8  F5                    PUSH AF
    29F9  C5                    PUSH BC
    29FA  E5                    PUSH HL
    29FB  78                    LD A,B
    29FC  32 22 42              LD (0x4222),A
    29FF  21 A0 45              LD HL,0x45a0
    2A02  85                    ADD A,L
    2A03  6F                    LD L,A
    2A04  7E                    LD A,(HL)
    2A05  A7                    AND A
    2A06  20 2A                 JR nz,0x2a32
    2A08  CD 3A 2A              CALL 0x2a3a
    2A0B  06 26                 LD B,0x26

L2A0D:
    2A0D  CD 57 2A              CALL 0x2a57
    2A10  FE 80                 CP 0x80
    2A12  30 0B                 JR nc,0x2a1f
    2A14  FE 20                 CP 0x20
    2A16  38 07                 JR c,0x2a1f
    2A18  C6 80                 ADD A,0x80
    2A1A  CD E8 28              CALL 0x28e8
    2A1D  18 04                 JR 0x2a23

L2A1F:
    2A1F  21 04 40              LD HL,0x4004
    2A22  34                    INC (HL)

L2A23:
    2A23  10 E8                 DJNZ 0x2a0d
    2A25  CD 20 28              CALL 0x2820    ; CLOCK_UPDATE
    2A28  3A 22 42              LD A,(0x4222)
    2A2B  21 A0 45              LD HL,0x45a0
    2A2E  85                    ADD A,L
    2A2F  6F                    LD L,A
    2A30  36 FF                 LD (HL),0xff

L2A32:
    2A32  CD C6 2A              CALL 0x2ac6
    2A35  E1                    POP HL
    2A36  C1                    POP BC
    2A37  F1                    POP AF
    2A38  18 B8                 JR 0x29f2

L2A3A:  ; <- called x5
    2A3A  F5                    PUSH AF
    2A3B  E5                    PUSH HL
    2A3C  3E 01                 LD A,1
    2A3E  32 04 40              LD (0x4004),A
    2A41  3A 22 42              LD A,(0x4222)
    2A44  FE 09                 CP 9
    2A46  38 07                 JR c,0x2a4f
    2A48  D6 09                 SUB 9
    2A4A  21 04 40              LD HL,0x4004
    2A4D  36 29                 LD (HL),0x29

L2A4F:
    2A4F  C6 05                 ADD A,5
    2A51  32 03 40              LD (0x4003),A
    2A54  E1                    POP HL
    2A55  F1                    POP AF
    2A56  C9                    RET

L2A57:  ; <- called x10
    2A57  C5                    PUSH BC
    2A58  D5                    PUSH DE
    2A59  E5                    PUSH HL
    2A5A  DD E5                 PUSH IX
    2A5C  FD E5                 PUSH IY
    2A5E  AF                    XOR A
    2A5F  32 06 40              LD (0x4006),A
    2A62  47                    LD B,A
    2A63  3A 03 40              LD A,(0x4003)
    2A66  CB 27                 SLA A
    2A68  CB 10                 RL B
    2A6A  CB 27                 SLA A
    2A6C  CB 10                 RL B
    2A6E  CB 27                 SLA A
    2A70  CB 10                 RL B
    2A72  CB 27                 SLA A
    2A74  CB 10                 RL B
    2A76  50                    LD D,B
    2A77  5F                    LD E,A
    2A78  CB 27                 SLA A
    2A7A  CB 10                 RL B
    2A7C  CB 27                 SLA A
    2A7E  CB 10                 RL B
    2A80  83                    ADD A,E
    2A81  5F                    LD E,A
    2A82  78                    LD A,B
    2A83  8A                    ADC A,D
    2A84  57                    LD D,A
    2A85  3A 04 40              LD A,(0x4004)
    2A88  83                    ADD A,E
    2A89  5F                    LD E,A
    2A8A  30 01                 JR nc,0x2a8d
    2A8C  14                    INC D

L2A8D:
    2A8D  3A FB 45              LD A,(0x45fb)
    2A90  0F                    RRCA
    2A91  0F                    RRCA
    2A92  0F                    RRCA
    2A93  0F                    RRCA
    2A94  47                    LD B,A
    2A95  E6 F0                 AND 0xf0
    2A97  83                    ADD A,E
    2A98  5F                    LD E,A
    2A99  30 06                 JR nc,0x2aa1
    2A9B  78                    LD A,B
    2A9C  E6 0F                 AND 15
    2A9E  3C                    INC A
    2A9F  18 03                 JR 0x2aa4

L2AA1:
    2AA1  78                    LD A,B
    2AA2  E6 0F                 AND 15

L2AA4:
    2AA4  82                    ADD A,D
    2AA5  57                    LD D,A
    2AA6  CB 27                 SLA A
    2AA8  E6 0C                 AND 12
    2AAA  21 00 C0              LD HL,0xc000
    2AAD  85                    ADD A,L
    2AAE  6F                    LD L,A
    2AAF  7E                    LD A,(HL)
    2AB0  7A                    LD A,D
    2AB1  E6 01                 AND 1
    2AB3  C6 80                 ADD A,0x80
    2AB5  67                    LD H,A
    2AB6  6B                    LD L,E
    2AB7  7E                    LD A,(HL)
    2AB8  32 05 40              LD (0x4005),A
    2ABB  FD E1                 POP IY
    2ABD  DD E1                 POP IX
    2ABF  E1                    POP HL
    2AC0  D1                    POP DE
    2AC1  C1                    POP BC
    2AC2  3A 05 40              LD A,(0x4005)
    2AC5  C9                    RET

L2AC6:  ; <- called x1
    2AC6  3E 0A                 LD A,10
    2AC8  32 18 42              LD (0x4218),A
    2ACB  3E 13                 LD A,0x13
    2ACD  32 19 42              LD (0x4219),A
    2AD0  CD EE 2A              CALL 0x2aee
    2AD3  3E 04                 LD A,4
    2AD5  32 18 42              LD (0x4218),A
    2AD8  3E 48                 LD A,0x48
    2ADA  32 19 42              LD (0x4219),A
    2ADD  CD EE 2A              CALL 0x2aee
    2AE0  3E 03                 LD A,3
    2AE2  32 18 42              LD (0x4218),A
    2AE5  3E 6A                 LD A,0x6a
    2AE7  32 19 42              LD (0x4219),A
    2AEA  CD EE 2A              CALL 0x2aee
    2AED  C9                    RET

L2AEE:  ; <- called x3
    2AEE  C5                    PUSH BC

L2AEF:
    2AEF  3A 19 42              LD A,(0x4219)
    2AF2  4F                    LD C,A

L2AF3:
    2AF3  3E 04                 LD A,4
    2AF5  CD E5 29              CALL 0x29e5
    2AF8  3A 19 42              LD A,(0x4219)
    2AFB  47                    LD B,A
    2AFC  3A 00 E0              LD A,(0xe000)

L2AFF:
    2AFF  04                    INC B
    2B00  20 FD                 JR nz,0x2aff
    2B02  0D                    DEC C
    2B03  20 EE                 JR nz,0x2af3
    2B05  21 18 42              LD HL,0x4218
    2B08  35                    DEC (HL)
    2B09  20 E4                 JR nz,0x2aef
    2B0B  C1                    POP BC
    2B0C  C9                    RET

L2B0D:  ; === SCAN_SWITCHES ===  ; <- called x1
    2B0D  06 00                 LD B,0
    2B0F  0E 08                 LD C,8
    2B11  3A 1A 42              LD A,(0x421a)
    2B14  57                    LD D,A
    2B15  DB 01                 IN A,(0x0001)
    2B17  2F                    CPL
    2B18  BA                    CP D
    2B19  28 1C                 JR z,0x2b37
    2B1B  6F                    LD L,A
    2B1C  3E C8                 LD A,0xc8
    2B1E  CD E5 29              CALL 0x29e5
    2B21  DB 01                 IN A,(0x0001)
    2B23  2F                    CPL
    2B24  BD                    CP L
    2B25  20 10                 JR nz,0x2b37
    2B27  32 1D 42              LD (0x421d),A
    2B2A  5F                    LD E,A
    2B2B  CD 8E 2B              CALL 0x2b8e
    2B2E  CD A4 2B              CALL 0x2ba4
    2B31  3A 1D 42              LD A,(0x421d)
    2B34  32 1A 42              LD (0x421a),A

L2B37:
    2B37  06 08                 LD B,8
    2B39  0E 10                 LD C,0x10
    2B3B  3A 1B 42              LD A,(0x421b)
    2B3E  57                    LD D,A
    2B3F  DB 02                 IN A,(0x0002)
    2B41  2F                    CPL
    2B42  BA                    CP D
    2B43  28 1C                 JR z,0x2b61
    2B45  6F                    LD L,A
    2B46  3E C8                 LD A,0xc8
    2B48  CD E5 29              CALL 0x29e5
    2B4B  DB 02                 IN A,(0x0002)
    2B4D  2F                    CPL
    2B4E  BD                    CP L
    2B4F  20 10                 JR nz,0x2b61
    2B51  32 1E 42              LD (0x421e),A
    2B54  5F                    LD E,A
    2B55  CD 8E 2B              CALL 0x2b8e
    2B58  CD A4 2B              CALL 0x2ba4
    2B5B  3A 1E 42              LD A,(0x421e)
    2B5E  32 1B 42              LD (0x421b),A

L2B61:
    2B61  06 10                 LD B,0x10
    2B63  0E 18                 LD C,0x18
    2B65  3A 1C 42              LD A,(0x421c)
    2B68  57                    LD D,A
    2B69  DB 03                 IN A,(0x0003)
    2B6B  2F                    CPL
    2B6C  E6 03                 AND 3
    2B6E  BA                    CP D
    2B6F  C8                    RET z
    2B70  6F                    LD L,A
    2B71  3E C8                 LD A,0xc8
    2B73  CD E5 29              CALL 0x29e5
    2B76  DB 03                 IN A,(0x0003)
    2B78  2F                    CPL
    2B79  E6 03                 AND 3
    2B7B  BD                    CP L
    2B7C  C0                    RET nz
    2B7D  32 1F 42              LD (0x421f),A
    2B80  5F                    LD E,A
    2B81  CD 8E 2B              CALL 0x2b8e
    2B84  CD A4 2B              CALL 0x2ba4
    2B87  3A 1F 42              LD A,(0x421f)
    2B8A  32 1C 42              LD (0x421c),A
    2B8D  C9                    RET

L2B8E:  ; <- called x3
    2B8E  F5                    PUSH AF
    2B8F  C5                    PUSH BC
    2B90  06 80                 LD B,0x80

L2B92:
    2B92  3A 00 E0              LD A,(0xe000)
    2B95  3E 04                 LD A,4

L2B97:
    2B97  F5                    PUSH AF

L2B98:
    2B98  3D                    DEC A
    2B99  20 FD                 JR nz,0x2b98
    2B9B  F1                    POP AF
    2B9C  3D                    DEC A
    2B9D  20 F8                 JR nz,0x2b97
    2B9F  10 F1                 DJNZ 0x2b92
    2BA1  C1                    POP BC
    2BA2  F1                    POP AF
    2BA3  C9                    RET

L2BA4:  ; <- called x3
    2BA4  CB 3B                 SRL E
    2BA6  38 07                 JR c,0x2baf
    2BA8  CB 3A                 SRL D
    2BAA  DA 49 2D              JP c,0x2d49    ; TABLE_STOP
    2BAD  18 04                 JR 0x2bb3

L2BAF:
    2BAF  CB 3A                 SRL D
    2BB1  30 06                 JR nc,0x2bb9    ; TABLE_START

L2BB3:
    2BB3  04                    INC B
    2BB4  78                    LD A,B
    2BB5  B9                    CP C
    2BB6  20 EC                 JR nz,0x2ba4
    2BB8  C9                    RET

L2BB9:  ; === TABLE_START ===
    2BB9  F5                    PUSH AF
    2BBA  C5                    PUSH BC
    2BBB  D5                    PUSH DE
    2BBC  E5                    PUSH HL
    2BBD  DD E5                 PUSH IX
    2BBF  FD E5                 PUSH IY
    2BC1  78                    LD A,B
    2BC2  32 22 42              LD (0x4222),A
    2BC5  CD 3A 2A              CALL 0x2a3a
    2BC8  CD 57 2A              CALL 0x2a57
    2BCB  FE 80                 CP 0x80
    2BCD  30 02                 JR nc,0x2bd1
    2BCF  C6 80                 ADD A,0x80

L2BD1:
    2BD1  CD E8 28              CALL 0x28e8
    2BD4  CD 57 2A              CALL 0x2a57
    2BD7  FE 80                 CP 0x80
    2BD9  30 02                 JR nc,0x2bdd
    2BDB  C6 80                 ADD A,0x80

L2BDD:
    2BDD  CD E8 28              CALL 0x28e8
    2BE0  21 04 40              LD HL,0x4004
    2BE3  34                    INC (HL)
    2BE4  CD 57 2A              CALL 0x2a57
    2BE7  FE 80                 CP 0x80
    2BE9  38 02                 JR c,0x2bed
    2BEB  D6 80                 SUB 0x80

L2BED:
    2BED  CD E8 28              CALL 0x28e8
    2BF0  CD 57 2A              CALL 0x2a57
    2BF3  FE 80                 CP 0x80
    2BF5  38 02                 JR c,0x2bf9
    2BF7  D6 80                 SUB 0x80

L2BF9:
    2BF9  CD E8 28              CALL 0x28e8
    2BFC  CD 57 2A              CALL 0x2a57
    2BFF  FE 80                 CP 0x80
    2C01  38 02                 JR c,0x2c05
    2C03  D6 80                 SUB 0x80

L2C05:
    2C05  CD E8 28              CALL 0x28e8
    2C08  CD 57 2A              CALL 0x2a57
    2C0B  FE 80                 CP 0x80
    2C0D  38 02                 JR c,0x2c11
    2C0F  D6 80                 SUB 0x80

L2C11:
    2C11  CD E8 28              CALL 0x28e8
    2C14  21 04 40              LD HL,0x4004
    2C17  34                    INC (HL)
    2C18  3A 14 42              LD A,(0x4214)
    2C1B  FE 12                 CP 0x12
    2C1D  38 20                 JR c,0x2c3f
    2C1F  3E 50                 LD A,0x50
    2C21  CD E8 28              CALL 0x28e8
    2C24  3A 14 42              LD A,(0x4214)
    2C27  FE 12                 CP 0x12
    2C29  28 22                 JR z,0x2c4d
    2C2B  E6 0F                 AND 15
    2C2D  FE 02                 CP 2
    2C2F  38 07                 JR c,0x2c38
    2C31  3A 14 42              LD A,(0x4214)
    2C34  D6 12                 SUB 0x12
    2C36  18 15                 JR 0x2c4d

L2C38:
    2C38  3A 14 42              LD A,(0x4214)
    2C3B  D6 18                 SUB 0x18
    2C3D  18 0E                 JR 0x2c4d

L2C3F:
    2C3F  3E 41                 LD A,0x41
    2C41  CD E8 28              CALL 0x28e8
    2C44  3A 14 42              LD A,(0x4214)
    2C47  FE 00                 CP 0
    2C49  20 02                 JR nz,0x2c4d
    2C4B  3E 12                 LD A,0x12

L2C4D:
    2C4D  CD 78 29              CALL 0x2978
    2C50  3E 3A                 LD A,0x3a
    2C52  CD E8 28              CALL 0x28e8
    2C55  3A 15 42              LD A,(0x4215)
    2C58  CD 78 29              CALL 0x2978
    2C5B  21 04 40              LD HL,0x4004
    2C5E  34                    INC (HL)
    2C5F  06 06                 LD B,6
    2C61  3E 20                 LD A,0x20

L2C63:
    2C63  CD E8 28              CALL 0x28e8
    2C66  10 FB                 DJNZ 0x2c63
    2C68  21 04 40              LD HL,0x4004
    2C6B  34                    INC (HL)
    2C6C  06 04                 LD B,4

L2C6E:
    2C6E  CD E8 28              CALL 0x28e8
    2C71  10 FB                 DJNZ 0x2c6e
    2C73  21 04 40              LD HL,0x4004
    2C76  34                    INC (HL)
    2C77  CD 57 2A              CALL 0x2a57
    2C7A  FE 80                 CP 0x80
    2C7C  38 02                 JR c,0x2c80
    2C7E  D6 80                 SUB 0x80

L2C80:
    2C80  CD E8 28              CALL 0x28e8
    2C83  CD 57 2A              CALL 0x2a57
    2C86  FE 80                 CP 0x80
    2C88  38 02                 JR c,0x2c8c
    2C8A  D6 80                 SUB 0x80

L2C8C:
    2C8C  CD E8 28              CALL 0x28e8
    2C8F  21 04 40              LD HL,0x4004
    2C92  34                    INC (HL)
    2C93  06 06                 LD B,6
    2C95  3E 20                 LD A,0x20

L2C97:
    2C97  CD E8 28              CALL 0x28e8
    2C9A  10 FB                 DJNZ 0x2c97
    2C9C  21 04 40              LD HL,0x4004
    2C9F  34                    INC (HL)
    2CA0  CD E8 28              CALL 0x28e8
    2CA3  CD DD 2C              CALL 0x2cdd    ; TABLE_REC_PTR
    2CA6  DD 2A 01 40           LD IX,(0x4001)
    2CAA  3A 14 42              LD A,(0x4214)
    2CAD  DD 77 00              LD (IX),A
    2CB0  3A 15 42              LD A,(0x4215)
    2CB3  DD 77 01              LD (IX+1),A
    2CB6  DD 7E 05              LD A,(IX+5)
    2CB9  E6 F0                 AND 0xf0
    2CBB  DD 77 05              LD (IX+5),A
    2CBE  AF                    XOR A
    2CBF  DD 77 06              LD (IX+6),A
    2CC2  DD 77 07              LD (IX+7),A
    2CC5  DD 77 08              LD (IX+8),A

L2CC8:
    2CC8  21 A0 45              LD HL,0x45a0
    2CCB  3A 22 42              LD A,(0x4222)
    2CCE  85                    ADD A,L
    2CCF  6F                    LD L,A
    2CD0  36 00                 LD (HL),0
    2CD2  FD E1                 POP IY
    2CD4  DD E1                 POP IX
    2CD6  E1                    POP HL
    2CD7  D1                    POP DE
    2CD8  C1                    POP BC
    2CD9  F1                    POP AF
    2CDA  C3 B3 2B              JP 0x2bb3

L2CDD:  ; === TABLE_REC_PTR ===  ; <- called x2
    2CDD  F5                    PUSH AF
    2CDE  C5                    PUSH BC
    2CDF  D5                    PUSH DE
    2CE0  E5                    PUSH HL
    2CE1  3A 22 42              LD A,(0x4222)
    2CE4  CB 27                 SLA A
    2CE6  21 25 2D              LD HL,0x2d25
    2CE9  85                    ADD A,L
    2CEA  6F                    LD L,A
    2CEB  30 01                 JR nc,0x2cee
    2CED  24                    INC H

L2CEE:
    2CEE  4E                    LD C,(HL)
    2CEF  23                    INC HL
    2CF0  46                    LD B,(HL)
    2CF1  3A 22 42              LD A,(0x4222)
    2CF4  21 80 46              LD HL,0x4680
    2CF7  85                    ADD A,L
    2CF8  6F                    LD L,A
    2CF9  7E                    LD A,(HL)
    2CFA  FE 26                 CP 0x26
    2CFC  38 03                 JR c,0x2d01
    2CFE  3E 26                 LD A,0x26
    2D00  77                    LD (HL),A

L2D01:
    2D01  5F                    LD E,A
    2D02  26 00                 LD H,0
    2D04  6F                    LD L,A
    2D05  CB 25                 SLA L
    2D07  CB 14                 RL H
    2D09  CB 25                 SLA L
    2D0B  CB 14                 RL H
    2D0D  CB 25                 SLA L
    2D0F  CB 14                 RL H
    2D11  7B                    LD A,E
    2D12  85                    ADD A,L
    2D13  6F                    LD L,A
    2D14  30 01                 JR nc,0x2d17
    2D16  24                    INC H

L2D17:
    2D17  09                    ADD HL,BC
    2D18  7C                    LD A,H
    2D19  32 02 40              LD (0x4002),A
    2D1C  7D                    LD A,L
    2D1D  32 01 40              LD (0x4001),A
    2D20  E1                    POP HL
    2D21  D1                    POP DE
    2D22  C1                    POP BC
    2D23  F1                    POP AF
    2D24  C9                    RET
    2D25  00                    NOP
    2D26  47                    LD B,A
    2D27  60                    LD H,B
    2D28  48                    LD C,B
    2D29  C0                    RET nz
    2D2A  49                    LD C,C
    2D2B  20 4B                 JR nz,0x2d78
    2D2D  80                    ADD A,B
    2D2E  4C                    LD C,H
    2D2F  E0                    RET po
    2D30  4D                    LD C,L
    2D31  40                    LD B,B
    2D32  4F                    LD C,A
    2D33  A0                    AND B
    2D34  50                    LD D,B
    2D35  00                    NOP
    2D36  52                    LD D,D
    2D37  60                    LD H,B
    2D38  53                    LD D,E
    2D39  C0                    RET nz
    2D3A  54                    LD D,H
    2D3B  20 56                 JR nz,0x2d93
    2D3D  80                    ADD A,B
    2D3E  57                    LD D,A
    2D3F  E0                    RET po
    2D40  58                    LD E,B
    2D41  40                    LD B,B
    2D42  5A                    LD E,D
    2D43  A0                    AND B
    2D44  5B                    LD E,E
    2D45  00                    NOP
    2D46  5D                    LD E,L
    2D47  60                    LD H,B
    2D48  5E                    LD E,(HL)

L2D49:  ; === TABLE_STOP ===
    2D49  F5                    PUSH AF
    2D4A  C5                    PUSH BC
    2D4B  D5                    PUSH DE
    2D4C  E5                    PUSH HL
    2D4D  DD E5                 PUSH IX
    2D4F  FD E5                 PUSH IY
    2D51  78                    LD A,B
    2D52  32 22 42              LD (0x4222),A
    2D55  CD 3A 2A              CALL 0x2a3a
    2D58  06 26                 LD B,0x26

L2D5A:
    2D5A  CD 57 2A              CALL 0x2a57
    2D5D  FE 80                 CP 0x80
    2D5F  38 02                 JR c,0x2d63
    2D61  D6 80                 SUB 0x80

L2D63:
    2D63  CD E8 28              CALL 0x28e8
    2D66  10 F2                 DJNZ 0x2d5a
    2D68  CD 3A 2A              CALL 0x2a3a
    2D6B  3A 04 40              LD A,(0x4004)
    2D6E  C6 0F                 ADD A,15
    2D70  32 04 40              LD (0x4004),A
    2D73  3A 14 42              LD A,(0x4214)
    2D76  FE 12                 CP 0x12

L2D78:
    2D78  30 0F                 JR nc,0x2d89
    2D7A  3E 41                 LD A,0x41
    2D7C  CD E8 28              CALL 0x28e8
    2D7F  3A 14 42              LD A,(0x4214)
    2D82  A7                    AND A
    2D83  20 22                 JR nz,0x2da7
    2D85  3E 12                 LD A,0x12
    2D87  18 1E                 JR 0x2da7

L2D89:
    2D89  3E 50                 LD A,0x50
    2D8B  CD E8 28              CALL 0x28e8
    2D8E  3A 14 42              LD A,(0x4214)
    2D91  FE 12                 CP 0x12

L2D93:
    2D93  28 12                 JR z,0x2da7
    2D95  E6 0F                 AND 15
    2D97  FE 02                 CP 2
    2D99  38 07                 JR c,0x2da2
    2D9B  3A 14 42              LD A,(0x4214)
    2D9E  D6 12                 SUB 0x12
    2DA0  18 05                 JR 0x2da7

L2DA2:
    2DA2  3A 14 42              LD A,(0x4214)
    2DA5  D6 18                 SUB 0x18

L2DA7:
    2DA7  CD 78 29              CALL 0x2978
    2DAA  3E 3A                 LD A,0x3a
    2DAC  CD E8 28              CALL 0x28e8
    2DAF  3A 15 42              LD A,(0x4215)
    2DB2  CD 78 29              CALL 0x2978
    2DB5  21 04 40              LD HL,0x4004
    2DB8  34                    INC (HL)
    2DB9  CD DD 2C              CALL 0x2cdd    ; TABLE_REC_PTR
    2DBC  DD 2A 01 40           LD IX,(0x4001)
    2DC0  DD 7E 00              LD A,(IX)
    2DC3  32 23 42              LD (0x4223),A
    2DC6  DD 7E 01              LD A,(IX+1)
    2DC9  32 24 42              LD (0x4224),A
    2DCC  3A 14 42              LD A,(0x4214)
    2DCF  DD 77 02              LD (IX+2),A
    2DD2  32 25 42              LD (0x4225),A
    2DD5  3A 15 42              LD A,(0x4215)
    2DD8  DD 77 03              LD (IX+3),A
    2DDB  32 26 42              LD (0x4226),A
    2DDE  3A 22 42              LD A,(0x4222)
    2DE1  21 A0 46              LD HL,0x46a0
    2DE4  85                    ADD A,L
    2DE5  6F                    LD L,A
    2DE6  7E                    LD A,(HL)
    2DE7  DD 77 04              LD (IX+4),A
    2DEA  32 00 43              LD (0x4300),A
    2DED  CD D3 2E              CALL 0x2ed3    ; ELAPSED_TIME
    2DF0  3A 27 42              LD A,(0x4227)
    2DF3  E6 0F                 AND 15
    2DF5  F6 30                 OR 0x30
    2DF7  CD E8 28              CALL 0x28e8
    2DFA  3E 3A                 LD A,0x3a
    2DFC  CD E8 28              CALL 0x28e8
    2DFF  3A 28 42              LD A,(0x4228)
    2E02  CD 78 29              CALL 0x2978
    2E05  3A 29 42              LD A,(0x4229)
    2E08  A7                    AND A
    2E09  20 48                 JR nz,0x2e53
    2E0B  CD 3A 2A              CALL 0x2a3a
    2E0E  3A 04 40              LD A,(0x4004)
    2E11  C6 08                 ADD A,8
    2E13  32 04 40              LD (0x4004),A
    2E16  3E 20                 LD A,0x20
    2E18  CD E8 28              CALL 0x28e8
    2E1B  CD E8 28              CALL 0x28e8
    2E1E  CD E8 28              CALL 0x28e8
    2E21  CD E8 28              CALL 0x28e8
    2E24  CD E8 28              CALL 0x28e8
    2E27  CD E8 28              CALL 0x28e8
    2E2A  21 04 40              LD HL,0x4004
    2E2D  34                    INC (HL)
    2E2E  CD E8 28              CALL 0x28e8
    2E31  CD E8 28              CALL 0x28e8
    2E34  CD E8 28              CALL 0x28e8
    2E37  CD E8 28              CALL 0x28e8
    2E3A  CD E8 28              CALL 0x28e8
    2E3D  CD E8 28              CALL 0x28e8
    2E40  21 04 40              LD HL,0x4004
    2E43  34                    INC (HL)
    2E44  CD E8 28              CALL 0x28e8
    2E47  CD E8 28              CALL 0x28e8
    2E4A  CD E8 28              CALL 0x28e8
    2E4D  CD E8 28              CALL 0x28e8
    2E50  C3 C8 2C              JP 0x2cc8

L2E53:
    2E53  21 04 40              LD HL,0x4004
    2E56  34                    INC (HL)
    2E57  3A 22 42              LD A,(0x4222)
    2E5A  21 80 46              LD HL,0x4680
    2E5D  85                    ADD A,L
    2E5E  6F                    LD L,A
    2E5F  7E                    LD A,(HL)
    2E60  3C                    INC A
    2E61  FE 26                 CP 0x26
    2E63  30 1A                 JR nc,0x2e7f
    2E65  77                    LD (HL),A
    2E66  21 97 2E              LD HL,0x2e97
    2E69  85                    ADD A,L
    2E6A  6F                    LD L,A
    2E6B  30 01                 JR nc,0x2e6e
    2E6D  24                    INC H

L2E6E:
    2E6E  7E                    LD A,(HL)
    2E6F  CD 78 29              CALL 0x2978
    2E72  21 04 40              LD HL,0x4004
    2E75  34                    INC (HL)
    2E76  CD AD 2F              CALL 0x2fad    ; CALC_FEE
    2E79  CD E1 34              CALL 0x34e1    ; PRINT_FEE
    2E7C  C3 C8 2C              JP 0x2cc8

L2E7F:
    2E7F  3E 08                 LD A,8
    2E81  CD 78 29              CALL 0x2978
    2E84  21 04 40              LD HL,0x4004
    2E87  34                    INC (HL)
    2E88  CD AD 2F              CALL 0x2fad    ; CALC_FEE
    2E8B  CD E1 34              CALL 0x34e1    ; PRINT_FEE
    2E8E  CD 0F 35              CALL 0x350f    ; ROLL_TOTAL
    2E91  CD EA 35              CALL 0x35ea    ; SHIFT_RECORDS
    2E94  C3 C8 2C              JP 0x2cc8
    2E97  00                    NOP
    2E98  01 02 03              LD BC,0x302
    2E9B  04                    INC B
    2E9C  05                    DEC B
    2E9D  06 07                 LD B,7
    2E9F  08                    EX AF,AF'
    2EA0  09                    ADD HL,BC
    2EA1  10 11                 DJNZ 0x2eb4
    2EA3  12                    LD (DE),A
    2EA4  13                    INC DE
    2EA5  14                    INC D
    2EA6  15                    DEC D
    2EA7  16 17                 LD D,0x17
    2EA9  18 19                 JR 0x2ec4
    2EAB  20 21                 JR nz,0x2ece
    2EAD  22 23 24              LD (0x2423),HL
    2EB0  25                    DEC H
    2EB1  26 27                 LD H,0x27
    2EB3  28 29                 JR z,0x2ede
    2EB5  30 31                 JR nc,0x2ee8
    2EB7  32 33 34              LD (0x3433),A
    2EBA  35                    DEC (HL)
    2EBB  36 37                 LD (HL),0x37
    2EBD  38 39                 JR c,0x2ef8
    2EBF  40                    LD B,B
    2EC0  41                    LD B,C
    2EC1  42                    LD B,D
    2EC2  43                    LD B,E
    2EC3  44                    LD B,H

L2EC4:
    2EC4  45                    LD B,L
    2EC5  46                    LD B,(HL)
    2EC6  47                    LD B,A
    2EC7  48                    LD C,B
    2EC8  49                    LD C,C
    2EC9  50                    LD D,B
    2ECA  51                    LD D,C
    2ECB  52                    LD D,D
    2ECC  53                    LD D,E
    2ECD  54                    LD D,H

L2ECE:
    2ECE  55                    LD D,L
    2ECF  56                    LD D,(HL)
    2ED0  57                    LD D,A
    2ED1  58                    LD E,B
    2ED2  59                    LD E,C

L2ED3:  ; === ELAPSED_TIME ===  ; <- called x2
    2ED3  3A 25 42              LD A,(0x4225)
    2ED6  21 23 42              LD HL,0x4223
    2ED9  BE                    CP (HL)
    2EDA  30 06                 JR nc,0x2ee2
    2EDC  C6 24                 ADD A,0x24

L2EDE:
    2EDE  27                    DAA
    2EDF  32 25 42              LD (0x4225),A

L2EE2:
    2EE2  3A 26 42              LD A,(0x4226)
    2EE5  21 24 42              LD HL,0x4224

L2EE8:
    2EE8  BE                    CP (HL)
    2EE9  30 1A                 JR nc,0x2f05
    2EEB  C6 60                 ADD A,0x60
    2EED  32 26 42              LD (0x4226),A
    2EF0  3A 25 42              LD A,(0x4225)
    2EF3  E6 0F                 AND 15
    2EF5  20 0A                 JR nz,0x2f01
    2EF7  3A 25 42              LD A,(0x4225)
    2EFA  D6 07                 SUB 7
    2EFC  32 25 42              LD (0x4225),A
    2EFF  18 04                 JR 0x2f05

L2F01:
    2F01  21 25 42              LD HL,0x4225
    2F04  35                    DEC (HL)

L2F05:
    2F05  3A 24 42              LD A,(0x4224)
    2F08  E6 0F                 AND 15
    2F0A  47                    LD B,A
    2F0B  3A 26 42              LD A,(0x4226)
    2F0E  E6 0F                 AND 15
    2F10  B8                    CP B
    2F11  30 0E                 JR nc,0x2f21
    2F13  3A 26 42              LD A,(0x4226)
    2F16  21 24 42              LD HL,0x4224
    2F19  96                    SUB (HL)
    2F1A  D6 06                 SUB 6
    2F1C  32 28 42              LD (0x4228),A
    2F1F  18 0A                 JR 0x2f2b

L2F21:
    2F21  21 24 42              LD HL,0x4224
    2F24  3A 26 42              LD A,(0x4226)
    2F27  96                    SUB (HL)
    2F28  32 28 42              LD (0x4228),A

L2F2B:
    2F2B  3A 23 42              LD A,(0x4223)
    2F2E  E6 0F                 AND 15
    2F30  47                    LD B,A
    2F31  3A 25 42              LD A,(0x4225)
    2F34  E6 0F                 AND 15
    2F36  B8                    CP B
    2F37  30 0E                 JR nc,0x2f47
    2F39  3A 25 42              LD A,(0x4225)
    2F3C  21 23 42              LD HL,0x4223
    2F3F  96                    SUB (HL)
    2F40  D6 06                 SUB 6
    2F42  32 27 42              LD (0x4227),A
    2F45  18 0A                 JR 0x2f51

L2F47:
    2F47  21 23 42              LD HL,0x4223
    2F4A  3A 25 42              LD A,(0x4225)
    2F4D  96                    SUB (HL)
    2F4E  32 27 42              LD (0x4227),A

L2F51:
    2F51  3E FF                 LD A,0xff
    2F53  32 29 42              LD (0x4229),A
    2F56  3A 27 42              LD A,(0x4227)
    2F59  A7                    AND A
    2F5A  20 17                 JR nz,0x2f73
    2F5C  3A 28 42              LD A,(0x4228)
    2F5F  FE 10                 CP 0x10
    2F61  30 10                 JR nc,0x2f73
    2F63  FE 03                 CP 3
    2F65  30 06                 JR nc,0x2f6d
    2F67  3E 00                 LD A,0
    2F69  32 29 42              LD (0x4229),A
    2F6C  C9                    RET

L2F6D:
    2F6D  3E 10                 LD A,0x10
    2F6F  32 28 42              LD (0x4228),A
    2F72  C9                    RET

L2F73:
    2F73  3A 28 42              LD A,(0x4228)
    2F76  E6 0F                 AND 15
    2F78  FE 01                 CP 1
    2F7A  30 09                 JR nc,0x2f85
    2F7C  3A 28 42              LD A,(0x4228)
    2F7F  E6 F0                 AND 0xf0
    2F81  32 28 42              LD (0x4228),A
    2F84  C9                    RET

L2F85:
    2F85  FE 09                 CP 9
    2F87  30 07                 JR nc,0x2f90
    2F89  3A 28 42              LD A,(0x4228)
    2F8C  32 28 42              LD (0x4228),A
    2F8F  C9                    RET

L2F90:
    2F90  3A 28 42              LD A,(0x4228)
    2F93  E6 F0                 AND 0xf0
    2F95  C6 10                 ADD A,0x10
    2F97  FE 60                 CP 0x60
    2F99  30 04                 JR nc,0x2f9f
    2F9B  32 28 42              LD (0x4228),A
    2F9E  C9                    RET

L2F9F:
    2F9F  AF                    XOR A
    2FA0  32 28 42              LD (0x4228),A
    2FA3  3A 27 42              LD A,(0x4227)
    2FA6  C6 01                 ADD A,1
    2FA8  27                    DAA
    2FA9  32 27 42              LD (0x4227),A
    2FAC  C9                    RET

L2FAD:  ; === CALC_FEE ===  ; <- called x3
    2FAD  3E 42                 LD A,0x42
    2FAF  32 0B 40              LD (0x400b),A
    2FB2  3E 2A                 LD A,0x2a
    2FB4  32 0A 40              LD (0x400a),A
    2FB7  3A 27 42              LD A,(0x4227)
    2FBA  CB 3F                 SRL A
    2FBC  CB 3F                 SRL A
    2FBE  CB 3F                 SRL A
    2FC0  CB 3F                 SRL A
    2FC2  F6 B0                 OR 0xb0
    2FC4  32 2A 42              LD (0x422a),A
    2FC7  3A 27 42              LD A,(0x4227)
    2FCA  E6 0F                 AND 15
    2FCC  F6 B0                 OR 0xb0
    2FCE  32 2B 42              LD (0x422b),A
    2FD1  AF                    XOR A
    2FD2  32 2C 42              LD (0x422c),A
    2FD5  3E 06                 LD A,6
    2FD7  CD 6F 30              CALL 0x306f    ; MATH
    2FDA  3A 39 42              LD A,(0x4239)
    2FDD  32 4C 42              LD (0x424c),A
    2FE0  3E 3C                 LD A,0x3c
    2FE2  32 4F 42              LD (0x424f),A
    2FE5  AF                    XOR A
    2FE6  32 4D 42              LD (0x424d),A
    2FE9  32 4E 42              LD (0x424e),A
    2FEC  32 50 42              LD (0x4250),A
    2FEF  3E 05                 LD A,5
    2FF1  CD 6F 30              CALL 0x306f    ; MATH
    2FF4  3A 28 42              LD A,(0x4228)
    2FF7  CB 3F                 SRL A
    2FF9  CB 3F                 SRL A
    2FFB  CB 3F                 SRL A
    2FFD  CB 3F                 SRL A
    2FFF  F6 B0                 OR 0xb0
    3001  32 2A 42              LD (0x422a),A
    3004  3A 28 42              LD A,(0x4228)
    3007  E6 0F                 AND 15
    3009  F6 B0                 OR 0xb0
    300B  32 2B 42              LD (0x422b),A
    300E  AF                    XOR A
    300F  32 2C 42              LD (0x422c),A
    3012  3E 06                 LD A,6
    3014  CD 6F 30              CALL 0x306f    ; MATH
    3017  3A 39 42              LD A,(0x4239)
    301A  21 51 42              LD HL,0x4251
    301D  86                    ADD A,(HL)
    301E  32 4C 42              LD (0x424c),A
    3021  3A 52 42              LD A,(0x4252)
    3024  CE 00                 ADC A,0
    3026  32 4D 42              LD (0x424d),A
    3029  3A 00 43              LD A,(0x4300)
    302C  6F                    LD L,A
    302D  CB 3F                 SRL A
    302F  CB 3F                 SRL A
    3031  CB 3F                 SRL A
    3033  CB 3F                 SRL A
    3035  F6 B0                 OR 0xb0
    3037  32 2A 42              LD (0x422a),A
    303A  7D                    LD A,L
    303B  E6 0F                 AND 15
    303D  F6 B0                 OR 0xb0
    303F  32 2B 42              LD (0x422b),A
    3042  AF                    XOR A
    3043  32 2C 42              LD (0x422c),A
    3046  3E 06                 LD A,6
    3048  CD 6F 30              CALL 0x306f    ; MATH
    304B  3A 39 42              LD A,(0x4239)
    304E  32 4F 42              LD (0x424f),A
    3051  3E 05                 LD A,5
    3053  CD 6F 30              CALL 0x306f    ; MATH
    3056  3A 52 42              LD A,(0x4252)
    3059  32 39 42              LD (0x4239),A
    305C  3A 51 42              LD A,(0x4251)
    305F  32 3A 42              LD (0x423a),A
    3062  AF                    XOR A
    3063  32 56 42              LD (0x4256),A
    3066  3E 02                 LD A,2
    3068  CD 6F 30              CALL 0x306f    ; MATH
    306B  CD 0C 34              CALL 0x340c    ; ROUND_FEE
    306E  C9                    RET

L306F:  ; === MATH ===  ; <- called x8
    306F  FE 00                 CP 0
    3071  CA A2 30              JP z,0x30a2
    3074  FE 05                 CP 5
    3076  CA E9 30              JP z,0x30e9
    3079  FE 01                 CP 1
    307B  CA 39 31              JP z,0x3139
    307E  FE 02                 CP 2
    3080  CA 3E 31              JP z,0x313e
    3083  FE 03                 CP 3
    3085  CA 43 31              JP z,0x3143
    3088  FE 04                 CP 4
    308A  CA 48 31              JP z,0x3148
    308D  FE 06                 CP 6
    308F  CA 4A 32              JP z,0x324a
    3092  FE 07                 CP 7
    3094  CA A5 33              JP z,0x33a5
    3097  FE 08                 CP 8
    3099  CA FC 33              JP z,0x33fc
    309C  FE 09                 CP 9
    309E  CA 0B 34              JP z,0x340b
    30A1  C9                    RET

L30A2:
    30A2  3A 5D 42              LD A,(0x425d)
    30A5  21 5F 42              LD HL,0x425f
    30A8  BE                    CP (HL)
    30A9  38 06                 JR c,0x30b1
    30AB  3E FF                 LD A,0xff
    30AD  32 0C 40              LD (0x400c),A
    30B0  C9                    RET

L30B1:
    30B1  3E 08                 LD A,8
    30B3  32 0C 40              LD (0x400c),A
    30B6  DD 21 5D 42           LD IX,0x425d
    30BA  DD CB 01 3E           SRL (IX+1)
    30BE  DD CB 00 16           RL (IX)

L30C2:
    30C2  DD 7E 00              LD A,(IX)
    30C5  38 08                 JR c,0x30cf
    30C7  DD BE 02              CP (IX+2)
    30CA  30 03                 JR nc,0x30cf
    30CC  3F                    CCF
    30CD  18 07                 JR 0x30d6

L30CF:
    30CF  DD 96 02              SUB (IX+2)
    30D2  DD 77 00              LD (IX),A
    30D5  37                    SCF

L30D6:
    30D6  DD CB 01 16           RL (IX+1)
    30DA  DD CB 00 16           RL (IX)
    30DE  21 0C 40              LD HL,0x400c
    30E1  35                    DEC (HL)
    30E2  20 DE                 JR nz,0x30c2
    30E4  DD CB 00 1E           RR (IX)
    30E8  C9                    RET

L30E9:
    30E9  21 51 42              LD HL,0x4251
    30EC  36 00                 LD (HL),0
    30EE  11 52 42              LD DE,0x4252
    30F1  01 04 00              LD BC,4
    30F4  ED B0                 LDIR
    30F6  AF                    XOR A
    30F7  32 4A 42              LD (0x424a),A
    30FA  32 4B 42              LD (0x424b),A
    30FD  06 10                 LD B,0x10
    30FF  DD 21 49 42           LD IX,0x4249

L3103:
    3103  DD CB 05 3E           SRL (IX+5)
    3107  DD CB 04 1E           RR (IX+4)
    310B  DD CB 03 1E           RR (IX+3)
    310F  DD CB 02 1E           RR (IX+2)
    3113  DD CB 01 1E           RR (IX+1)
    3117  DD CB 06 26           SLA (IX+6)
    311B  DD CB 07 16           RL (IX+7)
    311F  30 15                 JR nc,0x3136
    3121  21 51 42              LD HL,0x4251
    3124  FD 21 4A 42           LD IY,0x424a
    3128  0E 05                 LD C,5
    312A  3F                    CCF

L312B:
    312B  7E                    LD A,(HL)
    312C  FD 8E 00              ADC A,(IY)
    312F  77                    LD (HL),A
    3130  23                    INC HL
    3131  FD 23                 INC IY
    3133  0D                    DEC C
    3134  20 F5                 JR nz,0x312b

L3136:
    3136  10 CB                 DJNZ 0x3103
    3138  C9                    RET

L3139:
    3139  CD 5D 31              CALL 0x315d
    313C  18 0D                 JR 0x314b

L313E:
    313E  CD 61 31              CALL 0x3161
    3141  18 08                 JR 0x314b

L3143:
    3143  CD 65 31              CALL 0x3165
    3146  18 03                 JR 0x314b

L3148:
    3148  CD 69 31              CALL 0x3169

L314B:
    314B  CD CB 31              CALL 0x31cb
    314E  CD 03 32              CALL 0x3203
    3151  CD F1 31              CALL 0x31f1
    3154  3A 56 42              LD A,(0x4256)
    3157  CB 7F                 BIT 7,A
    3159  C8                    RET z
    315A  C3 13 32              JP 0x3213

L315D:  ; <- called x1
    315D  06 08                 LD B,8
    315F  18 0A                 JR 0x316b

L3161:  ; <- called x1
    3161  06 10                 LD B,0x10
    3163  18 06                 JR 0x316b

L3165:  ; <- called x1
    3165  06 18                 LD B,0x18
    3167  18 02                 JR 0x316b

L3169:  ; <- called x1
    3169  06 20                 LD B,0x20

L316B:
    316B  AF                    XOR A
    316C  32 34 42              LD (0x4234),A
    316F  32 35 42              LD (0x4235),A
    3172  32 36 42              LD (0x4236),A
    3175  32 37 42              LD (0x4237),A
    3178  32 38 42              LD (0x4238),A
    317B  DD 21 34 42           LD IX,0x4234

L317F:
    317F  21 38 42              LD HL,0x4238
    3182  0E 05                 LD C,5

L3184:
    3184  7E                    LD A,(HL)
    3185  E6 0F                 AND 15
    3187  FE 05                 CP 5
    3189  38 0D                 JR c,0x3198
    318B  7E                    LD A,(HL)
    318C  FE 50                 CP 0x50
    318E  38 04                 JR c,0x3194
    3190  C6 33                 ADD A,0x33
    3192  18 0B                 JR 0x319f

L3194:
    3194  C6 03                 ADD A,3
    3196  18 07                 JR 0x319f

L3198:
    3198  7E                    LD A,(HL)
    3199  FE 50                 CP 0x50
    319B  38 02                 JR c,0x319f
    319D  C6 30                 ADD A,0x30

L319F:
    319F  77                    LD (HL),A
    31A0  2B                    DEC HL
    31A1  0D                    DEC C
    31A2  20 E0                 JR nz,0x3184
    31A4  DD CB 08 26           SLA (IX+8)
    31A8  DD CB 07 16           RL (IX+7)
    31AC  DD CB 06 16           RL (IX+6)
    31B0  DD CB 05 16           RL (IX+5)
    31B4  DD CB 04 16           RL (IX+4)
    31B8  DD CB 03 16           RL (IX+3)
    31BC  DD CB 02 16           RL (IX+2)
    31C0  DD CB 01 16           RL (IX+1)
    31C4  DD CB 00 16           RL (IX)
    31C8  10 B5                 DJNZ 0x317f
    31CA  C9                    RET

L31CB:  ; <- called x1
    31CB  DD 21 34 42           LD IX,0x4234
    31CF  21 3D 42              LD HL,0x423d
    31D2  06 05                 LD B,5

L31D4:
    31D4  DD 7E 00              LD A,(IX)
    31D7  CB 3F                 SRL A
    31D9  CB 3F                 SRL A
    31DB  CB 3F                 SRL A
    31DD  CB 3F                 SRL A
    31DF  F6 B0                 OR 0xb0
    31E1  77                    LD (HL),A
    31E2  DD 7E 00              LD A,(IX)
    31E5  E6 0F                 AND 15
    31E7  F6 B0                 OR 0xb0
    31E9  23                    INC HL
    31EA  77                    LD (HL),A
    31EB  23                    INC HL
    31EC  DD 23                 INC IX
    31EE  10 E4                 DJNZ 0x31d4
    31F0  C9                    RET

L31F1:  ; <- called x1
    31F1  21 3D 42              LD HL,0x423d
    31F4  06 0A                 LD B,10

L31F6:
    31F6  7E                    LD A,(HL)
    31F7  FE A0                 CP 0xa0
    31F9  C0                    RET nz
    31FA  23                    INC HL
    31FB  10 F9                 DJNZ 0x31f6
    31FD  3E B0                 LD A,0xb0
    31FF  32 46 42              LD (0x4246),A
    3202  C9                    RET

L3203:  ; <- called x1
    3203  21 3D 42              LD HL,0x423d
    3206  06 0A                 LD B,10

L3208:
    3208  7E                    LD A,(HL)
    3209  FE B0                 CP 0xb0
    320B  C0                    RET nz
    320C  3E A0                 LD A,0xa0
    320E  77                    LD (HL),A
    320F  23                    INC HL
    3210  10 F6                 DJNZ 0x3208
    3212  C9                    RET

L3213:
    3213  DD 21 46 42           LD IX,0x4246
    3217  21 49 42              LD HL,0x4249
    321A  0E 0D                 LD C,13
    321C  06 0A                 LD B,10
    321E  16 02                 LD D,2

L3220:
    3220  DD 7E 00              LD A,(IX)
    3223  FE A0                 CP 0xa0
    3225  20 11                 JR nz,0x3238
    3227  23                    INC HL
    3228  0C                    INC C
    3229  7E                    LD A,(HL)
    322A  FE AC                 CP 0xac
    322C  28 02                 JR z,0x3230
    322E  2B                    DEC HL
    322F  0D                    DEC C

L3230:
    3230  3E A0                 LD A,0xa0

L3232:
    3232  77                    LD (HL),A
    3233  2B                    DEC HL
    3234  0D                    DEC C
    3235  20 FB                 JR nz,0x3232
    3237  C9                    RET

L3238:
    3238  77                    LD (HL),A
    3239  15                    DEC D
    323A  20 07                 JR nz,0x3243
    323C  2B                    DEC HL
    323D  0D                    DEC C
    323E  3E AC                 LD A,0xac
    3240  77                    LD (HL),A
    3241  16 03                 LD D,3

L3243:
    3243  2B                    DEC HL
    3244  0D                    DEC C
    3245  DD 2B                 DEC IX
    3247  10 D7                 DJNZ 0x3220
    3249  C9                    RET

L324A:
    324A  CD 82 32              CALL 0x3282
    324D  30 07                 JR nc,0x3256
    324F  AF                    XOR A
    3250  32 39 42              LD (0x4239),A
    3253  3E 01                 LD A,1
    3255  C9                    RET

L3256:
    3256  32 0C 40              LD (0x400c),A
    3259  CD DC 32              CALL 0x32dc
    325C  CD 1A 33              CALL 0x331a

L325F:
    325F  3A 39 42              LD A,(0x4239)
    3262  A7                    AND A
    3263  20 19                 JR nz,0x327e
    3265  3A 3A 42              LD A,(0x423a)
    3268  32 39 42              LD (0x4239),A
    326B  3A 3B 42              LD A,(0x423b)
    326E  32 3A 42              LD (0x423a),A
    3271  3A 3C 42              LD A,(0x423c)
    3274  32 3B 42              LD (0x423b),A
    3277  21 5D 42              LD HL,0x425d
    327A  35                    DEC (HL)
    327B  20 E2                 JR nz,0x325f
    327D  34                    INC (HL)

L327E:
    327E  3A 5D 42              LD A,(0x425d)
    3281  C9                    RET

L3282:  ; <- called x1
    3282  DD 2A 0A 40           LD IX,(0x400a)
    3286  06 00                 LD B,0

L3288:
    3288  DD 7E 00              LD A,(IX)
    328B  FE BA                 CP 0xba
    328D  30 0C                 JR nc,0x329b
    328F  FE B0                 CP 0xb0
    3291  38 08                 JR c,0x329b
    3293  DD 23                 INC IX
    3295  04                    INC B
    3296  78                    LD A,B
    3297  FE 0A                 CP 10
    3299  20 ED                 JR nz,0x3288

L329B:
    329B  78                    LD A,B
    329C  FE 00                 CP 0
    329E  20 02                 JR nz,0x32a2
    32A0  37                    SCF
    32A1  C9                    RET

L32A2:
    32A2  78                    LD A,B
    32A3  4F                    LD C,A
    32A4  CB 3F                 SRL A
    32A6  38 17                 JR c,0x32bf
    32A8  DD 2B                 DEC IX
    32AA  05                    DEC B
    32AB  21 3D 42              LD HL,0x423d
    32AE  78                    LD A,B
    32AF  85                    ADD A,L
    32B0  6F                    LD L,A
    32B1  04                    INC B

L32B2:
    32B2  DD 7E 00              LD A,(IX)
    32B5  77                    LD (HL),A
    32B6  DD 2B                 DEC IX
    32B8  2B                    DEC HL
    32B9  10 F7                 DJNZ 0x32b2
    32BB  79                    LD A,C
    32BC  37                    SCF
    32BD  3F                    CCF
    32BE  C9                    RET

L32BF:
    32BF  DD 2B                 DEC IX
    32C1  05                    DEC B
    32C2  21 3E 42              LD HL,0x423e
    32C5  78                    LD A,B
    32C6  85                    ADD A,L
    32C7  6F                    LD L,A
    32C8  04                    INC B

L32C9:
    32C9  DD 7E 00              LD A,(IX)
    32CC  77                    LD (HL),A
    32CD  DD 2B                 DEC IX
    32CF  2B                    DEC HL
    32D0  10 F7                 DJNZ 0x32c9
    32D2  3E B0                 LD A,0xb0
    32D4  32 3D 42              LD (0x423d),A
    32D7  79                    LD A,C
    32D8  3C                    INC A
    32D9  37                    SCF
    32DA  3F                    CCF
    32DB  C9                    RET

L32DC:  ; <- called x1
    32DC  3A 0C 40              LD A,(0x400c)
    32DF  3D                    DEC A
    32E0  47                    LD B,A
    32E1  21 3C 42              LD HL,0x423c
    32E4  85                    ADD A,L
    32E5  6F                    LD L,A
    32E6  DD 21 38 42           LD IX,0x4238
    32EA  0E 04                 LD C,4

L32EC:
    32EC  7E                    LD A,(HL)
    32ED  CB 27                 SLA A
    32EF  CB 27                 SLA A
    32F1  CB 27                 SLA A
    32F3  CB 27                 SLA A
    32F5  32 5D 42              LD (0x425d),A
    32F8  57                    LD D,A
    32F9  23                    INC HL
    32FA  7E                    LD A,(HL)
    32FB  2B                    DEC HL
    32FC  E6 0F                 AND 15
    32FE  B2                    OR D
    32FF  DD 77 00              LD (IX),A
    3302  DD 2B                 DEC IX
    3304  0D                    DEC C
    3305  2B                    DEC HL
    3306  2B                    DEC HL
    3307  05                    DEC B
    3308  05                    DEC B
    3309  F2 EC 32              JP p,0x32ec
    330C  79                    LD A,C
    330D  FE 00                 CP 0
    330F  F8                    RET m
    3310  AF                    XOR A

L3311:
    3311  DD 77 00              LD (IX),A
    3314  DD 2B                 DEC IX
    3316  0D                    DEC C
    3317  F8                    RET m
    3318  18 F7                 JR 0x3311

L331A:  ; <- called x1
    331A  3A 0C 40              LD A,(0x400c)
    331D  3D                    DEC A
    331E  CB 27                 SLA A
    3320  21 91 33              LD HL,0x3391
    3323  85                    ADD A,L
    3324  6F                    LD L,A
    3325  30 01                 JR nc,0x3328
    3327  24                    INC H

L3328:
    3328  7E                    LD A,(HL)
    3329  32 5D 42              LD (0x425d),A
    332C  23                    INC HL
    332D  7E                    LD A,(HL)
    332E  32 0C 40              LD (0x400c),A
    3331  AF                    XOR A
    3332  32 39 42              LD (0x4239),A
    3335  32 3A 42              LD (0x423a),A
    3338  32 3B 42              LD (0x423b),A
    333B  32 3C 42              LD (0x423c),A
    333E  DD 21 34 42           LD IX,0x4234

L3342:
    3342  DD CB 00 3E           SRL (IX)
    3346  DD CB 01 1E           RR (IX+1)
    334A  DD CB 02 1E           RR (IX+2)
    334E  DD CB 03 1E           RR (IX+3)
    3352  DD CB 04 1E           RR (IX+4)
    3356  DD CB 05 1E           RR (IX+5)
    335A  DD CB 06 1E           RR (IX+6)
    335E  DD CB 07 1E           RR (IX+7)
    3362  DD CB 08 1E           RR (IX+8)
    3366  21 38 42              LD HL,0x4238
    3369  06 05                 LD B,5

L336B:
    336B  7E                    LD A,(HL)
    336C  E6 0F                 AND 15
    336E  FE 08                 CP 8
    3370  38 0D                 JR c,0x337f
    3372  7E                    LD A,(HL)
    3373  FE 80                 CP 0x80
    3375  38 04                 JR c,0x337b
    3377  D6 33                 SUB 0x33
    3379  18 0B                 JR 0x3386

L337B:
    337B  D6 03                 SUB 3
    337D  18 07                 JR 0x3386

L337F:
    337F  7E                    LD A,(HL)
    3380  FE 80                 CP 0x80
    3382  38 02                 JR c,0x3386
    3384  D6 30                 SUB 0x30

L3386:
    3386  77                    LD (HL),A
    3387  2B                    DEC HL
    3388  10 E1                 DJNZ 0x336b
    338A  21 0C 40              LD HL,0x400c
    338D  35                    DEC (HL)
    338E  20 B2                 JR nz,0x3342
    3390  C9                    RET
    3391  01 08 01              LD BC,0x108
    3394  08                    EX AF,AF'
    3395  02                    LD (BC),A
    3396  10 02                 DJNZ 0x339a
    3398  10 03                 DJNZ 0x339d

L339A:
    339A  18 03                 JR 0x339f
    339C  18 03                 JR 0x33a1
    339E  18 04                 JR 0x33a4
    33A0  20 04                 JR nz,0x33a6
    33A2  20 04                 JR nz,0x33a8

L33A4:
    33A4  20 3A                 JR nz,0x33e0

L33A6:
    33A6  57                    LD D,A
    33A7  42                    LD B,D

L33A8:
    33A8  21 5B 42              LD HL,0x425b
    33AB  BE                    CP (HL)
    33AC  38 06                 JR c,0x33b4
    33AE  3E FF                 LD A,0xff
    33B0  32 0C 40              LD (0x400c),A
    33B3  C9                    RET

L33B4:
    33B4  3E 18                 LD A,0x18
    33B6  32 0C 40              LD (0x400c),A
    33B9  DD 21 57 42           LD IX,0x4257
    33BD  DD CB 03 3E           SRL (IX+3)
    33C1  DD CB 02 16           RL (IX+2)
    33C5  DD CB 01 16           RL (IX+1)
    33C9  DD CB 00 16           RL (IX)

L33CD:
    33CD  3A 57 42              LD A,(0x4257)
    33D0  38 08                 JR c,0x33da
    33D2  DD BE 04              CP (IX+4)
    33D5  30 03                 JR nc,0x33da
    33D7  3F                    CCF
    33D8  18 07                 JR 0x33e1

L33DA:
    33DA  DD 96 04              SUB (IX+4)
    33DD  32 57 42              LD (0x4257),A

L33E0:
    33E0  37                    SCF

L33E1:
    33E1  DD CB 03 16           RL (IX+3)
    33E5  DD CB 02 16           RL (IX+2)
    33E9  DD CB 01 16           RL (IX+1)
    33ED  DD CB 00 16           RL (IX)
    33F1  21 0C 40              LD HL,0x400c
    33F4  35                    DEC (HL)
    33F5  20 D6                 JR nz,0x33cd
    33F7  DD CB 00 1E           RR (IX)
    33FB  C9                    RET

L33FC:
    33FC  E5                    PUSH HL
    33FD  F5                    PUSH AF
    33FE  47                    LD B,A

L33FF:
    33FF  2A 0A 40              LD HL,(0x400a)
    3402  7E                    LD A,(HL)
    3403  2F                    CPL
    3404  77                    LD (HL),A
    3405  23                    INC HL
    3406  10 F7                 DJNZ 0x33ff
    3408  F1                    POP AF
    3409  E1                    POP HL
    340A  C9                    RET

L340B:
    340B  C9                    RET

L340C:  ; === ROUND_FEE ===  ; <- called x1
    340C  06 05                 LD B,5
    340E  DD 21 60 42           LD IX,0x4260
    3412  21 42 42              LD HL,0x4242

L3415:
    3415  7E                    LD A,(HL)
    3416  E6 0F                 AND 15
    3418  F6 B0                 OR 0xb0
    341A  DD 77 00              LD (IX),A
    341D  23                    INC HL
    341E  DD 23                 INC IX
    3420  10 F3                 DJNZ 0x3415
    3422  3A 46 42              LD A,(0x4246)
    3425  E6 0F                 AND 15
    3427  FE 05                 CP 5
    3429  30 0B                 JR nc,0x3436
    342B  3E B0                 LD A,0xb0
    342D  32 46 42              LD (0x4246),A
    3430  32 64 42              LD (0x4264),A
    3433  C3 B2 34              JP 0x34b2

L3436:
    3436  3E B0                 LD A,0xb0
    3438  32 46 42              LD (0x4246),A
    343B  32 64 42              LD (0x4264),A
    343E  3A 45 42              LD A,(0x4245)
    3441  E6 0F                 AND 15
    3443  FE 09                 CP 9
    3445  28 0C                 JR z,0x3453
    3447  3C                    INC A
    3448  F6 B0                 OR 0xb0
    344A  32 45 42              LD (0x4245),A
    344D  32 63 42              LD (0x4263),A
    3450  C3 B2 34              JP 0x34b2

L3453:
    3453  3E B0                 LD A,0xb0
    3455  32 45 42              LD (0x4245),A
    3458  32 63 42              LD (0x4263),A
    345B  3A 44 42              LD A,(0x4244)
    345E  E6 0F                 AND 15
    3460  FE 09                 CP 9
    3462  28 0C                 JR z,0x3470
    3464  3C                    INC A
    3465  F6 B0                 OR 0xb0
    3467  32 44 42              LD (0x4244),A
    346A  32 62 42              LD (0x4262),A
    346D  C3 B2 34              JP 0x34b2

L3470:
    3470  3E B0                 LD A,0xb0
    3472  32 44 42              LD (0x4244),A
    3475  32 62 42              LD (0x4262),A
    3478  3A 43 42              LD A,(0x4243)
    347B  E6 0F                 AND 15
    347D  FE 09                 CP 9
    347F  28 0C                 JR z,0x348d
    3481  3C                    INC A
    3482  F6 B0                 OR 0xb0
    3484  32 43 42              LD (0x4243),A
    3487  32 61 42              LD (0x4261),A
    348A  C3 B2 34              JP 0x34b2

L348D:
    348D  3E B0                 LD A,0xb0
    348F  32 43 42              LD (0x4243),A
    3492  32 61 42              LD (0x4261),A
    3495  3A 42 42              LD A,(0x4242)
    3498  E6 0F                 AND 15
    349A  FE 09                 CP 9
    349C  28 0C                 JR z,0x34aa
    349E  3C                    INC A
    349F  F6 B0                 OR 0xb0
    34A1  32 42 42              LD (0x4242),A
    34A4  32 60 42              LD (0x4260),A
    34A7  C3 B2 34              JP 0x34b2

L34AA:
    34AA  3E B0                 LD A,0xb0
    34AC  32 42 42              LD (0x4242),A
    34AF  32 60 42              LD (0x4260),A

L34B2:
    34B2  AF                    XOR A
    34B3  32 65 42              LD (0x4265),A
    34B6  3E 60                 LD A,0x60
    34B8  32 0A 40              LD (0x400a),A
    34BB  3E 42                 LD A,0x42
    34BD  32 0B 40              LD (0x400b),A
    34C0  3E 06                 LD A,6
    34C2  CD 6F 30              CALL 0x306f    ; MATH
    34C5  FE 02                 CP 2
    34C7  28 0B                 JR z,0x34d4
    34C9  AF                    XOR A
    34CA  32 52 42              LD (0x4252),A
    34CD  3A 39 42              LD A,(0x4239)
    34D0  32 51 42              LD (0x4251),A
    34D3  C9                    RET

L34D4:
    34D4  3A 3A 42              LD A,(0x423a)
    34D7  32 51 42              LD (0x4251),A
    34DA  3A 39 42              LD A,(0x4239)
    34DD  32 52 42              LD (0x4252),A
    34E0  C9                    RET

L34E1:  ; === PRINT_FEE ===  ; <- called x2
    34E1  3A 52 42              LD A,(0x4252)
    34E4  32 39 42              LD (0x4239),A
    34E7  3A 51 42              LD A,(0x4251)
    34EA  32 3A 42              LD (0x423a),A
    34ED  AF                    XOR A
    34EE  32 56 42              LD (0x4256),A
    34F1  3E 02                 LD A,2
    34F3  CD 6F 30              CALL 0x306f    ; MATH
    34F6  21 42 42              LD HL,0x4242
    34F9  06 05                 LD B,5

L34FB:
    34FB  7E                    LD A,(HL)
    34FC  D6 80                 SUB 0x80
    34FE  CD E8 28              CALL 0x28e8
    3501  23                    INC HL
    3502  10 F7                 DJNZ 0x34fb
    3504  3E 30                 LD A,0x30
    3506  CD E8 28              CALL 0x28e8
    3509  23                    INC HL
    350A  21 04 40              LD HL,0x4004
    350D  34                    INC (HL)
    350E  C9                    RET

L350F:  ; === ROLL_TOTAL ===  ; <- called x1
    350F  AF                    XOR A
    3510  32 10 40              LD (0x4010),A
    3513  3A 22 42              LD A,(0x4222)
    3516  6F                    LD L,A
    3517  CB 27                 SLA A
    3519  85                    ADD A,L
    351A  21 00 45              LD HL,0x4500
    351D  85                    ADD A,L
    351E  6F                    LD L,A
    351F  7E                    LD A,(HL)
    3520  32 13 40              LD (0x4013),A
    3523  23                    INC HL
    3524  7E                    LD A,(HL)
    3525  32 14 40              LD (0x4014),A
    3528  23                    INC HL
    3529  7E                    LD A,(HL)
    352A  32 15 40              LD (0x4015),A
    352D  3A 10 40              LD A,(0x4010)

L3530:
    3530  FE 1E                 CP 0x1e
    3532  28 22                 JR z,0x3556
    3534  CD 71 35              CALL 0x3571
    3537  3A 51 42              LD A,(0x4251)
    353A  21 13 40              LD HL,0x4013
    353D  86                    ADD A,(HL)
    353E  77                    LD (HL),A
    353F  23                    INC HL
    3540  3A 52 42              LD A,(0x4252)
    3543  8E                    ADC A,(HL)
    3544  77                    LD (HL),A
    3545  3A 15 40              LD A,(0x4015)
    3548  CE 00                 ADC A,0
    354A  32 15 40              LD (0x4015),A
    354D  3A 10 40              LD A,(0x4010)
    3550  3C                    INC A
    3551  32 10 40              LD (0x4010),A
    3554  18 DA                 JR 0x3530

L3556:
    3556  3A 22 42              LD A,(0x4222)
    3559  6F                    LD L,A
    355A  CB 27                 SLA A
    355C  85                    ADD A,L
    355D  21 00 45              LD HL,0x4500
    3560  85                    ADD A,L
    3561  6F                    LD L,A
    3562  3A 13 40              LD A,(0x4013)
    3565  77                    LD (HL),A
    3566  23                    INC HL
    3567  3A 14 40              LD A,(0x4014)
    356A  77                    LD (HL),A
    356B  23                    INC HL
    356C  3A 15 40              LD A,(0x4015)
    356F  77                    LD (HL),A
    3570  C9                    RET

L3571:  ; <- called x1
    3571  CD A9 35              CALL 0x35a9
    3574  DD 2A 01 40           LD IX,(0x4001)
    3578  DD 7E 00              LD A,(IX)
    357B  32 23 42              LD (0x4223),A
    357E  32 16 40              LD (0x4016),A
    3581  DD 7E 01              LD A,(IX+1)
    3584  32 24 42              LD (0x4224),A
    3587  32 17 40              LD (0x4017),A
    358A  DD 7E 02              LD A,(IX+2)
    358D  32 25 42              LD (0x4225),A
    3590  32 18 40              LD (0x4018),A
    3593  DD 7E 03              LD A,(IX+3)
    3596  32 26 42              LD (0x4226),A
    3599  32 19 40              LD (0x4019),A
    359C  DD 7E 04              LD A,(IX+4)
    359F  32 00 43              LD (0x4300),A
    35A2  CD D3 2E              CALL 0x2ed3    ; ELAPSED_TIME
    35A5  CD AD 2F              CALL 0x2fad    ; CALC_FEE
    35A8  C9                    RET

L35A9:  ; <- called x2
    35A9  F5                    PUSH AF
    35AA  C5                    PUSH BC
    35AB  D5                    PUSH DE
    35AC  E5                    PUSH HL
    35AD  3A 22 42              LD A,(0x4222)
    35B0  CB 27                 SLA A
    35B2  21 25 2D              LD HL,0x2d25
    35B5  85                    ADD A,L
    35B6  6F                    LD L,A
    35B7  30 01                 JR nc,0x35ba
    35B9  24                    INC H

L35BA:
    35BA  4E                    LD C,(HL)
    35BB  23                    INC HL
    35BC  46                    LD B,(HL)
    35BD  3A 10 40              LD A,(0x4010)
    35C0  FE 26                 CP 0x26
    35C2  38 02                 JR c,0x35c6
    35C4  3E 26                 LD A,0x26

L35C6:
    35C6  5F                    LD E,A
    35C7  26 00                 LD H,0
    35C9  6F                    LD L,A
    35CA  CB 25                 SLA L
    35CC  CB 14                 RL H
    35CE  CB 25                 SLA L
    35D0  CB 14                 RL H
    35D2  CB 25                 SLA L
    35D4  CB 14                 RL H
    35D6  7B                    LD A,E
    35D7  85                    ADD A,L
    35D8  6F                    LD L,A
    35D9  30 01                 JR nc,0x35dc
    35DB  24                    INC H

L35DC:
    35DC  09                    ADD HL,BC
    35DD  7C                    LD A,H
    35DE  32 02 40              LD (0x4002),A
    35E1  7D                    LD A,L
    35E2  32 01 40              LD (0x4001),A
    35E5  E1                    POP HL
    35E6  D1                    POP DE
    35E7  C1                    POP BC
    35E8  F1                    POP AF
    35E9  C9                    RET

L35EA:  ; === SHIFT_RECORDS ===  ; <- called x1
    35EA  AF                    XOR A
    35EB  32 10 40              LD (0x4010),A
    35EE  CD A9 35              CALL 0x35a9
    35F1  AF                    XOR A
    35F2  32 11 40              LD (0x4011),A
    35F5  06 48                 LD B,0x48
    35F7  DD 2A 01 40           LD IX,(0x4001)
    35FB  2A 01 40              LD HL,(0x4001)
    35FE  3E 0E                 LD A,14
    3600  85                    ADD A,L
    3601  6F                    LD L,A
    3602  30 01                 JR nc,0x3605
    3604  24                    INC H

L3605:
    3605  24                    INC H

L3606:
    3606  7E                    LD A,(HL)
    3607  DD 77 00              LD (IX),A
    360A  DD 23                 INC IX
    360C  23                    INC HL
    360D  10 F7                 DJNZ 0x3606
    360F  21 0E 01              LD HL,0x10e

L3612:
    3612  AF                    XOR A
    3613  DD 77 00              LD (IX),A
    3616  DD 23                 INC IX
    3618  2B                    DEC HL
    3619  7C                    LD A,H
    361A  B5                    OR L
    361B  20 F5                 JR nz,0x3612
    361D  21 80 46              LD HL,0x4680
    3620  3A 22 42              LD A,(0x4222)
    3623  85                    ADD A,L
    3624  6F                    LD L,A
    3625  36 08                 LD (HL),8
    3627  C9                    RET

    ; 3628-3FFF  empty (FF x 2520)


; ===== calls/jumps to addresses outside this ROM =====

; ===== inline strings =====
;  01BD  "                     \xE2\xD1 \x66\x67 \xA6\xA7 \x78\x79 \x62\x63   \x6E\x6F \x72\x73 \x76\x77 \x7A\x7B \x7E\x7F \x82\x83 "
;  0202  "   AM 00:00·00       \xE3\xD3 \x68\x69 \xC4\xC5 \xC4\xC5 \x64\x65   \x70\x71 \x74\x75 \x70\x71 \x7C\x7D \x80\x81 \x84\x85        (02)  924-3545"
;  025C  "┌──┬────┬──────┬──────┬────┬──┬──────┬─┐┌──┬────┬──────┬──────┬────┬──┬──────┬─┐"
;  02B9  "│No│ \xFF  │ 시  작 │ 종  료 │시  간│수 │ 계  산 │M││No│ \xFF  │ 시  작 │ 종  료 │시  간│수 │ 계  산 │M│"
;  0316  "├──┼────┼──────┼──────┼────┼──┼──────┼─┤├──┼────┼──────┼──────┼────┼──┼──────┼─┤"
;  036C  "│  │    │      │      │    │  │      │ │"
;  039B  "·──┴────┴──────┴──────┴────┴──┴──────┴─┘·──┴────┴──────┴──────┴────┴──┴──────┴─┘"
;  0710  "\xC9\xD1 \xD4\xBB \xFB  \xF1 \xBE\xBF\x96\x97\x9A\x9B\x9E\x9F  \xF3 \xA2\xA3\x9A\x9B\x9E\x9F  \xF5 \xC9\xD1 \xC2\xC3  \xF7 \xA6\xA7\xAA\xAB\xAE\xAF\xCC\xC8  \xF9 \x7A\x7B\xBE\xBF\xAE\xAF\xCC\xC8 "
;  075C  "\xD2\xD3 \xBC\xBD \xFB  \xF2 [_]\xD5\x98\x99\x9C\x9D\xFC\xA1  \xF4 \xA4\xA5\x9C\x9D\xFC\xA1  \xF6 \xD2\xD3 \xC4\xC5  \xF8 \xA8\xA9\xAC\xAD\xCA\xCB\xCE\xCF  \xFA \x7C\x7D\xE4\xE5\xCA\xCB\xCE\xCF "
;  07A9  "\xC9\xD1 \xD4\xBB \xE6\xE7\xEA\xEB \xEE\xEF"
;  07C7  "\xD2\xD3 \xBC\xBD \xE8\xE9\xEC\xED \xF0 "
;  0837  "새 암 호 를  입 력 하 시 요  !"
;  0A00  "930115"
;  0A14  "테 이 블  스 위 치 를  내 리 시 오"
;  0A39  "00000000000000000000"
;  0AD1  "진 행 ( Y e s )  정 지 ( N o ) !"
;  0B1E  "암 호 를  입 력 하 시 요 !"
;  0BA7  "시 간 조 정 :   오 전 ( 0 ) 오 후 ( 1 ) !"
;  0C0D  "            시 간  ( 0 1 - 1 2 ) !"
;  0C8F  "            분    ( 0 0 - 5 9 ) !"
;  0CF1  "            초    ( 0 0 - 5 9 ) !"
;  0DA7  "            진 행 ( Y e s )   정 지 ( N o ) !"
;  0E1A  "요 금 조 정      보 통  ( 0 )  특 대  ( 1 ) !"
;  0E59  "특 대 "
;  0E96  "보 통 "
;  0EC9  "             테 이 블  번 호 를  입 력  하 시 요 ( 01 - 18 ) !"
;  0F81  "             요 금 입 력  ( 0000 - 9900 ) ! 0000"
;  100B  "메  \x8F            1 - 일? 반? ( C? )          2 - 저? 녁? ( B? )"
;  104D  "                3 - 시 대 ( A? )          "
;  1085  "                메 뉴 선 택  ( 1 - 3) !"
;  10CA  "   종 합 일? 반? 요 금 "
;  10EE  "    일? 반? 요 금 입 력 ( 0000 - 9900 ) ! 0000"
;  1162  "   종 합 저? 녁? 요 금 "
;  1187  "    입 력 저? 녁? 요 금 ( 0000 - 9900 ) ! 0000"
;  11FB  "   종 합 시 대 요 금 "
;  1220  "    시 대 요 금 입 력 ( 0000 - 9900 ) ! 0000"
;  12E6  "      행\x68\x69\x63\x68 \x64\x6F \x79\x6F\x75 \x77\x61\x6E\x74 A\x2C게\x2C임 계A요7\x2C게요8\x2C임요9산합 :"
;  146C  "   보ssYs       P\x6C\x65\x61\x73\x65 \x70\x72\x65\x73\x73 \x61\x6E\x79 \x6B\x65\x79"
;  1633  "테 이 블    게 임       각 대 합 계               테 이 블   게 임       각 대 합 계"
;  1724  "총 합 계 "
;  1790  "진 행 ( Y e s )   정 지 ( N o ) !"
;  1F1A  "    수   시 작    종 료    시 간    요 금      \x0B        일? 반?   저? 녁?        시 대    번 호 !    "
;  20A0  "총 합0계 !"
;  20EC  "각 대 합 계  !  "
;  2205  "\x0B   "

; ===== memory references by 256-byte page =====
;  0100-01FF: 4
;  0300-03FF: 2
;  0400-04FF: 10
;  0600-06FF: 2
;  0800-08FF: 1
;  1800-18FF: 1
;  1D00-1DFF: 1
;  2400-24FF: 2
;  2800-28FF: 1
;  2D00-2DFF: 2
;  2E00-2EFF: 1
;  3300-33FF: 1
;  3400-34FF: 2
;  4000-40FF: 436
;  4100-41FF: 248
;  4200-42FF: 296
;  4300-43FF: 9
;  4400-44FF: 74
;  4500-45FF: 18
;  4600-46FF: 32
;  4700-47FF: 2
;  5F00-5FFF: 2
;  C000-C0FF: 10
;  D000-D0FF: 19
;  E000-E0FF: 3
;  F000-F0FF: 4
