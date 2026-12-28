module dlatch (
    input d, 
    input en,
    output reg q
);

always @ (*) begin
    if (en) begin
        q = d;
    end
    
end
endmodule
