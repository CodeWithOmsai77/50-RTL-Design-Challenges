
`timescale 1ns / 1ps

module tb_pri_enc;

reg [7:0] d;
wire [2:0] Y;
wire valid;

reg [2:0] expected_y;
reg expected_valid;

integer i;
integer j;
integer count;
integer valid_count;
integer invalid_count;
integer errors;

pri_enc DUT (
    .d(d),
    .Y(Y),
    .valid(valid)
);

initial begin
    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, tb_pri_enc);

    errors = 0;
    valid_count = 0;
    invalid_count = 0;

    for (i = 0; i < 256; i = i + 1) begin

        d = i;
        count = 0;
        expected_y = 3'b000;

        // Independent reference model
        for (j = 0; j < 8; j = j + 1) begin
            if (d[j]) begin
                count = count + 1;
                expected_y = j;
            end
        end

        // Determine expected validity
        if (count > 0) begin
            expected_valid = 1'b1;
            valid_count = valid_count + 1;
        end
        else begin
            expected_valid = 1'b0;
            expected_y = 3'b000;
            invalid_count = invalid_count + 1;
        end

        #1;

        // Compare actual and expected outputs
        if ((Y !== expected_y) ||
            (valid !== expected_valid)) begin

            $display("FAIL: d=%b | Y=%b Expected_y=%b | valid=%b Expected_valid=%b",
                     d, Y, expected_y, valid, expected_valid);

            errors = errors + 1;
        end

    end

    $display("Total patterns : 256");
    $display("Valid patterns : %0d", valid_count);
    $display("Invalid patterns: %0d", invalid_count);
    $display("Total errors   : %0d", errors);

    if (errors == 0)
        $display("PASS: All 256 test cases passed.");
    else
        $display("FAIL: Testbench detected errors.");

    $finish;
end

endmodule