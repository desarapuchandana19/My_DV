module ha;
input a,b;
output sum,carry;
assign sum=a^b;
assign carry=a&b;
endmodule

module ha_tb();
endmodule

module fulladder;
input a,b,c;
output sum,cout;
assign sum=a^b^c;
assign cout=(a&b)|(b&c)|(c&a);
endmodule


