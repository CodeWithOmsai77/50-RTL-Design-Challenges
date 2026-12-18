module full_adder (
    input a, b, cin,
    output sum, cout
);

wire sum1, carry1, carry2;

half_adder H1 (
    .a(a), 
    .b(b), 
    .sum(sum1),
    .cout(carry1)
);

half_adder H2 (
    .a(sum1),
    .b(cin),
    .sum(sum),
    .cout(carry2)
);

assign cout = carry1 | carry2;

endmodule