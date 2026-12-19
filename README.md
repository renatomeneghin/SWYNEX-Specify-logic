
Specify Logic --- RTL Design and Functional Verification
1. Project Overview

This project implements and verifies a small combinational logic block
named SpecificLogic.

The design accepts four 1-bit inputs (reset, enable, input_a, and
input_b) and produces one 1-bit output (output_y). The expected
behavior is described by a Boolean expression and checked against the
supplied CSV test vectors using a Verilog testbench.
2. Logic Specification

The implemented Boolean function is:
output_y = NOT(reset) AND enable AND input_a AND input_b

Equivalent Verilog expression:
assign output_y = ~reset & (enable & input_a & input_b);
Interface

Signal Direction Width Description

reset Input 1 bit Active-high
combinational
inhibit. When
1, the output
is forced to
0.

enable Input 1 bit Enables the
logic condition
when set to 1.

input_a Input 1 bit First data
input.

input_b Input 1 bit Second data
input.
output_y Output 1 bit Result of the
Boolean
function.
3. Truth Table

The design has four binary inputs, so there are 2^4 = 16 possible
input combinations.
reset   enable   input_a   input_b   output_y
    0        0         0         0          0
    0        0         0         1          0
    0        0         1         0          0
    0        0         1         1          0
    0        1         0         0          0
    0        1         0         1          0
    0        1         1         0          0
    0        1         1         1          1
    1        0         0         0          0
    1        0         0         1          0
    1        0         1         0          0
    1        0         1         1          0
    1        1         0         0          0
    1        1         0         1          0
    1        1         1         0          0
    1        1         1         1          0

The output is 1 only when reset = 0, enable = 1, input_a = 1,
and input_b = 1.
4. Clock and Reset Assumptions

    The design is purely combinational.
    No clock input is required or used.
    There are no registers, internal state, or sequential processes in
    the DUT.
    reset is an active-high combinational control input, not a
    synchronous or asynchronous reset for flip-flops.
    When reset = 1, output_y is forced low regardless of the other
    inputs.
    When reset = 0, the output is determined by enable, input_a,
    and input_b.

5. Project Files

The simulation uses the following files:

File Purpose

SpecificLogic.v Verilog RTL implementation of the
combinational logic.

SpecificLogic_tb.v Testbench that reads test vectors,
drives the DUT inputs, and compares
expected and observed outputs.
practice-data.csv Test-vector file containing the
input combinations and expected
output values.

Keep the CSV file in the simulation working directory, or update the
file path in the testbench if it is stored elsewhere.
6. Tools

The design and simulation were run using:

    Icarus Verilog (iverilog) --- Verilog compilation.
    Icarus Verilog runtime (vvp) --- testbench execution.
    Linux terminal --- command-line workflow.

7. How to Run the Simulation

Place the Verilog files and CSV file in the same directory:
project/
├── SpecificLogic.v
├── SpecificLogic_tb.v
└── practice-data.csv

Compile the design and testbench:
iverilog -g2012 -o simulation SpecificLogic.v SpecificLogic_tb.v

Run the simulation:
vvp simulation

The testbench reads the CSV file, applies each input vector, waits for
the combinational logic to settle, and compares output_y with the
expected output.
8. Verification Results

The supplied test data contains 16 test cases, covering all possible
combinations of the four 1-bit inputs.

The observed simulation output reported:

    Total test cases executed: 16
    Expected/observed matches: 16
    Mismatches reported: 0

Representative validation cases from the simulation log:

Test reset enable input_a input_b Expected Observed Result
case

T01 0 0 0 0 0 0 PASS

T08 0 1 1 1 1 1 PASS
T16 1 1 1 1 0 0 PASS

These cases demonstrate a disabled condition, the only input combination
that asserts the output, and the active-high reset/inhibit condition.

The complete console log should be included in the submission as a text
file or a readable screenshot. The results above reflect the simulation
log produced for this project; rerun the commands if the RTL, testbench,
or CSV data is changed.
9. Assumptions and Limitations

    The inputs and output are single-bit binary signals.
    The testbench expects the CSV file to use the column order and
    test-case identifier format implemented in the testbench.
    The simulation validates the Boolean functionality; it does not
    evaluate physical timing, propagation delay, power consumption,
    area, or technology-specific implementation.
    No FPGA synthesis, place-and-route, or hardware measurement is
    included in this verification.
    The design does not include clocked behavior or state storage.
    The CSV test data should be identified as synthetic if it was
    created for this exercise.

10. Submission Evidence

Recommended submission contents:

    SpecificLogic.v
    SpecificLogic_tb.v
    practice-data.csv (clearly labeled as synthetic test data, if
    applicable)
    This README.md
    Complete simulation log or readable terminal screenshot showing
    all 16 test cases
    Repository or shared-file link tested to confirm that reviewers
    can access the files

Project: Specify Logic
Design type: Combinational RTL
HDL: Verilog
Verification: Icarus Verilog simulation

