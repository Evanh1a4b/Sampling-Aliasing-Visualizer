function [ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T)
% Calculate exact samples of a sine wave
% f: signal frequency 
% fs: sampling rate in samples/second
% A: amplitude
% phaseDeg: phase in degrees
% T: duration in seconds

% Input validation
validateattributes(f, {'numeric'}, {'real', 'finite', 'scalar', 'nonnegative'});
validateattributes(fs, {'numeric'}, {'real', 'finite', 'scalar', 'positive'});
validateattributes(A, {'numeric'}, {'real', 'finite', 'scalar', 'nonnegative'})
validateattributes(phaseDeg, {'numeric'}, {'real', 'finite', 'scalar'})
validateattributes(T, {'numeric'}, {'real', 'finite', 'scalar', 'positive'})



phi = phaseDeg*pi/180;

n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts + phi);

fSigned = f - fs*round(f/fs);

end
