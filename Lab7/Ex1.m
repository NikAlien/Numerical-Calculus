%nodes = [1:5];
%f = [14, 2, 17, 23, 13];
%T = divided_difference(nodes, f);

%NewtonForm_for_LagrangePoly(nodes, f, [1:5]);



%%% EXERCISE 1
% application 1
x = [0 1/3 1/2 1];
f = [1 1/2 0 -1];

g=@(x)cos(pi * x);

%a)
syms X
N = newton_div_diff(x,f,X);
expand(N)

%c)
clf
hold on
fplot(N, [0,1])
fplot(g, [0,1])

%d)
cos(pi/5)
double(subs(N,1/5))


