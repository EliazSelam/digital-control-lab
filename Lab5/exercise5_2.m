clc; clear; close all;

Tau = [0.4 1 2]; % Values of Tau

Wp = tf(1, [1, 1, 1]) * tf(1, [0.5 1]);

for i = 1:length(Tau)

    Wc = tf([4*Tau(i) 4], 1);
    Wo = Wp * Wc;
   
    figure(i);
    rlocus(Wo);
    title(['Root Locus for Tau = ', num2str(Tau(i))]); 
    grid on; 
end


Wcn = tf(4.5*[1 1], 1);
Wf=Wp*Wcn;

Wer=zpk(minreal(1/(1+Wf)));
Wcl=zpk(minreal(Wf/(1+Wf)));

figure(4)

step(Wcl)
title('Wcl')
grid on

figure(5)

step(Wer)
title('Wer')
grid on




