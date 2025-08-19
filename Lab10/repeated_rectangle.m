  function area = repeated_rectangle(f, a, b, n)
      h = (b - a)/n; % step between midpoints
      m = a + h / 2 : h : b - h / 2; % all midpoints
      area = h * sum(f(m));
