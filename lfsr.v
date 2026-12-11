`timescale 1ns/1ps

module lfsr (
    input wire clk,
    input wire reset,
    output reg [7:0] random_out
);

    wire feedback;

    // XOR feedback network: P(x) = x^8 + x^6 + x^5 + x^4 + 1
    assign feedback = random_out[7] ^
                      random_out[5] ^
                      random_out[4] ^
                      random_out[3];

    // 8-bit LFSR operation
    always @(posedge clk or posedge reset) begin
        if (reset)
            random_out <= 8'b00000001;
        else
            random_out <= {random_out[6:0], feedback};
    end

endmodule
