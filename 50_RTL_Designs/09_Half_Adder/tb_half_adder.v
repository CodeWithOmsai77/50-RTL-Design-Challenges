module tb_half_adder;
reg a, b;
wire sum, cout;
integer i;
reg expected_sum;
reg expected_cout;
integer error;

half_adder DUT (
    .a(a),
    .b(b),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile ("half_adder.vcd");
    $dumpvars (0, tb_half_adder);

    expected_sum = 0;
    expected_cout = 0;
    error = 0;

    for (i = 0 ; i < 4 ; i++) begin
        {a, b} = i[1:0];
        expected_sum = a ^ b;
        expected_cout = a & b;
        #10;

    if ((sum !== expected_sum) || (cout !== expected_cout)) begin
        $display("Fail: a=%b | b=%b | sum=%b | cout=%b | Expected_sum=%b | Expected_cout=%b", a , b , sum , cout , expected_sum,  expected_cout);
        error = error + 1 ;
    end
    else begin
        $display ("Pass: a=%b | b=%b | sum=%b | cout=%b | Expected_sum=%b | Expected_cout=%b", a , b , sum , cout , expected_sum,  expected_cout); end
 
end


if (error == 0) 
    $display("Pass: All casses passed");
else
    $display("Fail: %0d case failed", error);

     $finish;

end

endmodule