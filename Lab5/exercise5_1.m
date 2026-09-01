clc; clear; close all;
k = 1;

%----------------------------------------------------------------------------

W1 = tf(1, 1) * tf(1, [1, 0]) * tf(1, [1, 1]) * tf(1, [1, 2]) * tf(1, [1, 4]);
fprintf('W1\n');
zpk(minreal(W1))
fprintf('Poles: \n');
pW1 = pole(W1)
fprintf('Zeros: \n');
zW1 = zero(W1)

n1 = length(pW1); m1 = length(zW1); L1 = 0:(n1-m1-1);   
engle_W1=((pi+2*pi*L1)/(n1-m1))*(180/pi);
asimp_W1=(sum(pW1)-sum(zW1))/(n1-m1);

figure(1); rlocus(W1); grid on;
title('Root Locus of W1');

Wc_1a=zpk(minreal(W1/(1+W1)));
Pc_1=pole(Wc_1)

figure(5); step(6.91*Wc_1);grid on;
title('W1 step response for k=6.91') 

figure(6); step(1.38*Wc_1);grid on;
title('W1 step response for k=1.38')

%----------------------------------------------------------------------------

W2 = tf([1, 1], 1) * tf(1,[1, 0]) * tf(1,[1, 2]) * tf(1,[1, 4]);
fprintf('\n\nW2\n');
zpk(minreal(W2))
fprintf('Poles: \n');
pW2 = pole(W2)
fprintf('Zeros: \n');
zW2 = zero(W2)

n2 = length(pW2); m2 = length(zW2); L2 = 0:(n2-m2-1);   
engle_W2=((pi+2*pi*L2)/(n2-m2))*(180/pi);
asimp_W2=(sum(pW2)-sum(zW2))/(n2-m2);

figure(2); rlocus(W2); grid on;
title('Root Locus of W2');

Wc_2=zpk(minreal(W2/(1+W2)));
Pc_2=pole(Wc_2)

figure(7); step(1.51*Wc_2); grid on;
title('W2 step response for k=1.51')

%----------------------------------------------------------------------------

W3 = tf(0.25, 1) * tf(1, [1, 0]) * tf(1, [1, 1]) * tf(1, [0.5, 1]) * tf(1, [0.25, 1]);
fprintf('\n\nW3\n');
zpk(minreal(W3))
fprintf('Poles: \n');
pW3 = pole(W3)
fprintf('Zeros: \n');
zW3 = zero(W3)

n3 = length(pW3); m3 = length(zW3); L3 = 0:(n3-m3-1);   
engle_W3=((pi+2*pi*L1)/(n3-m3))*(180/pi);
asimp_W3=(sum(pW3)-sum(zW3))/(n3-m3);

figure(3); rlocus(W3); grid on;
title('Root Locus of W3');

Wc_3=zpk(minreal(W3/(1+W3)));
Pc_3=pole(Wc_3)

figure(8); step(0.691*Wc_3); grid on;
title('W3 step response for k=0.691')

figure(9); step(3.46*Wc_3); grid on;
title('W3 step response for k=3.46')

%----------------------------------------------------------------------------

W4 = tf([5, 5], 1) * tf(1, [1, 2, 5]) * tf(1, [1, 2]) * tf(1, [1, 4]);
fprintf('\n\nW4\n');
zpk(minreal(W4))
fprintf('Poles: \n');
pW4 = pole(W4)
fprintf('Zeros: \n');
zW4 = zero(W4)

n4 = length(pW4); m4 = length(zW4); L4 = 0:(n4-m4-1);   
engle_W4=((pi+2*pi*L4)/(n4-m4))*(180/pi);
asimp_W4=(sum(pW4)-sum(zW4))/(n4-m4);

figure(4);
rlocus(W4);
title('Root Locus of W4');
grid on;

Wc_4=zpk(minreal(W4/(1+W4)));
Pc_4=pole(Wc_4)
