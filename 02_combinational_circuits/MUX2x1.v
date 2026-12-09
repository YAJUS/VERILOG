module MUX2x1 (input a,b,s ,output y) ;

assign y = (s) ? b : a ;    //this is using ternary operator

endmodule

//in these below method the output y must be reg type 

/*  using case statement 
    always @(*) begin
    case (s)
    1'b1 : y = b;
    1'b0 : y = a;
    endcase
    end 
*/

/*  using if condition
    always @(*) begin
    if (s)
        y = b;
    else
        y = a;
    end
*/