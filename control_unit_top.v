

module control_unit_top(op,funct3,funct7,resultsrc,memwrite,alusrc,regwrite,immsrc,branch,alucontrol);
  output [2:0] alucontrol;   
  output branch,regwrite,memwrite,alusrc,resultsrc;
  output [1:0] immsrc;
  input [2:0] funct3;
  input [6:0] op,funct7;
  input [1:0] aluop;
  
  wire [1:0] aluop;
  
  main_decoder MD(.op(op),
                  .resultsrc(resultsrc),
                  .memwrite(memwrite),
                  .alusrc(alusrc),
                  .regwrite(regwrite),
                  .immsrc(immsrc),
                  .branch(branch),
                  .aluop(aluop));
  
  
  alu_decoder AD(.alucontrol(alucontrol),
              .funct3(funct3),
              .funct7(funct7),
              .op(op),
              .aluop(aluop));
  
endmodule