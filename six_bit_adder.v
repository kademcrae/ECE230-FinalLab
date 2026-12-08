module six_bit_adder(
    input [5:0] a,
    input [5:0] b,
    output [5:0] sum
);
    wire [4:0] carry;

    full_adder bit0(
        .A(a[0]), 
        .B(b[0]), 
        .Cin(1'b0), 
        .Cout(carry[0]), 
        .Y(sum[0])
    );

    full_adder bit1(
        .A(a[1]), 
        .B(b[1]), 
        .Cin(carry[0]), 
        .Cout(carry[1]), 
        .Y(sum[1])
    );
    full_adder bit2(
        .A(a[2]), 
        .B(b[2]), 
        .Cin(carry[1]), 
        .Cout(carry[2]), 
        .Y(sum[2])
    );
    full_adder bit3(
        .A(a[3]), 
        .B(b[3]), 
        .Cin(carry[2]), 
        .Cout(carry[3]), 
        .Y(sum[3])
    );
    full_adder bit4(
        .A(a[4]), 
        .B(b[4]), 
        .Cin(carry[3]), 
        .Cout(carry[4]), 
        .Y(sum[4])
    );
    full_adder bit5(
        .A(a[5]), 
        .B(b[5]), 
        .Cin(carry[4]), 
        .Cout(), 
        .Y(sum[5])
    );
endmodule
