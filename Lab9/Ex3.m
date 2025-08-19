x_nodes = [0.5, 1.5, 2, 3, 3.5, 4.5, 5, 6, 7, 8];
y_data = [5, 5.8, 5.8, 6.8, 6.9, 7.6, 7.8, 8.2, 9.2, 9.9];

clf
hold on
scatter(x_nodes, y_data, 'p');

poly = polyfit(x_nodes, y_data, 3)

xx = linspace(0.5, 8);
yy = polyval(poly, xx);
plot(xx, yy)

