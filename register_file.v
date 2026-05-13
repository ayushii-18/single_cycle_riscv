module register_file(RD1,RD2,A1,A2,A3,WD3,WE3,clk,rst);
  input [4:0] A1,A2,A3;
  input [31:0] WD3;
  input clk,rst,WE3;
  output [31:0] RD1,RD2;
  
  reg [31:0] REG [31:0];
  
  always @(posedge clk)
    begin
      if (WE3) REG[A3] <= WD3;
    end
        
  assign RD1 = (~rst) ? 32'd0 : REG[A1];
  assign RD2 = (~rst) ? 32'd0 : REG[A2];
  
  initial
    begin
      REG[9] = 32'h00000020;
      REG[6] = 32'h00000040;
      
    end
endmodule