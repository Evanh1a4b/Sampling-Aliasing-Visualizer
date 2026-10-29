# Sampling and Aliasing Visualizer

MATLAB R2026b staged learning and implementation plan

Revised 29 October 2026

Build a tool that converts a sinusoidal function into a graph and shows how sampling changes its apparent frequency. Start with a MATLAB script, verify the numerical results, and then add a simple App Designer interface.

This plan starts after you finish Signals and Systems Chapters 6 and 10. It assumes beginner MATLAB skills, not proven programming proficiency. The signals theory is within reach at that point; the main new work is arrays, plotting, functions, and debugging. Readiness checks below determine when to advance. The app has not yet been implemented or tested in MATLAB.

## Preparation after Chapter 10

Your Career planning sequence is Signals and Systems → selected Attaway MATLAB chapters → Holton DSP → Think DSP → Communication Systems. Keep one textbook active at a time. The visualizer is the first practical milestone before the audio analyzer and the later BPSK link.

Finish a short Signals and Systems review first: solve 3–5 varied problems on the Z-transform, region of convergence, inverse transforms, and causality/stability. Explain when evaluation on the unit circle gives the DTFT. Summarize the connection between a difference equation, transfer function, poles/zeros, and frequency response on one page. This supports later filters; a Z-transform implementation is not required in the visualizer.

Review sampling selectively from material you have already studied. Be able to calculate Ts = 1/fs, distinguish Hz from rad/s, evaluate a sinusoid at n/fs, and explain the Nyquist boundary. Do not restart completed chapters or add a second active textbook.

## Use Stormy Attaway fourth edition as your next active book

Use MATLAB: A Practical Introduction to Programming and Problem Solving, fourth edition, by Stormy Attaway. Read the selected material below and work small exercises; completing every exercise is not required. The book uses an older MATLAB interface, so screenshots and menu locations differ from R2026b. Use installed help when a command or interface differs.

| Reading order | What to learn | Evidence before moving on |
| --- | --- | --- |
| Ch 1 Introduction to MATLAB | Variables, arithmetic, functions, radians and degrees | Run a saved script with named signal parameters |
| Ch 2 Vectors and Matrices, especially 2.1–2.3 | Vectors, indexing, colon notation, linspace, element-wise arithmetic | Create dense and sampled time vectors and explain their sizes |
| Ch 3 Introduction to MATLAB Programming, especially 3.2–3.5 | Scripts, output and basic plots | Plot a sine wave with exact sample markers |
| Selected Ch 4 Selection Statements | if, elseif, else and comparisons | Classify the three Nyquist cases |
| Selected Ch 5 Loop Statements and Vectorizing Code | A simple for loop and vectorized expressions | Compare several sampling rates |
| Selected Ch 6 MATLAB Programs | Functions, inputs/outputs and debugging | Move working calculations into a function and test it |
| Ch 12 sections 12.1 and 12.5 only as needed | Plot customization and saving figures | Save a labeled demonstration figure |

Start the script after Chapter 3. Learn Chapters 4–6 while improving it. Eshkabilov and Simulink remain deferred. Short MathWorks help pages are implementation references, not another concurrent textbook.

## Use three completion milestones

Milestone A — script prototype: change parameters at the top of sampling_demo.m, rerun it, and explain the signal and samples. No functions, structures, callbacks or sliders are required yet.

Milestone B — verified numerical core: extract calculateSampling.m, learn simple structure fields such as data.xs, add validation and assert checks, and document the five examples. This is the required career-study milestone.

Milestone C — basic interface: add numeric fields, one Update button, axes and a status label. Reuse the verified function. The interface remains a project goal, but should not block progress to Holton and the audio analyzer.

Before App Designer, run the script from a fresh MATLAB session; explain each time vector; distinguish * from .* and ^ from .^; write and call a function; use a breakpoint; and check a result with assert. If any item fails, spend another practice session on that item before introducing callbacks.

Target environment: MATLAB R2026b and base MATLAB functions. Keep all project files in one folder and make it the Current Folder. No additional toolbox, hardware, Simulink, FFT, filter design, arbitrary expression parser or reconstruction algorithm is needed.

