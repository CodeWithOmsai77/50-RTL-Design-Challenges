`timescale 1ns/1ps

module tb_dlatch;

reg d;
reg en;
wire q;
reg expected;

dlatch DUT (
    .d(d),
    .en(en),
    .q(q)
);

task check;
    if (en) 
        expected = d;
    if (q === expected)
        $display("PASS: D=%b | en=%b | Q=%b", d, en, q);
    else
        $display("FAIL: D=%b | en=%b | Q=%b | expected=%b", d, en , q , expected);
endtask

integer i;
initial begin
    $dumpfile("dlatch.vcd");
    $dumpvars(0, tb_dlatch);


    en = 1 ; 
    d = 0;

    for (i = 0; i < 10; i = i + 1) begin
        d = ~d;
        #10;
        check();
        

    end

    en = 0;

    d = 0; #10; check();
    d = 1; #10; check();
    d = 0; #10; check();
    d = 1; #10; check();

    $finish;
end

endmodule