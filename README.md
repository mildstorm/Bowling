# 세미오토콤 당구장시스템 (SEMI AUTOCOM)

**▶ [에뮬레이터 바로 실행](https://mildstorm.github.io/SemiAutocom/emu/)** — 원본 롬을 브라우저에서 그대로 돌린다 (설치 필요 없음)

![롬의 글꼴과 문자열로 재현한 화면](docs/screen_title.png)

*위 그림은 롬에 들어 있는 글꼴(ROM-A)과 프로그램이 화면을 그리는 순서(ROM-B)만으로 재현한 메인 화면이다. 실제 모니터 사진([photos/monitor_main_screen.jpg](photos/monitor_main_screen.jpg))과 배치·글자가 일치한다.*

당구장 **당구대 18대**의 사용 시간과 요금을 관리하는 기계의 제어 보드 분석 프로젝트.
보드 사진, 롬 덤프, Z80 디스어셈블, 회로 측정 결과를 정리한다.
(처음에는 볼링장 기계로 알고 `Bowling`이라는 이름으로 만들었다가 `SemiAutocom`으로 바꿨다. 옛 주소는 GitHub이 자동으로 연결해 준다.)

## 에뮬레이터 사용법

[바로 실행](https://mildstorm.github.io/SemiAutocom/emu/)하거나 [emu/index.html](emu/index.html)을 내려받아 더블클릭한다. 키는 마우스로 누르거나 PC 키보드(숫자, `Enter` = YES, `Esc` = NO, `F`, `G`)로 넣는다.

1. **요금 넣기**: `4` → `0`(보통) → `1` `5` → YES 하면 10분당 1,500원. 금액은 앞 두 자리만 넣는다.
2. **영업**: 초록 ROOM SWITCH를 누르면 그 테이블 시작, 다시 누르면 종료되고 사용 시간·요금이 표시된다. 시험할 때는 "시계 +10분" 버튼으로 시간을 보낸다(3분 미만은 기록 안 됨).
3. **메뉴**: `1` 각대합계, `2` 총합계, `3` 메모, `4` 요금조정, `5` 시간조정, `F` 전체 초기화, `G` 비밀번호. 숫자는 두 자리씩(테이블 3 = `0` `3`), 빠져나올 때는 NO.
4. 기본 암호는 `1234`. 요금·기록은 브라우저에 저장되어 창을 닫아도 남는다.

메뉴별 자세한 순서는 [emu/README.md](emu/README.md)에 있다.

## 화면 구성

| 화면 | 내용 |
|---|---|
| 제목 | **세미오토콤 당구장시스템**, 시계 `AM 00:00`, 전화번호 `(02) 924-3545` |
| 당구대 목록 | `No │ 원 │ 시작 │ 종료 │ 시간 │ 수 │ 계산 │ M` (원 = 10분당 요금) — 한 줄에 2대씩, 18대 |
| 메인 메뉴 | **1 각대합계  2 총합계  3 메모  4 요금조정  5 시간조정** |
| 요금 | 요금 종류 3가지 (1-일?반? / 2-저?녁? / 3-시대), 요금 입력 0000~9900 |
| 설정 | 시간조정, 요금조정(보통/특대), 전체 초기화(F), 암호 변경(G). 기본 암호 `1234` |
| 영문 문구 | `!! ERROR !! Please press any key` 등은 화면용이지만 글꼴에 소문자가 없어 깨짐. 다른 기종에서 온 흔적으로 추정 (롬에 출력 명령 없음) |

문자 코드표와 화면 문구 전체: [docs/font_codes.md](docs/font_codes.md)

## 폴더 구조

| 폴더 / 파일 | 내용 |
|---|---|
| [`photos/`](photos/) | 보드·칩 사진 원본 ([사진 목록](photos/README.md)) |
| [`rom/`](rom/) | EPROM 덤프와 체크섬 ([덤프 기록](rom/README.md)) |
| [`disasm/`](disasm/) | Z80 디스어셈블(`romB.asm`)과 분석 노트(`NOTES.md`) |
| [`emu/`](emu/) | **에뮬레이터** — `index.html`을 브라우저로 열면 원본 롬이 그대로 실행됨 (키패드, 당구대 스위치 18개, 호출 버튼) |
| [`docs/`](docs/) | 보드 레이아웃(`layout.html`, 사진 위에 칩 표시한 `layout_main.jpg`·`layout_io.jpg`), 글꼴 코드표, 화면 그림, 측정용 사진 |
| [`tools/`](tools/) | 분석 스크립트 (디스어셈블러, 글꼴·화면 그리기, 문자 코드표) |

## 하드웨어 구성

**메인 CPU 보드**

| 부품 | 칩 | 용도 |
|---|---|---|
| CPU | GoldStar Z8400B (Z80B) | |
| 영상 | GoldStar GM68B45 (MC6845) | 80열 × 20행 텍스트 화면 |
| ROM-B | 27128 (16KB) | 프로그램, 0x0000-0x3FFF |
| ROM-A | 2764 (8KB) | 글꼴 (8×16, 한글 완성형 일부, 2×2칸 큰 글자) |
| RAM | LG GM76C88 (8KB) | 작업 RAM 0x4000-0x5FFF, 3.6V 배터리 백업 |
| VRAM | Hyundai HY2116 (2KB) | 화면 메모리 |
| RTC | RICOH RP5C01 | 시계 (0xD000-0xD00F) |
| 디코더 | 74LS139 (IC6), 74LS138 (IC7) | 메모리 / I/O 선택 |

**I/O 드라이버 보드** (실크 "SEMI AUTOCOM-50?2"): IN74LS06N 오픈 컬렉터 버퍼, TC401x(TC4013 추정) CMOS, MC1458x(슈미트 트리거 추정), 파워 드라이버 8채널 (+ 미실장 4채널).
당구대 조명 등 출력 제어와 테이블 스위치 입력용으로 추정.

## 메모리·I/O 맵

| 주소 | 용도 |
|---|---|
| 0000-3FFF | ROM-B 프로그램 (리셋 → `JP 0068h`) |
| 4000-5FFF | 작업 RAM (스택 5FF0h) |
| 8000-81FF | 비디오 RAM 창 (C000/C004/C008/C00C 읽기로 뱅크 선택) |
| D000-D00F | RP5C01 RTC |
| E000 | 비퍼 (읽을 때마다 토글) |
| I/O 00 + F000 | 키패드 (4×4 매트릭스) |
| I/O 01-03 | 당구대 스위치 (18비트, 켜면 시작 / 끄면 종료·요금 계산) |
| I/O 04-06 | 호출 버튼으로 추정 (18비트, 줄 반전 + 비프음) |

## 진행 상황

- [x] 보드 사진 촬영, 칩 위치 레이아웃 ([docs/layout.html](docs/layout.html), [메인](docs/layout_main.jpg) · [I/O](docs/layout_io.jpg) 사진 위 표시)
- [x] ROM 덤프 (ROM-A 2764, ROM-B 27128) — 두 번 읽어 체크섬 확인
- [x] 주소 디코딩 측정 (ROM-B 소켓 = 27128, IC6 1Y0, A14·A15)
- [x] ROM-B 전체 디스어셈블, 주요 루틴 파악
- [x] ROM-A 글꼴 코드표, 화면 문구 해독 — 당구장 시스템으로 확인
- [x] 메인 루프·키패드·메뉴 분석 ([disasm/NOTES.md](disasm/NOTES.md)) — 기본 암호 `1234`
- [x] 당구대 시작/종료, 요금 계산 — 10분당 요금, 3분 미만 무료, 최소 10분 (`python tools/fee.py`)
- [x] I/O 포트 정리 — 롬에 `OUT` 없음, 입력만 읽음 ([docs/io_map.md](docs/io_map.md))
- [x] I/O 포트 디코더 측정: IC7 = 포트 선택, IC2 = CPU 데이터 버스 버퍼, IC19 = 키패드 열 입력 ([docs/io_map.md](docs/io_map.md))
- [ ] (선택) 나머지 칩 단위 측정 — 프로그램 실행(에뮬레이션)에는 필요 없음
- [x] 에뮬레이터로 롬 프로그램 실행 ([emu/](emu/) — `emu/index.html`을 브라우저로 열기)

## 주의

메인 보드의 3.6V 백업 배터리에 누액이 있다. 주변 패턴 부식 점검과 배터리 교체가 필요하다.

## 도구 사용법

```
pip install z80dis pillow
python tools/dasm.py rom/romB_27128.bin 0 disasm/romB.asm
python tools/font.py rom/romA_2764.bin docs/font_table.png 0x100
python tools/screen.py title docs/screen_title.png
python tools/fee.py 600 13:05 14:22
python tools/build_emu.py
```

## 권리 안내

`rom/`의 롬 덤프(와 그것을 담은 `emu/index.html`, 디스어셈블 목록)는 원 제작사(세미컴퓨터, 1993년경)에 권리가 있으며, 단종된 기계의 기록·연구 목적으로 보관한다. 권리자가 요청하면 내린다.
