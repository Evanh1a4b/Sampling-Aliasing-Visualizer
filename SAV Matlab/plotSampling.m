function plotSampling(f, fs, A, phaseDeg, T)

[ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T);
status = classifySampling(f, fs);

phi = phaseDeg*pi/180;
numPoints = max(2001, ceil(f*T*100) + 1);
t = linspace(0, T, numPoints);

x = A*sin(2*pi*f*t + phi);
xAlias = A*sin(2*pi*fSigned*t + phi);

plot(t, x, 'b-', 'LineWidth', 2);
hold on;
plot(t, xAlias, 'y--', 'LineWidth',2);
stem(ts, xs, 'r',"filled");
hold off;

xlabel('Time (seconds)');
ylabel('Amplitude');
legend('Original', 'Sample-equivalent', 'Samples');
title({sprintf('f = %g Hz, fs = %g samples/s', f, fs), status});
grid on;

end