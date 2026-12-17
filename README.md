# Sampling and Aliasing Visualizer

An interactive MATLAB App Designer project for exploring how uniform sampling changes the apparent frequency of a sinusoidal signal. Compare the original waveform, exact sample values, and a sample-equivalent sinusoid while changing frequency, sampling rate, amplitude, phase, and duration.

![A 7 Hz signal sampled at 10 samples per second with its −3 Hz equivalent](https://raw.githubusercontent.com/Evanh1a4b/Sampling-Aliasing-Visualizer/Final-Version/preview.png)

The app arranges the controls and plot in a grid at startup. Run it to see the finished layout. App Designer’s Design View shows the original component positions.

> **Where to find the code:** The MATLAB implementation is in [`SAV Matlab` on the `Final-Version` branch](https://github.com/Evanh1a4b/Sampling-Aliasing-Visualizer/tree/Final-Version/SAV%20Matlab). The `main` branch contains this project overview and the original planning documents.

## Features

- Five numeric controls for signal frequency, sampling rate, amplitude, phase, and duration.
- Original waveform, exact sample markers, and a sample-equivalent sinusoid on one plot.
- Nyquist classification, signed equivalent frequency, alias magnitude, and sample count.
- Explanations for aliasing, Nyquist-boundary behavior, constant samples, and zero amplitude.
- Five teaching presets, an Update button, and Reset.
- Default plot at startup and error dialogs for calculation failures.
- PNG export of the displayed plot, including its title, legend, and parameter settings.
- Input validation and a separate numerical verification script.

## Requirements

- MATLAB with App Designer; development target: **R2026b**.
- Base MATLAB is sufficient. No additional toolbox or hardware is required.
- Run the app within MATLAB; this repository does not provide a standalone executable.

## Download and run

1. Open the [Final-Version branch](https://github.com/Evanh1a4b/Sampling-Aliasing-Visualizer/tree/Final-Version).
2. Choose **Code → Download ZIP** and extract it.
3. In MATLAB, set the Current Folder to the extracted **SAV Matlab** folder.
4. Run:

```matlab
verifySampling
SamplingVisualizer
```

Alternatively, clone the implementation branch:

```bash
git clone --branch Final-Version --single-branch https://github.com/Evanh1a4b/Sampling-Aliasing-Visualizer.git
```

Then open its `SAV Matlab` folder in MATLAB and run the commands above.

Keep `SamplingVisualizer.mlapp`, `calculateSamples.m`, and `classifySampling.m` together. The app calls these two helper functions.

## Using the app

Change the numeric inputs, then click **Update**. Choose an item from **Load example** to populate the inputs and redraw automatically. The menu returns to `Select example` after loading; the input fields show the active settings.

**Reset** restores a 3 Hz signal sampled at 20 samples/s, amplitude 1, phase 0°, and duration 1 second.

**Export PNG** saves the currently displayed axes as a PNG. Click Update before exporting changed input values. Separate interface labels and controls are not included in the exported image.

| Parameter | Meaning | Supported range |
| --- | --- | --- |
| `f` | Original signal frequency | 0–50 Hz |
| `fs` | Sampling rate | 1–200 samples/s |
| `A` | Peak amplitude | 0–5 |
| `phaseDeg` | Initial phase | −180° to 180° |
| `T` | Display duration | 0.1–5 seconds |

These are project operating limits, not mathematical limits on sampling.

In the app, the **blue solid curve** is the original signal, the **teal dashed curve** is the sample-equivalent sinusoid, and the **orange markers** are the samples. Some learning scripts use different colors; refer to their legends.

## Five teaching examples

All presets use amplitude 1 and duration 1 second.

| Preset | Signal frequency | Sampling rate | Phase | Expected result |
| --- | --- | --- | --- | --- |
| Below Nyquist | 3 Hz | 20 samples/s | 0° | Original and equivalent curves overlap |
| Clear aliasing | 7 Hz | 10 samples/s | 0° | Signed equivalent frequency −3 Hz; magnitude 3 Hz |
| Nyquist zero phase | 5 Hz | 10 samples/s | 0° | Samples approximately zero |
| Nyquist 90 degrees | 5 Hz | 10 samples/s | 90° | Samples alternate between +1 and −1 |
| Constant samples | 10 Hz | 10 samples/s | 30° | Every sample is approximately 0.5 |

## Mathematics

The signal is `x(t) = A*sin(2*pi*f*t + phi)`, with phase converted to radians. Samples are calculated directly at their exact times:

```matlab
phi = phaseDeg*pi/180;
n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts + phi);

fSigned = f - fs*round(f/fs);
fAlias = abs(fSigned);
xsAlias = A*sin(2*pi*fSigned*ts + phi);
```

Frequencies separated by an integer multiple of `fs` produce identical samples when amplitude and phase are held fixed. The formula selects a signed representative in the range `[-fs/2, fs/2]`.

- **Signal frequency (`f`):** frequency of the original waveform.
- **Signed equivalent frequency (`fSigned`):** used to draw the equivalent waveform while retaining the original phase.
- **Alias magnitude (`fAlias`):** nonnegative magnitude shown in the interface.

For 7 Hz sampled at 10 samples/s, these values are 7 Hz, −3 Hz, and 3 Hz. Replacing −3 Hz with +3 Hz without adjusting phase generally breaks sample agreement.

At the Nyquist boundary, phase matters: a zero-phase sine can produce all-zero samples. At zero amplitude, frequency cannot be inferred from the samples. The dense plotting time vector is separate from the sampling clock.

## Project files

The following files are in [SAV Matlab](https://github.com/Evanh1a4b/Sampling-Aliasing-Visualizer/tree/Final-Version/SAV%20Matlab):

| File | Purpose |
| --- | --- |
| `SamplingVisualizer.mlapp` | Interactive app and callbacks |
| `calculateSamples.m` | Input validation, exact samples, and signed frequency |
| `classifySampling.m` | Below/at/above-Nyquist classification |
| `verifySampling.m` | Numerical assertions and frequency–phase checks |
| `calculateSampling.m` | Structure-based calculation helper for `plot_sampling.m` |
| `plotSampling.m` | Reusable plotting function for script demonstrations |
| `sampling_demo.m` | Basic sinusoid and samples |
| `sampling_demo_aliasing.m` | Original and sample-equivalent signals |
| `compare_sampling.m` | Comparison of several sampling rates |
| `compare_sampling_phase.m` | Five teaching cases |
| `plot_sampling.m` | Demonstration using the structure-based helper |
| `exploreAliasFrequency.m` | Signed frequency and alias magnitude versus original frequency |
| `compareSignedFrequency.m` | Negative-frequency and adjusted-positive-phase equivalence |

Any `.asv` files are MATLAB autosave backups and are not required to run the project.

## Verification

Run `verifySampling` from the implementation folder. It checks known alias frequencies, sample equivalence, both Nyquist phase examples, constant samples, a duration ending between samples, and rejection of a zero sampling rate.

It also checks **42 frequency–phase combinations**: seven frequencies and six phases, using a sample-equivalence tolerance of `1e-10`.

Expected successful output:

```text
Passed 42 sample-equivalence checks.
All tests passed.
```

MATLAB R2026b passed the numerical checks and a separate automated check of startup, preset selection, Update, Reset, and PNG rendering. To check the interface, try all five presets, Update, Reset, startup, and PNG export in MATLAB.

## Scope and limitations

This version handles one sinusoid with uniform, ideal sampling. The dashed curve demonstrates sampling ambiguity; it is not a general reconstruction algorithm. Matching finite samples does not uniquely identify an original continuous signal without additional assumptions.

Noise, quantization, anti-aliasing filters, FFT displays, general reconstruction, and hardware acquisition are outside this version's scope.

## Original planning documents

- [Preparation and construction plan](PLAN.md)
- [Word version of the plan](Sampling%20and%20Aliasing%20Visualizer%20Plan.docx)

These documents preserve the original learning roadmap. For current file names, branch location, features, and run instructions, use this README.
