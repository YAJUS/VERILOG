module encoder4to2 (input a,b,c,d ,output reg y0,y1) ;

always @(*) begin
case({d,c,b,a})
4'b0001 : {y1,y0} = 2'b00;
4'b0010 : {y1,y0} = 2'b01;
4'b0100 : {y1,y0} = 2'b10;
4'b1000 : {y1,y0} = 2'b11;
default : {y1,y0} = 2'b00;
endcase
end 

endmodule

/* other way to do it 
    assign y0 = b | d ;
    assign y1 = c | d ;
*/

/* using if-else condition
    always @(*) begin
        if(a)
            {y1,y0} = 2'b00;
        else if(b)
            {y1,y0} = 2'b01;
        else if(c)
            {y1,y0} = 2'b10;
        else if(d)
            {y1,y0} = 2'b11;
        else 
            {y1,y0} = 2'b00;
    end
*/