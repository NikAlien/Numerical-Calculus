% function for Backward Substitution

function x = backwardsubs(A, B)
  n = length(B);
  x = B;
  for i = n : -1 : 1
    j = i + 1;
    x(i) = (B(i) - A(i, j:n) * x(j:n)) / A(i,i);
  endfor
