LPF=[ones(1,4000) zeros(1, 6000)];
f=linspace(0, 22100, 10000);


subplot(2,2,1);
plot(f, LPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal LPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on


HPF=[zeros(1,6000) ones(1, 4000)];
f=linspace(0, 22100, 10000);

subplot(2,2,2);
plot(f, HPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal HPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on



BPF=[zeros(1,3500) ones(1, 3000) zeros(1, 3500)];
f=linspace(0, 22100, 10000);

subplot(2,2,3);
plot(f, BPF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal BPF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on


BSF=[ones(1,3500) zeros(1, 3000) ones(1, 3500)];
f=linspace(0, 22100, 10000);

subplot(2,2,4);
plot(f, BSF)
xlabel('--------> Frequency(Hz)')
ylabel('--------> Magnitude')
title('Magnitude Response of Ideal BSF')
xlim([-10 22100]);
ylim([-0.25 1.25]);
grid on


