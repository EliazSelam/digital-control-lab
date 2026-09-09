clc; clear; close all;
% S1: three stable poles, no zeros
S1 = tf(1, [0.2, 1]) * tf(1, [0.1, 1]) * tf(1, [2, 1]);
figure(1); nyquist(S1); grid on; title('Nyquist — S1 (Open Loop)')
figure(2); bode(S1);    grid on; title('Bode — S1 (Open Loop)')
Kc = 34.67;
K = Kc * [0.5, 0.8, 1.5];
for i = 1:length(K)
    S  = tf(K(i), [0.2,1]) * tf(1,[0.1,1]) * tf(1,[2,1]);
    Sc = minreal(S / (1 + S));
    figure(2+i); step(Sc); grid on;
    title(['Step Response  K = ', num2str(K(i))]);
    xlabel('Time (seconds)'); ylabel('Amplitude')
    figure(5+i); nyquist(S); grid on;
    title(['Nyquist — Open Loop  K = ', num2str(K(i))])
end
