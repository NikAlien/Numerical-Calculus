f = @(x) (x .* sin(pi .* x));
df = @(x) (sin(pi * x) + cos(pi * x) * pi * x);

x_nodes = [-1, -1/2, 0, 1/2, 1, 3/2];
y_data = f(x_nodes);

clf
hold on
plot(x_nodes, y_data, 'p')
fplot(f, [-1, 3/2]);

yy = spline(x_nodes, y_data, -1:.10:3/2);
plot(x_nodes, y_data, 'o', -1:.10:3/2, yy);

y_complete = spline(x_nodes, [df(-1) y_data df(3/2)], -1:.10:3/2);
plot(x_nodes, y_data, 'x', -1:.10:3/2, y_complete);

p = pchip(x_nodes, y_data,  -1:.10:3/2);
plot(x_nodes, y_data, 'd', -1:.10:3/2, p);
