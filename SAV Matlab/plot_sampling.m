clear;
clc;
close all;

data = calculateSampling(7, 10, 1, 30, 1);

figure;
plot(data.t, data.x, 'b-', 'LineWidth',1.5);
hold on;
plot(data.t, data.xAlias, 'r--', 'LineWidth', 1.5);
stem(data.ts, data.xs, 'r', 'filled');
hold off;

xlabel('Time (seconds)');
ylabel('Amplitude');
title('Sampling and Aliasing');
legend('Original', 'Sample-equivalent', 'Samples');
grid on;