module MUX4x1 (input a,b,c,d,s1,s2 ,output reg y) ;

always @(*) begin
case({s1,s2}) 
2'b00 : y = a;
2'b01 : y = b;
2'b10 : y = c;
2'b11 : y = d;
default : y = 1'b0;
endcase 
end

endmodule

/*  using trenary operator
    y = (s1) ? ((s2) ? d : b) : ((s2) ? c : a) ;
*/

/* using if-else condition
    always @(*) begin
        if(s1==1'b1 && s2==1'b1)
            y = d;
        else if(s1==1'b0 && s2==1'b1)
            y = c;
        else if(s1==1'b0 && s2==1'b0)
            y = b;
        else
            y = a;
    end
        
*/