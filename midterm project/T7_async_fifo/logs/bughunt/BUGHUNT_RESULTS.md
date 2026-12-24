# T7 Step 5 – Bug hunt results (async_fifo)

Method: each bug is injected into a **copy** of `rtl/async_fifo.v` (the real RTL is unchanged),
then `tb_step5_random` (SEED = 1, 4000 words, 4 clock phases) is run twice with Icarus Verilog 12:
with the metastability model (`tb/meta_on.v`, META_WIN = 2 ns) and without it (ideal flip-flops).
Logs: `logs/bughunt/<bug>_meta_on.log`, `<bug>_meta_off.log`.

| # | Injected bug | Meta model ON | Meta model OFF | First check that fires |
|---|---|---|---|---|
| B0 | none (reference) | PASS, 4050/4050 words | PASS, 4051/4051 words | – |
| B1a | writer sends `wbin` into the Gray path (`.d(wbin)`, receiver still runs `gray2bin`) | FAIL, 4819 data mismatches, 12371 level errors | FAIL, 4662 mismatches, 12375 level errors | `[306 ns] rlevel 12 > true level 8` (reader level check) |
| B1b | binary pointer crossed **consistently** (`.d(wbin)` → `rq2_wbin`, Gray rebuilt after the synchronizer) | **FAIL**, 126 level errors, 0 data mismatches | **PASS** (bug not found) | `[37.1 us] rlevel 7 > true level 4` (reader level check) |
| B2 | push not gated by full (`wpush = winc`) | FAIL, TIMEOUT (FIFO stuck) | FAIL, TIMEOUT | `[760 ns] true level 17` (scoreboard level bound) |
| B3 | empty from `rgray` instead of `rgray_n` | FAIL, 4582 mismatches, 11350 level errors | FAIL, 5017 mismatches, 10856 level errors | `[37.3 us] rlevel 31 > true level 0` (reader level check) |
| B4 | full inverts only the MSB (binary rule used on Gray) | FAIL, TIMEOUT (FIFO stuck) | FAIL, TIMEOUT | `[750 ns] true level 17` (scoreboard level bound) |
| B5 | empty falls on a read request (`rempty <= ... && !rinc`) | FAIL, 4546 mismatches, 11247 level errors | FAIL, 4852 mismatches, 11489 level errors | `[136 ns] rlevel 31 > true level 2` (reader level check) |

## Student additions to `tb/tb_step5_random.v`

1. **Coverage counter `cov_simul`**: counts a push accepted on wclk and a pop accepted on rclk
   within 2.0 ns of each other (both pointers change almost together, the hardest case for the two
   crossings). It is part of the coverage-hole count, so a run that never hits it fails.
2. **Assertion `a_empty_fall`**: "rempty never falls while the write pointer has not changed".
   While rempty = 1 the reader does not pop, so its pointer `rgray` stays where the FIFO became
   empty; at every 1 → 0 edge of rempty the check requires `wgray != rgray` (the writer cannot have
   gone a full 2*DEPTH lap, the FIFO holds only DEPTH words). Written as a Verilog check
   (runs in Icarus), counted in the PASS/FAIL decision.

Results on the correct design (all PASS, 0 mismatches, 0 level errors, 0 coverage holes):

| Run | push+pop within 2 ns | rempty falls checked | a_empty_fall failures |
|---|---|---|---|
| SEED 1, 4000 words | 429 | 1096 | 0 |
| SEED 2, 4000 words | 358 | 1063 | 0 |
| SEED 3, 20000 words | 1660 | 5507 | 0 |
| SEED 4, 4000 words | 300 | 1028 | 0 |
| SEED 5, 4000 words | 450 | 1119 | 0 |

The assertion on the injected bugs (does it catch them independently of the scoreboard?):

| Bug | a_empty_fall | first assertion failure |
|---|---|---|
| B1a | fires (15–16 times) | `[40.65 us] rempty fell but wgray = rgray = 00101` |
| B3 | fires (62–63 times) | `[37.29 us] rempty fell but wgray = rgray = 11000` |
| B5 | fires (30–33 times) | `[45.99 us] rempty fell but wgray = rgray = 10101` |
| B1b, B2, B4 | silent (these bugs do not make rempty fall early; the level checks catch them) | – |

Logs of the seeds: `logs/step5.log` (seed 1), `logs/step5_seed2.log`, `logs/step5_seed3_20000.log`,
`logs/step5_seed4.log`, `logs/step5_seed5.log`.

## Interpretation

- **B1a** fails even with ideal flip-flops. This is a *functional* bug: the receiver decodes a binary
  number as if it were Gray, so empty and rlevel are wrong from the first words on.
- **B1b is the real CDC bug.** Logically it is identical to the correct design, so with ideal
  flip-flops it **passes** (answer to question 5.4: without the metastability model the binary-pointer
  bug is *not* found). With the model on, several bits of the binary pointer change in the same
  clock (e.g. 7 → 8 changes 4 bits); the 2-FF synchronizer catches some bits old and some new, the
  reader sees a pointer value that never existed and over-estimates the level (rlevel > true level).
  A real chip would read words that were never written. This is why only Gray-coded values may cross.
- **B2**: when the FIFO is full the writer keeps advancing its pointer and overwrites the oldest
  word; the write pointer laps the read pointer, the full flag drops falsely and the FIFO ends up
  looking empty with data lost, so the test never completes (TIMEOUT).
- **B3**: empty is one read clock late, so the reader pops an empty FIFO (tutorial common mistake).
- **B4**: in Gray code "one lap ahead" means the two MSBs are inverted; inverting only the MSB never
  matches, full never sets and the FIFO overflows (tutorial common mistake).
- The SVA checker `tb/fifo_sva.sv` (`a_wgray_1bit`, `a_no_ovf`) would flag B1 and B2 at the first
  offending clock, but it needs Verilator or Questa (not run here: only Icarus was available).
