`timescale 1ns/1ps

module dff (
    input clk, rst, d ,
    output reg q
);

always @ (posedge clk or posedge rst) begin
    if (rst) begin
        q <= 1'b0;
    end

    else begin
        q <= d;
    end
end
endmodule 