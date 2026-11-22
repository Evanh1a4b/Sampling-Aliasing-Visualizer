clear;
clc;
close all;

A = 1;
f = 7;
T = 1;

t = linspace(0, T, 2001);
x = A*sin(2*pi*f*t);

samplingRates = [30, 20, 14, 10];

figure;

for k = 1:length(samplingRates)
    fs = samplingRates(k);

    %Calculate samples
    n = 0:floor(T*fs);
    ts = n/fs;
    xs = A*sin(2*pi*f*ts);

    %Calculate sample-equivalent sinusoid 
    fSigned = f - fs*round(f/fs);
    xAlias = A*sin(2*pi*fSigned*t);

    %Select one of four plot areas
    subplot(2, 2, k);

    plot(t, x, 'b-', 'LineWidth',1.2);
    hold on;
    plot(t, xAlias, 'g--', 'LineWidth',1.2);
    stem(ts, xs, 'r', 'filled');
    hold off;

    title(sprintf('Sampling rate = %g samples/s', fs));
    xlabel('Time (Seconds)');
    ylabel('Amplitude');
    ylim([-1.2, 1.2]);
    grid on;
end

legend('Original', 'Sample-equivalment', 'Samples');