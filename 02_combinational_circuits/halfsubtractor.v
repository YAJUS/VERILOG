module halfsubtractor (input a,b ,output d,bo) ;

assign d = a ^ b;
assign bo = ~a & b; //other way is to use [bo , d] = a - b

endmodule 