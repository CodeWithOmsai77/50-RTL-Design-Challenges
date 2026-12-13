module parity_chk (
    input [8:0] rx,
    output error
);

assign error = ^rx;

endmodule