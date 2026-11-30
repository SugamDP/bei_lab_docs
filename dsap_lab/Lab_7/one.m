close all;
clc;

disp('Enter the IIR filter design specifications');

rp = input('Enter the passband ripple (dB): ');
rs = input('Enter the stopband ripple (dB): ');
fp = input('Enter the passband frequency (Hz): ');
fs = input('Enter the stopband frequency (Hz): ');
Fs = input('Enter the sampling frequency (Hz): ');

% Normalize frequencies
wp = 2 * fp / Fs;
ws = 2 * fs / Fs;

% Calculate filter order and cutoff frequency
[n, wn] = buttord(wp, ws, rp, rs);

disp('Order of Filter (N):');
disp(n);
disp('Cutoff Frequency (Wn):');
disp(wn);

ch = input('Select filter type (1: LPF, 2: HPF): ');

switch ch

    case 1
        % Low Pass Filter
        disp('Frequency Response of Butterworth IIR LPF');

        [b, a] = butter(n, wn);

        [H, w] = freqz(b, a, 512, Fs);

        mag = 20 * log10(abs(H));
        phase = angle(H);

        subplot(2,1,1);
        plot(w, mag, 'LineWidth', 1.5);
        grid on;
        
        
        
        
        
        
        
        
        
        
        
        
        ylabel('Magnitude (dB)');
        xlabel('Frequency (Hz)');
        title('Magnitude Response of Butterworth LPF');

        subplot(2,1,2);
        plot(w, phase, 'LineWidth', 1.5);
        grid on;
        ylabel('Phase (radians)');
        xlabel('Frequency (Hz)');
        title('Phase Response of Butterworth LPF');

    case 2
        % High Pass Filter
        disp('Frequency Response of Butterworth IIR HPF');

        [b, a] = butter(n, wn, 'high');

        [H, w] = freqz(b, a, 512, Fs);

        mag = 20 * log10(abs(H));
        phase = angle(H);

        subplot(2,1,1);
        plot(w, mag, 'LineWidth', 1.5);
        grid on;
        ylabel('Magnitude (dB)');
        xlabel('Frequency (Hz)');
        title('Magnitude Response of Butterworth HPF');

        subplot(2,1,2);
        plot(w, phase, 'LineWidth', 1.5);
        grid on;
        ylabel('Phase (radians)');
        xlabel('Frequency (Hz)');
        title('Phase Response of Butterworth HPF');

    otherwise
        disp('Invalid choice! Please enter 1 for LPF or 2 for HPF.');

end