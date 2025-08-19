% nodes ---> year

x_nodes = [1980 1990 2000 2010 2020];
y_data = [4451 5287 6090 6970 7821];

L = @(X) lagrange_interp_classical(x_nodes, log(y_data), X);

L([2005, 2015])
fplot(L, [1980, 2020])
