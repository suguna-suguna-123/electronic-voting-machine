`timescale 1ns/1ps

module evm_tb;

reg clk;
reg reset;

reg vote_start;
reg candidate1;
reg candidate2;
reg candidate3;
reg candidate4;

wire [7:0] count1;
wire [7:0] count2;
wire [7:0] count3;
wire [7:0] count4;
wire vote_valid;

evm uut (
    .clk(clk),
    .reset(reset),

    .vote_start(vote_start),

    .candidate1(candidate1),
    .candidate2(candidate2),
    .candidate3(candidate3),
    .candidate4(candidate4),

    .count1(count1),
    .count2(count2),
    .count3(count3),
    .count4(count4),

    .vote_valid(vote_valid)
);

always #5 clk = ~clk;

task cast_vote;
    input c1;
    input c2;
    input c3;
    input c4;

    begin
        // Start voting
        vote_start = 1'b1;
        #10;
        vote_start = 1'b0;

        // Candidate selection
        candidate1 = c1;
        candidate2 = c2;
        candidate3 = c3;
        candidate4 = c4;

        #10;

        // Clear selection
        candidate1 = 1'b0;
        candidate2 = 1'b0;
        candidate3 = 1'b0;
        candidate4 = 1'b0;

        #10;
    end
endtask

initial begin

    $monitor(
        "Time=%0t | C1=%d | C2=%d | C3=%d | C4=%d | Valid=%b",
        $time,
        count1,
        count2,
        count3,
        count4,
        vote_valid
    );

    clk = 1'b0;
    reset = 1'b1;

    vote_start = 1'b0;
    candidate1 = 1'b0;
    candidate2 = 1'b0;
    candidate3 = 1'b0;
    candidate4 = 1'b0;

    #20;
    reset = 1'b0;

    // Vote for Candidate 1
    cast_vote(1, 0, 0, 0);

    // Vote for Candidate 2
    cast_vote(0, 1, 0, 0);

    // Vote for Candidate 1
    cast_vote(1, 0, 0, 0);

    // Vote for Candidate 3
    cast_vote(0, 0, 1, 0);

    // Vote for Candidate 4
    cast_vote(0, 0, 0, 1);

    // Invalid vote: multiple candidates
    cast_vote(1, 1, 0, 0);

    #20;

    $display("--------------------------------");
    $display("FINAL VOTING RESULTS");
    $display("Candidate 1 = %d votes", count1);
    $display("Candidate 2 = %d votes", count2);
    $display("Candidate 3 = %d votes", count3);
    $display("Candidate 4 = %d votes", count4);
    $display("--------------------------------");

    $finish;

end

endmodule