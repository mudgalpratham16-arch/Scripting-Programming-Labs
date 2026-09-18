% Name: Pratham
% Surname: Mudgal
% Group: Edifu/25-1
% Date: 11.09.2026

x = 1:32;

y = x.^2;

plot(x, y, 'o-r', x, y/3, 'xb')

title('Two functions')

xlabel('X-axis')

ylabel('F_1 [o--o]     F_2 [-x-]')

N = 1;

v = N+1:0.5:N+4;

A = N:N+8;

A = reshape(A,3,3).';

a = A(3,2);

b = A(2:3,1:2);

c = A([1 3],[1 3]);

N

v

A

a

b

c

v = v(1:3);

v = v';

A = [A v];

A