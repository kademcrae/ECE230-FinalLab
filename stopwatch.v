//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] incremented;
    reg [5:0] next_state;

    six_bit_adder incrementer(
        .a(state), 
        .b(6'b000001), 
        .sum(incremented)
    );

    always @* begin
        if (!en)
            next_state = state;
        else if (state == 6'd59)
            next_state = 6'd0;
        else
            next_state = incremented;
    end

    dff state_bits[5:0](
        .d(next_state), 
        .clk(clk), 
        .rst(rst), 
        .q(state)
    );
endmodule
