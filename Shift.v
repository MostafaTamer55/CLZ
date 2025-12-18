module Shift (
    input  [15:0]  A          ,
    input  [3:0 ] shift_amt   ,
    output [15:0] shifted_out   
);
 wire [15:0] shift_control_1 , shift_control_2 , shift_control_3  ;

// shift_control to check how many bits should be shifted 

 // shift shift 
  assign shift_control_1 = shift_amt[0] ? {A [14:0] , 1'b0         } : A               ; 
 // second shift
  assign shift_control_2 = shift_amt[1] ? {A [13:0] , 2'b00        } : shift_control_1 ; 
 // third shift 
  assign shift_control_3 = shift_amt[2] ? {A [11:0] , 4'b0000      } : shift_control_2 ; 
 // fourth shift 
  assign shifted_out     = shift_amt[3] ? {A [7:0]  , 8'b0000_0000 } : shift_control_3 ; 

endmodule //Shift