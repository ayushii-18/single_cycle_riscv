module PC(pc,pc_next,clk,rst);
  input [31:0] pc_next;
  input clk,rst;  //active low reset
  output reg [31:0] pc;
  
  always @(posedge clk)
    begin
      if (~rst) pc <= 32'h00000000;
      else pc <= pc_next;
    end
endmodule