clc; clear; close all;

A = [0 0.036 5; 0 -0.2 -250;0 0 -20];
B = [0;0;0.4];
C = [1 0 0];  
D = 0;

wp = ss(A, B, C, D);
Wp = tf(wp);                         



Ki = 2.145; Kp = 7.1;   
Kd_values = 32:.1:33;                % Range of Kd values

figure(1); hold on;

for Kd = Kd_values
    Wc = tf([Kd, Kp, Ki], [1, 0]);
    Wopen = Wp * Wc;
    Wclose = tf(Wopen / (1 - Wopen));   
    
    step(Wclose);
end

stepinfo(Wclose)
grid on; hold off;

figure(2);
t = 0:1:15;                           % Time vector
u = t;                                % Ramp input
lsim(Wclose, u, t);                   % Simulate system response
grid on;




