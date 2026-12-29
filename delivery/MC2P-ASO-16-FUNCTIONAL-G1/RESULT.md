# MC2P-ASO-16-FUNCTIONAL-G1 — result

Status: BLOCKED — new concrete RTL/board integration blocker. No RBF promoted.

## Completed
- ROM inventory reconciled against ASO.mra and RTL consumers.
- 11 `aso.*` files proven to contain the 12 MRA payload parts: `aso.1`, `aso.4`, and `aso.7` each split into two exact 16 KiB MRA parts by CRC.
- 3 PROMs confirmed separately at offsets 0x80000/0x80400/0x80800.
- CRC composition test PASS; authorized bytes were not copied into reports or logs.
- Definitive map: `reports/ROM-MAP-RECONCILED.md`.

## Blocking evidence
1. `aso_mc2p_top.sv` instantiates `SNK_TripleZ80` with video/audio only; the `aso_jtframe_sdram_adapter` is not instantiated or connected.
2. The compiled core's ROM consumers instantiate 12 EPROM memories and 3 PROM memories through `dpram_dc` (`rom_loader.sv`, CPU A/B, sound, side, back1, front, final_video).
3. The core's MiSTer SDRAM pins are not a read path for these ROM consumers; the wrapper in this snapshot does not provide an MC2+ SDRAM controller/pin contract.
4. Current QSF has no SDRAM assignments for the MC2+ top.
5. No HDL simulator is installed in IAlab1; the local adapter testbench therefore is NOT RUN (not PASS). Existing mission-15 Quartus evidence remains structural-only and is not reused as G1 evidence.

## Existing baseline (not G1)
- Mission-15 RBF SHA-256: 858d4df6e52fe8fafe50e4b4dad511e6eb36ce9cd7a1c2ea0c7b333fe2cefe42
- FIT 241/260; setup +4.280 ns; hold +0.369 ns; Fmax 48.26 MHz.
- This RBF must not be programmed as functional ASO.

## Minimum unblock
Provide or identify the MC2+ SDRAM controller/pinout interface (clock, address, bank, DQ, strobes, arbitration/read-valid contract), or authorize the exact existing MC2+ memory wrapper if one exists. Then refactor the 12 EPROM consumers to request MEMBRIDGE data with deterministic wait/CDC/cache behavior, retain PROMs in M9K, run HDL equivalence/load/concurrency/refresh/reset tests, and only then submit a new Quartus build.

