

clear
clc
close all



x = 0:0.01:1;
f = sin(2*pi*x);

signal.f = f;
signal.x = x;
signal.title = 'f(x) = sin(2*pi*x)';

figure
plot(signal.x, signal.f)
title(signal.title)




while true
    a = input('Enter a: ');
    b = input('Enter b: ');
    c = input('Enter c: ');
    x = input('Enter x: ');

    if a == 0 && b == 0 && c == 1 && x == 1
        break
    end

    f = a*x^2 + b*x + c;
    disp(f)
end




A = [];
B = [];

a = round(rand*5);
b = round(rand*7);

while a ~= b
    A(end+1) = a;
    B(end+1) = b;

    a = round(rand*5);
    b = round(rand*7);
end


A(end+1) = a;
B(end+1) = b;

figure
plot(A,'-o')
hold on
plot(B,'-o')
hold off

legend('A','B')
xlabel('Iteration')
ylabel('Random value')