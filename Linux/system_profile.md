# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | (Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz ) |
| CPU Cores | (4 physical cores (8 logical processors)) |
| Total RAM | (8GB) |
| Available RAM | (6GB) |
| Primary Storage | (512GB, SSD/HDD) |
| Operating System | ( Ubuntu 22.04.5 LTS) |
| Kernel Version | ( 5.15.167.4-microsoft-standard-WSL2 ) |

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Division | Quotient | Remainder |
|----------|----------|-----------|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75 = 1001011₂**

Check: 64 + 8 + 2 + 1 = 75 ✓

### Binary 110101 to Decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵=32 | 2⁴=16 | 2³=8 | 2²=4 | 2¹=2 | 2⁰=1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

So 110101₂ = 53₁₀

### Why binary?
Computers use binary because their circuits have two stable states (on/off, high/low voltage), which are simple and reliable to build.	
