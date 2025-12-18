

 // 8 bit  clz
module clz8 (
    input [7:0] A  ,
    output reg [3:0] clz ,
    output all_zero 
);

assign all_zero = (A == 8'b0);

always @(*) 
begin
         if   (A[7]) clz = 4'd0 ;
    else if   (A[6]) clz = 4'd1 ;
    else if   (A[5]) clz = 4'd2 ;
    else if   (A[4]) clz = 4'd3 ;
    else if   (A[3]) clz = 4'd4 ;
    else if   (A[2]) clz = 4'd5 ;
    else if   (A[1]) clz = 4'd6 ;
    else if   (A[0]) clz = 4'd7 ;
    else             clz = 4'd8 ;
end
endmodule 

////////////////////////////////////////////////////////////////////////////////////////////////////////////

// 16 bit clz
module clz16 (
    input  [15:0] A           ,
    output [15:0] Y           ,
    output [3:0] CLZ_count    ,
    output all_zero           
);

     wire [3:0] clz_upper , clz_lower  ;
     wire all_zero_upper ;

//////////////////////////////////////// CLZ MODULE //////////////////////////////
// instantiation for upper clz from clz_8 bit
clz8 upper_eight_bits (
    .A (A [15:8])      ,
    .clz(clz_upper)    
);

// instantiation for lower clz from clz_8 bit
clz8 lower_eight_bits (
    .A(A [7:0])        ,
    .clz(clz_lower)    
);
 
// using all_zero for upper clz
assign all_zero_upper = (clz_upper == 4'd8); // all bits = 0
 
assign CLZ_count = all_zero_upper ? (clz_lower + 4'd8) : clz_upper ; //assign clz 

endmodule 

////////////////////////////////////////////////////////////////////////////////////////////////////////////

// shift
module Shift (
    input  [15:0]  A        ,
    input  [3:0 ] shift_amt ,
    output [ 15:0] shifted_out       
    
);
 wire [15:0] shift_control_1 , shift_control_2 , shift_control_3  ;

// shift_control to check how many bits should be shifted 

 // shift shift 
  assign shift_control_1 = shift_amt[0] ? {A [14:0]               , 1'b0         } : A               ; 
 // second shift
  assign shift_control_2 = shift_amt[1] ? {shift_control_1 [13:0] , 2'b00        } : shift_control_1 ; 
 // third shift 
  assign shift_control_3 = shift_amt[2] ? {shift_control_2 [11:0] , 4'b0000      } : shift_control_2 ; 
 // fourth shift 
  assign shifted_out     = shift_amt[3] ? {shift_control_3 [7:0]  , 8'b0000_0000 } : shift_control_3 ; 

endmodule 

////////////////////////////////////////////////////////////////////////////////////////////////////////////

//zero_detection
module zero_detection (
    input [15:0] A ,
    output is_zero 
);

clz16 ut(
    .A(A)
);
assign is_zero = (A == 16'b0);
endmodule //zero_detection

///////////////////////////////////////////////////////////////////////////////////////////////////////////

module Final_design (
    input  [15:0] A           ,
    output [15:0] Y
);
        wire  [3:0 ] shift_amt  ;
        wire [15:0] data_shifted ;
        wire is_zero            ;
 
 // instantiate modules
 clz16 clz_ins (
    .A(A),
    .CLZ_count(shift_amt) // number of zeros are the number of bits will be shifted
 );

 Shift shift_ins (
    .A(A)                , 
    .shift_amt(shift_amt),
    .shifted_out(data_shifted)
 );

 zero_detection zero_ins (
    .A(A), 
    .is_zero(is_zero)
 );

// Final output
 assign Y = is_zero ? 16'b0 : data_shifted ;

endmodule //Final_design