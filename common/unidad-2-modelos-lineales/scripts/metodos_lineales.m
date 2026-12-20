%% UNIDAD 2 - PARTE 1: SOLUCION DE SISTEMAS LINEALES
% Seleccione scripts/ como carpeta actual y ejecute: metodos_lineales
% Puede avanzar por secciones %%. Solo necesita jacobi.m en esta carpeta.
% Harold Vasquez - INTEC. Ejemplos docentes, sin datos observados.
clear; close all; clc;

%% 1. Dos ecuaciones: solucion manual y solucion de MATLAB/Octave
% 2*x1+x2=8; x1+3*x2=9.
A = [2,1; 1,3];
d = [8;9];
determinante = A(1,1)*A(2,2)-A(1,2)*A(2,1);
x1 = (d(1)*A(2,2)-A(1,2)*d(2))/determinante;
x2 = (A(1,1)*d(2)-d(1)*A(2,1))/determinante;
x_manual = [x1;x2];
x_directa = A\d;                    % No hace falta calcular inv(A).
fprintf('2x2: determinante=%.0f; x1=%.6f; x2=%.6f\n',determinante,x1,x2);
fprintf('Diferencia con A\\d: %.3e\n',norm(x_manual-x_directa,inf));

figure(1);
v = linspace(-0.5,5,100);
plot(v,8-2*v,'b-',v,(9-v)/3,'r--','LineWidth',1.8); hold on;
plot(x1,x2,'ko','MarkerFaceColor','k','MarkerSize',7);
text(x1+0.12,x2+0.2,'(3,2)'); grid on;
xlabel('x_1'); ylabel('x_2'); title('Dos ecuaciones y una solucion');
legend('2x_1+x_2=8','x_1+3x_2=9','Solucion','Location','northeast');
hold off;

%% 2. Matriz triangular inferior: resolver de arriba hacia abajo
L = [2,0,0; 1,3,0; -1,2,4];
d = [2;7;15];
x = zeros(3,1);
x(1) = d(1)/L(1,1);
x(2) = (d(2)-L(2,1)*x(1))/L(2,2);
x(3) = (d(3)-L(3,1)*x(1)-L(3,2)*x(2))/L(3,3);
disp('Solucion triangular, esperada [1;2;3]:'); disp(x);
fprintf('Residuo triangular: %.3e\n',norm(L*x-d,inf));

%% 3. LU: permutar filas, resolver L*y=P*d y despues U*x=y
A = [2,1,1; 4,-6,0; -2,7,2];
d = [7;-8;18];
[L,U,Pperm] = lu(A);                % Pperm*A=L*U.
y = L\(Pperm*d);
x_lu = U\y;
disp('Pperm ='); disp(Pperm);
disp('L ='); disp(L); disp('U ='); disp(U);
disp('Solucion LU, esperada [1;2;3]:'); disp(x_lu);
fprintf('Error PA-LU: %.3e; residuo: %.3e\n', ...
    norm(Pperm*A-L*U,inf),norm(A*x_lu-d,inf));
fprintf('Diferencia con A\\d: %.3e\n',norm(x_lu-A\d,inf));

%% 4. Cholesky: ejemplo 2.1 de la lectura de metodos lineales
% Esta A es simetrica definida positiva. chol devuelve R superior: A=R'*R.
% El operador \ elige un metodo segun A; NO siempre usa Cholesky.
A = [54,14,-11,2; 14,50,-4,29; -11,-4,55,22; 2,29,22,95];
d = ones(4,1);
[R,indicador] = chol(A);
if indicador ~= 0
    error('Este ejemplo deberia admitir Cholesky real.');
end
y = R'\d;
x_chol = R\y;
[L,U,Pperm] = lu(A);
x_lu = U\(L\(Pperm*d));
x_directa = A\d;
tol = 1e-10; maxit = 5000;
[x_j4,iter4,convergio4,hist4] = jacobi(A,d,zeros(4,1),tol,maxit);
disp('Columnas: Cholesky, LU, A\d, Jacobi');
disp([x_chol,x_lu,x_directa,x_j4]);
fprintf('Jacobi 4x4: convergio=%d; iteraciones=%d; residuo=%.3e\n', ...
    convergio4,iter4,norm(A*x_j4-d,inf));

%% 5. Jacobi: ejemplo de Lectura_Jacobi, pagina 2
A = [5,-2,3; -3,9,1; 2,-1,-7];
d = [-1;2;3];
x_inicial = zeros(3,1);
primera_iteracion = d./diag(A);      % Desde x_inicial=0.
[x_j,iter,convergio,hist] = jacobi(A,d,x_inicial,tol,maxit);
D = diag(diag(A));
Bj = eye(3)-D\A;
rho = max(abs(eig(Bj)));
disp('Primera aproximacion:'); disp(primera_iteracion);
disp('Solucion Jacobi:'); disp(x_j);
fprintf('rho=%.6f; convergio=%d; iteraciones=%d; residuo=%.3e\n', ...
    rho,convergio,iter,norm(A*x_j-d,inf));
fprintf('Diferencia con A\\d: %.3e\n',norm(x_j-A\d,inf));

%% 6. Un sistema puede tener solucion unica y Jacobi no converger
A_no = [1,2;2,1]; d_no = [3;3];
[x_no,iter_no,convergio_no,hist_no] = jacobi(A_no,d_no,zeros(2,1),tol,12);
fprintf('\nContraejemplo: det=%.0f; solucion directa [1;1]; rho=2.\n',det(A_no));
fprintf('Jacobi: convergio=%d; residuo tras %d pasos=%.3e\n', ...
    convergio_no,iter_no,norm(A_no*x_no-d_no,inf));

%% 7. Graficar el error de las ecuaciones, no una trayectoria economica
figure(2);
subplot(1,2,1);
semilogy(0:iter,hist/3,'b-o',0:iter4,hist4,'r-','LineWidth',1.4); hold on;
semilogy([0,max(iter,iter4)],[tol,tol],'k:','LineWidth',1.2);
grid on; xlabel('Iteracion'); ylabel('Residuo escalado, norma infinito');
title('Ejemplos convergentes');
legend('Lectura Jacobi 3x3','Matriz SPD 4x4','Tolerancia','Location','northeast');
hold off;
subplot(1,2,2);
semilogy(0:iter_no,hist_no/3,'r-o','LineWidth',1.4);
grid on; xlabel('Iteracion'); ylabel('Residuo escalado, norma infinito');
title('Contraejemplo: rho=2');

% Opcional: exportar las figuras abiertas a PDF en la carpeta actual.
% print(1,'p1_rectas_2x2.pdf','-dpdf','-bestfit');
% print(2,'p1_convergencia_jacobi.pdf','-dpdf','-bestfit');
