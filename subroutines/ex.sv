module test;
  int total;
  task add(input int a,b,output int c);
    c=a+b;
  endtask
  initial
    begin
      add(10,20,total);
      $display("total_value=%0d",total);
    end
endmodule     

module test;
  function int maxmum(input int a,b);
    if(a>b)
      return a;
    else
      return b;
  endfunction
  initial
    begin
      $display("%0d",maxmum(10,20));
    end
endmodule      

/*module test;
  function int mul(input int a,b);
    return a*b;
  endfunction
  
  function int exponent();
    return mul(2,3);
  endfunction
  
  initial
    begin
      $display("exponent=%0d",exponent());
    end
endmodule   */

/*module test;
  int value;
  function int sub(input int a,b,output int c);
    c=a-b;
    return c;
  endfunction
  
  task display();
    $display("subtracted value:%0d",sub(19,6,value));
  endtask
  
  initial
    begin
      display();
    end
endmodule    */  

/*module test;
  logic [3:0]a;
  int b;
  
  task write(logic [3:0]x);
    b=^x;
    $display("write value is %0d",b);
  endtask
  
  function logic read();
    b=^a;
    return b;
  endfunction
  
  initial
    begin
      a=4'b1001;
      write(4'b1101);
      $display("Read value is %0b",read());
    end
endmodule     */

/*module test;
//  int a;
//  int count;
  function int counter();
    int count;
    count++;
    return count;
  endfunction
  
  function automatic int decrement();
    int a;
    a--;
    return a;
  endfunction
  
  initial
    begin
      $display("%0d",counter());
      $display("%0d",counter());
      $display("%0d",decrement());
      $display("%0d",decrement());
    end
endmodule   */ 

/*module test;
  int sum;
  task add(input int a,b,output int c);
    c=a+b;
    $display("c value is %d",c);
  endtask
  
  function void print();
    add(5,6,sum);
  endfunction
  
  initial
    begin
      print();
    end
endmodule      */

/*module test;
  task show();
    fork
    #15;
    $display("%0t:THIS IS TASK SHOW",$time);
    join_none
  endtask
  
  function void display();
    show();
  endfunction
  
  initial
    begin
      #10 $display("%0t:THIS IS INITIAL BLOCK",$time);
      #5;
      show();
      #25 $display("%0t:THIS IS AFTER DELAY",$time);
      display();
    end
endmodule    */

/////////////////// FUNCTION STATIC ///////////////////////
/*class A;
  int a;
  function static int increment();
    int count;
    count++;
    return count;
  endfunction
  
  task static decrement();
    int b;
    b--;
    $display("DECREMENT:%0d",b);
  endtask
endclass

module test;
  A a1;
  initial
    begin
      a1=new();
      $display("INCREMENT:%0d",a1.increment());
      $display("INCREMENT:%0d",a1.increment());
      a1.decrement();
      a1.decrement();
    end
endmodule      */      

/*module test;
  function int add(input int a,b);
    return a*b;
  endfunction
  initial
    begin
      $display("ADDITION:%0d",add(add(2,3),add(2,3)));
    end
endmodule      */

/////////////////////RECURSIVE FUNCTIONS//////////////////////////

/*module test;
  function automatic int factorial(input int n);
    if(n<=1)
      return 1;
    else
      return n * factorial(n-1);
  endfunction
  initial
    begin
      $display("value is %0d",factorial(3));
      $display("value is %0d",factorial(4));
    end
endmodule    */

/*module test;
  function automatic int factorial(input int n);
    int temp;
  if(n<=1)
    return 1;
      temp=factorial(n-1);
      return n*temp;
  endfunction
  initial
    begin
      $display("value is %0d",factorial(3));
    end
endmodule       */

/*module test;
  function int add(bit[3:0]a=5);
    int total_sum=0;
    total_sum=a++;
    return total_sum;
  endfunction
  initial
    begin
    fork
      $display("%0d",add());
      #5 $display("%0t:%0d",$time,add());
      $display("%0d",add());
    join_none
    end
endmodule        */ 

