# Sampling / Aliasing Visualizer

An educational MATLAB project for exploring how continuous-time sinusoidal signals are sampled and why aliasing occurs. The visualizer is intended to connect signals-and-systems theory with interactive plots, making it easier to understand the relationship between signal frequency, sampling rate, and the apparent frequency of sampled data.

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

- **Environment:** MATLAB R2025b
- **Interface:** MATLAB App Designer
- **Approach:** Separate sampling calculations from plotting and UI callbacks to make the numerical behavior easier to verify.

## Project status

The project is in the planning and development stage. The features above describe the intended scope; implementation and usage instructions will be added as the application is developed.
