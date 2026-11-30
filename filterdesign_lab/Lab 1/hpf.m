HPF=[zeros(1,6000) ones(1, 4000)];
f=linspace(0, 22100, 10000);

plot(f, HPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal HPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on
