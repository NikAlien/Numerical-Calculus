%ex 1
syms x;
int(1/x,1,2);%basic integral calculations

fplot(1/x, [1,2]);
axis([1 2 0 1]);
f = @(x)1./x;

format long;
area = repeated_rectangle(f, 1, 2, 1000)
exact = log(2)

error = abs(exact - area);
diff(1/x,2)

syms n positive;
n = ceil(double(solve(1/(12*n^2)==sym(1)/1000))) % calculating the required no of rectangles for a precision of 3 digits
