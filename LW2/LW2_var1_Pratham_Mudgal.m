clc;
clear;



a = 1:2:34;

b = exp(a);

c = a ./ b;

disp('Vector c as a column:');
disp(c');
%% 




A = [pi/2 3i; log(2) 2*pi];

B = [exp(A(1,1)) exp(A(1,2))];

C = [A; B];

columnSum = sum(C,1);

disp('Matrix C:');
disp(C);

disp('Sum of each column:');
disp(columnSum);




t = 0:0.001:1;

Amplitude = 5;
f = 5;
sigma = 1.5;
U1 = 3;
U2 = 2;

s = Amplitude * sin(2*pi*f*t);

n = sigma * randn(size(t));

sn = s + n;

selected = sn(sn > U1);

filtered = sn;

filtered(abs(filtered) < U2) = 0;

numberOfSamples = length(t);

numberOfSelected = length(selected);

minimumValue = min(filtered);
maximumValue = max(filtered);

disp('Number of samples:');
disp(numberOfSamples);

disp('Number of selected samples:');
disp(numberOfSelected);

disp('Minimum filtered value:');
disp(minimumValue);

disp('Maximum filtered value:');
disp(maximumValue);


%% 


A = input('Enter a 12-element vector A: ');

part1 = A(10:end);

logicalIndex = false(size(A));
logicalIndex(1:9) = true;

part2 = A(logicalIndex);

B = [part1 part2];

disp('vector B is:');
disp(B);

