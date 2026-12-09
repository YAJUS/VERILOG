module fullsubtractor (input a,b,c ,output d,bo) ;

assign d = a ^ b ^ c;
assign bo = (~a & b) | (b & c) | (~a & c);   //or use this {bo , d} = a - b - c

endmodule 