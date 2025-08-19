% Solving linear systems
% Transfer the coefficients of the system into a matrix

A = unidrnd(10, 5, 5);     %uniform descript random -> values up to 10, 5 * 5
A = triu(A)      % upper part / triangle
B = A * ones(5, 1)


x = A \ B   % replace with my own function
y = backwardsubs(A, B)

%------------------------------------------------%

A = unidrnd(10, 5, 5);     %uniform descript random -> values up to 10, 5 * 5
A = tril(A)    % lower part / triangle
B = A * ones(5, 1)

x = A \ B   % replace with my own function
y = forwardsubs(A, B)



%       If on the diagonal of the matrix we have a 0 => we don't have a unique solution (can't solve the system)

A = unidrnd(10, 5, 5)
B = A * ones(5, 1)
x = GaussElimination(A, B)





