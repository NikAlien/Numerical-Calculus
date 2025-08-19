% Linear Interpolation, using the classical form

% evaluate the function
%x_nodes = [5, 4, 3, 2, 1];
%y_data = [23, 11, 45, 2, 1];

L = @(X) lagrange_interp_classical(x_nodes, y_data, X);

%hold on
%plot(x_nodes, y_data, '*');
%fplot(L, [0, 6]);

%% EXERCISE 1


f = @(x) (x + 1) ./ (3 * x .^ 2 + 2 * x + 1);

hold on
fplot(f, [-2, 4])

x_nodes = linspace(-2, 4, 75)
y_data = f(x_nodes)

plot(x_nodes, y_data, 'p')
fplot(L, [-2, 4]);
