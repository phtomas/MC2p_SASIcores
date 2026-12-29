`default_nettype none
module aso_mc2p_top(
 input wire CLK50, input wire RESET_N,
 output wire [3:0] VGA_R, output wire [3:0] VGA_G, output wire [3:0] VGA_B,
 output wire VGA_HS, output wire VGA_VS, output wire LED
);
 wire clk_core, pll_locked;
 jt1942_pll40 u_pll(.CLK50(CLK50), .clk40(clk_core), .locked(pll_locked));
 wire [3:0] r,g,b; wire hb,vb,hs,vs; wire [8:0] sy,sx; wire vbl,sync,vs_i,hs_i,disp,pix; wire ce;
 wire signed [15:0] snd; wire sample; wire player_clk;
 SNK_TripleZ80 u_core(
  .RESETn(RESET_N & pll_locked), .VIDEO_RSTn(RESET_N & pll_locked), .pause_cpu(1'b0), .i_clk(clk_core),
  .PLAYER1(16'hffff), .PLAYER2(16'hffff), .GAME(8'h00), .DSW(16'hffff), .player_ctrl_clk(player_clk),
  .ioctl_addr(25'd0), .ioctl_data(8'd0), .ioctl_wr(1'b0), .layer_ena_dbg(3'b111),
  .R(r),.G(g),.B(b),.HBLANK(hb),.VBLANK(vb),.HSYNC(hs),.VSYNC(vs),.SCR_Y(sy),.SCR_X(sx),.VBL(vbl),.SYNC(sync),.VS(vs_i),.HS(hs_i),.DISP(disp),.PIX_CLK(pix),.CE_PIXEL(ce),.snd(snd),.sample(sample));
 assign VGA_R=r; assign VGA_G=g; assign VGA_B=b; assign VGA_HS=hs; assign VGA_VS=vs; assign LED=pll_locked;
endmodule
`default_nettype wire
