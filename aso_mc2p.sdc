create_clock -name CLK50 -period 20.000 [get_ports {CLK50}]
derive_pll_clocks
derive_clock_uncertainty
