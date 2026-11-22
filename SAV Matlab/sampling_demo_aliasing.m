clear; %Remove variables from workspace
clc; %Clear command window text
close all; %Close all open figure

%Signal and sampling settings
A = 1; 
f = 7; %Signal frequency 
fs = 10; %Sampling rate 
T = 1;

%Dense time vector for drawing reference curve 
t = linspace(0,T,2001);
x = A*sin(2*pi*f*t);

%Exact sample times and sampled values 
n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts);

%Find a frequency that produces the same samples 
fSigned = f - fs*round(f/fs);
xAlias = A*sin(2*pi*fSigned*t);

%Display the reference curve and samples 
figure;
plot(t, x,'-b', 'LineWidth', 1.5);
hold on;
plot(t, xAlias, 'y--', 'LineWidth',1.5);
stem(ts, xs, 'r', 'filled');
hold off;

xlabel('Time (Seconds)');
ylabel('Amplitude');
title('Different Signals, Identical Samples');
legend('Original signal', 'Sample-equivalent sinusoid', 'Samples');
grid on;