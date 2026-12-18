module tb_FA_using_HA;
reg a, b, cin;
wire sum, cout;
integer i;
reg expected_sum;
reg expected_cout;
integer error;

full_adder DUT (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile ("FA_using_HA.vcd");
    $dumpvars (0, tb_FA_using_HA);

    expected_sum = 0;
    expected_cout = 0;
    error = 0;

    for (i = 0 ; i < 8 ; i = i + 1) begin
        {a, b, cin} = i[2:0];
        expected_sum = a ^ b ^ cin;
        expected_cout = (a & b) | (b & cin) | (a & cin);
        #10;

    if ((sum !== expected_sum) || (cout !== expected_cout)) begin
        $display("Fail: a=%b | b=%b | cin=%b | sum=%b | cout=%b | Expected_sum=%b | Expected_cout=%b", a , b , cin , sum , cout , expected_sum,  expected_cout);
        error = error + 1 ;
    end
    else begin
        $display ("Pass: a=%b | b=%b | cin=%b | sum=%b | cout=%b | Expected_sum=%b | Expected_cout=%b", a , b , cin , sum , cout , expected_sum,  expected_cout); end
 
end


if (error == 0) 
    $display("Pass: All casses passed");
else
    $display("Fail: %0d case failed", error);

     $finish;

end

endmodule