`timescale 1ns / 1ps

module tb_decoder_2to4_with_en;

reg [1:0] I;
reg En;
wire [3:0] Y;

reg [3:0] expected;
integer i;
integer error;

decoder_2to4_with_en DUT (
    .I(I),
    .En(En),
    .Y(Y)
);

initial begin
    $dumpfile("decoder_2to4_with_en.vcd");
    $dumpvars(0, tb_decoder_2to4_with_en);

    error = 0;

    // Check all input combinations while the decoder is disabled.
    En = 0;
    for (i = 0; i < 4; i = i + 1) begin
        I = i;
        expected = 4'b0000;
        #10;

        if (Y === expected) begin
            $display("PASS: En=%b I=%b Y=%b", En, I, Y);
        end
        else begin
            $display("FAIL: En=%b I=%b Y=%b Expected=%b",
                     En, I, Y, expected);
            error = error + 1;
        end
    end

    // Check all decoded outputs while the decoder is enabled.
    En = 1;
    for (i = 0; i < 4; i = i + 1) begin
        I = i;
        expected = 4'b0001 << I;
        #10;

        if (Y === expected) begin
            $display("PASS: En=%b I=%b Y=%b", En, I, Y);
        end
        else begin
            $display("FAIL: En=%b I=%b Y=%b Expected=%b",
                     En, I, Y, expected);
            error = error + 1;
        end
    end

    if (error == 0) begin
        $display("PASS: All 8 test cases passed.");
    end
    else begin
        $display("FAIL: %0d test cases failed.", error);
    end

    $finish;
end

endmodule
