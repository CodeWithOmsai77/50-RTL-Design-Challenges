`timescale 1ns / 1ps

module tb_alu;

reg [3:0] A, B;
reg [2:0] op;
wire [3:0] result;
wire Cout;
wire zero;
wire neg;

reg [4:0] expected_full;
reg [3:0] expected_result;
reg expected_cout;
reg expected_zero;
reg expected_neg;
integer i;
integer j;
integer k;
integer errors;
integer passed;

// 5. Instantiate DUT

alu DUT (
    .A(A),
    .B(B),
    .op(op),
    .result(result),
    .Cout(Cout),
    .zero(zero),
    .neg(neg)
    );


    always @ (*) begin 
        expected_full   = 5'd0;
        expected_result = 4'd0;
        expected_cout   = 1'b0; 

        case (op)
            3'b000: begin // ADD
                expected_full   = {1'b0, A} + {1'b0, B};
                expected_result = expected_full[3:0];
                expected_cout   = expected_full[4];
            end
            3'b001: begin // SUB
                expected_result = A - B;
                expected_cout   = (A >= B);
            end
            3'b010: expected_result = A & B; // AND
            3'b011: expected_result = A | B; // OR
            3'b100: expected_result = A ^ B; // XOR
            3'b101: expected_result = ~A;    // NOT A
            3'b110: expected_result = A;     // PASS A
            3'b111: expected_result = B;     // PASS B
        endcase

        expected_zero = (expected_result == 4'd0);
        expected_neg  = expected_result[3];
    end

initial begin

    // 6. Waveform generation
    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);

    // 7. Initialize counters
    errors = 0;
    passed = 0;

    // 8. Test case loop
    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 8; k = k + 1) begin
                A = i;
                B = j;
                op = k;
                #10;

        // D. Compare actual and expected
        if ((Cout !== expected_cout) || (zero !== expected_zero) || (neg !== expected_neg) || (result !== expected_result)) begin
            errors = errors + 1;
            $display("FAIL: a=%b | b=%b | op=%b | result=%b | Cout=%b | zero=%b | neg=%b | expected_zero=%b |expected_neg=%b ", A , B , op , result , Cout , zero , neg , expected_neg , expected_zero);
        end
        else begin
            passed = passed + 1;
            $display("PASS: a=%b | b=%b | op=%b | result=%b | cout=%b| zero=%b | neg=%b | expected_zero=%b |expected_neg=%b expected_result=%b | expected_cout=%b", A , B , op , result , Cout , zero , neg , expected_zero , expected_neg , expected_result , expected_cout);
        end


            end
        end
    end
    
    // 9. Print final summary
    $display("Total Cases : %0d", passed + errors);
    $display("Passed      : %0d", passed);
    $display("Failed      : %0d", errors);

    if (errors == 0)
        $display("ALL TEST CASES PASSED");
    else
        $display("TEST FAILED");

    // 10. End simulation
    $finish;

end
endmodule