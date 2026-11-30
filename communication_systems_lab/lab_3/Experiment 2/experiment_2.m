%% Experiment 2: Pulse Code Modulation (PCM)
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016

clc; clear; close all;

%% ---- Parameters ----
fm = 1;              % Signal frequency (Hz)
fs = 8 * fm;         % Sampling frequency (Nyquist: >= 2*fm)
n = 3;               % Bits per sample
L = 2^n;             % Quantization levels
A = 1;               % Signal amplitude

%% ---- Original analog signal ----
t_analog = 0 : 0.001 : 1;
x_analog = A * sin(2*pi*fm * t_analog);

%% ---- Sampling ----
t_sample = 0 : 1/fs : 1;
x_sample = A * sin(2*pi*fm * t_sample);

%% ---- Uniform Quantization ----
x_min = -A;
x_max = A;
delta = (x_max - x_min) / L; % Step size

% Map each sample to a quantization level index (0 to L-1)
x_norm = (x_sample - x_min) / delta; % Normalize
x_idx = min(floor(x_norm), L-1);     % Level index
x_quant = x_idx * delta + x_min + delta/2; % Quantized value (mid-tread/mid-rise)

%% ---- Encoding (Binary) ----
disp('=== PCM Encoded Bit Stream ===');
for k = 1:length(x_idx)
    bin_code = dec2bin(x_idx(k), n);
    fprintf('Sample %2d: Amplitude = %6.3f --> Level %2d --> %s\n', ...
            k, x_sample(k), x_idx(k), bin_code);
end

%% ---- Reconstruction (Decoding + Zero-Order Hold) ----
x_recon = zeros(1, length(t_analog));
for k = 1:length(t_sample)-1
    idx_start = round((t_sample(k) / t_analog(end)) * (length(t_analog)-1)) + 1;
    idx_end = round((t_sample(k+1) / t_analog(end)) * (length(t_analog)-1));
    x_recon(idx_start : idx_end) = x_quant(k);
end

%% ---- Quantization Error ----
% Using interp1 to create a continuous signal of the quantized values for error calculation
x_quant_full = interp1(t_sample, x_quant, t_analog, 'previous', 'extrap');
q_error = x_analog - x_quant_full;

%% ---- SQNR Calculation ----
signal_power = mean(x_analog.^2);
noise_power = mean(q_error.^2);
SQNR_dB = 10 * log10(signal_power / noise_power);
theo_SQNR = 6.02*n + 1.76;

fprintf('\n=== Performance Metrics ===\n');
fprintf('Number of bits (n)     : %d\n', n);
fprintf('Quantization levels (L): %d\n', L);
fprintf('Step size (delta)      : %.4f V\n', delta);
fprintf('Measured SQNR          : %.2f dB\n', SQNR_dB);
fprintf('Theoretical SQNR       : %.2f dB\n', theo_SQNR);

%% ---- Plotting ----
figure('Name','PCM','NumberTitle','off','Position',[100 50 900 700]);

subplot(4,1,1);
plot(t_analog, x_analog, 'b', 'LineWidth', 1.5); hold on;
stem(t_sample, x_sample, 'r', 'filled', 'MarkerSize', 5);
title('Original Analog Signal and Sampled Values');
ylabel('Amplitude'); legend('Analog','Samples'); grid on;

subplot(4,1,2);
stairs(t_sample, x_quant, 'm', 'LineWidth', 1.5);
title(sprintf('Quantized Signal (n = %d bits, L = %d levels)', n, L));
ylabel('Amplitude'); grid on;

subplot(4,1,3);
plot(t_analog, x_analog, 'b--', 'LineWidth', 1.2); hold on;
plot(t_analog, x_recon, 'r', 'LineWidth', 1.5);
title('Reconstructed Signal vs Original');
ylabel('Amplitude'); legend('Original','Reconstructed'); grid on;

subplot(4,1,4);
plot(t_analog, q_error, 'k', 'LineWidth', 1.2);
title(sprintf('Quantization Error (SQNR = %.2f dB)', SQNR_dB));
ylabel('Error'); xlabel('Time (s)'); grid on;

sgtitle(['Pulse Code Modulation (PCM) - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');