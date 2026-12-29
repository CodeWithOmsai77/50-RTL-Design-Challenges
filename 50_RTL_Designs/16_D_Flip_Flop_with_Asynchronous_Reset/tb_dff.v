`timescale 1ns/1ps

module tb_dff;

reg clk, rst , d;
wire q;
reg expected;

dff DUT (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

initial begin
    clk = 0;
    forever #2 clk = ~clk;
end

always @(posedge clk or posedge rst) begin
    if (rst)
        expected <= 1'b0;
    else
        expected <= d;
end

always @(posedge clk or posedge rst) begin
    #1;
    if (q !== expected)
        $display("FAIL: D=%b | RST=%b | Q=%b | Expected=%b",
                 d, rst, q, expected);
    else
        $display("PASS: D=%b | RST=%b | Q=%b",
                 d, rst, q);
end

initial begin
    $dumpfile ("dff.vcd");
    $dumpvars (0, tb_dff);

    clk = 0;
    rst = 1;
    d = 0;
    d = 1;
    expected = 0;
    #3;
    rst = 0;
    repeat (6) begin
        @(negedge clk);
        d = $urandom_range(0,1);
    end

    // Asynchronous reset
    #1;
    rst = 1;
    #3;
    rst = 0;

    // More random data
    repeat (6) begin
        @(negedge clk);
        d = $urandom_range(0,1);
    end


    $finish;
end



endmodule 