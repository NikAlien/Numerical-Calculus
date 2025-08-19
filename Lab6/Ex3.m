%%   aproximate sqrt(118) with 3 decimals

sqrt(118)

nodes = [121, 100, 81, 144];
values = [11, 10, 9, 12];

lagrange_interp_classical(nodes, values, 118)

% with no function     ------     idk how to make it work in octave
syms y;
R(y)=abs(prod(118-sym(nodes))/factorial(4)*diff(sqrt(y),4));
sqrt_of_118 = double(subs(R,81))
