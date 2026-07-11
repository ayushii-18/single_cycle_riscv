`include "alu_decoder.v"
`include "ALU.v"
`include "control_unit_top.v"
`include "data_memory.v"
`include "instruction_memory.v"
`include "main_decoder.v"
`include "mux.v"
`include "pc_adder.v"
`include "PC.v"
`include "register_file.v"
`include "sign_entent.v"

module single_cycle_top(clk,rst);
  input clk,rst;
  
  wire [31:0] pc_top,instr_top,rd1_top,immext_top,aluout,rd_top,pcnext_top,rd2_top,srcb,result;
  wire [1:0] immsrc_top;
  wire regwrite_top,memwrite_top,alusrc_top,resultsrc_top;
  wire[2:0] alucontrol_top;
  
  PC pc(.pc(pc_top),
        .pc_next(pcnext_top),
        .clk(clk),
        .rst(rst));
  
  pc_adder PCA(.a(pc_top),
               .b(32'd4),
               .c(pcnext_top));
  
  instruction_memory IM(.A(pc_top),
                        .rst(rst),
                        .RD(instr_top));
  
  register_file RF(.RD1(rd1_top),
                   .RD2(rd2_top),
                   .A1(instr_top[19:15]),
                   .A2(instr_top[24:20]),
                   .A3(instr_top[11:7]),
                   .WD3(result),
                   .WE3(regwrite_top),
                   .clk(clk),
                   .rst(rst));
  
  mux rf_to_alu(.a(rd2_top),
                .b(immext_top),
                .c(srcb),
                .s(alusrc_top));
  
  mux dm_to_rf(.a(aluout),
               .b(rd_top),
               .c(result),
               .s(resultsrc_top));
    
  data_memory DM(.RD(rd_top),
                 .A(aluout),
                 .WD(rd2_top),
                 .WE(memwrite_top),
                 .clk(clk),
                 .rst(rst));
  
  sign_entend SE(.in(instr_top),
                 .immsrc(immsrc_top[0]),
                 .immext(immext_top));
  

  ALU alu(.A(rd1_top),
          .B(srcb),
          .result(aluout),
          .alucontrol(alucontrol_top),
          .overflow(),
          .carry(),
          .zero(),
          .negative());

  control_unit_top CU(.op(instr_top[6:0]),
                      .funct3(instr_top[14:12]),
                      .funct7(instr_top[31:25]),
                      .resultsrc(resultsrc_top),
                      .memwrite(memwrite_top),
                      .alusrc(alusrc_top),
                      .regwrite(regwrite_top),
                      .immsrc(immsrc_top),
                      .branch(),
                      .alucontrol(alucontrol_top));
  
  
endmodule
