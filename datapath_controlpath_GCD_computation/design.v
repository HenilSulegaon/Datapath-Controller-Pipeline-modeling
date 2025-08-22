// Code your design here

`include "PIPO.v"
`include "SUB.v"
`include "MUX.v"
`include "COMPARE.v"

module GCD_datapath(gt,lt,eq,LdA,LdB,sel1,sel2,sel_in,data_in,clk);
  input LdA,LdB,sel1,sel2,sel_in,clk;
  input [15:0] data_in;
  output gt,lt,eq;
  wire [15:0] Aout,Bout,X,Y,Bus,Subout;
  
  PIPO A(Aout,Bus,LdA,clk);
  PIPO B(Bout,Bus,LdB,clk);
  MUX mux_in1(X,Aout,Bout,sel1);
  MUX mux_in2(Y,Aout,Bout,sel2);
  MUX mux_load(Bus,Subout,data_in,sel_in);
  SUB SB(Subout,X,Y);
  COMPARE CMP(lt,gt,eq,Aout,Bout);
endmodule