R2026b workflow: use ordinary code scripts for sampling_demo.m and verifySampling.m. Live Scripts now default to a plain-text format, but are optional for this project. Keep SamplingVisualizer.mlapp for the first App Designer version; the new plain-text app format is optional later. No mathematical or schedule changes are needed for this release. Record the installed release with version when documenting verification; a target release is not evidence that tests have passed.

## 1 Define the first working version

Milestones A and B use one sinusoid. Set f, fs, A, phaseDeg and T at the top of the script; show the reference curve, exact sample markers, sample-equivalent sinusoid, Nyquist limit and apparent frequency. Run the five teaching cases by changing these values.

Milestone C exposes the same five parameters through numeric fields and redraws when Update is pressed. Automatic live updates, paired sliders, preset dropdowns, visibility toggles and Reset belong to an optional later polish stage.

The mathematical model is x(t) = A sin(2πft + φ). Keep the first project small enough to explain and verify yourself. Quantization and anti-aliasing filters can be considered later during Holton Chapter 6, after the core passes its checks.

## 2 Organize the project into five files

Create files progressively: sampling_demo.m first; calculateSampling.m and verifySampling.m after selected Attaway Chapters 4–6; README.md during verification; SamplingVisualizer.mlapp only for Milestone C. The sections below specify the final core, not the order in which a beginner must write every file.

Keep these files in the same project folder initially:

Sampling-Aliasing-Visualizer/
    calculateSampling.m
    sampling_demo.m
    verifySampling.m
    SamplingVisualizer.mlapp
    README.md

| File | Responsibility |
| --- | --- |
| calculateSampling.m | Validate inputs and calculate all signal data |
| sampling_demo.m | Plot a fixed example without an interface |
| verifySampling.m | Check numerical results and edge cases |
| SamplingVisualizer.mlapp | Build the controls, plot, and interactions |
| README.md | Explain installation, usage, mathematics, and limitations |

The numerical function should work independently of App Designer. This makes mistakes easier to find and lets you reuse the calculations in future projects.

## 3 Establish the mathematical model

Use the following operating limits. In Milestone A begin with f = 3, fs = 20, A = 1, phaseDeg = 0 and T = 1; vary only f and fs until the basic plot works. Add phase experiments next, then amplitude and duration.

| Input | Meaning | Suggested limits | Default |
| --- | --- | --- | --- |
| f | Signal frequency | 0–50 Hz | 3 Hz |
| fs | Sampling frequency | 1–200 samples/s | 20 samples/s |
| A | Amplitude | 0–5 | 1 |
| phaseDeg | Phase | −180° to 180° | 0° |
| T | Display duration | 0.1–5 seconds | 1 second |

These are proposed interface limits, chosen to keep plots manageable.

Convert phase to radians:

phi = deg2rad(phaseDeg);

Calculate samples at their exact times:

n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts + phi);

The final sample occurs at or before T. For example, if T*fs is not an integer, there should not be an extra sample forced onto the right edge.

Generate the smooth reference curve separately:

numPlotPoints = max(2001, ceil(100*f*T) + 1);
t = linspace(0, T, numPlotPoints);
x = A*sin(2*pi*f*t + phi);

Within the proposed limits, this provides at least approximately 100 plotting intervals per signal cycle. This dense vector is only for drawing; it is not the sampling clock.

Calculate the apparent frequency using:

fSigned = f - fs*round(f/fs);
fAlias = abs(fSigned);

xAlias = A*sin(2*pi*fSigned*t + phi);
xsAlias = A*sin(2*pi*fSigned*ts + phi);

Keep the sign when drawing the apparent wave. For a 7 Hz signal sampled at 10 samples/s, the signed frequency is −3 Hz. A positive 3 Hz sine wave with unchanged phase generally will not pass through the same sample points.

The equivalence follows because subtracting an integer multiple of fs changes each sample’s phase by an integer multiple of 2π:

Label the dashed curve “Sample-equivalent sinusoid.” It is one sinusoid consistent with the samples, not a general reconstruction algorithm.

## 4 Give the numerical function a clear contract

Do this after the script works. Learn one function with explicit inputs and outputs first. A structure is simply a named collection of results: assign data.ts = ts and data.xs = xs, then read those fields in the plotting script. Do not start by writing an app class or a generalized framework.

Use this signature:

function data = calculateSampling(f, fs, A, phaseDeg, T)

