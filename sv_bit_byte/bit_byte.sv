// Code your testbench here
// or browse Examples


module example;
  bit[7:0] my_bit_vector;
  
  byte my_byte_value;
  
  initial begin 
    my_bit_vector = 8'b1010_1010; //decimal valuve 170
    my_byte_value = 8'b1010_1010; // signed decimal value (-86)
    
    $display("my_bit_vector: %b(%0d)",my_bit_vector,my_bit_vector);
    $display("my_byte_value:%b(%0d)",my_byte_value,my_byte_value);
             
     my_byte_value = my_byte_value + 10;
    
    $display("updated my_byte_value after addition :%b(%0d)",my_byte_value,my_byte_value);
             
             end
             endmodule
    
    
