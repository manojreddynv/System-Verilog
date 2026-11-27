// Code your testbench here
module moore_1110_tb;
  logic clk;
  logic rst;
  logic in;
  logic out;
  
  moore_1110 uut(.clk(clk),.rst(rst),.in(in),.out(out));
  
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end 
  
  initial begin 
    rst = 0; // Active-low reset asserted
    in = 0;
    
    #10 rst = 1; // Release reset
   
    #10 in = 1;
    #10 in = 1;
    #10 in = 1;
    #10 in = 0;
    
    #10 in = 1;
    #10 in = 0;
    #10 in = 1;
    #10 in = 0;
    
    #10 in = 1;
    #10 in = 1;
    #10 in = 1;
    #10 in = 0;
    
    #10 in = 1;
    #10 in = 1;
    #10 in = 1;
    #10 in = 1;
    
    #10 $finish;
  end
    
  initial begin
    $monitor($time,"clk=%b,in=%b,out=%b",clk,in,out);
  end
    
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,moore_1110_tb);
  end 
    
endmodule
