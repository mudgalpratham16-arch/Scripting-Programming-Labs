function varargout = grafsincos(varargin)

if nargin ~= 1
    error('Function requires exactly one input.');
end

x = varargin{1};

if ~isrow(x)
    error('Input must be a row vector.');
end

s = sin(x);
c = cos(x);

if nargout == 0
    plot(x, s, 'r', x, c, 'b');
    legend('sin(x)', 'cos(x)');
    xlabel('x');
    ylabel('y');
    title('Sine and Cosine');
    grid on;
else
    varargout{1} = s;
 
    if nargout >= 2
        varargout{2} = c;
    end
end

end