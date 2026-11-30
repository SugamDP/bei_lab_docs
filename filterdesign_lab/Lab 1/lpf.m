LPF=[ones(1,4000) zeros(1, 6000)];
f=linspace(0, 22100, 10000);

plot(f, LPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal LPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on
