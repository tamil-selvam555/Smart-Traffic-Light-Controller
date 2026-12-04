module traffic_light (
    input clk,
    input reset,

    output reg A_R,
    output reg A_Y,
    output reg A_G,

    output reg B_R,
    output reg B_Y,
    output reg B_G
);

    // Four FSM states
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;

    reg [1:0] state;
    reg [3:0] timer;

    // Timing values in clock cycles
    parameter GREEN_TIME = 10;
    parameter YELLOW_TIME = 3;

    // State transition logic
    always @(posedge clk) begin

        if (reset) begin
            state <= S0;
            timer <= 0;
        end

        else begin

            case (state)

                S0: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S1;
                        timer <= 0;
                    end
                    else
                        timer <= timer + 1;
                end

                S1: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S2;
                        timer <= 0;
                    end
                    else
                        timer <= timer + 1;
                end

                S2: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S3;
                        timer <= 0;
                    end
                    else
                        timer <= timer + 1;
                end

                S3: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S0;
                        timer <= 0;
                    end
                    else
                        timer <= timer + 1;
                end

            endcase
        end
    end

    // Output logic
    always @(*) begin

        A_R = 0; A_Y = 0; A_G = 0;
        B_R = 0; B_Y = 0; B_G = 0;

        case (state)

            S0: begin
                A_G = 1;
                B_R = 1;
            end

            S1: begin
                A_Y = 1;
                B_R = 1;
            end

            S2: begin
                A_R = 1;
                B_G = 1;
            end

            S3: begin
                A_R = 1;
                B_Y = 1;
            end

        endcase
    end

endmodule