module priorityencoder8to3 (input a,b,c,d,e,f,g,h ,output reg y0,y1,y2);

always @(*) begin
casez({h,g,f,e,d,c,b,a}) 
8'b???????1 : {y2,y1,y0} = 3'b000;
8'b??????10 : {y2,y1,y0} = 3'b001;
8'b?????100 : {y2,y1,y0} = 3'b010;
8'b????1000 : {y2,y1,y0} = 3'b011;
8'b???10000 : {y2,y1,y0} = 3'b100;
8'b??100000 : {y2,y1,y0} = 3'b101;
8'b?1000000 : {y2,y1,y0} = 3'b110;
8'b10000000 : {y2,y1,y0} = 3'b111;
default : {y2,y1,y0} = 3'b000;
endcase
end

endmodule