Return a structure containing:

t, x                 Smooth reference curve
n, ts, xs            Sample indices, times, and values
xAlias, xsAlias      Sample-equivalent waveform and its samples
fSigned, fAlias      Signed and displayed apparent frequencies
nyquist              fs/2
sampleCount          Number of samples
status               Sampling classification

Validate every input as a real, finite scalar. Require:

f >= 0

fs > 0

A >= 0

T > 0

For V1, also enforce the proposed operating limits in the numerical function, so direct calls cannot accidentally allocate huge arrays.

Use a small tolerance around the Nyquist boundary:

nyquist = fs/2;
tol = 1e-10*max([1, f, fs]);

if abs(f - nyquist) <= tol
    status = "At Nyquist boundary";
elseif f < nyquist
    status = "Below Nyquist limit";
else
    status = "Above Nyquist limit: aliasing";
end

Explain the boundary separately: at f = fs/2, the samples depend strongly on phase. A zero-phase sine produces approximately zero at every sample, while a 90° phase produces alternating positive and negative peaks.

For A = 0, add a note that the waveform is identically zero, so the frequency setting cannot be inferred from its samples.

## 5 Build the script prototype before the interface

First pass after Attaway Chapter 3: put the calculation statements directly in sampling_demo.m and plot the reference plus samples. Add the alias curve after this works. After Chapter 6, replace repeated calculations with the function call below:

1. Call calculateSampling(7,10,1,0,1).

2. Draw the original waveform using plot.

3. Overlay samples using stem.

4. Draw the sample-equivalent waveform as a dashed line.

5. Add axis labels, a legend, and a title showing f and fs.

Suggested appearance:

| Element | Appearance |
| --- | --- |
| Original signal | Solid blue line |
| Samples | Dark markers and stems |
| Sample-equivalent sinusoid | Dashed orange line |
| Horizontal axis | Time (s) |
| Vertical axis | Amplitude |

Use both line styles and colors so the plot remains understandable without color.

Completion criterion: the −3 Hz curve and the 7 Hz reference must agree at every sample time when fs = 10.

## 6 Build the App Designer layout

Begin Milestone C only after Milestone B passes. Complete one small App Designer tutorial to learn Design View, Code View, callbacks, and targeting app.UIAxes. Then build your own small interface [4].

appdesigner

Create a blank app and save SamplingVisualizer.mlapp beside the helper files. Use one axes, numeric fields and an Update button. Set the numeric field limits to the same operating ranges as the core function.

| Component name | Purpose |
| --- | --- |
| FrequencyField, SamplingRateField | Set f and fs |
| AmplitudeField, PhaseField, DurationField | Set A, phaseDeg and T |
| UpdateButton | Recalculate and redraw once |
| UIAxes | Display the reference, samples and equivalent sinusoid |
| StatusLabel | Show sampling status, fs/2, apparent frequency and sample count |

Readiness test: change frequency from 3 to 7 Hz, set fs to 10 samples/s, press Update, and reproduce the verified script plot. Add the other controls one at a time. Do not add sliders until this works reliably.

## 7 Use one shared update path

For the first interface, numeric fields are the parameter source. Keep one private updateVisualization method. The UpdateButtonPushed callback calls it; startupFcn sets defaults and calls it once. You do not need a separate app.Params structure or slider synchronization yet.

function UpdateButtonPushed(app, event)
    updateVisualization(app);
end

In updateVisualization, read the five numeric fields, call calculateSampling, and draw all three series on app.UIAxes. Refresh StatusLabel from the returned results. Use a try/catch around input validation so an invalid request shows a useful message and returns before clearing the previous plot.

data = calculateSampling(app.FrequencyField.Value, ...
    app.SamplingRateField.Value, app.AmplitudeField.Value, ...
    app.PhaseField.Value, app.DurationField.Value);

Flow: read fields → validate and calculate → draw → update labels. Keep the mathematical formulas in the helper function so the script and app cannot drift apart. Use App Designer generated callbacks instead of manually editing generated component code [2].

## 8 Keep interaction responsive and predictable

With an Update button, clearing and redrawing app.UIAxes is acceptable at these data sizes. Use cla(app.UIAxes), explicitly target the axes in plot and stem, set hold on while adding series, and turn hold off afterward. Recreate the legend once per completed redraw.

