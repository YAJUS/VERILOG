module decoder2to4 (input a,b ,output reg [3:0] y) ;

always @(*) begin
y = 4'b0000;

case({a,b}) 
2'b00 : y[0] = 1'b1 ;
2'b01 : y[1] = 1'b1 ;
2'b10 : y[2] = 1'b1 ;
2'b11 : y[3] = 1'b1 ;
default : y = 4'b0 ;
endcase
end

endmodule

/* using if-else condition 
    always @(*) begin
    y = 4'b0000;

        if(a==1'b1 && b==1'b1)  y[3] = 1'b1;
        else if(a==1'b1 && b==1'b0)  y[2] = 1'b1;
        else if(a==1'b0 && b==1'b1)  y[1] = 1'b1;
        else y[0] = 1'b1;
    end
*/ 

/* using boolean equations 
    assign y[0] = ~a & ~b;
    assign y[1] = ~a & b;
    assign y[2] = a & ~b;
    assign y[3] = a & b;
*/
