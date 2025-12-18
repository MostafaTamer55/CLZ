module Testbench (  );

    reg  [15:0] A;
    wire [15:0] Y;
    
    Final_design uut (
        .A(A),
        .Y(Y)
    );

    // force input check output

    initial 
        begin
          // normal case shift by 11  
         A = 16'b0000_0000_0001_0100 ;    #10 ;

          // no shift needed
         A = 16'b1000_0000_0000_0000 ;    #10 ;

          // special case
         A = 16'b0000_0000_0000_0000 ;    #10 ; // is zero = 1'b1
    
          // shift by 15
         A = 16'b0000_0000_0000_0001 ;    #10 ;
         
         // more cases
         
          // shift by 8
         A = 16'b0000_0000_1010_1101 ;    #10 ;        
          // shift by 13  
         A = 16'b0000_0000_0000_0110 ;    #10 ;        
          // shift by 7
         A = 16'b0000_0001_0011_1001  ;    #10 ;
         $stop;
         end
    initial
         begin
          $monitor ("A =%b , Y=%b " , A , Y);
         end
endmodule //Testbench