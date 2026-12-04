module traffic_light_tb;

    reg clk;
    reg reset;

    wire A_R, A_Y, A_G;
    wire B_R, B_Y, B_G;

    traffic_light uut (
        .clk(clk),
        .reset(reset),

        .A_R(A_R),
        .A_Y(A_Y),
        .A_G(A_G),

        .B_R(B_R),
        .B_Y(B_Y),
        .B_G(B_G)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Apply reset and simulate
    initial begin
        reset = 1;

        #10 reset = 0;

        #400;

        $finish;
    end

    // Display outputs
    initial begin
        $monitor(
            "Time=%0t | A(RYG)=%b%b%b | B(RYG)=%b%b%b",
            $time, A_R, A_Y, A_G, B_R, B_Y, B_G
        );
    end

    // Save waveform
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
    end

endmodule