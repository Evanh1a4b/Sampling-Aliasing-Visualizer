function data = calculateSampling(f, fs, A, phaseDeg, T)
[ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T);

phi = phaseDeg*pi/180;

numPoints = max(2001, ceil(100*f*T) + 1);
t = linspace(0, T, numPoints);

data.t = t;
data.x = A*sin(2*pi*f*t + phi);

data.ts = ts;
data.xs = xs;

data.fSigned = fSigned;
data.fAlias = abs(fSigned);
data.xAlias = A*sin(2*pi*fSigned*t + phi);

data.nyquist = fs/2;

end