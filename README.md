# SWYNEX VLSI Internship — Task 03: Simulate Testbench

## Objective
Simulate the digital controller, compare expected and observed outputs, and document three validation scenarios.

## Contents
- `rtl/digital_controller.sv` — controller RTL.
- `testbench/tb_digital_controller.sv` — testbench for all 16 supplied cases plus normal, missing-input, and constraint-violation validation.
- `data/` — original supplied CSV files and completed validation tracking sheet.
- `docs/` — workflow and assumptions.
- `evidence/` — add actual EDA Playground and waveform screenshots here.
- `results/` — save actual simulator logs and VCD files here.

## Logic and assumption
The supplied 16-row practice data has only T08 expecting output 1. The other 15 rows expect 0. The function consistent with the supplied truth table is:

`output_y = (~reset) & enable & input_a & input_b`

The Task 03 guide says to begin from the preceding task output, but the Task 02 RTL was not included in the Task 03 uploads. This baseline is therefore reconstructed from the provided truth table. Reset is assumed active-high and forces the output low. Replace this RTL with the exact Task 02 design if it differs.

## Run in EDA Playground
1. Open https://www.edaplayground.com/.
2. Select SystemVerilog and Icarus Verilog.
3. Paste `rtl/digital_controller.sv` into the Design pane.
4. Paste `testbench/tb_digital_controller.sv` into the Testbench pane.
5. Enable **Open EPWave after run**, then click **Run**.
6. In EPWave add `reset`, `enable`, `input_a`, `input_b`, and `output_y`.
7. Save the actual transcript and waveform evidence in this repository.

## Validation
- All 16 supplied cases are represented in the testbench.
- T08 is the only supplied case expected to produce 1.
- Normal validation checks a valid input combination.
- Missing input is represented by -1 and rejected at the testbench boundary.
- Constraint violation uses value 2 and is rejected because inputs must be binary.

The invalid scenarios are input-validation rejections; invalid values are not driven into the 1-bit DUT ports. Do not count them as DUT output comparisons.

## Waveform
The testbench includes `$dumpfile("dump.vcd");` and `$dumpvars(0,tb_digital_controller);`. These request VCD generation. Viewing the waveform is a separate step in EPWave/GTKWave.

## Tools
EDA Playground, Icarus Verilog, EPWave or GTKWave, SystemVerilog.

## Limitations
- Fictional practice data only; no production system or hardware is used.
- The exact Task 02 RTL was not among the supplied Task 03 files; the included logic is inferred from the truth table.
- CSV rows are transcribed as testbench calls for easy EDA Playground use; the testbench does not parse CSV directly.
- Simulation evidence is not pre-populated. Run the code and save the real transcript/waveform before claiming completion.

## Submission checklist
- [x] RTL and testbench included.
- [x] 16 supplied practice cases included.
- [x] Three validation scenarios included.
- [x] Original input, dictionary, and validation template preserved.
- [x] README documents tools, steps, assumptions, and limitations.
- [ ] Run simulation and inspect actual results.
- [ ] Add readable simulator and waveform screenshots.
- [ ] Update validation sheet with observed results and evidence.
