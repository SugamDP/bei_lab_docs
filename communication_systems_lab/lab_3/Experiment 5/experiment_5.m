%% Experiment 5: ASK, FSK and PSK Modulation
% Name: Sugam Dev Pant
% Roll No: HCE079BEI016

clc; clear; close all;

%% ---- Parameters ----
data = [1 0 1 1 0 1 0 0]; % Binary data
N = length(data);         % Number of bits
Tb = 1;                   % Bit duration (s)
fc = 5;                   % Carrier frequency (Hz)
f1 = 5;                   % FSK: frequency for bit '1'
f2 = 10;                  % FSK: frequency for bit '0'
fs = 200;                 % Samples per second
A = 1;                    % Carrier amplitude

%% ---- Time vectors ----
t_bit = 0 : 1/fs : Tb - 1/fs;    % Time for one bit
t_tot = 0 : 1/fs : N*Tb - 1/fs;  % Total time
ns = length(t_bit);              % Samples per bit

%% ---- Build modulated signals ----
ask_sig = zeros(1, N*ns);
fsk_sig = zeros(1, N*ns);
psk_sig = zeros(1, N*ns);
data_sig = zeros(1, N*ns); % NRZ data waveform

for k = 1:N
    idx = (k-1)*ns + 1 : k*ns;
    
    if data(k) == 1
        ask_sig(idx) = A * cos(2*pi*fc * t_bit);       % ASK: Carrier Present
        fsk_sig(idx) = A * cos(2*pi*f1 * t_bit);       % FSK: f1
        psk_sig(idx) = A * cos(2*pi*fc * t_bit);       % BPSK: 0 deg phase
        data_sig(idx) = 1;
    else
        ask_sig(idx) = 0;                             % ASK: No Carrier (OOK)
        fsk_sig(idx) = A * cos(2*pi*f2 * t_bit);       % FSK: f2
        psk_sig(idx) = -A * cos(2*pi*fc * t_bit);      % BPSK: 180 deg phase
        data_sig(idx) = 0;
    end
end

%% ---- Plot Modulated Signals ----
figure('Name','Digital Modulation','NumberTitle','off','Position',[100 50 950 750]);

subplot(4,1,1);
stairs(t_tot, data_sig, 'k', 'LineWidth', 2);
ylim([-0.2 1.4]);
title('Binary Data (NRZ)');
ylabel('Bit'); grid on;
for k = 1:N-1
    xline(k*Tb, '--r', 'LineWidth', 0.8);
end

subplot(4,1,2);
plot(t_tot, ask_sig, 'b', 'LineWidth', 1.2);
title(sprintf('ASK (OOK) -- Carrier f_c = %d Hz', fc));
ylabel('Amplitude'); grid on;
for k = 1:N-1
    xline(k*Tb, '--r', 'LineWidth', 0.8);
end

subplot(4,1,3);
plot(t_tot, fsk_sig, 'r', 'LineWidth', 1.2);
title(sprintf('FSK -- f_1 = %d Hz (bit 1), f_2 = %d Hz (bit 0)', f1, f2));
ylabel('Amplitude'); grid on;
for k = 1:N-1
    xline(k*Tb, '--r', 'LineWidth', 0.8);
end

subplot(4,1,4);
plot(t_tot, psk_sig, 'm', 'LineWidth', 1.2);
title('BPSK -- 0^\circ (bit 1), 180^\circ (bit 0)');
ylabel('Amplitude'); xlabel('Time (s)'); grid on;
for k = 1:N-1
    xline(k*Tb, '--r', 'LineWidth', 0.8);
end

sgtitle(['Digital Modulation: ASK, FSK, PSK - ', 'Sugam Dev Pant (HCE079BEI016)'], ...
    'FontSize', 13, 'FontWeight', 'bold');

%% ---- Power Spectral Density (PSD) ----
figure('Name','PSD Comparison','NumberTitle','off','Position',[100 50 900 500]);

Nfft = 1024;
[Pask, Fask] = periodogram(ask_sig, [], Nfft, fs, 'centered');
[Pfsk, Ffsk] = periodogram(fsk_sig, [], Nfft, fs, 'centered');
[Ppsk, Fpsk] = periodogram(psk_sig, [], Nfft, fs, 'centered');

plot(Fask, 10*log10(Pask), 'b', 'LineWidth', 1.2); hold on;
plot(Ffsk, 10*log10(Pfsk), 'r', 'LineWidth', 1.2);
plot(Fpsk, 10*log10(Ppsk), 'm', 'LineWidth', 1.2);
legend('ASK','FSK','PSK');
xlabel('Frequency (Hz)'); ylabel('Power / Frequency (dB/Hz)');
title('Power Spectral Density Comparison');
grid on; xlim([-30 30]);