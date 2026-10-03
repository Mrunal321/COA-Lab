# Instructor Guide — Vivado Lab 2

The intended result is not a new circuit topic. Students should leave able to explain the three internal carry signals and use Vivado to validate a design.

## Suggested delivery

1. Start with a full adder: it accepts a, b, and cin, unlike a half adder.
2. Draw four full adders and label c1, c2, and c3.
3. Trace 0111 + 1000 and 1111 + 0001 by hand.
4. Run the behavioural simulation. Have students predict the result before revealing each waveform interval.
5. Let each student add one new vector to sim/tb_rca4_lab_top.v.
6. Run implementation, then compare the behavioural and post-implementation timing waveforms.

## Questions to ask

1. Why is the first stage connected to cin but later stages use an intermediate carry?
2. Why does 15 + 1 show sum = 0 and cout = 1?
3. What is the difference between the design sources and simulation sources in Vivado?
4. Why can a timing waveform change later than a behavioural waveform?
5. Why is there no clock-frequency claim for this combinational design?

## Board demonstration

If a Basys 3 is available, connect it after implementation:

- Set SW[3:0] to A, SW[7:4] to B, and SW[8] to carry-in.
- Read the four low LEDs as the sum.
- Read LED 4 as carry-out.
- LED 5 is on when the four-bit sum is zero.

For A=15, B=1, and cin=0, all sum LEDs are off and the carry-out LED is on.
