clc; clear; close all;
% S4: complex poles + RHP
S4 = tf([5,5],[1,-2,5]) * tf([1,0.1],1) * tf(1,[1,2]) * tf(1,[1,4]);
figure(1); nyquist(S4); grid on; title('Nyquist — S4 (Open Loop)')
figure(2); bode(S4);    grid on; title('Bode — S4 (Open Loop)')
Kc = 2.37;
K = Kc * [0.5, 0.8, 1.5];
for i = 1:length(K)
    S  = tf(K(i)*[5,5],[1,-2,5]) * tf([1,0.1],1) * tf(1,[1,2]) * tf(1,[1,4]);
    Sc = minreal(S / (1 + S));
    figure(2+i); step(Sc); grid on;
    title(['Step Response  K = ', num2str(K(i))]);
    xlabel('Time (seconds)'); ylabel('Amplitude')
    figure(5+i); nyquist(S); grid on;
    title(['Nyquist — Open Loop  K = ', num2str(K(i))])
end
