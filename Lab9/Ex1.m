
f = @(x) (x + 1) ./ (3 * x .^ 2 + 2 * x + 1);
df = @(x) (-3 * x .^ 2 - 6 * x - 1) ./ ((3 * x .^ 2 + 2 * x + 1) .^ 2);


hold on
fplot(f, [-2, 4])


x_nodes = linspace(-2, 4, 7)
y_data = f(x_nodes)
yd_data = df(x_nodes)

L = @(X) lagrange_interp_classical(x_nodes, y_data, X);
H = @(X) Hermite_interpolare(x_nodes, y_data, yd_data, X);

fplot(L, [-2, 4]);
fplot(H, [-2, 4]);

yy = spline(x_nodes, y_data, -2:.10:4);
plot(x_nodes, y_data, 'o', -2:.10:4, yy);




