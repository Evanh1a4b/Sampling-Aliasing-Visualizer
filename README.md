# Sampling / Aliasing Visualizer

An educational MATLAB project for exploring how continuous-time sinusoidal signals are sampled and why aliasing occurs. The visualizer is intended to connect signals-and-systems theory with interactive plots, making it easier to understand the relationship between signal frequency, sampling rate, and the apparent frequency of sampled data.

## Latest project plan

Read the [complete updated plan](PLAN.md) for MATLAB R2026b and Attaway fourth edition. PLAN.md is the current plan; the Word file in this repository has not yet been synchronized with this revision.

## Planned features

- Plot a smooth reference sinusoid alongside its discrete samples.
- Adjust signal frequency, amplitude, phase, and sampling rate.
- Compare sampling above, at, and below the Nyquist rate.
- Display the alias frequency and an alias-equivalent sinusoid that passes through the same sample points.
- Explore phase-dependent behavior at the Nyquist boundary.

## How it works

For a sinusoidal signal,

```text
x(t) = A sin(2π f t + φ)
```

samples are evaluated at exact sampling times:

```text
t[n] = n / fs
x[n] = A sin(2π f n / fs + φ)
```

Here, `A` is amplitude, `f` is signal frequency in Hz, `φ` is phase in radians, and `fs` is the sampling rate in samples per second.

The signed alias frequency and its magnitude are calculated as:

```text
fSigned = f - fs × round(f / fs)
fAlias  = |fSigned|
```

The signed value is used when plotting the alias-equivalent sinusoid so that its phase matches the samples. For example, a 7 Hz sinusoid sampled at 10 samples per second has a signed alias frequency of −3 Hz and an alias-frequency magnitude of 3 Hz.

For an ideally band-limited signal with highest frequency `fmax`, a sampling rate strictly greater than `2 × fmax` avoids spectral overlap. Sampling exactly at the boundary requires care: a sinusoid's samples can depend strongly on phase and may all be zero.

The alias-equivalent curve illustrates sampling ambiguity; it is not a general-purpose signal reconstruction algorithm.

## Planned implementation

- **Environment:** MATLAB R2026b (base MATLAB; no additional toolboxes required for the core)
- **Learning reference:** Stormy Attaway, *MATLAB: A Practical Introduction to Programming and Problem Solving*, fourth edition. Follow selected Chapters 1–6 and plotting Sections 12.1 and 12.5; older screenshots differ from R2026b.
- **Interface:** Start with an ordinary MATLAB script; add a basic App Designer interface after numerical verification.
- **Approach:** Separate sampling calculations from plotting and UI callbacks to make the numerical behavior easier to verify.

## Build milestones

1. **Script prototype:** Create `sampling_demo.m` after Attaway Chapter 3. Plot the reference sinusoid and exact samples, then add the sample-equivalent curve.
2. **Verified numerical core:** After selected Chapters 4–6, extract `calculateSampling.m`, add `verifySampling.m`, validate inputs, and check sample equivalence across several phases. This is the required first project milestone.
3. **Basic interface:** Create `SamplingVisualizer.mlapp` with numeric fields, an Update button, axes, and a status label. Reuse the verified numerical function. Sliders and presets are optional later additions.

Use ordinary code scripts for the first version. R2026b's plain-text Live Script default does not require changing this approach. Keep the initial app in `.mlapp` format; the new plain-text app format is optional.

## Study schedule

Keep one textbook active at a time and budget 8–10 total study hours per week, including coding.

- Finish Signals and Systems Chapters 6 and 10 first; Chapters 5 and 9 are already completed.
- **November 23–December 11, 2026:** Selected Attaway fourth-edition reading and the script prototype.
- **December 12–January 2:** Exam and recovery pause.
- **January 3–16, 2027:** Holton Chapter 6, sampling experiments, and completion of the verified core if needed.
- Continue to Holton DFT/FFT, the audio analyzer, filtering, and the later BPSK project. Finish any remaining selected Attaway material before opening Holton; move dates if needed.
- Allow **25–37 hours** for preparation and the verified core, or **31–47 hours** including the basic interface. These totals include targeted reading and exercises. Interface work should not delay the next study block.

## Planned verification

Use amplitude 1 and duration 1 second for these cases:

| Signal frequency | Sampling rate | Phase | Expected observation |
| --- | --- | --- | --- |
| 3 Hz | 20 samples/s | 0° | Apparent frequency 3 Hz |
| 7 Hz | 10 samples/s | 0° | Signed alias −3 Hz; magnitude 3 Hz |
| 5 Hz | 10 samples/s | 0° | Samples approximately zero |
| 5 Hz | 10 samples/s | 90° | Samples alternate +1 and −1 |
| 10 Hz | 10 samples/s | 30° | Samples approximately 0.5 |

Check that original and sample-equivalent values agree within numerical tolerance. Also test noninteger duration times sampling rate, zero amplitude, zero frequency, and invalid inputs. Record the actual MATLAB release and results when checks are run; R2026b is the target, not a claim of completed testing.

## Project status

The project is in the planning and development stage. The features above describe the intended scope; implementation and usage instructions will be added as the application is developed.
