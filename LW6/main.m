clc;
clear;

global x y

x = 0:0.2:2*pi;

calculate;

whos

plot(x, y, 'r:s');
xlabel('x');
ylabel('y');
title('y = sin(x) + cos(x)');
grid on;