%% UNIDAD 2 - PARTE 2: IS-LM DE ECONOMIA CERRADA
% Seleccione scripts/ como carpeta actual y ejecute: islm_cerrado
% Harold Vasquez - INTEC. Parametros ilustrativos; no son estimaciones.
clear; close all; clc;

%% 1. Parametros y variables exogenas
c = 0.63;                    % Propension marginal a consumir.
b = 1500;                    % Sensibilidad de I al interes R.
k = 0.6; h = 2700;           % Demanda de dinero: k*Y-h*R.
Cbar = 55; Ibar = 75;
G = 200; T = 110;
M = 200; P = 1;
m = M/P;                     % Saldos monetarios reales.
% Y,C,I,G,T: u.m. reales del mismo periodo ilustrativo.
% R: tanto por uno; R=0.04 significa 4%. T es un monto, no una tasa.

%% 2. Cuatro ecuaciones en el orden x=[Y;C;I;R]
% Y=C+I+G; C=Cbar+c*(Y-T); I=Ibar-b*R; m=k*Y-h*R.
A = [1,-1,-1,0; ...
    -c,1,0,0; ...
     0,0,1,b; ...
     k,0,0,-h];
d0 = [G; Cbar-c*T; Ibar; m];
disp('A ='); disp(A); disp('d0 ='); disp(d0);

%% 3. Equilibrio inicial: LU con pivoteo y comparacion con A\d0
[L,U,Pperm] = lu(A);          % Pperm*A=L*U.
y0 = L\(Pperm*d0);
x0 = U\y0;
x_referencia = A\d0;
fprintf('Residuo base LU: %.3e\n',norm(A*x0-d0,inf));
fprintf('Diferencia LU y A\\d0: %.3e\n',norm(x0-x_referencia,inf));

%% 4. El mismo modelo reducido a dos ecuaciones en [Y;R]
S0 = Cbar-c*T+Ibar+G;
Ar = [1-c,b; k,-h];
dr0 = [S0;m];
% Solucion analitica: D=(1-c)*h+b*k > 0 con estos parametros.
D = (1-c)*h+b*k;
Y_analitico = (h*S0+b*m)/D;
R_analitico = (k*S0-(1-c)*m)/D;
fprintf('Base analitica: Y=%.6f; R=%.6f %%\n',Y_analitico,100*R_analitico);

tol = 1e-10; maxit = 5000;
[z0,iter0,convergio0] = jacobi(Ar,dr0,zeros(2,1),tol,maxit);
Y0j = z0(1); R0j = z0(2);
C0j = Cbar+c*(Y0j-T); I0j = Ibar-b*R0j;
x0j = [Y0j;C0j;I0j;R0j];
rho = max(abs(eig(eye(2)-diag(1./diag(Ar))*Ar)));
fprintf('Jacobi base: convergio=%d; iteraciones=%d; rho=%.6f\n',convergio0,iter0,rho);
fprintf('Diferencia con LU en las 4 variables: %.3e\n',norm(x0j-x0,inf));
fprintf('Residuo de las 4 ecuaciones con Jacobi: %.3e\n',norm(A*x0j-d0,inf));

%% 5. Politica fiscal: reducir impuestos de 110 a 100
T1 = T-10;                   % Mantener el caso base T sin modificar.
d1 = [G; Cbar-c*T1; Ibar; m];
% A no cambia: podemos reutilizar los factores L,U,Pperm.
y1 = L\(Pperm*d1);
x1 = U\y1;
S1 = Cbar-c*T1+Ibar+G;
dr1 = [S1;m];
[z1,iter1,convergio1] = jacobi(Ar,dr1,zeros(2,1),tol,maxit);
Y1j = z1(1); R1j = z1(2);
C1j = Cbar+c*(Y1j-T1); I1j = Ibar-b*R1j;
x1j = [Y1j;C1j;I1j;R1j];
fprintf('\nJacobi politica: convergio=%d; iteraciones=%d\n',convergio1,iter1);
fprintf('Diferencia LU/Jacobi politica: %.3e\n',norm(x1-x1j,inf));
fprintf('Residuo politica LU/Jacobi: %.3e / %.3e\n', ...
    norm(A*x1-d1,inf),norm(A*x1j-d1,inf));

%% 6. Comparar niveles y cambios; recuperar el mecanismo economico
cambio = x1-x0;
fprintf('\n%-12s %12s %12s %12s\n','Variable','Base','T=100','Cambio');
fprintf('%-12s %12.4f %12.4f %12.4f\n','Y',x0(1),x1(1),cambio(1));
fprintf('%-12s %12.4f %12.4f %12.4f\n','C',x0(2),x1(2),cambio(2));
fprintf('%-12s %12.4f %12.4f %12.4f\n','I',x0(3),x1(3),cambio(3));
fprintf('%-12s %12.4f %12.4f %12.4f\n','R (%)',100*x0(4),100*x1(4),100*cambio(4));
fprintf('La ultima columna de R esta en PUNTOS PORCENTUALES.\n');
fprintf('Cambio analitico de Y: %.6f\n',-c*h*(T1-T)/D);
% Menos T -> mas consumo -> mas Y -> mayor demanda de dinero -> mas R.
% La inversion cae y modera la expansion. No es un pronostico empirico.

%% 7. Curvas IS y LM, sobre una misma malla para ambos equilibrios
Ygraf = linspace(0.88*x0(1),1.10*x1(1),150);
IS0 = (S0-(1-c)*Ygraf)/b;
IS1 = (S1-(1-c)*Ygraf)/b;
LM = (k*Ygraf-m)/h;           % La politica tributaria no mueve LM.
figure(1);
plot(Ygraf,100*IS0,'b-',Ygraf,100*IS1,'r--',Ygraf,100*LM,'k-','LineWidth',1.8);
hold on;
plot(x0(1),100*x0(4),'bo','MarkerFaceColor','b');
plot(x1(1),100*x1(4),'ro','MarkerFaceColor','r');
text(x0(1),100*x0(4)-0.08,' E0'); text(x1(1),100*x1(4)+0.08,' E1');
grid on; xlabel('Producto Y (u.m.)'); ylabel('Interes R (%)');
title('IS-LM cerrado: impuestos de 110 a 100');
legend('IS base','IS politica','LM sin cambio','Location','northeast'); hold off;

figure(2);
subplot(1,2,1); bar(cambio(1:3));
set(gca,'XTick',1:3,'XTickLabel',{'Y','C','I'});
ylabel('Cambio en u.m.'); title('Producto y gasto privado'); grid on;
subplot(1,2,2); bar(100*cambio(4));
set(gca,'XTick',1,'XTickLabel',{'R'});
ylabel('Cambio en puntos porcentuales'); title('Interes'); grid on;

% Opcional: exportar los graficos de la pantalla.
% print(1,'p2_islm_cerrado.pdf','-dpdf','-bestfit');
% print(2,'p2_cambios_fiscales.pdf','-dpdf','-bestfit');
