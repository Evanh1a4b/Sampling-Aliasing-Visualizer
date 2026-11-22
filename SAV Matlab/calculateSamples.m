function [ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T)
% Calculate exact samples of a sine wave
% f: signal frequency 
% fs: sampling rate in samples/second
% A: amplitude
% phaseDeg: phase in degrees
% T: duration in seconds

% Input validation
validateattributes(f, {'numeric'}, {'real', 'finite', 'scalar', '>=', 0, '<=', 50}, 'calculateSamples', 'f');
validateattributes(fs, {'numeric'}, {'real', 'finite', 'scalar', '>=', 1, '<=', 200}, 'calculateSamples', 'fs');
validateattributes(A, {'numeric'}, {'real', 'finite', 'scalar', '>=', 0, '<=', 5}, 'calculateSamples', 'A');
validateattributes(phaseDeg, {'numeric'}, {'real', 'finite', 'scalar', '>=', -180, '<=', 180}, 'calculateSamples', 'phaseDeg');
validateattributes(T, {'numeric'}, {'real', 'finite', 'scalar', '>=', 0.1, '<=', 5}, 'calculateSamples', 'T');



phi = phaseDeg*pi/180;

n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts + phi);

fSigned = f - fs*round(f/fs);

end
