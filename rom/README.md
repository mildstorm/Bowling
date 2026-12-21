# ROM 덤프

덤프 장비: XGecu T48, Xgpro v13.16, 칩 선택 `2764 @DIP28` (Check ID 해제, Pin Detect 사용).
두 칩 모두 2번 이상 읽어 체크섬이 같은 것을 확인함.

| 파일 | 칩 | 크기 | Xgpro 체크섬 | CRC32 | SHA1 | 내용 (추정) |
|---|---|---|---|---|---|---|
| `romA_2764.bin` | ROM-A | 8192 | 0x0006A898 | 53fc0c86 | 46dec19f80460c505c4a5bcf9e6d632997f17919 | 그래픽/문자 패턴 데이터 |
| `romB_2764.bin` | ROM-B | 8192 | 0x001548EC | 498d7d1b | 0f9835970c35e1936be8f0ec71f4d4fbd5298b26 | Z80 프로그램 코드 |

- 두 칩 모두 "286 BIOS HI / Award Software" 재활용 스티커가 붙어 있음. 내용과는 무관.
- 한 칩 뒷면에 `JL2764HS/177003 SINGAPORE` 표기, 한 칩 스티커에 "64" 수기.
- 소켓 위치 확인 완료 (layout.html 기준):
  - ROM-A (보드 왼쪽, IC34 아래, 영상 회로 쪽) → `romA_2764.bin`
  - ROM-B (보드 오른쪽, 크리스털 옆, CPU 쪽) → `romB_2764.bin`
