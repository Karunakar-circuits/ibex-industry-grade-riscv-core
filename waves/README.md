# Waveform capture

No fabricated waveform is included. Capture a waveform from a real upstream
simulation target using the simulator options documented by that target. Open the
resulting VCD/FST with GTKWave.

Suggested signals to inspect (names vary by revision and testbench):
- clock and reset
- instruction request/grant and response-valid
- data request/grant and response-valid
- PC / instruction trace or RVFI retirement signals
- register write enable/address/data
- exception/interrupt/debug state
- stall/flush or pipeline control signals

Annotate the waveform with the test name, commit hash, configuration, and cycle range.
