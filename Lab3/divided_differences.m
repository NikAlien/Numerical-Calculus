function output = divided_differences(f, x)

    output = zeros(length(x), length(x)) + NaN;
    output(:, 1) = f(x);

    l = length(x);

    for j = 2:l
      %for i = 1:(l - j + 1)
      %     output(i, j) = (output(i+1, j-1) - output(i, j-1)) / (x(i+j-1) - x(i));
      %end
      output(1:(l-j+1), j) = (output(2:(l-j+2), j-1) - output(1:(l-j+1), j-1)) ./ (x(j:l) - x(1:l-j+1))';
    end


end
