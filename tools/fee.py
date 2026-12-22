"""Billiards fee calculation, re-implemented from ROM-B (2ED3, 2FAD, 340C).

Usage: python tools/fee.py <rate> <start HH:MM> <end HH:MM>
  rate  = 요금 as entered in 요금조정 (0000-9900, per 10 minutes)
Example: python tools/fee.py 600 13:05 14:22
"""
import sys


def elapsed(start, end):
    """2ED3: end - start in hours/minutes (24h clock, wraps past midnight),
    then the rounding rules. Returns (h, m) or None when free (< 3 min)."""
    sh, sm = start
    eh, em = end
    if eh < sh:
        eh += 24
    if em < sm:
        em += 60
        eh -= 1
    h, m = eh - sh, em - sm
    if h == 0 and m < 10:
        if m < 3:
            return None          # under 3 minutes: not charged, not recorded
        return 0, 10             # 3-9 minutes: charged as 10 minutes
    if m % 10 == 9:              # only a 9 in the ones digit is rounded up
        m = m // 10 * 10 + 10
        if m == 60:
            h, m = h + 1, 0
    return h, m


def fee(rate, start, end):
    """2FAD + 340C: minutes x (rate/100) gives tens of won; the ones digit of
    that is rounded half-up, so the fee is a multiple of 100 won."""
    t = elapsed(start, end)
    if t is None:
        return None, 0
    h, m = t
    minutes = h * 60 + m
    tens = minutes * (rate // 100)      # 5 BCD digits, shown with a trailing 0
    tens = (tens + 5) // 10 * 10        # round the last digit
    return t, tens * 10


if __name__ == "__main__":
    r = int(sys.argv[1])
    s = tuple(map(int, sys.argv[2].split(":")))
    e = tuple(map(int, sys.argv[3].split(":")))
    t, won = fee(r, s, e)
    if t is None:
        print("3분 미만: 요금 없음, 기록 안 함")
    else:
        print(f"사용 시간 {t[0]}:{t[1]:02d}  요금 {won:,}원")
