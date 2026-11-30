BPF=[zeros(1,3500) ones(1, 3000) zeros(1, 3500)];
f=linspace(0, 22100, 10000);

plot(f, BPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal BPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on
