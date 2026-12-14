module tb_decoder_2to4_with_en;
reg [1:0] I;
reg En;
wire [3:0] Y;

reg [3:0] expected;
integer i;
integer error;

decoder_2to4_with_en DUT(
    .I(I),
    .En(En),
    .Y(Y)
);

initial begin 
    $dumpfile("decoder_2to4_with_en.vcd");
    $dumpvars(0, tb_decoder_2to4_with_en);

    error = 0;

    En = 0;
    for (i = 0 ; i < 4 ; i++) begin 
        I = i;
        expected = 4'b0000;
        #10;
          if (Y === expected) begin
            $display("PASS: En=%b I=%b Y=%b", En, I, Y);
          end
        else begin
            $display("FAIL: En=%b I=%b Y=%b Expected=%b",
                     En, I, Y, expected);
            error = error + 1;
        end
    end

    En = 1;
    for (i = 0 ; i < 4 ; i++) begin
        I = i;
        expected = 4'b0001 << I;
        #10;
          if (Y === expected) begin
            $display("PASS: En=%b I=%b Y=%b", En, I, Y);
          end
        else begin
            $display("FAIL: En=%b I=%b Y=%b Expected=%b",
                     En, I, Y, expected);
            error = error + 1;
        end
    end
    if (error == 0) begin
        $display("Pass: All the cases passed");
    end
    else begin
        $display("Fail: 0%d test is fail", error);
    end
    $finish;
end
endmodule