function [x, iter, convergio, historial] = jacobi(A, d, x0, tol, maxit)
%JACOBI Resuelve A*x=d por actualizaciones simultaneas.
% Uso: [x,iter,convergio] = jacobi(A,d,x0,tol,maxit)
% Opcional: un cuarto resultado guarda el residuo desde la iteracion cero.
% Defaults: x0=zeros(n,1), tol=1e-10, maxit=5000.
% Parada: norm(d-A*x,inf) <= tol*max(1,norm(d,inf)).
% Diagonal no nula permite iterar; no garantiza convergencia.
% Implementacion docente original de la formula de Jacobi.

    n = size(A,1);
    if nargin < 3 || isempty(x0), x0 = zeros(n,1); end
    if nargin < 4 || isempty(tol), tol = 1e-10; end
    if nargin < 5 || isempty(maxit), maxit = 5000; end
    if ~isnumeric(A) || ~isreal(A) || isempty(A) ...
            || size(A,2) ~= n || any(~isfinite(A(:)))
        error('A debe ser una matriz cuadrada real y finita.');
    end
    if ~isnumeric(d) || ~isreal(d) || numel(d) ~= n ...
            || any(~isfinite(d(:))) || ~isnumeric(x0) || ~isreal(x0) ...
            || numel(x0) ~= n || any(~isfinite(x0(:)))
        error('d y x0 deben tener n entradas reales y finitas.');
    end
    if ~isscalar(tol) || ~isfinite(tol) || tol <= 0 ...
            || ~isscalar(maxit) || ~isfinite(maxit) ...
            || maxit < 1 || maxit ~= floor(maxit)
        error('Use tol positiva y maxit entero positivo.');
    end
    diagonal = diag(A);
    if any(diagonal == 0)
        error('Jacobi no se puede aplicar con ceros en la diagonal.');
    end

    d = d(:);
    x = x0(:);
    iter = 0;
    umbral = tol*max(1,norm(d,inf));
    residuo = norm(d-A*x,inf);
    historial = zeros(maxit+1,1);
    historial(1) = residuo;
    convergio = isfinite(residuo) && residuo <= umbral;

    while ~convergio && iter < maxit
        % El lado derecho entero usa x de la iteracion ANTERIOR.
        % Equivale a x_nuevo = D\(d-(A-D)*x), sin construir D.
        x = x + (d-A*x)./diagonal;
        iter = iter+1;
        residuo = norm(d-A*x,inf);
        historial(iter+1) = residuo;
        convergio = isfinite(residuo) && residuo <= umbral;
        if any(~isfinite(x)) || ~isfinite(residuo)
            break;
        end
    end
    historial = historial(1:iter+1);
    % convergio=false significa que el criterio NO se alcanzo.
    % No confundir llegar a maxit con haber encontrado una solucion precisa.
end
