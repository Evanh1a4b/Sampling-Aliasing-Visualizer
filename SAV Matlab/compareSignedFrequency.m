clear;
clc;
close all;

A = 1;
f = 7;
fs = 10;
phi = 30*pi/180;

t = linspace(0,1,2001);
ts = (00:10) / fs;

xs = A*sin(2*pi*f*ts + phi);

fSigned = f - fs*round(f/fs);
fAlias = abs(fSigned);

xSigned = A*sin(2*pi*fSigned*t + phi);

phiPositive = pi - phi;
xPositive = A*sin(2*pi*fAlias*t + phiPositive);

xUnchanged = A*sin(2*pi*fAlias*t + phi);
figure;
plot(t, xSigned, 'b-', 'LineWidth', 2);
hold on;

plot(t, xPositive, 'r--', 'LineWidth', 2);
plot(t, xUnchanged, 'g-.', 'LineWidth', 2);
stem(ts,xs, 'filled');
hold off;

xlabel('Time (seconds)');
ylabel('Amplitude');
legend('Signed frequency', 'Positive frequency, adjusted phase', 'Positive frequency, unchanged phase', 'Original samples');
grid on;

assert(max(abs(xSigned - xPositive)) < 1e-10);