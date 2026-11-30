clc;
clear;
close all;

w = 0:30:360;

% Magnitude using:
% 10*log10(1+r^2-2*r*cos(w-theta))

M1 = 10*log10(1 + 2.7573^2 ...
    - 2*2.7573*cosd(w-180));

M2 = 10*log10(1 + 1.0431^2 ...
    - 2*1.0431*cosd(w-68.77));

M3 = 10*log10(1 + 1.0431^2 ...
    - 2*1.0431*cosd(w+68.77));

% Total magnitude in dB
Magnitude_dB = M1 + M2 + M3;

% Table
T = table(w.', Magnitude_dB.', ...
    'VariableNames', {'Frequency_deg','Magnitude_dB'});

disp(T);

% Plot
figure;
plot(w, Magnitude_dB, '-o', 'LineWidth', 1.5);
grid on;
xlabel('Frequency (degrees)');
ylabel('Magnitude (dB)');
title('Magnitude Response');
xticks(0:30:360);