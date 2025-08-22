module MUL_tb;
  reg [15:0] data_in;
  reg start,clk;
  wire done;
  
  MUL_datapath  dut(eqz,LdA,LdB,LdP,clrP,decB,data_in,clk);
  controller    uut(LdA,LdB,LdP,clrP,decB,done,clk,eqz,start);
  
  
  always #5 clk=~clk;
  
  initial begin
    clk=0;
    start=0;
    data_in=0;
    
    #7 start=1;
    #170 $finish;
  end
  
  initial begin
    #22 data_in=17;
    #10 data_in=10;
  end
  
  initial begin
    $dumpfile("mul.vcd");
    $dumpvars;
    $monitor($time,"%d  %b",dut.Y,done);
  end
endmodule