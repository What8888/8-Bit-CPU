## How it works

The planned CPU executes 8-bit instructions on four 8-bit registers. An SPI controller will load a program, start execution and read results. The current wrapper contains a temporary adder for simulation.

## How to test

For the starter only, drive ui_in with 20 and uio_in with 30. Expect 50 on uo_out. The bidirectional pins remain inputs.

## External hardware

A microcontroller with an SPI master will be needed for the finished design. Pin assignments are pending.
