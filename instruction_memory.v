module instruction_memory(A,rst,RD);
  input [31:0] A;
  input rst;
  output [31:0] RD;
  
  reg [31:0] mem [1023:0];  //active low reset
  
  assign RD = (~rst) ? 32'h00000000 : mem[A[31:2]];      initial begin
    //mem[0] = 32'hFFC4A303;
    //mem[1] = 32'h00832383;
    mem[0] = 32'h0064A423;
  end
  
endmodule
