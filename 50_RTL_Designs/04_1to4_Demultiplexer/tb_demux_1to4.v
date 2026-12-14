`timescale 1ns / 1ps

module tb_demux_1to4;

reg I;
reg [1:0] Sel;
wire [3:0] Y;

reg [3:0] expected;
integer errors;

demux_1to4 DUT (
    .I(I),
    .Sel(Sel),
    .Y(Y)
);

integer i;

initial begin
    $dumpfile("Demux.vcd");
    $dumpvars(0, tb_demux_1to4);

    errors = 0;
    expected = 0;

    I = 0;
    for (i = 0 ; i < 4 ; i = i + 1) begin
        Sel = i;
        #5;

        expected = 4'b0000;

        if (Y !== expected) begin
            $display ("Fail | I=%b Sel=%b Expected=%b Got=%b", I, Sel, expected, Y);
            errors = errors + 1;
        end

        else begin
            $display ("Pass | I=%b Sel=%b Y=%b", I, Sel, Y);
        end
    end


    I = 1;
    for (i = 0 ; i < 4 ; i = i + 1) begin
        Sel = i;
        #5;

        expected = 4'b0001 << Sel;

        if (Y !== expected) begin
            $display ("Fail | I=%b Sel=%b Expected=%b Got=%b", I, Sel, expected, Y);
            errors = errors + 1;
    end
    else begin
        $display ("Pass | I=%b Sel=%b Y=%b", I, Sel, Y);
    end
    end

    if (errors == 0) begin
        $display("All 8 Cases Passed");
    end
    else begin
        $display ("Fail: %0d cases are failed", errors);
    end

    $finish;

end

endmodule

