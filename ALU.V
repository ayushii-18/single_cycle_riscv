module ALU(A,B,result,alucontrol,overflow,carry,zero,negative);
  input [31:0] A,B;
  input [2:0] alucontrol;
  output [31:0] result;
  output overflow,carry,zero,negative;
  
  wire [31:0]sum;
  wire Cout;
  
  assign {Cout,sum} = (alucontrol[0]) ? (A + (~B +1)) : (A + B);
  
  assign result = (alucontrol == 3'b000) ? sum : //sum
    (alucontrol == 3'b001) ? sum : //sub
    (alucontrol == 3'b010) ? (A & B) : //and
    (alucontrol == 3'b011) ? (A | B) : //or
    (alucontrol == 3'b101) ? ({{31{1'b0}},sum[31]}) :  ({32{1'b0}}); //slt
  
  assign zero = &(~result);
  assign negative = result[31];
  assign carry = (~alucontrol[1] & (alucontrol[0] ? ~Cout : Cout));
  assign overflow = ((~alucontrol[1]) & (A[31] ^ sum[31]) & (~(alucontrol[0] ^ A[31] ^ B[31])));
endmodule
