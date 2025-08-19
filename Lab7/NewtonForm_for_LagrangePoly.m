%% MY VERSION
%{
function output = NewtonForm_for_LagrangePoly(T, nodes, x)

  vec = T(1, :);
  n = length(vec);
  output = 0;

  for i = 1 : n
    sum = vec(i);
    if i > 1
      for j = 1 : i - 1
        sum = sum * (x - nodes(j));
      endfor
    endif
    output = output + sum;
  endfor
%}

%%% 2nd VERSION


function S = NewtonForm_for_LagrangePoly(x, f, X)
  T = div_dif(x, f);
  S = 0;
  product = 1;

  for j=1:length(x)
    S = S + T(1, j) * product;
    product = product * (X - x(j));
  end

end

%% 3rd VERSION

%{
function N = NewtonForm_for_LagrangePoly(x, f, X)
  T = divided_difference(x, f);
  N = X;
  for i = 1:length(X)
      N(i) = T(1);
      product = 1;
      for j=2:length(x)
          product = product * (X(i) - x(j-1));
          N(i) = N(i) + T(1, j) * product;
      end
  end
end
%}
