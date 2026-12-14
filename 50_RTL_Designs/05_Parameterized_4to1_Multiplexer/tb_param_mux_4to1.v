`timescale 1ns / 1ps

module tb_param_mux_4to1;

parameter WIDTH = 8;

reg [WIDTH-1:0] in0;
reg [WIDTH-1:0] in1;
reg [WIDTH-1:0] in2;
reg [WIDTH-1:0] in3;
reg [1:0] Sel;
wire [WIDTH-1:0] Y;

reg [WIDTH-1:0] expected;
integer i;
integer errors;

param_mux_4to1 #(
    .WIDTH(WIDTH)
) DUT (
    .in0(in0),
    .in1(in1),
    .in2(in2),
    .in3(in3),
    .Sel(Sel),
    .Y(Y)
);

initial begin
    $dumpfile("param_mux_4to1.vcd");
    $dumpvars(0, tb_param_mux_4to1);

    errors = 0;

    in0 = 8'b10101010;
    in1 = 8'b11110000;
    in2 = 8'b00001111;
    in3 = 8'b11001100;

    for (i = 0; i < 4; i = i + 1) begin
        Sel = i;
        #10;

        case (Sel)
            2'b00: expected = in0;
            2'b01: expected = in1;
            2'b10: expected = in2;
            2'b11: expected = in3;
        endcase

        if (Y !== expected) begin
            $display("FAIL | Sel=%b Expected=%b Actual=%b",
                     Sel, expected, Y);
            errors = errors + 1;
        end
        else begin
            $display("PASS | Sel=%b Expected=%b Actual=%b",
                     Sel, expected, Y);
        end
    end

    if (errors == 0)
        $display("PASS: All 4 select cases passed for WIDTH=%0d.", WIDTH);
    else
        $display("FAIL: %0d test cases failed for WIDTH=%0d.", errors, WIDTH);

    $finish;
end

endmodule
