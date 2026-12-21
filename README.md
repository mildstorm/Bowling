# Bowling

볼링장 관리 기계(18레인용 레인 시간·요금 관리 장비)의 제어 보드 분석 프로젝트.
보드 사진, 롬 덤프, Z80 디스어셈블, 회로 측정 결과를 정리한다.

## 폴더 구조

| 폴더 / 파일 | 내용 |
|---|---|
| [`photos/`](photos/) | 보드·칩 사진 원본 ([사진 목록](photos/README.md)) |
| [`rom/`](rom/) | EPROM 덤프와 체크섬 ([덤프 기록](rom/README.md)) |
| [`disasm/`](disasm/) | Z80 디스어셈블(`romB.asm`)과 분석 노트(`NOTES.md`) |
| [`docs/`](docs/) | 보드 레이아웃(`layout.html`), 글꼴 코드표(`font_codes.md`), 측정용 사진 |
| [`tools/`](tools/) | 분석 스크립트 (디스어셈블러, 글꼴 그리기, 문자 코드표) |

## 하드웨어 구성

**메인 CPU 보드**

| 부품 | 칩 | 용도 |
|---|---|---|
| CPU | GoldStar Z8400B (Z80B) | |
| 영상 | GoldStar GM68B45 (MC6845) | 80열 × 20행 텍스트 화면 |
| ROM-B | 27128 (16KB) | 프로그램, 0x0000-0x3FFF |
| ROM-A | 2764 (8KB) | 글꼴 (8×16, 한글 완성형 일부) |
| RAM | LG GM76C88 (8KB) | 작업 RAM 0x4000-0x5FFF, 3.6V 배터리 백업 |
| VRAM | Hyundai HY2116 (2KB) | 화면 메모리 |
| RTC | RICOH RP5C01 | 시계 (0xD000-0xD00F) |
| 디코더 | 74LS139 (IC6), 74LS138 (IC7) | 메모리 / I/O 선택 |

**I/O 드라이버 보드** ("SEMI AUTO…" 인쇄): 74LS06 오픈 컬렉터 버퍼, TC4013, 파워 드라이버 7채널 (+ 미실장 4채널).

## 메모리·I/O 맵

| 주소 | 용도 |
|---|---|
| 0000-3FFF | ROM-B 프로그램 (리셋 → `JP 0068h`) |
| 4000-5FFF | 작업 RAM (스택 5FF0h) |
| 8000-81FF | 비디오 RAM 창 (C000/C004/C008/C00C 읽기로 뱅크 선택) |
| D000-D00F | RP5C01 RTC |
| E000 | 비퍼 (읽을 때마다 토글) |
| I/O 01-06 | 레인 입력 (18비트 × 2) |

## 진행 상황

- [x] 보드 사진 촬영, 칩 위치 레이아웃 ([docs/layout.html](docs/layout.html))
- [x] ROM 덤프 (ROM-A 2764, ROM-B 27128) — 두 번 읽어 체크섬 확인
- [x] 주소 디코딩 측정 (ROM-B 소켓 = 27128, IC6 1Y0, A14·A15)
- [x] ROM-B 전체 디스어셈블, 주요 루틴 파악
- [x] ROM-A 글꼴 코드표, 화면 문구 해독 ([docs/font_codes.md](docs/font_codes.md))
- [ ] 메인 프로그램 흐름 분석 (메뉴, 요금 계산, 레인 처리)
- [ ] I/O 포트 ↔ I/O 보드 신호 대응

## 주의

메인 보드의 3.6V 백업 배터리에 누액이 있다. 주변 패턴 부식 점검과 배터리 교체가 필요하다.

## 도구 사용법

```
pip install z80dis pillow
python tools/dasm.py rom/romB_27128.bin 0 disasm/romB.asm
python tools/font.py rom/romA_2764.bin docs/font_table.png 0x100
```
