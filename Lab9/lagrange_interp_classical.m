%{
function output = lagrange_interp_classical(val, x, y)

  degree = length(x);
  output = 0;

  for i = 1 : degree
    p = 1;
    for j = 1 : degree
      if j == i
        continue
      endif

      p *= (val - x(j)) / (x(i) - x(j));

    endfor
    output += y(i) * p;
  endfor

endfunction
%}

function L = lagrange_interp_classical(x_nodes,y_data,x_interp)
    n=length(x_nodes);
    L=zeros(size(x_interp));

    for k = 1:length(x_interp)
        for i=1:n
            l_i=prod(x_interp(k) - x_nodes([1:i-1,i+1:n])) / prod(x_nodes(i) - x_nodes([1:i-1,i+1:n]));
            L(k) = L(k) + l_i * y_data(i);
        end
    end
end
