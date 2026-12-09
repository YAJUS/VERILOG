module decoder3to8 (input a,b,c ,output reg [7:0] y) ;

always @(*) begin
y = 8'b0;
case({a,b,c})
3'b000 : y[0] = 1'b1;
3'b001 : y[1] = 1'b1;
3'b010 : y[2] = 1'b1;
3'b011 : y[3] = 1'b1;
3'b100 : y[4] = 1'b1;
3'b101 : y[5] = 1'b1;
3'b110 : y[6] = 1'b1;
3'b111 : y[7] = 1'b1;
default : y = 8'b0;
endcase
end 

endmodule 

/*  using boolean equations 
    change the output to wire type when using the below logic

    assign y[0] = ~a & ~b & ~c ;
    assign y[1] = ~a & ~b & c ;
    assign y[2] = ~a & b & ~c ;
    assign y[3] = ~a & b & c ;
    assign y[4] = a & ~b & ~c ;
    assign y[5] = a & ~b & c ;
    assign y[6] = a & b & ~c ;
    assign y[7] = a & b & c ;
    
*/