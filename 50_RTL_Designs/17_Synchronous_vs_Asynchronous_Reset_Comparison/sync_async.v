`timescale 1ns/1ps

module sync_async (
    input clk, rst,
    input d,
    output reg q_sync, 
    output reg q_async
);

always @ (posedge clk) begin
    if (rst) begin
        q_sync <= 1'b0;
    end

    else begin
        q_sync <= d;
    end
end
always @ (posedge clk or posedge rst) begin
    if (rst) begin
        q_async <= 1'b0;
    end
    else begin
        q_async <= d;
    end
end
endmodule 