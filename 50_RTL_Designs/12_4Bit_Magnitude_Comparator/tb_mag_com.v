`timescale 1ns / 1ps

module tb_mag_com;

parameter WIDTH = 4;

reg [WIDTH-1:0] a;
reg [WIDTH-1:0] b;
wire gt , eq , lt;

reg expected_gt;
reg expected_eq;
reg expected_lt;
integer i , j;
integer errors;

mag_com #(
    .WIDTH(WIDTH)
) DUT (
    .a(a),
    .b(b),
    .gt(gt),
    .eq(eq),
    .lt(lt)
);

initial begin
    $dumpfile("mag_com.vcd");
    $dumpvars(0, tb_mag_com);

    errors = 0;

    for (i = 0 ; i < 2**WIDTH ; i = i + 1) begin
        for (j = 0 ; j < 2**WIDTH ; j = j + 1) begin
            a = i;
            b = j;


            expected_gt = (a > b);
            expected_eq = (a == b);
            expected_lt = (a < b);
            #10;

        if ((gt !== expected_gt) || (eq !== expected_eq) || (lt !== expected_lt)) begin
            $display("FAIL | a=%b b=%b | Actual=%b%b%b | Expected=%b%b%b",
                     a, b, gt, eq, lt, expected_gt, expected_eq, expected_lt);
            errors = errors + 1;
        end
        else begin
            $display("PASS | a=%b b=%b | gt=%b eq=%b lt=%b",
                     a, b, gt, eq, lt);
        end
        
        end
    end
    if (errors == 0)
        $display("PASS: All %0d test cases passed", 2**(2*WIDTH));
    else
        $display("FAIL: %0d test cases failed.", errors);

    $finish;
end

endmodule