Set the horizontal limits to [0 T] and use symmetric vertical limits with a nonzero minimum span when A = 0.

Use solid and dashed lines plus markers; do not communicate sampling status with color alone.

Validate and calculate before modifying the plot. Keep the last valid result when an input is rejected.

## Optional polish after Milestone C

Add frequency and sampling-rate sliders one at a time. Start with ValueChangedFcn, which updates after release. Only then consider live ValueChangingFcn, paired-field synchronization, cached graphics handles, XData/YData updates, app.Params, presets and Reset.

For live dragging, read event.Value and do not assign the slider’s own Value inside its ValueChangingFcn [1]. Programmatic presets should synchronize controls and call the update method explicitly. Use drawnow limitrate only if live dragging needs it. None of this is a prerequisite for the verified core.

## 9 Verify five teaching examples

Use A = 1 and T = 1 for all five cases. Enter the parameters manually in the script or numeric fields. A preset dropdown is an optional convenience after the calculations are verified.

| Preset | f | fs | Phase | Expected observation |
| --- | --- | --- | --- | --- |
| Below Nyquist | 3 Hz | 20 samples/s | 0° | Apparent frequency is 3 Hz |
| Clear aliasing | 7 Hz | 10 samples/s | 0° | Apparent frequency is 3 Hz; signed frequency is −3 Hz |
| Nyquist: zero phase | 5 Hz | 10 samples/s | 0° | All samples are approximately zero |
| Nyquist: shifted phase | 5 Hz | 10 samples/s | 90° | Samples alternate between +1 and −1 |
| Apparent constant | 10 Hz | 10 samples/s | 30° | Every sample is approximately 0.5 |

Each example should include a one-sentence explanation in the README. For example:

“These samples are consistent with both the original 7 Hz signal and the displayed −3 Hz sinusoid.”

Avoid implying that finite samples uniquely identify an original continuous signal without assumptions.

## 10 Verify the mathematics and the interface

Create verifySampling.m before adding more features.

Start with the central invariant:

data = calculateSampling(7,10,1,0,1);

assert(abs(data.fAlias - 3) < 1e-10);
assert(abs(data.fSigned + 3) < 1e-10);
assert(max(abs(data.xs - data.xsAlias)) < 1e-10);

Add checks for:

| Test | Expected result |
| --- | --- |
| 3 Hz at 20 samples/s | Apparent frequency = 3 Hz |
| 5 Hz at 10 samples/s, phase 0° | Samples approximately zero |
| 5 Hz at 10 samples/s, phase 90° | Samples alternate ±1 |
| 10 Hz at 10 samples/s, phase 30° | Samples approximately 0.5 |
| 27 Hz at 10 samples/s | Signed frequency = −3 Hz |
| Zero amplitude | All waveform values are zero |
| Zero frequency, nonzero phase | Constant value A sin φ |
| Noninteger T*fs | No sample beyond T |
| Invalid input | Clear validation error |

Also test sample equivalence across several nonzero phases. This catches a missing frequency sign that a visual inspection might overlook.

Milestone B acceptance checks:

The script runs from a fresh session, the five examples pass, sample-equivalence error is below tolerance for several phases, and invalid inputs fail clearly.

You can explain the signed alias frequency and why the dense reference vector is different from sample times.

Milestone C acceptance checks:

Update produces the same numerical result as the script, all fields have correct units and limits, invalid values are rejected, and the window closes and reopens with defaults.

If sliders or presets are added later, also test synchronization, reset, visibility, repeated dragging and resizing. Do not require these checks before those features exist.

## 11 Follow this build schedule

The original 12–20 hour estimate was too optimistic for learning MATLAB and App Designer from the beginning. Use the estimates below for focused learning, practice and implementation. These are planning allowances, not measured completion times.

| Stage | Effort | Exit requirement |
| --- | --- | --- |
| Signals review and setup | 2–3 h | Summary and a saved script that runs |
| Attaway Chapters 1–3 essentials | 8–12 h | Time vectors and a labeled sine plot |
| Milestone A script prototype | 4–6 h | Reference, samples and three sampling rates |
| Selected Attaway Chapters 4–6 plus Milestone B | 8–12 h | Function, validation, five examples and assertions |
| Documentation and core catch-up | 3–4 h | README, figures and rerun from fresh session |
| Milestone C basic App Designer interface | 6–10 h | Numeric fields and Update reproduce the script |
| Optional interface polish | 6–10 h extra | Sliders and presets tested separately |

