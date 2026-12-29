# MC2P-ASO-15 result envelope

Status: PARTIAL — structural candidate only; G1 not declared.

## Audit evidence
- IAlab1 identity: `LAPTOP-1I8JEIJT`, WSL2; health PASS.
- Skills/docs read: `AGENTS.md`, `skills/ialab-director/SKILL.md`, `ialab1-openclaw-mcp/JOURNAL-V2-SASI-OC-ASYNC.md`, `JOURNAL-V2-SASI-AGENT-BROKER-01.md`, `projects/MC2PLUS-PORTS/JOURNAL-V2-MC2P-ASO-01.md`, `JOURNAL-V2-MC2P-ASO-04.md`, `MC2P-ASO-12-resume-2026-12-16.md`, ASO-13/14 status and ROM manifest.
- ROM root: `/mnt/d/IALAB/Experimentos/ROMs/ASO`; metadata-only audit. Found 11 `aso.*` files plus 3 PROM files. The 11 `aso.*` entries sum to 264 KiB; all 14 listed entries sum to 267 KiB. This does not match the requested 12-part/283 KiB map and is a blocker for ROM acceptance.
- Homologated transport: typed SASI project snapshot/file CAS through IALAB2_PYTHON_M1, followed by DEV-JOBS-03 `quartus-probe`/`quartus-compile`; chosen because Journal V2 records this route and the IALAB2 catalog identifies it as the authorized project workflow.

## Delivery
- IAlab1 isolated directory: `projects/MC2PLUS-PORTS/MC2P-ASO-15-SASI-PIPELINE-CORRECTION`.
- IAlab2 project: `mc2p-aso-15-sasi-pipeline-correction-g1`.
- Final compile snapshot SHA-256: `97858152118efa01d3cc0e4e6aaf3834d966300407664e27193b5f422c5f175f`.
- Probe request/job: `MC2P-ASO-15-quartus-probe-g1` / `2b3ca768abfe3d3aa38b37340524ce2350fd41279cd1b0324c05a6408eabe9b6`, PASS, Quartus 13.1.0 Build 162.
- Compile iterations: g1 failed harness artifact collection; g2 failed on accidental testbench source; g3 Quartus compile passed but harness lacked `output_files`; g4 passed end-to-end.
- Final request/job: `MC2P-ASO-15-quartus-compile-g4` / `cd391424e168d3d7029d97815f1ba0237772d344f2911bd771b0a30e7b7d6854`, exit 0.

## Final build evidence
- FIT: `build/quartus-out/aso_mc2p.fit.rpt`, 768085 bytes, SHA-256 `233c14aafdac33a55d90a93281e704333b60dc424a8d3e1663dda980ff6e4637`; M9K `241/260`.
- STA: `build/quartus-out/aso_mc2p.sta.rpt`, 653231 bytes, SHA-256 `c1ee3754dfa01c15503ee53c50e7320d0fc268353d1f688c7a470c3a37f3598d`; setup slack `4.280 ns`, hold slack `0.369 ns`, Fmax `48.26 MHz`.
- RBF: `build/quartus-out/aso_mc2p.rbf`, 613947 bytes, SHA-256 `858d4df6e52fe8fafe50e4b4dad511e6eb36ce9cd7a1c2ea0c7b333fe2cefe42`.
- SOF: remote artifact SHA-256 `6ea8c4c08bd14b5f32f2594812ecf126604d607c287aec1f060377451232d0a8`, not promoted.

## Gate
No G1 release: M9K is within 260 but above the preferred 230, the core ROM request bus is not exported to the included MEMBRIDGE (the adapter is present but not functionally connected), and the discovered ROM inventory does not match the declared 12-part/283 KiB map. The returned RBF is explicitly a structural candidate and must not be programmed or treated as a validated ASO image.
