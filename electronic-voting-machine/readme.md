 Description

This project implements a simple Electronic Voting Machine (EVM) using Verilog HDL.

The system supports four candidates. A voter starts a voting session and selects exactly one candidate.

The selected candidate's vote count is incremented.

If no candidate or more than one candidate is selected, the vote is considered invalid and is not counted.

Features

- 4 candidate support
- Vote counting
- Vote validation
- Invalid vote rejection
- Reset functionality
- Clock-based operation
- Verilog testbench
 Files

- `evm.v` - Main EVM design
- `evm_tb.v` - Testbench
- `README.md` - Project documentation

 Inputs

| Signal | Description |
|--------|-------------|
| `clk` | System clock |
| `reset` | Active-high reset |
| `vote_start` | Starts a voting session |
| `candidate1` | Candidate 1 selection |
| `candidate2` | Candidate 2 selection |
| `candidate3` | Candidate 3 selection |
| `candidate4` | Candidate 4 selection |

Outputs

| Signal | Description |
|--------|-------------|
| `count1` | Candidate 1 vote count |
| `count2` | Candidate 2 vote count |
| `count3` | Candidate 3 vote count |
| `count4` | Candidate 4 vote count |
| `vote_valid` | Indicates a valid vote |
 Voting Rules

A vote is valid when exactly one candidate is selected.

| C1 | C2 | C3 | C4 | Result |
|----|----|----|----|--------|
| 0 | 0 | 0 | 0 | Invalid |
| 1 | 0 | 0 | 0 | Candidate 1 |
| 0 | 1 | 0 | 0 | Candidate 2 |
| 0 | 0 | 1 | 0 | Candidate 3 |
| 0 | 0 | 0 | 1 | Candidate 4 |
| 1 | 1 | 0 | 0 | Invalid |
| 1 | 0 | 1 | 0 | Invalid |
| 1 | 0 | 0 | 1 | Invalid |
 Test Case

The testbench casts:

- 2 votes for Candidate 1
- 1 vote for Candidate 2
- 1 vote for Candidate 3
- 1 vote for Candidate 4
- 1 invalid vote

Expected Output

```text
--------------------------------
FINAL VOTING RESULTS
Candidate 1 =   2 votes
Candidate 2 =   1 votes
Candidate 3 =   1 votes
Candidate 4 =   1 votes
--------------------------------