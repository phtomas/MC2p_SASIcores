# MC2P-ASO-15 SASI pipeline correction

Source workspace is IAlab1. ROM payloads are intentionally not copied into this delivery. `roms/ASO-ROM-MANIFEST-HASH-ONLY.txt` contains only names, sizes and SHA-256 values.

The wrapper uses the proven JT1942 Cyclone-IV ALTPLL contract. The mission-10 MEMBRIDGE is included as a separately verified structural block. The core's ROM request bus remains the next integration seam; no acceptance claim is made until Quartus FIT/STA evidence exists.
