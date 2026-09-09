clc; clear; close all;
% S3: unstable pole (RHP)
S3 = tf([1,1], 1) * tf(1, [0.2,1]) * tf(1, [0.5,-1]) * tf(1, [5,1]);
figure(1); nyquist(S3); grid on; title('Nyquist — S3 (Open Loop)')
figure(2); bode(S3);    grid on; title('Bode — S3 (Open Loop)')
Kc = 6.38;
K = Kc * [0.5, 0.8, 1.5];
for i = 1:length(K)
    S  = tf([1,1], 1) * tf(1,[0.2,1]) * tf(1,[0.5,-1]) * tf(1,[5,1]);
    Sc = minreal(S / (1 + S));
    figure(2+i); step(Sc); grid on;
    title(['Step Response  K = ', num2str(K(i))]);
    xlabel('Time (seconds)'); ylabel('Amplitude')
    figure(5+i); nyquist(S); grid on;
    title(['Nyquist — Open Loop  K = ', num2str(K(i))])
end
