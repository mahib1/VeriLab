module fa (
  input a, b, cin,
  output sum, cout
);
  assign {cout , sum} = a + b + cin;
endmodule


module main;
  reg[3:0] a, b;
  reg cin;
  wire[3:0] sum;
  wire[3:0] cout;

  integer i;
  integer j;

  fa f1(
    .a(a[0]),
    .b(b[0]),
    .cin(0),
    .sum(sum[0]),
    .cout(cout[0])
  );

  fa f2(
    .a(a[1]),
    .b(b[1]),
    .cin(cout[0]),
    .sum(sum[1]),
    .cout(cout[1])
  );

  fa f3(
    .a(a[2]),
    .b(b[2]),
    .cin(cout[1]),
    .sum(sum[2]),
    .cout(cout[2])
  );

  fa f4(
    .a(a[3]),
    .b(b[3]),
    .cin(cout[2]),
    .sum(sum[3]),
    .cout(cout[3])
  );

  integer f;
  integer exp;

  initial begin
    i = 0;
    j = 0;
    f = 0;
    exp = 0;

    #5
    a = 4'b0000;
    b = 4'b0000;

    $display("Beginning simulation loop!");

    for(i = 0; i < 16; i = i + 1) begin
      for(j = 0; j < 16; j = j + 1) begin
        
        a = i;
        b = j;
        exp = i + j;

        
        #10;  
        if ({cout[3], sum} !== exp) begin          
          $display("Test case failed: a = %d, b = %d, exp = %d, got = %d", 
                   a, b, exp, {cout[3], sum});
          f = 1;
        end
      end
    end
 
    if (f == 0) begin
      $display("--------------------------");
      $display("All Test Cases Passed");
      $display("--------------------------");
    end
    
    $finish;
  end

endmodule
