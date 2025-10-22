function prediction = eval_value(x, X, f, f_param, a)
    % Initializez predictia
    prediction = 0;
	m = size(X, 1);
    for i = 1:m
        k = f(x, X(i,:), f_param); % calculez kernelul
        prediction = prediction + a(i) * k; 	% estimarea finala
    end
end
