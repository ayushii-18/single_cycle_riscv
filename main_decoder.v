module main_decoder(op,resultsrc,memwrite,alusrc,regwrite,immsrc,branch,aluop);
  
  input [6:0] op;   
  output branch,regwrite,memwrite,alusrc,resultsrc;
  output [1:0] immsrc,aluop;
          
  assign regwrite = ((op == 7'b0000011) | (op == 7'b0110011)) ? 1'b1 : 1'b0;
  assign alusrc = ((op == 7'b0000011) | (op == 7'b0100011)) ? 1'b1 : 1'b0;  // 1 = immediate_data , 0 = reg_data
  assign memwrite = (op == 7'b0100011) ? 1'b1 : 1'b0;
  assign resultsrc = (op == 7'b0000011) ? 1'b1 : 1'b0; //1 = result from mem , 0 = from reg
  assign immsrc = (op == 7'b0100011) ? 2'b01 : (op == 7'b1100011) ? 2'b10 : 2'b00;
  assign aluop = (op == 7'b1100011) ? 2'b01 : (op == 7'b0110011) ? 2'b10 : 2'b00;
  assign branch = (op == 7'b1100011) ? 1'b1 : 1'b0;
  endmodule