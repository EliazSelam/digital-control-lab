clc;
close all;

tf = 10;         dt = 0.01;            
Amp = 1;         fr = 0.1;    
Amp_n = 0.1;       fr_n = 5;

K=2:5:19; 

sim('lab4_1')

hold on

for i = 1:length(K)  
    hold on
    legendEntries{i} = ['K = ', num2str(K(i))];

    
end

plot(t, in, t, out)

grid on
legend(legendEntries);
title('y(t)=sin(0.1t)   n(t)=0.1sin(5t):');