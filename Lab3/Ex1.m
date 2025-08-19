% f = @(x) 1./(1 + x)
% x = [0 1 2]
% f = [f(0)  f(1) f(2)]

% Input:    x,  f
% Output:    table


% only one for loop no while

 f = @(x) 1./(1 + x);
 x = [0 1 2];


divided_differences(f, x)




%-------- questionable --------- ?????



    table = NaN(n2,n2);
    table(:,1) = repelem(nodes,2);

    der = @(nodes) = -1./(x+1)^2;
    der_vals = der(nodes);

    table(1:2:n-1,2) = der_vals;
    table(2:2:n-1,2) = diff(f(nodes)) ./ diff(nodes);

    for j = 3:n

    endfor

