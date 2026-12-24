`timescale 1ns / 1ps

module tb_mux_2to1;
reg A, B, S;
wire Y;

mux_2to1 Dut (
    .A(A), .B(B), .S(S), .Y(Y)
);

initial begin 
    $dumpfile ("2to1mux.vcd");
    $dumpvars (0, tb_mux_2to1);


    // Apply test inputs
    A = 0; B = 0; S = 0; #10;
    A = 0; B = 0; S = 1; #10;
    A = 0; B = 1; S = 0; #10;
    A = 0; B = 1; S = 1; #10;
    A = 1; B = 0; S = 0; #10;
    A = 1; B = 0; S = 1; #10;
    A = 1; B = 1; S = 0; #10;
    A = 1; B = 1; S = 1; #10;
    $finish;
end 
initial begin 
    $monitor("Time = %0t | S = %b, A = %b, B = %b -> Y = %b", $time, S, A, B, Y);
    end


endmodule 
