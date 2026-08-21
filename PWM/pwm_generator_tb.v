`timescale 1ns/1ps

module pwm_generator_tb;

    parameter RESOLUTION = 8;

    reg clk;
    reg reset;
    reg [RESOLUTION-1:0] duty_cycle;
    wire pwm_out;

    pwm_generator #(
        .RESOLUTION(RESOLUTION)
    ) uut (
        .clk(clk),
        .reset(reset),
        .duty_cycle(duty_cycle),
        .pwm_out(pwm_out)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    initial begin
        // Create waveform file
        $dumpfile("waveform.vcd");
        $dumpvars(0, pwm_generator_tb);

        // Initial values
        clk = 0;
        reset = 1;
        duty_cycle = 0;

        // Reset
        #20;
        reset = 0;

        // 25% duty cycle
        duty_cycle = 8'd64;
        #2560;

        // 50% duty cycle
        duty_cycle = 8'd128;
        #2560;

        // 75% duty cycle
        duty_cycle = 8'd192;
        #2560;

        // 100% duty cycle
        duty_cycle = 8'd255;
        #2560;

        // 0% duty cycle
        duty_cycle = 8'd0;
        #2560;

        $display("PWM simulation completed successfully.");
        $finish;
    end

endmodule