////////////////// STATIC FUNCTION ////////////////////
/*
class packet;
   static int a;
//   static  int b=10;
//  static int c;
  static function int display();
//    int a;
    a++;
    $display("a=%0d",a);
  endfunction
  
  automatic task show();
    static int b=10;
    b--;
    $display("b value is %d",b);
  endtask
  
  automatic function print();
    static int c;
    c++;
    $display("c=%0d",c);
  endfunction
endclass

module test;
   packet p1;
  initial
    begin
       p1=new();
//       $display("VALUE:%0d",p1.display());
//       $display("VALUE:%0d",p1.display());
//       p1.show();
       p1.show();
      p1.show();
      p1.show();
      packet::display();
      packet::display();
      p1.print();
      p1.print();
//       packet::show();
//       packet::show();
//       packet::show();
    end
endmodule   */

/*module test;
  function static void increment(int a);
    a++;
    $display("A:%0d",a);
  endfunction
  
  task static decrement(int b);
    #10;
    b--;
    $display("%0t B:%0d",$time,b);
  endtask
  initial
    begin
      fork
      increment(1);
      increment(1);
      decrement(10);
      decrement(10);
      join
    end
endmodule           */

////////////////////// 06-08-2026 //////////////////////////
/////////// FUNCTION RETURN TYPE DYNAMIC ARRAY, QUEUE, ASSOCIATIVE///////////////

/*module test;
  typedef int da[];
  function da array1(int x);
    array1=new[x];
    foreach(array1[i])
      begin
        array1[i]=i+10;
      end
  endfunction
  initial
    begin
      da my_array,my_arr;
      my_array=array1(10);
      my_arr=array1(5);
      
      foreach(my_array[i])
        begin
          $display("my_array[%0d]=%0d",i,my_array[i]);
        end
      foreach(my_arr[i])
        begin
          $display("my_array[%0d]=%0d",i,my_array[i]);
        end
    end
endmodule           */

/*module test;
  typedef int a[];
  a a1,a2;
  
  function a dyn_arr(int x);
    a arr;
    arr=new[x];
    foreach(arr[i])
      arr[i]=i+5;
    return arr;
  endfunction
  
  initial
    begin
      a1=dyn_arr(5);
      a2=dyn_arr(10);
      
      foreach(a1[i])
        begin
          $display("DYN ARR:%0d",i,a1[i]);
        end
      foreach(a2[i])
        begin
          $display("DYN ARR:%0d",i,a2[i]);
        end
    end
endmodule       */

/*module test;
  typedef int q[$];
  q q1,q2;
  function q my_q1();
    q queue1;
    queue1.push_back(10);
    queue1.push_back(12);
    queue1.push_front(18);
    return queue1;
  endfunction
  
  function q my_q2();
    q queue2;
    queue2.push_front(14);
    queue2.push_back(23);
    queue2.pop_back();
    queue2.push_back(25);
    return queue2;
  endfunction
  
  initial
    begin
      q1=my_q1();
      q2=my_q2();
      foreach(q1[i])
        begin
          $display("QUEUE1:%0d",i,q1[i]);
        end
      foreach(q2[i])
        begin
          $display("QUEUE2:%0d",i,q2[i]);
        end
      $display("QUEUE1:%p",q1);
      $display("QUEUE2:%p",q2);
    end
endmodule        */  

/*class packet;
  typedef int da[];
  da d1;
  function da my_array(int x);
    d1=new[x];
    foreach(d1[i])
      begin
	d1[i]=i*3;
      end
//      return d1;
  endfunction
endclass

module test;
  packet p1;
  initial
    begin
      p1=new();
      void'(p1.my_array(5));
      foreach(p1.d1[i])
        begin
          $display("PACKET[%0d]=%0d",i,p1.d1[i]);
        end
//     $display("ARRAY:%p",p1.my_array(3));
    end
endmodule           */

/*module test;
  typedef int AA[int];
  AA a1;
  function AA my_arr();
    AA arr;
    arr[0]=10;
    arr[1]=20;
    arr[2]=30;
    foreach(arr[i])
      begin
        arr[i]=i*5;
      end
    return arr;
  endfunction
  initial
    begin
      a1=my_arr();
      foreach(a1[i])
        begin
          $display("ARRAY:%0d",i,a1[i]);
        end
    end
endmodule           */

module halfadder(
	input a,b,ouput sum,carry);
	assign sum=a^b;
	assign carry=a&b;
endmodule


	
