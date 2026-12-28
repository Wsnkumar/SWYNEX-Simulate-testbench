# Task 03 – Simulate Testbench
Project: Digital Controller Simulation and Verification.

Logic carried forward from the previous example tasks:
`output_y = (~reset) & enable & input_a & input_b`

Reset is active-high and has priority. This is combinational logic; there is no clocked state.

## Contents
- rtl/digital_controller.v: design under test
- testbench/tb_digital_controller.v: testbench for all 16 binary combinations
- data/: synthetic input data, dictionary and validation template
- verification/validate_csv.py: checks CSV input validity and compares expected/observed values
- results/: CSV validation and expected simulation reference
- docs/: project report PDF

## Run
Python validation: `python verification/validate_csv.py`
Compile: `iverilog -o results/controller_sim rtl/digital_controller.v testbench/tb_digital_controller.v`
Simulate: `vvp results/controller_sim`
Waveform: `gtkwave results/controller_waveform.vcd`

The VCD and actual simulator console evidence are generated when the commands are run with Icarus Verilog installed. The expected-simulation-results.csv is a reference computed from the equation, not a simulator transcript.

The uploaded one-page guide does not include the named original CSV files. Included CSV data is synthetic demonstration data. Replace it with official internship data if supplied, preserve originals, and do not silently fill missing values.
