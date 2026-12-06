clc;
clear;

%% 

x = linspace(-pi, pi, 50);

f1 = sin(x);
f2 = x.^2 + 9;
f3 = x.^3 - 2*x.^2 - 9;

figure(1);

plot(x, f1, 'b-o');

xlabel('x');
ylabel('f1(x)');
title('f1(x) = sin(x)');
legend('sin(x)');
grid on;

axis([min(x) max(x) min(f1)-1 max(f1)+1]);

figure(2);

plot(x, f2, 'r--s');
hold on;

plot(x, f3, 'g-.^');

xlabel('x');
ylabel('Function value');
title('f2(x) and f3(x)');
legend('f2(x) = x^2 + 9', 'f3(x) = x^3 - 2x^2 - 9');
grid on;

axis([min(x) max(x) min([f2 f3])-1 max([f2 f3])+1]);

hold off;


%% 

marks = [
    8  7  9  10
    6  8  7   9
    10 9  8   9
    7  6  8   7
    9  10 9   8
    8  7  6   9
];

average = mean(marks,2);

figure(3);

subplot(2,1,1);

bar(marks');

xlabel('Laboratory');
ylabel('Mark');
title('Laboratory results');

legend('V.A.','A.G.','D.N.','A.T.','E.S.','J.S.');

axis([0 5 0 11]);

grid on;

subplot(2,1,2);

stem(1:6, average, 'o');

xlabel('Students');
ylabel('Average mark');
title('Average mark of each student');

axis([0 7 0 11]);

grid on;


%% 

t = 0:0.001:1;

Amplitude = 5;
f = 5;
sigma = 1.5;
U1 = 3;
U2 = 2;

s = Amplitude * sin(2*pi*f*t);

n = sigma * randn(size(t));

sn = s + n;

filtered = sn;
filtered(abs(filtered) < U2) = 0;

maximumValue = max(sn);
minimumValue = min(sn);

figure(4);

subplot(1,2,1);

plot(t, sn, 'b-', 'LineWidth', 1.25);
hold on;

plot(t, filtered, 'k--', 'LineWidth', 1.25);

yline(U1, 'r-', 'U1');
yline(U2, 'k-', 'U2');

xlabel('Time, s');
ylabel('Amplitude, V');
title('Original and filtered signal', 'Color', 'b', 'FontSize', 14);

legend('Original signal', 'Filtered signal', 'U1', 'U2');

grid on;

xlim([0 1]);
ylim([min([sn filtered U2])-1 max([sn filtered U1])+1]);

subplot(1,2,2);

stem(t(sn > U1), sn(sn > U1), 'b.');

hold on;

plot(t(sn == maximumValue), maximumValue, ...
    'go', 'MarkerSize', 8, 'LineWidth', 1.5);

plot(t(sn == minimumValue), minimumValue, ...
    'rx', 'MarkerSize', 8, 'LineWidth', 1.5);

xlabel('Time, s');
ylabel('Amplitude, V');
title('Signal values above U1', 'Color', 'b', 'FontSize', 14);

legend('Signal > U1', 'Maximum', 'Minimum');

grid on;

xlim([0 1]);
ylim([minimumValue-1 maximumValue+1]);

hold off;