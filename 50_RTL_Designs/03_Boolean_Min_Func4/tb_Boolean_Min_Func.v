`timescale 1ns / 1ps

module tb_Boolean_Min_Func;

reg [3:0] in;
wire f;

integer i;
integer errors;
integer checked;
reg expected;

Boolean_Min_Func DUT (
    .in(in),
    .f(f)
);

initial begin 
    $dumpfile ("Boolean.vcd");
    $dumpvars (0, tb_Boolean_Min_Func);

    errors = 0;
    checked = 0;
    #5;

    for (i = 0 ; i < 16 ; i = i + 1) begin
        in = i;
        #5;

        // Skip the don't care 
        if ( i == 1 || i == 3 || i == 9) begin
            $display ("Minterms = %0d : Don't care (Skipped)", i);
        end

        else begin
            case (i)
                0, 2, 5, 7, 8, 10, 13, 15:
                    expected = 1'b1;

                4, 6, 11, 12, 14:
                    expected = 1'b0;
            endcase

            checked = checked + 1;

            if (f !== expected) begin
                $display ("FAIL: Input=%b, Expected=%b, Got=%b", in , expected, f);
                errors = errors + 1;
            end
        end
    end

if (errors == 0) begin
    $display ("Pass: All %0d specified cases passed", checked);
end

else begin
    $display ("Fail: Total errors = %0d", errors);
end
$finish;
end
endmodule 




