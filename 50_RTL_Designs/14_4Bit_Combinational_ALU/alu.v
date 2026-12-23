module alu (
    input [3:0] A,
    input [3:0] B,
    input [2:0] op,
    output reg [3:0] result,
    output reg Cout,
    output reg zero,
    output neg
);

always @ (*) begin 
    case (op) 
        3'b000 : {Cout, result} = A + B;
        3'b001 : {Cout, result} = {1'b0, A} + {1'b0, ~B} + 5'd1;
        3'b010 : begin 
            result = A & B ; Cout = 1'b0;
        end
        3'b011 : begin 
            result = A | B ; Cout = 1'b0;
        end
        3'b100 : begin
            result = A ^ B ; Cout = 1'b0;
        end
        3'b101 : begin 
            result = ~A ; Cout = 1'b0;
        end
        3'b110 : begin 
            result = A ; Cout = 1'b0;
        end
        3'b111 : begin
            result = B ; Cout = 1'b0;
        end
        default : begin
            result = 4'b0000 ; Cout = 1'b0;
        end
    endcase
end

always @ (*) begin
    if (result == 4'b0)
        zero = 1;
    else 
        zero = 0;
    end

    assign neg = result[3];


endmodule
