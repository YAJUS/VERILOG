module comparator2bit (input [1:0] a,b ,output eq,gt,lt) ;

assign eq = (a == b) ;
assign gt = (a > b) ;
assign lt = (a < b) ;

endmodule

// for high bit comparision change the size of the input variables

/* using if-else condition statement
    always @(*) begin
        {eq,gt,lt} = 3'b000;
        if(a == b) 
            eq = 1'b1 ;
        else if(a > b)
            gt = 1'b1;
        else 
            lt = 1'b1 ;
    end
*/