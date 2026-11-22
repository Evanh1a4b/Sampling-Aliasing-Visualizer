clear;
clc;

tol = 1e-10;

% Test 1: 7Hz sampled at 10 samples/s
[ts, xs, fSigned] = calculateSamples(7, 10, 1, 0, 1);

assert(abs(fSigned - (-3)) < tol);

xsAlias = sin(2*pi*fSigned*ts);
assert(max(abs(xs - xsAlias)) < tol);

% Test 2: At Nyquist, with zero phase
[ts, xs, fSigned] = calculateSamples(5, 10, 1, 0, 1);

assert(max(abs(xs)) < tol);

% Test 3: At Nyquist, with 90-degree phase
[ts, xs, fSigned] = calculateSamples(5, 10, 1, 90, 1);

n = 0:(length(ts) - 1);
expected = (-1).^n;
assert(max(abs(xs - expected)) < tol);

% Test 4: Aliasing with nonzero phase
phaseDeg = 30;
[ts, xs, fSigned] = calculateSamples(7, 10, 1, phaseDeg, 1);

phi = phaseDeg*pi/180;
xsAlias = sin(2*pi*fSigned*ts + phi);

assert(max(abs(xs - xsAlias)) < tol);

% Test 5: Duration ends between sample times
[ts, xs, fSigned] = calculateSamples(3, 10, 1, 0, 0.95);

assert(length(ts) == 10);
assert(abs(ts(end) - 0.9) < tol);
assert(all(ts <= 0.95));

% Test 6: Reject a zero sampling rate
errorCaught = false;

try
    calculateSamples(7, 0, 1, 0, 1);
catch 
    errorCaught = true;
end

assert(errorCaught, 'The function should reject fs = 0.');

% A full cycle between samples produce constant values 
[ts, xs, fSigned] = calculateSamples(10, 10, 1, 30 ,1);

assert(abs(fSigned) < tol);
assert(max(abs(xs - 0.5)) < tol);

% Check sample equivalence across multiple frequencies and phases 
frequencies = [0, 3, 5, 7, 10, 27, 50];
phases = [-180, -90, 0, 30, 90, 180];

fs = 10;
A = 2;
T = 0.95;
checkCount = 0;

for i = 1:length(frequencies)
    for j = 1:length(phases)
        f = frequencies(i);
        phaseDeg = phases(j);
        [ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T);

        phi = phaseDeg*pi/180;
        xsAlias = A*sin(2*pi*fSigned*ts + phi);

        sampleError = max(abs(xs - xsAlias));

        message = sprintf('Sample mismatch at f = %g Hz, phase = %g degrees', f, phaseDeg);

        assert(sampleError < tol, message);

        checkCount = checkCount + 1;
    end
end

fprintf('Passed %d sample-equivalence checks.\n', checkCount);

disp('All tests passed.');
