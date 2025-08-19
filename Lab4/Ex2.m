% Solving Ex 2

% generating the matrix based on  n  >= 3
n = 10

% coefficients
A = diag(5 * ones(n, 1)) + diag(-1 * ones(n - 1, 1), 1) + diag(-1 * ones(n - 1, 1), -1)

% free terms
b = ones(n - 2, 1) * 3;
b = [4; b; 4]

x = GaussElimination(A, b)
