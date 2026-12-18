module tb_FA_using_HA;
reg [3:0] a, b;
reg cin;

wire[3:0] sum;
wire cout;

integer i , j , k;
reg [4:0] expected;
integer pass_count, fail_count;

RAC DUT (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $dumpfile ("RAC_using_FA.vcd");
    $dumpvars (0, tb_FA_using_HA);

    expected = 0;
    pass_count = 0;
    fail_count = 0;

    for (i = 0 ; i < 16 ; i = i + 1) begin
        for (j = 0 ; j < 16 ; j = j + 1) begin
            for (k = 0 ; k < 2 ; k = k + 1) begin
                a = i;
                b = j;
                cin = k;

                expected = {1'b0, a} + {1'b0, b} + cin;
        #10;

    if ({cout, sum} === expected) begin
        pass_count = pass_count + 1;
    end
    else begin
        fail_count = fail_count + 1;
        $display("FAIL: A=%b B=%b Cin=%b | Expected=%b | Actual=%b", a, b, cin, expected, {cout, sum});
    end
            end
        end
    end


    $display ("Total cases:%0d", pass_count + fail_count);
    $display ("Passed:%0d", pass_count);
    $display ("Failed:%0d", fail_count);

if (fail_count == 0) 
    $display("Pass: All casses passed");
else
    $display("Fail: %0d case failed", fail_count);

     $finish;

end

endmodule