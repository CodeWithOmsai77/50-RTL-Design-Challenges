
`timescale 1ns/1ps

module tb_sync_async;

reg clk, rst, d;
wire q_sync, q_async;

reg expected_sync, expected_async;
reg seen_clk;

integer pass_count, fail_count;
integer i;

sync_async DUT (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q_sync(q_sync),
    .q_async(q_async)
);

// Clock period = 10 ns
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Synchronous reset reference model
always @(posedge clk) begin
    seen_clk <= 1'b1;

    if (rst)
        expected_sync <= 1'b0;
    else
        expected_sync <= d;
end

// Asynchronous reset reference model
always @(posedge clk or posedge rst) begin
    if (rst)
        expected_async <= 1'b0;
    else
        expected_async <= d;
end

// Automatic output checking
always @(posedge clk or posedge rst) begin
    #1;

    if (seen_clk) begin
        if ((q_sync === expected_sync) &&
            (q_async === expected_async)) begin

            pass_count = pass_count + 1;

            $display("PASS | T=%0t | RST=%b | D=%b | SYNC=%b | ASYNC=%b",
                     $time, rst, d, q_sync, q_async);
        end
        else begin
            fail_count = fail_count + 1;

            $display("FAIL | T=%0t | RST=%b | D=%b | SYNC=%b (Exp=%b) | ASYNC=%b (Exp=%b)",
                     $time, rst, d,
                     q_sync, expected_sync,
                     q_async, expected_async);
        end
    end
end

initial begin
    $dumpfile("sync_async.vcd");
    $dumpvars(0, tb_sync_async);

    pass_count = 0;
    fail_count = 0;
    seen_clk = 0;

    expected_sync = 1'bx;
    expected_async = 1'bx;

    rst = 1;
    d = 0;

    // Test 1: Normal data capture
    #12;
    rst = 0;

    @(negedge clk);
    d = 1;

    @(posedge clk);
    #2;

    // Test 2: Reset entirely between clock edges
    $display("\n--- TEST 2: Between-edge reset ---");

    rst = 1;
    #2;

    if (q_sync === 1'b1 &&
        q_async === 1'b0) begin

        pass_count = pass_count + 1;
        $display("PASS: Async cleared; Sync retained data");
    end
    else begin
        fail_count = fail_count + 1;
        $display("FAIL: Between-edge reset");
    end

    rst = 0;

    // Test 3: Reset spanning a clock edge
    $display("\n--- TEST 3: Reset across clock edge ---");

    @(negedge clk);
    rst = 1;

    @(posedge clk);
    #2;

    if (q_sync === 1'b0 &&
        q_async === 1'b0) begin

        pass_count = pass_count + 1;
        $display("PASS: Both registers cleared");
    end
    else begin
        fail_count = fail_count + 1;
        $display("FAIL: Reset across clock edge");
    end

    rst = 0;

    // Test 4: Alternating data
    $display("\n--- TEST 4: Data capture ---");

    for (i = 0; i < 8; i = i + 1) begin
        @(negedge clk);
        d = i[0];
    end

    @(posedge clk);
    #2;

    // Final summary
    $display("\n==============================");
    $display("     PROJECT 17 RESULTS");
    $display("==============================");
    $display("Total  : %0d", pass_count + fail_count);
    $display("Passed : %0d", pass_count);
    $display("Failed : %0d", fail_count);

    if (fail_count == 0)
        $display("ALL TESTS PASSED");
    else
        $display("VERIFICATION FAILED");

    $display("==============================");

    $finish;
end

endmodule
