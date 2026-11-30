BSF=[ones(1,3500) zeros(1, 3000) ones(1, 3500)];
f=linspace(0, 22100, 10000);

plot(f, BSF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal BSF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on
