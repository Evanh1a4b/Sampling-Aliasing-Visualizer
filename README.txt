Sampling and Aliasing Visualizer

Purpose
Explore sinusoidal sampling, aliasing, and the effect of phase
at the Nyquist boundary.

Requirements
MATLAB with App Designer.
No additional toolboxes are required.

Required Files
SamplingVisualizer.mlapp
calculateSamples.m
classifySampling.m

Keep these files in the same folder.

How to Run
1. Open MATLAB.
2. Set the Current Folder to the project folder.
3. Run verifySampling to check the numerical calculations.
   This requires verifySampling.m in the project folder.
4. Enter SamplingVisualizer in the Command Window to launch the app.

Controls
Signal frequency: Frequency of the original sinusoid, in Hz.
Sampling rate: Number of samples per second.
Amplitude: Peak amplitude of the sinusoid.
Phase: Initial phase, in degrees.
Duration: Display duration, in seconds.

Click Update after changing the parameters.
Click Reset to restore the default settings.
Use Load example to load one of the five demonstration cases.

Plot Legend
Blue solid line: Original signal.
Black dashed line: Sample-equivalent sinusoid.
Red markers: Sampled values at the exact sampling times.

Demonstration Cases
1. Below Nyquist:
   A 3 Hz signal sampled at 20 samples/s.

2. Clear aliasing:
   A 7 Hz signal sampled at 10 samples/s has the same samples
   as a -3 Hz sinusoid with the same amplitude and phase.

3. Nyquist boundary, zero phase:
   A 5 Hz signal sampled at 10 samples/s produces samples
   approximately equal to zero.

4. Nyquist boundary, 90-degree phase:
   With amplitude 1, the samples alternate between +1 and -1.

5. Constant samples:
   A 10 Hz signal sampled at 10 samples/s, with amplitude 1
   and phase 30 degrees, produces samples approximately equal to 0.5.

Mathematical Model
Original signal:
x(t) = A*sin(2*pi*f*t + phi)

Sample times:
ts = n/fs, where n = 0, 1, ..., floor(T*fs)

Signed equivalent frequency:
fSigned = f - fs*round(f/fs)

Displayed alias frequency magnitude:
fAlias = abs(fSigned)

The signed frequency is retained when plotting the equivalent
sinusoid so that its values agree with the original samples.

Limitations
The app handles one sinusoid with uniform sampling.
The dashed curve illustrates sampling ambiguity; it is not
a general signal-reconstruction algorithm.
Finite samples alone do not uniquely identify the original
continuous signal without additional assumptions.
At the Nyquist boundary, sampled values depend strongly on phase.
When amplitude is zero, frequency cannot be inferred from the samples.

Verification Record
MATLAB version: [Enter the version used]
Test date: [Enter the date]
Numerical tests: [Record the actual result]
App checks: [Record the actual result]
