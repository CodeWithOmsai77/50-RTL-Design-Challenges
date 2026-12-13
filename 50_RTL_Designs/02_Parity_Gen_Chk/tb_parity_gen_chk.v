
`timescale 1ns / 1ps

module tb_parity_gen_chk;

reg [7:0] data;
wire parity_bit;

reg [8:0] rx;
wire error;

integer i;
integer bit1, bit2;
integer errors;

parity_gen u_gen (
    .data(data), .parity_bit(parity_bit)
);

parity_chk u_chk (
    .rx(rx), .error(error)
);

initial begin
    $dumpfile("parity.vcd");
    $dumpvars(0, tb_parity_gen_chk);
    errors = 0;

    // 1. Generator: 256 inputs
    for (i = 0; i < 256; i = i + 1) begin
        data = i;
        #5;

        if (parity_bit !== ($countones(data) % 2)) begin
            $display("FAIL: Generator data=%h", data);
            errors = errors + 1;
        end
    end

    if (errors == 0)
        $display("1. 256 generator cases passed");
    else
        $display("1. Generator test failed");


    // 2. Checker: 512 inputs
    for (i = 0; i < 512; i = i + 1) begin
        rx = i;
        #5;

        if (error !== ($countones(rx) % 2)) begin
            $display("FAIL: Checker rx=%b", rx);
            errors = errors + 1;
        end
    end

    if (errors == 0)
        $display("2. 512 checker cases passed");
    else
        $display("2. Checker test failed");

    // 3. Random 50 data with bit flips
    for (i = 0; i < 50; i = i + 1) begin
        data = $random;
        #5;
        rx = {data, parity_bit};

        if (error !== 1'b0) begin
            $display("FAIL: Valid parity word detected as error");
            errors = errors + 1;
        end

        bit1 = $unsigned($random) % 9;
        rx[bit1] = ~rx[bit1];
        #5;

        if (error !== 1'b1) begin
            $display("FAIL: Single-bit error not detected");
            errors = errors + 1;
        end

        bit2 = (bit1 + 1) % 9;
        rx[bit2] = ~rx[bit2];
        #5;

        if (error !== 1'b0) begin
            $display("FAIL: Unexpected result after two-bit flip");
            errors = errors + 1;
        end
    end

    if (errors == 0)
        $display("3. All random cases passed");
    else
        $display("3. Random tests failed");

    if (errors == 0)
        $display("PASS: All tests completed successfully");
    else
        $display("FAIL: Total errors = %0d", errors);

    $finish;
end

endmodule
