module priorityencoder4to2 (input a,b,c,d ,output reg y0,y1) ;

always@(*) begin
casez({d,c,b,a})
4'b???1 : {y1,y0} = 2'b00;
4'b??10 : {y1,y0} = 2'b01;
4'b?100 : {y1,y0} = 2'b10;
4'b1000 : {y1,y0} = 2'b11;
default : {y1,y0} = 2'b00;
endcase
end

endmodule