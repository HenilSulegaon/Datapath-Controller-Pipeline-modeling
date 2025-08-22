// Code your design here

`include "PIPO1.v"
`include "PIPO2.v"
`include "ADD.v"
`include "CNTR.v"
`include "EQZ.v"

module MUL_datapath(eqz,LdA,LdB,LdP,clrP,decB,data_in,clk);
  input LdA,LdB,LdP,clrP,decB,clk;
  input [15:0] data_in;
  output eqz;
  wire [15:0] X,Y,Z,Bout,Bus;
  
//   assign Bus=data_in;
  
  PIPO1 A(X,data_in,LdA,clk);
  PIPO2 P(Y,Z,LdP,clrP,clk);
  CNTR B(Bout,data_in,LdB,decB,clk);
  ADD AD(Z,X,Y);
  EQZ COMP(eqz,Bout);
endmodule