# Task 03: Simulate testbench

All data is synthetic practice data.

## Files
- `tb_controller.v`: self-checking testbench (main deliverable)
- `controller.v`: design under test, from Task 02
- `practice-data.csv`, `data-dictionary.csv`: original inputs, unchanged
- `validation-template.csv`: expected and observed results

## What the testbench does
It generates a 10 ns clock, drives inputs on the falling edge, samples `q` after the rising edge and
compares with `===`, so unknown (`x`) values are checked exactly. It runs 23 checks: the 16 practice
vectors, V01 to V04, a setup check (SET) and the synchronous reset checks V05a and V05b.

## Changes from Task 02
Added `$dumpfile` and `$dumpvars` to record a waveform. The checks are unchanged.

## Assumptions
Rising-edge clock; synchronous, active-high reset; `q=0` when disabled.

## Run
    iverilog -o sim controller.v tb_controller.v
    vvp sim > simulation-log.txt

On EDA Playground: testbench in the left pane, design in the right pane, Icarus Verilog,
tick "Open EPWave after run", press Run.

## Status
Simulation has NOT been run yet. Add `simulation-log.txt` and fill in the template after running.

## Limitations
Functional simulation only: no synthesis, timing analysis or hardware test.
