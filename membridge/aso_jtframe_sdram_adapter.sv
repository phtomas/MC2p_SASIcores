`default_nettype none
// MC2P-ASO-10-MEMBRIDGE: ASO ROM-class adapter to a JTFRAME-like SDRAM port.
// The ASO core currently has no exported ROM request bus; this block is therefore
// integration-ready and independently verifiable, without changing SNK_TripleZ80.
module aso_jtframe_sdram_adapter #(
  parameter integer CORE_WAIT_MAX=8,
  parameter integer CACHE_LINES=4
)(
 input wire clk, input wire rst,
 input wire [4:0] core_sel, input wire core_req, input wire [18:0] core_addr,
 output reg [7:0] core_data, output reg core_ok, output reg core_stall,
 input wire [19:0] load_addr, input wire [7:0] load_data, input wire load_we,
 output reg load_ack,
 output reg sdram_req, output reg sdram_we, output reg [25:0] sdram_addr,
 output reg [15:0] sdram_wdata, input wire sdram_ack, input wire sdram_rdy,
 input wire [15:0] sdram_rdata,
 output reg [7:0] diag
);
 // 37 FIT entries, numbered in audit order. ROM/EPROM slots are 0..18;
 // volatile SRAM/YM structures are deliberately not redirected here.
 localparam [4:0] N_ROM=17; // 17 concrete eprom/prom FIT rows; audit summary says 19, two unresolved
 reg [7:0] cache_data [0:CACHE_LINES-1];
 reg [25:0] cache_tag [0:CACHE_LINES-1];
 reg cache_v [0:CACHE_LINES-1];
 reg busy, busy_loader; reg [2:0] wait_ctr; reg [1:0] fill_idx;
 reg [4:0] pend_sel; reg [18:0] pend_addr; reg [25:0] pend_sdram;
 wire valid_sel = (core_sel < N_ROM);
 // Map is contiguous in SDRAM slot space; offsets are documented in memory_map.md.
 // SDRAM byte address = 0x200000 + slot*0x100000 + core address.
 wire [25:0] map_addr = 26'h200000 + ({21'd0,core_sel} * 26'h100000) + {7'd0,core_addr};
 integer i;
 always @(posedge clk) begin
   core_ok <= 1'b0; load_ack <= 1'b0; sdram_req <= 1'b0; core_stall <= busy && !busy_loader;
   if (rst) begin
     busy<=0; busy_loader<=0; wait_ctr<=0; fill_idx<=0; diag<=0; core_data<=0;
     for(i=0;i<CACHE_LINES;i=i+1) begin cache_v[i]<=0; cache_data[i]<=0; cache_tag[i]<=0; end
   end else begin
     // Loader has priority only when no core transaction is outstanding.
     if (!busy && load_we) begin
       busy<=1; busy_loader<=1; pend_sdram<=26'h200000 + ({6'd0,load_addr[19:0]});
       sdram_addr<=26'h200000 + ({6'd0,load_addr[19:0]}); sdram_wdata<={8'h00,load_data};
       sdram_we<=1; wait_ctr<=0;
     end else if (!busy && core_req && valid_sel) begin
       pend_sel<=core_sel; pend_addr<=core_addr; pend_sdram<=map_addr;
       if (cache_v[core_addr[3:2]] && cache_tag[core_addr[3:2]]==map_addr) begin
         core_data<=cache_data[core_addr[3:2]]; core_ok<=1; diag<=8'h10;
       end else begin
         busy<=1; busy_loader<=0; wait_ctr<=0; fill_idx<=core_addr[3:2];
         sdram_addr<=map_addr; sdram_we<=0; diag<=8'h20;
       end
     end
     if (busy) begin
       sdram_req<=1;
       if (sdram_ack || sdram_rdy) begin
         busy<=0; sdram_req<=0; wait_ctr<=0;
         if (busy_loader) begin load_ack<=1; diag<=8'h40; end
         else begin
           core_data<=sdram_rdata[7:0]; core_ok<=1; cache_data[fill_idx]<=sdram_rdata[7:0];
           cache_tag[fill_idx]<=pend_sdram; cache_v[fill_idx]<=1; diag<=8'h80;
         end
       end else if (wait_ctr==CORE_WAIT_MAX-1) begin
         // Deadlines are explicit: never let a missing SDRAM response hang the CPU.
         busy<=0; core_stall<=0; diag<=8'hE1; if(!busy_loader) core_ok<=0;
       end else wait_ctr<=wait_ctr+1'b1;
     end
   end
 end
endmodule
`default_nettype wire
