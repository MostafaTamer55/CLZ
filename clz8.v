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
endmodule //clz8