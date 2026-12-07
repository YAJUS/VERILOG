module xnor_gate (input a,b ,output y) ;

assign y = ~(a ^ b) ;   //other way is to use (~a&~b) | (a&b)

endmodule