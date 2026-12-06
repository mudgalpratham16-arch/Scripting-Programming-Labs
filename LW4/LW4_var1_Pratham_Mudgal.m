clc;
clear;
close all;



r = 0:0.01:1;
theta = 0:0.01:2*pi;

[R, Theta] = meshgrid(r, theta);

X = R .* cos(Theta);
Y = R .* sin(Theta);

Z = 1 - 2*X.^2 - 3*Y.^2;

figure;
surf(X, Y, Z);

shading interp;
colormap(jet);

view(38, 30);

xlabel('X');
ylabel('Y');
zlabel('Z');

title('Mandatory 1(a): f(x,y) = 1 - 2x^2 - 3y^2');

grid on;




x = -2:0.01:2;
y = -2:0.01:2;

[X, Y] = meshgrid(x, y);

Z = sin(abs(X + Y)/20) .* exp(-abs(X + Y));

figure;
surf(X, Y, Z);

shading interp;
colormap(jet);

view(60, 30);

xlabel('X');
ylabel('Y');
zlabel('Z');

title('Mandatory 1(b): f(x,y) = sin(|x+y|/20)e^{-|x+y|}');

grid on;




x = -2:0.1:2;
y = -2:0.1:2;

[X, Y] = meshgrid(x, y);

Z = 1 - (X.^2 + Y.^2);




figure;
surf(X, Y, Z);

shading flat;
colormap(jet);

xlabel('X');
ylabel('Y');
zlabel('Z');

title('Complementary: Flat Shading');

grid on;




figure;
surf(X, Y, Z);

shading faceted;
colormap(jet);

xlabel('X');
ylabel('Y');
zlabel('Z');

title('Complementary: Faceted Shading');

grid on;




figure;
surf(X, Y, Z);

shading interp;
colormap(jet);

xlabel('X');
ylabel('Y');
zlabel('Z');

title('Complementary: Interpolated Shading');

grid on;