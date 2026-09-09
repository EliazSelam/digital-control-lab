clc; close;

tf = 20; dt = 0.01;
K = 2:5:19;
Amp = 1; fr = 1;
Amp_n = 0.02; fr_n = 25;

sim('lab4_2');

dy_err = dy - dy_est;
Err_dy = (norm(dy_err) / tf) * sqrt(dt)

figure(1)
for i = 1:length(K)
    legendEntries{i} = ['K = ', num2str(K(i))];
    plot(t, dy_est, t, dy)
end
grid on
legend(legendEntries)
title('y(t) = sint    n(t) = 0.02sin25t)')

figure(2)
for i = 1:length(K)
    legendEntries{i} = ['K = ', num2str(K(i))];
    plot(t, err)
end
legend(legendEntries)
grid on
