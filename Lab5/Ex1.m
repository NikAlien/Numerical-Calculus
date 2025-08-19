% generating the matrix based on  n  >= 3
n = 10

% coefficients
A = diag(5 * ones(n, 1)) + diag(-1 * ones(n - 1, 1), 1) + diag(-1 * ones(n - 1, 1), -1)

% free terms
b = ones(n - 2, 1) * 3;
b = [4; b; 4]

[x, ni, rho] = model_sys_lin_Jacobi(A, b, 1000, 1e-12 , Inf)
omega  =  2 / (1 + sqrt(1 - rho * rho))
[x, ni, rho] = model_sys_lin_Gauss_Seidel(A, b, 1000, 1e-12, Inf)
[x, ni, rho] = model_sys_lin_SOR(A, b, 1000, 1e-12, Inf, omega)
