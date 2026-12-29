# Workflow and validation notes

1. Review the practice data and data dictionary.
2. Use the controller RTL and testbench.
3. Simulate the 16 supplied cases and compare expected with observed outputs.
4. Run the normal, missing-input, and constraint-violation scenarios.
5. Save actual simulator transcript and waveform.
6. Update the validation CSV and add evidence screenshots.

Missing and out-of-domain values are rejected before they are applied to 1-bit DUT ports. These checks validate testbench input handling, not DUT response to non-binary values.
