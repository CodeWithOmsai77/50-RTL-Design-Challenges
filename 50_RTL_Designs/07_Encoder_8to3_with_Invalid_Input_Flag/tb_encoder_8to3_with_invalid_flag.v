
`timescale 1ns / 1ps

module tb_encoder_8to3_with_invalid_flag;

reg [7:0] d;
wire [2:0] Y;
wire invalid;

reg [2:0] expected_y;
reg expected_invalid;

integer i;
integer j;
integer count;
integer valid_count;
integer invalid_count;
integer errors;

encoder_8to3_with_invalid_flag DUT (
    .d(d),
    .Y(Y),
    .invalid(invalid)
);

initial begin
    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, tb_encoder_8to3_with_invalid_flag);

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
        if (count == 1) begin
            expected_invalid = 1'b0;
            valid_count = valid_count + 1;
        end
        else begin
            expected_invalid = 1'b1;
            expected_y = 3'b000;
            invalid_count = invalid_count + 1;
        end

        #1;

        // Compare actual and expected outputs
        if ((Y !== expected_y) ||
            (invalid !== expected_invalid)) begin

            $display("FAIL: d=%b | Y=%b Expected_y=%b | invalid=%b Expected_invalid=%b",
                     d, Y, expected_y, invalid, expected_invalid);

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
