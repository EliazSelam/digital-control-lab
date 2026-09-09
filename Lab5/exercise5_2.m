clc; clear; close all;

Tau = [0.4, 1, 2];   % Lead compensator time constants

Wp = tf(1, [1,1,1]) * tf(1, [0.5,1]);

for i = 1:length(Tau)
    Wc = tf(4 * [Tau(i), 1], 1);
    Wo = Wp * Wc;
    figure(i);
    rlocus(Wo);
    title(['Root Locus — \tau = ', num2str(Tau(i))]);
    grid on;
end

% Selected design: Tau ≈ 1
Wcn = tf(4.5 * [1, 1], 1);
Wf  = Wp * Wcn;
Wer  = zpk(minreal(1 / (1 + Wf)));
Wcl  = zpk(minreal(Wf / (1 + Wf)));

figure(4); step(Wcl); title('Closed-loop step response'); grid on
figure(5); step(Wer); title('Error step response');        grid on
