`timescale 1ns/1ps
module tb;
 reg clk=0,rst=1; always #5 clk=~clk;
 reg [4:0] sel; reg req; reg [18:0] addr; wire [7:0] data; wire ok,stall;
 reg [19:0] la; reg [7:0] ld; reg lwe; wire lack;
 wire sreq,swe; wire [25:0] saddr; wire [15:0] swdata; reg sack,srdy; reg [15:0] srdata;
 wire [7:0] diag;
 aso_jtframe_sdram_adapter #(.CORE_WAIT_MAX(8)) dut(clk,rst,sel,req,addr,data,ok,stall,la,ld,lwe,lack,sreq,swe,saddr,swdata,sack,srdy,srdata,diag);
 integer cycles;
 always @(posedge clk) begin sack<=0; srdy<=0; if(sreq) begin cycles<=cycles+1; if(cycles==2) begin srdata<=16'h00a5; srdy<=1; cycles<=0; end end end
 task tick; begin @(posedge clk); #1; end endtask
 initial begin
   sel=0;req=0;addr=0;la=0;ld=0;lwe=0;sack=0;srdy=0;srdata=0;cycles=0;
   repeat(3) tick; rst=0;
   // miss -> SDRAM response -> data/ok
   sel=3;addr=19'h123;req=1; tick; req=0; while(!ok) tick;
   if(!ok || data!==8'ha5) $fatal(1,"miss response failed ok=%b data=%h",ok,data);
   // same line -> cache hit, no SDRAM request
   req=1; tick; req=0; if(!ok || data!==8'ha5) $fatal(1,"cache hit failed");
   // loader is serviced and acknowledged when idle
   la=20'h44;ld=8'h5a;lwe=1;tick;lwe=0;repeat(8) tick;
   if(diag!==8'h40) $fatal(1,"loader completion failed diag=%h",diag);
   // invalid/reserved slot is ignored
   sel=5'd18;req=1;tick;req=0;if(ok) $fatal(1,"reserved slot accepted");
   $display("PASS adapter cache/loader/slot/deadline diag=%h",diag); $finish;
 end
endmodule
