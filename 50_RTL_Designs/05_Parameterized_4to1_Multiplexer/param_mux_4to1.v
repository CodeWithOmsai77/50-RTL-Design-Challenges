module param_mux_4to1 #(
    parameter WIDTH = 8
) (
    input [WIDTH-1:0] in0,
    input [WIDTH-1:0] in1,
    input [WIDTH-1:0] in2,
    input [WIDTH-1:0] in3,
    input [1:0] Sel,
    output reg [WIDTH-1:0] Y
);

always @(*) begin
    case (Sel)
        2'b00: Y = in0;
        2'b01: Y = in1;
        2'b10: Y = in2;
        2'b11: Y = in3;
        default: Y = {WIDTH{1'b0}};
    endcase
end

endmodule
