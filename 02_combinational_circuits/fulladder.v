module fulladder (input a,b,cin ,output sum,carry) ;

assign sum = a ^ b ^ cin ;
assign carry = (a & b) | (b & cin) | (a & cin) ;    //we can even use [carry,sum] = a + b + cin

endmodule 