% function for Forward Substitution
% invers la backwards

function x = forwardsubs(A, B)
  n = length(B);
  x = B;
  for i = 1 : n
    j = i - 1;
    x(i) = (B(i) - A(i, 1:j) * x(1:j)) / A(i,i);
  endfor