Budget 25–37 hours for preparation and the verified core, or 31–47 hours including the basic interface. At 8–10 total study hours per week, allow roughly 3–5 active weeks for the core and 4–6 active weeks through the basic interface. Exam breaks extend elapsed time. The optional polish is additional.

These hours include the targeted MATLAB reading and exercises; do not add a second full textbook schedule on top. During the MATLAB block, use roughly 4–5 hours for reading/worked examples, 2 hours for targeted exercises, and 2–3 hours for building and checking. The earlier 8–10 hours/week is a planning assumption; if only 4–5 hours/week is available, allow roughly 7–12 active weeks through the basic interface.

## Calendar fit

Career planning tentatively placed Attaway on November 23–December 11, 2026, an exam/recovery pause on December 12–January 2, and Holton Chapter 6 on January 3–16, 2027. Use those as provisional windows, not proof of readiness. Aim for the basic script in the Attaway window; finish any remaining selected MATLAB material before opening Holton. Move later dates if Chapter 10 or programming practice takes longer.

During Holton Chapter 6, use the existing script for sampling experiments and finish the verified core if needed. Do not force the full GUI into the same two-week period. If interface work exceeds its allowance or threatens the next DFT/FFT block, freeze the script release, continue the career-study sequence, and return to the interface in a separate project block.

If you are stuck for two focused sessions, reduce the problem to one fixed sinusoid and one plot; inspect vector sizes and sample times. Resume one feature at a time. Readiness is demonstrated by the exit checks, not by the number of pages read.

## 12 Deliver the core before polishing the interface

The README should contain:

The purpose of the visualizer.

MATLAB R2026b as the target environment.

How to run sampling_demo and verifySampling; add app instructions when Milestone C is complete.

Parameter definitions and units.

The alias-frequency equations.

Figures for the five teaching examples, with the parameter values and expected observations.

The distinction between the reference curve, samples, and sample-equivalent sinusoid.

Known limitations and future extensions.

For Milestone B, share the script, numerical function, verification script and README together. After Milestone C, include the .mlapp in that same folder. Packaging is optional. If packaging later, use the R2026b workflow rather than older instructions for creating new .mlappinstall files [3].

Milestone B is complete when another MATLAB user can run the script and checks and reproduce all five cases by editing the documented parameters. Milestone C is complete when the same cases can be reproduced through numeric controls and Update. The core is a valid first portfolio project even before interface polish.

Your first action after Chapter 10 is the short review and Attaway Chapter 1. Your first coding milestone after Chapter 3 is one reference sine plot with exact sample markers. Extract calculateSampling.m only after that script works. Continue afterward toward Holton DFT/FFT, the audio analyzer, filtering and the later verified BPSK link.

## References

[1] MathWorks slider documentation
https://www.mathworks.com/help/matlab/ref/matlab.ui.control.slider.html

[2] App Designer callbacks
https://www.mathworks.com/help/matlab/creating_guis/write-callbacks-for-gui-in-app-designer.html

[3] MathWorks packaging version note
https://www.mathworks.com/help/matlab/ref/matlab.apputil.package.html

[4] MathWorks App Designer introductory tutorial
https://www.mathworks.com/help/matlab/creating_guis/create-a-simple-app-or-gui-using-app-designer.html

Planning basis: Career planning project, “Refine DSP study plan,” latest chapter-specific plan dated October 22, 2026, checked October 26, 2026. The plan records completed Signals and Systems Chapters 5 and 9, finishing Chapters 6 and 10 next, selected Attaway reading, one active textbook, and the sampling → audio analyzer → BPSK progression. Chapter 10 completion and MATLAB proficiency are not assumed to be demonstrated. Updated October 29, 2026 to MATLAB R2026b and an explicit Attaway fourth-edition reading basis.

[5] MathWorks R2026b workflow changes

https://blogs.mathworks.com/matlab/2026/10/01/a-look-at-some-of-whats-new-in-matlab-r2026b/