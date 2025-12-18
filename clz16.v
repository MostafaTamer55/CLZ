module clz16 (
    input  [15:0] A           ,
    output [3:0] CLZ_count    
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

endmodule //clz16