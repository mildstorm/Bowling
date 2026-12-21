; Disassembly of rom\romB_2764.bin at base 0x2000 (linear sweep)
; Labels Lxxxx = jump/call targets inside this ROM.

    2000  40                    LD B,B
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

L2072:  ; <- called x1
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
    20A0  40 20 3F 30 28 20 ..  DB "@ ?0( >",0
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
    20D9  3A 99 46              LD A,(0x4699)
    20DC  32 6D 40              LD (0x406d),A
    20DF  3E 14                 LD A,0x14
    20E1  32 61 40              LD (0x4061),A    ; CUR_Y
    20E4  3E 32                 LD A,0x32
    20E6  32 60 40              LD (0x4060),A    ; CUR_X
    20E9  CD ED 03              CALL 0x03ed    ; PRINT_INLINE
    20EC  95 20 4E 20 3F 20 ..  DB "\x95 N ? (  >  ",0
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

    2800  F5                    PUSH AF
    2801  C5                    PUSH BC
    2802  D5                    PUSH DE
    2803  E5                    PUSH HL
    2804  DD E5                 PUSH IX
    2806  FD E5                 PUSH IY
    2808  3A 00 40              LD A,(0x4000)
    280B  A7                    AND A
    280C  28 09                 JR z,0x2817
    280E  CD 20 28              CALL 0x2820
    2811  CD 92 29              CALL 0x2992
    2814  CD 0D 2B              CALL 0x2b0d

L2817:
    2817  FD E1                 POP IY
    2819  DD E1                 POP IX
    281B  E1                    POP HL
    281C  D1                    POP DE
    281D  C1                    POP BC
    281E  F1                    POP AF
    281F  C9                    RET

L2820:  ; <- called x2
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

L2992:  ; <- called x1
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
    2A25  CD 20 28              CALL 0x2820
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

L2B0D:  ; <- called x1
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
    2BAA  DA 49 2D              JP c,0x2d49
    2BAD  18 04                 JR 0x2bb3

L2BAF:
    2BAF  CB 3A                 SRL D
    2BB1  30 06                 JR nc,0x2bb9

L2BB3:
    2BB3  04                    INC B
    2BB4  78                    LD A,B
    2BB5  B9                    CP C
    2BB6  20 EC                 JR nz,0x2ba4
    2BB8  C9                    RET

L2BB9:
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
    2CA3  CD DD 2C              CALL 0x2cdd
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

L2CDD:  ; <- called x2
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

L2D49:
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
    2DB9  CD DD 2C              CALL 0x2cdd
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
    2DED  CD D3 2E              CALL 0x2ed3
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
    2E76  CD AD 2F              CALL 0x2fad
    2E79  CD E1 34              CALL 0x34e1
    2E7C  C3 C8 2C              JP 0x2cc8

L2E7F:
    2E7F  3E 08                 LD A,8
    2E81  CD 78 29              CALL 0x2978
    2E84  21 04 40              LD HL,0x4004
    2E87  34                    INC (HL)
    2E88  CD AD 2F              CALL 0x2fad
    2E8B  CD E1 34              CALL 0x34e1
    2E8E  CD 0F 35              CALL 0x350f
    2E91  CD EA 35              CALL 0x35ea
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

L2ED3:  ; <- called x2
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

L2FAD:  ; <- called x3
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
    2FD7  CD 6F 30              CALL 0x306f
    2FDA  3A 39 42              LD A,(0x4239)
    2FDD  32 4C 42              LD (0x424c),A
    2FE0  3E 3C                 LD A,0x3c
    2FE2  32 4F 42              LD (0x424f),A
    2FE5  AF                    XOR A
    2FE6  32 4D 42              LD (0x424d),A
    2FE9  32 4E 42              LD (0x424e),A
    2FEC  32 50 42              LD (0x4250),A
    2FEF  3E 05                 LD A,5
    2FF1  CD 6F 30              CALL 0x306f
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
    3014  CD 6F 30              CALL 0x306f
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
    3048  CD 6F 30              CALL 0x306f
    304B  3A 39 42              LD A,(0x4239)
    304E  32 4F 42              LD (0x424f),A
    3051  3E 05                 LD A,5
    3053  CD 6F 30              CALL 0x306f
    3056  3A 52 42              LD A,(0x4252)
    3059  32 39 42              LD (0x4239),A
    305C  3A 51 42              LD A,(0x4251)
    305F  32 3A 42              LD (0x423a),A
    3062  AF                    XOR A
    3063  32 56 42              LD (0x4256),A
    3066  3E 02                 LD A,2
    3068  CD 6F 30              CALL 0x306f
    306B  CD 0C 34              CALL 0x340c
    306E  C9                    RET

L306F:  ; <- called x8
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

L340C:  ; <- called x1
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
    34C2  CD 6F 30              CALL 0x306f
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

L34E1:  ; <- called x2
    34E1  3A 52 42              LD A,(0x4252)
    34E4  32 39 42              LD (0x4239),A
    34E7  3A 51 42              LD A,(0x4251)
    34EA  32 3A 42              LD (0x423a),A
    34ED  AF                    XOR A
    34EE  32 56 42              LD (0x4256),A
    34F1  3E 02                 LD A,2
    34F3  CD 6F 30              CALL 0x306f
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

L350F:  ; <- called x1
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
    35A2  CD D3 2E              CALL 0x2ed3
    35A5  CD AD 2F              CALL 0x2fad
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

L35EA:  ; <- called x1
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
;  013A                x1   from 2022
;  03ED PRINT_INLINE   x3   from 209D, 20E9, 2202
;  03FF PUTCHAR        x15  from 20CC, 20D4, 2175, 217D, 218A, 21A0, 21B5, 21BA, 21E6, 21EE ...
;  0503 PRINT_HEX2     x13  from 2031, 2185, 2190, 219B, 21A6, 21C0, 223E, 2242, 2250, 2254 ...
;  1780                x1   from 2005
;  1833                x2   from 2039, 2113
;  1A66                x3   from 20C1, 216A, 21DB
;  1FAA                x1   from 206F

; ===== inline strings =====
;  20A0  "@ ?0( >"
;  20EC  "\x95 N ? (  >  "
;  2205  "\x0B   "

; ===== memory references by 256-byte page =====
;  0100-01FF: 2
;  0300-03FF: 1
;  0400-04FF: 1
;  2400-24FF: 1
;  2800-28FF: 1
;  2D00-2DFF: 2
;  2E00-2EFF: 1
;  3300-33FF: 1
;  3400-34FF: 1
;  4000-40FF: 126
;  4100-41FF: 48
;  4200-42FF: 243
;  4300-43FF: 3
;  4400-44FF: 2
;  4500-45FF: 7
;  4600-46FF: 7
;  C000-C0FF: 2
;  D000-D0FF: 3
;  E000-E0FF: 2
