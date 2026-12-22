`timescale 1ns / 1ps

module tb_addsub;

parameter WIDTH = 8;

reg signed [WIDTH-1:0] a;
reg signed [WIDTH-1:0] b;
reg sub;
wire signed [WIDTH-1:0] result;
wire ovf;


reg signed [WIDTH-1:0] expected_result;
reg expected_ovf;
integer full_result;
integer i;
integer j;
integer errors;
integer passed;


// 5. Instantiate DUT
addsub #(
    .WIDTH(WIDTH)
) DUT (
    .a(a),
    .b(b),
    .sub(sub),
    .result(result),
    .ovf(ovf)
);

initial begin

    // 6. Waveform generation
    $dumpfile("addsub.vcd");
    $dumpvars(0, tb_addsub);

    // 7. Initialize counters
    errors = 0;
    passed = 0;

    sub = 0;
    for (i = 0; i < 2**WIDTH ; i = i + 1) begin
        for (j = 0 ; j < 2**WIDTH ; j = j + 1) begin 

        a = i;
        b = j;

        full_result = a + b;
        expected_result = full_result;
        expected_ovf = (full_result > 127) || (full_result < -128);
        #10;


        if ((result !== expected_result) || (ovf !== expected_ovf)) begin
            //$display("FAIL: a=%b | b=%b | result=%b | ovf=%b | Expected_res=%b | Expected_ovf=%b", a , b , result , ovf , expected_result , expected_ovf);
            errors = errors + 1;
        end
        else begin
            passed = passed + 1;  

            if (i == 0 && j < 20)
                $display ("PASS: sub=%b | a=%0d | b=%0d | result=%0d | ovf=%b",sub, a, b, result, ovf);
        end
    end
        end

        sub = 1;
        for (i = 0; i < 2**WIDTH ; i = i + 1) begin
        for (j = 0 ; j < 2**WIDTH ; j = j + 1) begin 

        a = i;
        b = j;

        full_result = a - b;
        expected_result = full_result;
        expected_ovf = (full_result > 127) || (full_result < -128);
        #10;

        // D. Compare actual and expected

        if ((result !== expected_result) || (ovf !== expected_ovf)) begin
            //$display("FAIL: a=%b | b=%b | result=%b | ovf=%b | Expected_res=%b | Expected_ovf=%b", a , b , result , ovf , expected_result , expected_ovf);
            errors = errors + 1;
        end
        else begin
            passed = passed + 1;

            if (i == 0 && j < 20)
                $display ("PASS: sub=%b | a=%0d | b=%0d | result=%0d | ovf=%b",sub, a, b, result, ovf);
        end
        end
    end

    // 9. Print final summary
    $display("Total Cases : %0d", passed + errors);
    $display("Passed      : %0d", passed);
    $display("Failed      : %0d", errors);

    if (errors == 0)
        $display("ALL TEST CASES PASSED");
    else
        $display("TEST FAILED");

    // 10. End simulation
    $finish;
end
endmodule