module sign_entend(in,immsrc,immext);
  input [31:0] in;
  input immsrc;
  output [31:0] immext;
  
  assign immext = immsrc ? {{20{in[31]}},in[31:25],in[11:7]} : {{20{in[31]}},in[31:20]};
endmodule