function x = GaussElimination(A, B)

  A = [A B];
  n = length(B);

  for k = 1 : n-1
    [valmax, pozmax] = max(abs(A(k : n, k)));
    pozpivot = k + pozmax - 1;

    if valmax == 0
      disp('NU avem solutie unica!!');
      return;
    elseif pozpivot != k   % in matlab  ->  ~=       in octave       ->      !=
      A([k, pozpivot], k : end) = A([pozpivot, k], k : end);    %    placing the correct pivot in the right position
    end

    % substracting from the lines below the pivot
    for i = k + 1 : n
      A(i, k : end) = A(i, k : end) - A(k, k : end) * A(i, k) / A(k, k);
    endfor

  endfor

  x = backwardsubs(A(:, 1 : end - 1), A(:, end));

