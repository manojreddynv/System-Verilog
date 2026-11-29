// Code your testbench here
// or browse Examples
module enum_case_example;
  
  typedef enum{IDLE,RUNNING,STOPPED}state_t;
  
  state_t current_state;
  
  initial begin
    
    current_state = IDLE;
    #20
    current_state = STOPPED;
    #30
    current_state = RUNNING;
    
    case(current_state)
          IDLE:  $display("%0t System is in IDLE state", $time);
    	  RUNNING: $display("%0t System is RUNNING", $time);
          STOPPED: $display("%0t System is STOPPED", $time);
      default: $display("Unknown state");
    endcase
  end
endmodule
