function [x] = conjugate_gradient(A, b, x0, tol, max_iter)

    r = b - A * x0;  % Reziduu initial
    v = r;
    x = x0;
	i = 1

    while i <= max_iter && (transpose(r) * r) > tol ^2
        alpha = (transpose(r) * r) / (transpose(v) * (A * v));
        x = x + alpha * v;
        r_new = r - alpha * (A * v);
        beta = (transpose(r_new) * r_new) / (transpose(r) * r);
        v = r_new + beta * v;
        r = r_new;
		i = i + 1;
    end
end
