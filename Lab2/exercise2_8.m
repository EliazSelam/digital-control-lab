T = 1;
ks1 = 0.2; Sys1 = tf(1,[T^2, 2*ks1*T, 1]);
ks2 = 0.5; Sys2 = tf(1,[T^2, 2*ks2*T, 1]);
ks3 = 0.7; Sys3 = tf(1,[T^2, 2*ks3*T, 1]);
ks4 = 1;   Sys4 = tf(1,[T^2, 2*ks4*T, 1]);
step(Sys1,'b', Sys2,'r', Sys3,'g', Sys4,'m', 10)
grid on;
title('Step Responses for Different Damping Factors')
legend('\xi = 0.2','\xi = 0.5','\xi = 0.7','\xi = 1')
xlabel('Time (seconds)')
