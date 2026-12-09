module halfadder (input a,b ,output sum,carry) ;
 
assign sum = a ^ b ;
assign carry = a & b ;  //we can even use this [carry,sum] = a + b 

endmodule