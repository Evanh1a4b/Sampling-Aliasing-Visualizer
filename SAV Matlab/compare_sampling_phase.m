clear;
clc;
close all;

cases = [
    3, 20, 0;
    7, 10, 0;
    5, 10, 0;
    5, 10, 90;
    10, 10, 30
]; 

A = 1;
T = 1;


%phaseDeg = 30; %Phase in degree
%phi = phaseDeg*pi/180; %Convert to radian

%t = linspace(0, T, 2001);
%x = A*sin(2*pi*f*t + phi);

%samplingRates = [30, 20, 14, 10];

figure;

for k = 1:size(cases, 1)
    f = cases(k, 1);
    fs = cases(k, 2);
    phaseDeg = cases(k, 3);

    %Calculate samples
    %n = 0:floor(T*fs);
    %ts = n/fs;
    %xs = A*sin(2*pi*f*ts + phi);

    %Calculate sample-equivalent sinusoid 
    %fSigned = f - fs*round(f/fs);
    %[ts, xs, fSigned] = calculateSamples(f, fs, A, phaseDeg, T)
    %xAlias = A*sin(2*pi*fSigned*t + phi)
    
    %Verify agreement at the sample times
    %xsAlias = A*sin(2*pi*fSigned*ts + phi);
    %assert(max(abs(xs - xsAlias)) < 1e-10);
    
    %nyquist = fs/2;
    %tol = 1e-10*max([1, f, fs]);

    %if abs(f - nyquist) <= tol
    %    status = 'At Nyquist boundary';
    %elseif f < nyquist
    %        status = 'Below Nyquist boundary';
    %else
    %    status = 'Above Nyquist limit: Aliasing';
    %end

    %status = classifySampling(f, fs);

    %Select one of plot areas
    subplot(3, 2, k);

    %plot(t, x, 'b-', 'LineWidth',1.2); % Original graph
    %hold on;
    %plot(t, xAlias, 'g--', 'LineWidth',1.2); % Alias graph
    %stem(ts, xs, 'r', 'filled'); % Samples
    %hold off;

    %title({sprintf('f = %g Hz, fs = %g samples/s', f, fs), status});
    %xlabel('Time (Seconds)');
    %ylabel('Amplitude');
    %ylim([-1.2, 1.2]);
    %grid on;
    
    plotSampling(f, fs, A, phaseDeg, T);

end

legend('Original', 'Sample-equivalment', 'Samples');