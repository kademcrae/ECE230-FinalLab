//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state  //6-bits to represent the highest number 59
);

    wire [5:0] decremented;
    reg [5:0] next_state;

    six_bit_adder decrementer(
        .a(state), 
        .b(6'b111111), 
        .sum(decremented)
    );

    always @* begin
        if (load)
            next_state = load_value;
        else if (en && state != 6'd0)
            next_state = decremented;
        else
            next_state = state;
    end

    dff state_bits[5:0](
        .d(next_state), 
        .clk(clk), 
        .rst(rst), 
        .q(state)
    );
endmodule
