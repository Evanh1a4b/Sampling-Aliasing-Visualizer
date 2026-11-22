clear;
clc;
close all;

fs = 10;

f = 0:0.01:30;

fSigned = f - fs*round(f/fs);
fAlias = abs(fSigned);

subplot(2, 1, 1);
plot(f, fSigned, 'b-', 'LineWidth', 2);
xlabel('Original frequency (Hz)');
ylabel('Signal frequency (Hz)');
title('Signed Sample-Equivalent Frequency');
grid on;

subplot(2, 1, 2);
plot(f, fAlias, 'r-', 'LineWidth', 2);
xlabel('Original frequency (Hz)');
ylabel('Alias magnitude (Hz)');
title('Apparent Frequency Magnitude');
grid on;