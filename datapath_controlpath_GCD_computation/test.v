module GCD_test;
  reg [15:0] data_in;
  reg clk,start;
  wire done;
  
  GCD_datapath DP(gt,lt,eq,LdA,LdB,sel1,sel2,sel_in,data_in,clk);
  controller CNTL(LdA,LdB,sel1,sel2,sel_in,done,clk,lt,gt,eq,start);
  
  always #5 clk=~clk;
  
  initial begin
    clk=0; 
    #3 start=1;
    #100 $finish;
  end
  
  initial begin
    #12 data_in=45;
    #10 data_in=150;
  end
  
  initial begin
    $dumpfile("gcd.vcd");
    $dumpvars;
    $monitor($time,"%d %d %b",DP.Aout,DP.Bout,done);
  end
endmodule