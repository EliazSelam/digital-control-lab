T1 = 1; T2 = 0.9;
S1 = tf(1,[T2 1]);               % transfer function S1
S2 = tf(1,[T1,1]);               % transfer function S2
Sys1 = S1*S2;                    % second-order system Sys1
T1 = 1; T2 = 1;
S1 = tf(1,[T2 1]);
S2 = tf(1,[T1,1]);
Sys2 = S1*S2;                    % second-order system Sys2
step(Sys1,'b', Sys2,'r', 10)
grid on
