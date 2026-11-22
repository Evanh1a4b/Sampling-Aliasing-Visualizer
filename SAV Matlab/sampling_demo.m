clear; %Remove variables from workspace
clc; %Clear command window text
close all; %Close all open figure

%Signal and sampling settings
A = 1; 
f = 3; %Signal frequency 
fs = 20; %Sampling rate 
T = 1;

%Dense time vector for drawing reference curve 
t = linspace(0,T,2001);
x = A*sin(2*pi*f*t);

%Exact sample times and sampled values 
n = 0:floor(T*fs);
ts = n/fs;
xs = A*sin(2*pi*f*ts);

%Display the reference curve and samples 
figure;
plot(t, x,'-b', 'LineWidth', 1.5);
hold on;
stem(ts, xs, 'r', 'filled');
hold off;

xlabel('Time (Seconds)');
ylabel('Amplitude');
title('Sine Wave and Its Samples');
legend('Reference signal', 'Samples');
grid on;