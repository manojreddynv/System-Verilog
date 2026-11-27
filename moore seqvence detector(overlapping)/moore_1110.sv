// Code your design here
module moore_1110(clk,rst,in,out);
  input logic clk;
  input logic rst;
  input logic in;
  output logic out ;
  
  typedef enum logic [2:0] {s0,s1,s2,s3,s4} states;
  
  states current_state,next_state;
  
  always_comb begin
    out = (current_state == s4);
  end 
  
always_comb begin
    next_state = s0; // Default prevents latches
    case (current_state)
      s0: next_state = in ? s1 : s0;
      s1: next_state = in ? s2 : s0;
      s2: next_state = in ? s3 : s0;
      s3: next_state = in ? s3 : s4;
      s4: next_state = in ? s1 : s0;
      default: next_state = s0;
    endcase
  end
  
  always_ff@(posedge clk or negedge rst)
    begin
      if(!rst)
        current_state <= s0;
      else
        current_state <= next_state;
    end 
endmodule 
