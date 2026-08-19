module evm (
    input        clk,
    input        reset,

    input        vote_start,
    input        candidate1,
    input        candidate2,
    input        candidate3,
    input        candidate4,

    output reg [7:0] count1,
    output reg [7:0] count2,
    output reg [7:0] count3,
    output reg [7:0] count4,

    output reg       vote_valid
);

reg vote_active;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        count1     <= 8'd0;
        count2     <= 8'd0;
        count3     <= 8'd0;
        count4     <= 8'd0;
        vote_valid <= 1'b0;
        vote_active <= 1'b0;
    end
    else begin
        vote_valid <= 1'b0;

        // Start a new voting session
        if (vote_start && !vote_active) begin
            vote_active <= 1'b1;
        end

        // Accept exactly one candidate selection
        else if (vote_active) begin

            if (candidate1 &&
                !candidate2 &&
                !candidate3 &&
                !candidate4) begin

                count1 <= count1 + 1'b1;
                vote_valid <= 1'b1;
                vote_active <= 1'b0;
            end

            else if (!candidate1 &&
                     candidate2 &&
                     !candidate3 &&
                     !candidate4) begin

                count2 <= count2 + 1'b1;
                vote_valid <= 1'b1;
                vote_active <= 1'b0;
            end

            else if (!candidate1 &&
                     !candidate2 &&
                     candidate3 &&
                     !candidate4) begin

                count3 <= count3 + 1'b1;
                vote_valid <= 1'b1;
                vote_active <= 1'b0;
            end

            else if (!candidate1 &&
                     !candidate2 &&
                     !candidate3 &&
                     candidate4) begin

                count4 <= count4 + 1'b1;
                vote_valid <= 1'b1;
                vote_active <= 1'b0;
            end

            else begin
                // Invalid vote: zero or multiple candidates selected
                vote_valid <= 1'b0;
                vote_active <= 1'b0;
            end
        end
    end
end

endmodule