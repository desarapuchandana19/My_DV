bit a=1'b1;
  initial begin
   #5 a=1'b0;
    $monitor("time=%0t,value=%b",$time,a);
    #10 a=1'b1;
    #2 a=1'b0;
    #5 a=1'b1;
  end
endmodule