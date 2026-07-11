`include "single_cycle_top.v"



module single_cycle_tb();
  reg clk,rst;
  
  single_cycle_top dut(.clk(clk),.rst(rst));
  
  initial
    begin
      clk = 1'b0;
    end 
  
  always
    begin
      #50;
      clk = ~clk;
      
    end
  
  initial
    begin
      $dumpfile("singlecycle.vcd");
      $dumpvars(0);
    end
  
  initial
  begin
    rst = 1'b0;
    #100;
    rst = 1'b1;
    #300;
    $finish;
  end
endmodule
