module jt1942_pll40(input wire CLK50, output wire clk40, output wire locked);
wire [4:0] pll_clk;
altpll #(
 .bandwidth_type("AUTO"),
 .clk0_divide_by(5),
 .clk0_multiply_by(4),
 .clk0_duty_cycle(50),
 .clk0_phase_shift("0"),
 .compensate_clock("CLK0"),
 .inclk0_input_frequency(20000),
 .intended_device_family("Cyclone IV E"),
 .operation_mode("NORMAL"),
 .pll_type("AUTO"),
 .width_clock(5),
 .port_clk0("PORT_USED"),
 .port_clk1("PORT_UNUSED"),
 .port_clk2("PORT_UNUSED"),
 .port_clk3("PORT_UNUSED"),
 .port_clk4("PORT_UNUSED"),
 .port_inclk0("PORT_USED"),
 .port_inclk1("PORT_UNUSED"),
 .port_locked("PORT_USED"),
 .port_areset("PORT_UNUSED")
) u_pll (.inclk({1'b0,CLK50}),.clk(pll_clk),.locked(locked),.areset(1'b0),.pllena(1'b1),.pfdena(1'b1),.clkena(6'b111111),.extclkena(4'b1111));
assign clk40=pll_clk[0];
endmodule
