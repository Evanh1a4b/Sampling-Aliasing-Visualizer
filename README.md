# Sampling / Aliasing Visualizer

A tool to convert a sinusoidal function into a graph, show its discrete samples, and explain sampling and aliasing.

**Target: MATLAB R2026b. Status: planning and development; MATLAB implementation and testing are not yet complete.**

## Latest plan

- [Complete implementation and learning plan](PLAN.md)
- [Word document](Sampling%20and%20Aliasing%20Visualizer%20Plan.docx)

Both versions follow the revised visualizer plan agreed in this chat on October 26, updated on October 29, 2026 for R2026b. The Word file and PLAN.md contain the same plan. This update preserves the agreed project scope and milestones rather than substituting a separate career roadmap.

## Build in three milestones

1. **Script prototype:** after Attaway Chapter 3, create `sampling_demo.m`. Start with one sine wave and exact sample markers; change parameters in the script and rerun.
2. **Verified numerical core:** after selected Chapters 4–6, extract `calculateSampling.m`, add `verifySampling.m`, validate inputs, and document the five teaching examples. This is the first complete learning milestone.
3. **Basic interface:** create `SamplingVisualizer.mlapp` in App Designer with numeric fields, an Update button, axes, and a status label. Reuse the verified calculations.

Sliders, live updates, presets, Reset, and graphics-handle optimization are optional later polish. A separate website or host application is not required: MATLAB supplies Figure windows and App Designer.

## Preparation

- Finish the planned Signals and Systems Chapter 10 work and short review; understand sinusoidal signals, frequency units, exact sampling times, the Nyquist boundary, and aliasing.
- Use selected Attaway Chapters 1–3 for variables, vectors, scripts, and plots; start building after Chapter 3.
- Use selected Chapters 4–6 for conditions, loops/vectorization, functions, and debugging. Consult plotting Sections 12.1 and 12.5 as needed.
- Keep one textbook active at a time. Learn `.*`, `./`, `.^`, function inputs/outputs, simple structures, breakpoints, and `assert` before adding the interface.
- Base MATLAB is sufficient for the core. FFTs, filters, Simulink, hardware, arbitrary function entry, and general reconstruction are deferred.

## Mathematics

```matlab
phi = deg2rad(phaseDeg);
n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts + phi);

fSigned = f - fs*round(f/fs);
fAlias = abs(fSigned);
xsAlias = A*sin(2*pi*fSigned*ts + phi);
```

Generate a separate dense time vector for the reference curve. Evaluate samples at exact `ts`; do not select the nearest reference-curve points.

Use `fSigned` to draw the sample-equivalent sinusoid and display `fAlias` as its frequency magnitude. For 7 Hz at 10 samples/s, these are −3 Hz and 3 Hz. The negative sign preserves agreement with the original samples at the unchanged phase. MATLAB `round` rounds to the nearest integer, with halfway values rounded away from zero.

The dashed curve illustrates a sinusoid consistent with the samples; it is not a general reconstruction algorithm. At the Nyquist boundary, phase matters and the samples can all be zero.

## Planned files

These are implementation targets, not claims that executable code is already available:

| File | Purpose |
| --- | --- |
| `sampling_demo.m` | First script and later function-based demonstration |
| `calculateSampling.m` | Validated numerical calculations |
| `verifySampling.m` | Known-case assertions and edge checks |
| `SamplingVisualizer.mlapp` | Basic App Designer interface after verification |
| `README.md` | Project overview and eventual run instructions |

Retain `.mlapp` for the initial interface. R2026b also supports plain-text App Designer apps, but changing formats is not required for this beginner project. See [App Designer settings](https://www.mathworks.com/help/matlab/creating_guis/app-designer-preferences.html).

## Verification targets

Use amplitude 1 and duration 1 second:

| Signal | Sampling rate | Phase | Expected result |
| --- | --- | --- | --- |
| 3 Hz | 20 samples/s | 0° | Apparent frequency 3 Hz |
| 7 Hz | 10 samples/s | 0° | Signed frequency −3 Hz; magnitude 3 Hz |
| 5 Hz | 10 samples/s | 0° | Samples approximately zero |
| 5 Hz | 10 samples/s | 90° | Samples alternate +1 and −1 |
| 10 Hz | 10 samples/s | 30° | Samples approximately 0.5 |

Also check nonzero phases, 27 Hz at 10 samples/s, zero amplitude, zero frequency, noninteger `T*fs`, and invalid inputs. The original and equivalent values must agree at sample times within numerical tolerance.

```matlab
data = calculateSampling(7,10,1,0,1);
assert(abs(data.fAlias - 3) < 1e-10);
assert(abs(data.fSigned + 3) < 1e-10);
assert(max(abs(data.xs - data.xsAlias)) < 1e-10);
```

This is the planned acceptance check; it cannot run until the function is implemented. Record the actual MATLAB release and results when testing is performed.

## Workload and completion

- Preparation and verified core: **25–37 hours**.
- Basic interface: **6–10 additional hours**.
- Total through the basic interface: **31–47 hours**, approximately **4–6 active weeks at 8–10 hours/week**.
- Optional interface polish: **6–10 additional hours**.

The estimates include targeted MATLAB reading and exercises. Time to finish Signals and Systems and exam breaks is additional. At 4–5 hours/week, allow roughly 7–12 active weeks through the basic interface. Use readiness checks rather than treating calendar dates as deadlines.

The core is complete when a fresh MATLAB session can run the demonstration and checks and reproduce all five examples. The basic interface is complete when numeric fields and Update reproduce those same results. Keep the verified script release usable if interface work takes longer.
