module addsub #(
    parameter WIDTH = 8
)(
    input signed [WIDTH-1:0] a,
    input signed [WIDTH-1:0] b,
    input sub,
    output reg signed [WIDTH-1:0] result,
    output ovf
);

wire [WIDTH-1:0] modified_b;

// Arithmetic logic
always @(*) begin
if (sub == 0) begin
    result = a + b;
end
else begin
    result = a + ~b + 1'b1;
end
end


// signed overflow
assign ovf = (sub == 0) ?
    (((a >= 0) && (b >= 0) && (result < 0)) ||
     ((a < 0)  && (b < 0)  && (result >= 0))) :
    (((a >= 0) && (b < 0)  && (result < 0)) ||
     ((a < 0)  && (b >= 0) && (result >= 0)));


endmodule
