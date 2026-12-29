# ASO ROM map reconciled — MC2P-ASO-16

Evidence: ASO.mra, RTL rom_loader.sv and consumers, local MRA CRCs, SHA-256 of authorized ROM root. The apparent 11-file inventory is correct: three 32 KiB files are concatenations of two 16 KiB MRA parts. There are 12 payload parts plus 3 PROMs; no part is missing.

| file | MRA part(s) | region / offset | size | CRC proof | RTL consumer | destination |
|---|---|---|---:|---|---|---|
| aso.1 | p1.8d + p2.7d | CPU1 00000,04000 | 32 KiB | 84981f3c/cfe912a6 | CPU A | SDRAM |
| aso.3 | p3.5d | CPU1 08000 | 16 KiB | 39a666d2 | CPU A | SDRAM |
| aso.4 | p4.3d + p5.2d | CPU2 10000,14000 | 32 KiB | a4122355/9879e506 | CPU B | SDRAM |
| aso.6 | p6.1d | CPU2 18000 | 16 KiB | c0bfdf1f | CPU B | SDRAM |
| aso.7 | p7.4f + p8.3f | CPU3 20000,24000 | 32 KiB | dbc19736/537726a9 | Sound CPU | SDRAM |
| aso.9 | p9.2f | CPU3 28000 | 16 KiB | aef5a4f4 | Sound CPU | SDRAM |
| aso.14 | p14.1h | TX 30000 | 8 KiB | 8baa2253 | Side P14_H1 | SDRAM/cache |
| aso.10 | p10.14h | BG 40000 | 32 KiB | 00dff996 | Back1 P10_H14 | SDRAM/cache |
| aso.11 | p11.11h | sprites 50000 | 32 KiB | 7feac86c | Front P11_H11 | SDRAM/cache |
| aso.12 | p12.9h | sprites 60000 | 32 KiB | 6895990b | Front P12_H9 | SDRAM/cache |
| aso.13 | p13.8h | sprites 70000 | 32 KiB | 87a81ce1 | Front P13_H8 | SDRAM/cache |
| up02_f12.rom | mb7122h.12f | PROM 80000 | 1 KiB | 5b0a0059 | FinalVideo F12_3 | M9K |
| up02_f13.rom | mb7122h.13f | PROM 80400 | 1 KiB | 37e28dd8 | FinalVideo F13_2 | M9K |
| up02_f14.rom | mb7122h.14f | PROM 80800 | 1 KiB | c3fd1dd3 | FinalVideo F14_1 | M9K |

EPROMs are 8-bit; PROM lookup data is 4-bit. No byte interleave is specified. MRA FF padding is not payload.
