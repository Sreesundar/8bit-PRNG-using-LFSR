`timescale 1ns/1ps

module lfsr_tb;

    reg clk;
    reg reset;
    wire [7:0] random_out;

    reg [255:0] seen;
    integer i;
    integer errors;

    lfsr DUT (
        .clk(clk),
        .reset(reset),
        .random_out(random_out)
    );

    // 100 MHz Clock generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("lfsr_wave.vcd");
        $dumpvars(0, lfsr_tb);

        errors = 0;
        seen   = 0;

        // Apply reset
        reset = 1;
        #12;

        if (random_out !== 8'h01) begin
            $display("ERROR: Incorrect initial seed");
            errors = errors + 1;
        end

        reset = 0;

        // Include initial seed in scoreboard
        seen[8'h01] = 1'b1;

        $display("--------------------------------");
        $display("       8-BIT LFSR PRNG TEST      ");
        $display("--------------------------------");

        // Verify 255-state sequence
        for (i = 1; i <= 255; i = i + 1) begin
            @(posedge clk);
            #1;

            $display("Cycle %0d : Random Output = %b", i, random_out);

            if (random_out == 8'h00) begin
                $display("ERROR: Zero state detected");
                errors = errors + 1;
            end

            if (i < 255) begin
                if (seen[random_out]) begin
                    $display("ERROR: Repeated state at cycle %0d", i);
                    errors = errors + 1;
                end
                else begin
                    seen[random_out] = 1'b1;
                end
            end
            else begin
                if (random_out !== 8'h01) begin
                    $display("ERROR: Sequence did not repeat correctly");
                    errors = errors + 1;
                end
            end
        end

        $display("--------------------------------");
        if (errors == 0)
            $display("PASS: ALL 255 NON-ZERO STATES VERIFIED!");
        else
            $display("FAIL: %0d ERRORS FOUND", errors);
        $display("--------------------------------");

        $finish;
    end

endmodule
