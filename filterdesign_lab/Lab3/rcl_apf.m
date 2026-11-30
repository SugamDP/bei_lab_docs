 R = input('Enter the value of Resistane (0hm) R=');
 L = input('Enter the value of Inductance (H) L=');
 C = input('Enter the value of Capacitance (F) C=');
 K=1;
 
 num = [1 (-R/L) (1/(L*C))];
 den = [1 (R/L) (1/L*C)];
 disp('Transfer Function of System is')
 G=K*tf(num, den)
 
 bode(G)
 
 title('Magnitude and Phase Response')
 xlabel('Angular Frequency')
 grid on
 
 disp('Anglar Frequency (W0) and Frequency(f):')
 W0=sqrt(1/(L*C))
 f=W0/(2*pi)
 
 Poles=roots([1 R/L 1/(L*C)])