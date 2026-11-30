%% Experiment 4: Delta Modulation (DM)
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016

clc; clear; close all;

%% ---- Parameters ----
fm = 1;              % Signal frequency (Hz)
fs = 64;             % Sampling frequency (much higher than signal)
A = 1;               % Amplitude
delta = 0.2;         % Step size (try 0.1 for overload, 0.5 for granular)

%% ---- Signal ----
t = 0 : 1/fs : 2 - 1/fs;
x = A * sin(2*pi*fm * t);
N = length(x);

%% ---- DM Encoder ----
x_approx = zeros(1, N);  % Staircase approximation
dm_bits = zeros(1, N);   % Encoded bits (1 or 0)
x_approx(1) = 0;

for k = 2:N
    if x(k) >= x_approx(k-1)
        dm_bits(k) = 1;
        x_approx(k) = x_approx(k-1) + delta;
    else
        dm_bits(k) = 0;
        x_approx(k) = x_approx(k-1) - delta;
    end
end

fprintf('Step size delta = %.2f\n', delta);
fprintf('First 20 bits: %s\n', num2str(dm_bits(1:20)));

%% ---- DM Decoder ----
% Integrate the bit stream (simple accumulator + low-pass filter)
x_decoded = zeros(1, N);
x_decoded(1) = 0;
for k = 2:N
    if dm_bits(k) == 1
        x_decoded(k) = x_decoded(k-1) + delta;
    else
        x_decoded(k) = x_decoded(k-1) - delta;
    end
end

% Low-pass filter to smooth decoded signal
fc = 2 * fm;            % Cutoff frequency
[b, a] = butter(4, fc/(fs/2)); % 4th-order Butterworth
x_smooth = filtfilt(b, a, x_decoded);

%% ---- Error ----
error = x - x_smooth;
SQNR = 10 * log10(mean(x.^2) / mean(error.^2));
fprintf('DM SQNR: %.2f dB\n', SQNR);

%% ---- Plot ----
figure('Name','Delta Modulation','NumberTitle','off','Position',[100 50 900 700]);

subplot(4,1,1);
plot(t, x, 'b', 'LineWidth', 1.5); hold on;
stairs(t, x_approx, 'r', 'LineWidth', 1.0);
legend('Original','DM Staircase');
title(sprintf('DM Encoding (\\delta = %.2f)', delta));
ylabel('Amplitude'); grid on;

subplot(4,1,2);
stairs(t, dm_bits, 'k', 'LineWidth', 1.5);
ylim([-0.2 1.2]);
title('DM Bit Stream (1-bit output)');
ylabel('Bit'); grid on;

subplot(4,1,3);
plot(t, x, 'b--', 'LineWidth', 1.2); hold on;
plot(t, x_smooth, 'r', 'LineWidth', 1.5);
legend('Original','Decoded (LPF)');
title(sprintf('Decoded Signal (SQNR = %.2f dB)', SQNR));
ylabel('Amplitude'); grid on;

subplot(4,1,4);
plot(t, error, 'k', 'LineWidth', 1.2);
title('Reconstruction Error');
ylabel('Error'); xlabel('Time (s)'); grid on;

sgtitle(['Delta Modulation (DM) - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');

%% ---- Demonstrate Slope Overload ----
figure('Name','Slope Overload Comparison','NumberTitle','off','Position',[100 50 900 400]);

deltas = [0.1, 0.3, 0.6];
cols = {'r','g','m'};
plot(t, x, 'b', 'LineWidth', 2); hold on;

for d = 1:3
    app_tmp = zeros(1, N); app_tmp(1) = 0;
    for k = 2:N
        if x(k) >= app_tmp(k-1)
            app_tmp(k) = app_tmp(k-1) + deltas(d);
        else
            app_tmp(k) = app_tmp(k-1) - deltas(d);
        end
    end
    stairs(t, app_tmp, cols{d}, 'LineWidth', 1.2, ...
        'DisplayName', sprintf('\\delta = %.1f', deltas(d)));
end
legend('Original','\delta=0.1 (overload)','\delta=0.3 (good)','\delta=0.6 (granular)');
title('Effect of Step Size in Delta Modulation');
ylabel('Amplitude'); xlabel('Time (s)'); grid on; xlim([0 1]);