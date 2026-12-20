%% UNIDAD 2 - PARTE 3: IS-LM DE DOS ECONOMIAS
% Seleccione scripts/ como carpeta actual y ejecute: islm_abierto
% Harold Vasquez - INTEC. Ambos paises son endogenos; R=Rf no fija su valor.
clear; close all; clc;

%% 1. Parametros escalares y exogenas del modelo ilustrativo
c = 0.63; cf = 0.63;             % Consumo.
b = 1500; bf = 1500;             % Inversion.
k = 0.6; kf = 0.6; h = 2700; hf = 2700;
j = 0.1; ell = 10;               % Sensibilidades de exportaciones netas.
Cbar = 55; Cfbar = 55; Ibar = 47; Ifbar = 47;
G = 150; Gf = 150; T = 150; Tf = 150;
M = 210; Mf = 210; P = 1; Pf = 1;
NXbar = -10;
m = M/P; mf = Mf/Pf;
% Flujos: u.m. reales comunes del mismo periodo ilustrativo.
% R,Rf: tanto por uno. E: indice cambiario; E mayor = depreciacion local.
% Estos valores NO son una calibracion de RD ni de EE. UU.

%% 2. Sistema completo; x=[Y;C;I;NX;R;Yf;Cf;If;NXf;Rf;E]
A = [ ...
 1,-1,-1,-1,0,0,0,0,0,0,0; ...     % Y=C+I+G+NX
 -c,1,0,0,0,0,0,0,0,0,0; ...       % C=Cbar+c*(Y-T)
 0,0,1,0,b,0,0,0,0,0,0; ...        % I=Ibar-b*R
 k,0,0,0,-h,0,0,0,0,0,0; ...       % m=k*Y-h*R
 0,0,0,0,0,1,-1,-1,-1,0,0; ...     % Yf=Cf+If+Gf+NXf
 0,0,0,0,0,-cf,1,0,0,0,0; ...      % Cf=Cfbar+cf*(Yf-Tf)
 0,0,0,0,0,0,0,1,0,bf,0; ...       % If=Ifbar-bf*Rf
 0,0,0,0,0,kf,0,0,0,-hf,0; ...     % mf=kf*Yf-hf*Rf
 j,0,0,1,0,-j,0,0,0,0,-ell*Pf/P; ... % NX=NXbar-j*(Y-Yf)+ell*E*Pf/P
 0,0,0,1,0,0,0,0,1,0,0; ...        % NX+NXf=0
 0,0,0,0,1,0,0,0,0,-1,0];          % R=Rf
d0 = [G;Cbar-c*T;Ibar;m;Gf;Cfbar-cf*Tf;Ifbar;mf;NXbar;0;0];

%% 3. Equilibrio base por LU: dos sustituciones visibles
[L,U,Pperm] = lu(A);               % Pperm*A=L*U.
y0 = L\(Pperm*d0);
x0 = U\y0;
fprintf('Residuo base 11x11: %.3e\n',norm(A*x0-d0,inf));
fprintf('Diferencia con A\\d0: %.3e\n',norm(x0-A\d0,inf));
% La diagonal de A tiene ceros: no aplicar Jacobi a esta A directamente.

%% 4. Reduccion EXACTA a dos ecuaciones en [Y;Yf]
% Sumar bienes de ambos paises elimina NX+NXf; usar R=Rf y R=(kY-m)/h.
S0 = Cbar-c*T+Ibar+G;
Sf = Cfbar-cf*Tf+Ifbar+Gf;
Ar = [1-c+(b+bf)*k/h,1-cf; hf*k/h,-kf];
dr0 = [S0+Sf+(b+bf)*m/h; (hf/h)*m-mf];
disp('Sistema reducido Ar, dr0:'); disp(Ar); disp(dr0);
rho = max(abs(eig(eye(2)-diag(1./diag(Ar))*Ar)));
tol = 1e-10; maxit = 5000;
[z0,iter0,convergio0] = jacobi(Ar,dr0,zeros(2,1),tol,maxit);

%% 5. Recuperar todas las variables desde los productos de Jacobi
Y0j = z0(1); Yf0j = z0(2);
R0j = (k*Y0j-m)/h; Rf0j = R0j;
C0j = Cbar+c*(Y0j-T); Cf0j = Cfbar+cf*(Yf0j-Tf);
I0j = Ibar-b*R0j; If0j = Ifbar-bf*Rf0j;
NX0j = Y0j-C0j-I0j-G; NXf0j = -NX0j;
E0j = (NX0j-NXbar+j*(Y0j-Yf0j))/(ell*Pf/P);
x0j = [Y0j;C0j;I0j;NX0j;R0j;Yf0j;Cf0j;If0j;NXf0j;Rf0j;E0j];
fprintf('Jacobi base: convergio=%d; iteraciones=%d; rho=%.6f\n',convergio0,iter0,rho);
fprintf('Diferencia LU/Jacobi en las 11 variables: %.3e\n',norm(x0-x0j,inf));
fprintf('Residuo original con Jacobi: %.3e\n',norm(A*x0j-d0,inf));

%% 6. Politica de clase: aumentar solamente G de 150 a 160
G1 = G+10;
d1 = [G1;Cbar-c*T;Ibar;m;Gf;Cfbar-cf*Tf;Ifbar;mf;NXbar;0;0];
y1 = L\(Pperm*d1);                % Reutilizamos los mismos factores.
x1 = U\y1;
S1 = Cbar-c*T+Ibar+G1;
dr1 = [S1+Sf+(b+bf)*m/h; (hf/h)*m-mf];
[z1,iter1,convergio1] = jacobi(Ar,dr1,zeros(2,1),tol,maxit);
Y1j = z1(1); Yf1j = z1(2);
R1j = (k*Y1j-m)/h; Rf1j = R1j;
C1j = Cbar+c*(Y1j-T); Cf1j = Cfbar+cf*(Yf1j-Tf);
I1j = Ibar-b*R1j; If1j = Ifbar-bf*Rf1j;
NX1j = Y1j-C1j-I1j-G1; NXf1j = -NX1j;
E1j = (NX1j-NXbar+j*(Y1j-Yf1j))/(ell*Pf/P);
x1j = [Y1j;C1j;I1j;NX1j;R1j;Yf1j;Cf1j;If1j;NXf1j;Rf1j;E1j];
fprintf('\nJacobi politica: convergio=%d; iteraciones=%d\n',convergio1,iter1);
fprintf('Diferencia LU/Jacobi politica: %.3e\n',norm(x1-x1j,inf));
fprintf('Residuos originales LU/Jacobi: %.3e / %.3e\n', ...
    norm(A*x1-d1,inf),norm(A*x1j-d1,inf));

%% 7. Tabla, unidades y controles economicos simples
cambio = x1-x0;
tabla = [x0,x1,cambio];
tabla([5,10],:) = 100*tabla([5,10],:); % R,Rf: niveles %, cambios pp.
nombres = {'Y','C','I','NX','R (%)','Yf','Cf','If','NXf','Rf (%)','E'};
fprintf('\n%-10s %12s %12s %12s\n','Variable','Base','G=160','Cambio');
for fila = 1:11
    fprintf('%-10s %12.6f %12.6f %12.6f\n',nombres{fila},tabla(fila,:));
end
fprintf('Cambios de R,Rf en puntos porcentuales; E es un indice.\n');
fprintf('NX+NXf=%.3e; R-Rf=%.3e; E=%.6f (debe ser positivo).\n', ...
    x1(4)+x1(9),x1(5)-x1(10),x1(11));
if x1(11) <= 0
    warning('El sistema se resolvio, pero E no es economicamente admisible.');
end
% El caso simetrico permite comparar con esta formula analitica:
H = 2*(1-c)+2*b*k/h;
fprintf('Cambio analitico de Y y Yf en este ejemplo: %.6f\n',(G1-G)/H);

%% 8. IS-LM de cada pais: curvas condicionadas a E y al otro producto
Y0 = x0(1); Y1 = x1(1); Yf0 = x0(6); Yf1 = x1(6);
R0 = x0(5); R1 = x1(5); Rf0 = x0(10); Rf1 = x1(10);
E0 = x0(11); E1 = x1(11);
Ygraf = linspace(0.92*Y0,1.08*Y1,150);
Yfgraf = linspace(0.92*Yf0,1.08*Yf1,150);
IS0 = (S0+NXbar+j*Yf0+ell*E0*Pf/P-(1-c+j)*Ygraf)/b;
IS1 = (S1+NXbar+j*Yf1+ell*E1*Pf/P-(1-c+j)*Ygraf)/b;
LM = (k*Ygraf-m)/h;
ISf0 = (Sf-NXbar+j*Y0-ell*E0*Pf/P-(1-cf+j)*Yfgraf)/bf;
ISf1 = (Sf-NXbar+j*Y1-ell*E1*Pf/P-(1-cf+j)*Yfgraf)/bf;
LMf = (kf*Yfgraf-mf)/hf;

figure(1);
subplot(1,2,1);
plot(Ygraf,100*IS0,'b-',Ygraf,100*IS1,'r--',Ygraf,100*LM,'k-','LineWidth',1.6);
hold on; plot(Y0,100*R0,'bo','MarkerFaceColor','b');
plot(Y1,100*R1,'ro','MarkerFaceColor','r');
text(Y0,100*R0-0.05,' E0'); text(Y1,100*R1+0.05,' E1');
grid on; xlabel('Y (u.m.)'); ylabel('R (%)'); title('Pais local: IS condicionadas');
legend('IS base','IS politica','LM','Location','northeast'); hold off;
subplot(1,2,2);
plot(Yfgraf,100*ISf0,'b-',Yfgraf,100*ISf1,'r--',Yfgraf,100*LMf,'k-','LineWidth',1.6);
hold on; plot(Yf0,100*Rf0,'bo','MarkerFaceColor','b');
plot(Yf1,100*Rf1,'ro','MarkerFaceColor','r');
text(Yf0,100*Rf0-0.05,' E0'); text(Yf1,100*Rf1+0.05,' E1');
grid on; xlabel('Yf (u.m.)'); ylabel('Rf (%)'); title('Pais extranjero: IS condicionadas');
legend('IS base','IS politica','LMf','Location','northeast'); hold off;

%% 9. Comercio y tipo de cambio en paneles con unidades distintas
figure(2);
subplot(1,2,1); bar(cambio([4,9]));
set(gca,'XTick',1:2,'XTickLabel',{'NX','NXf'});
ylabel('Cambio en u.m.'); title('Exportaciones netas'); grid on;
subplot(1,2,2); bar([E0,E1]);
set(gca,'XTick',1:2,'XTickLabel',{'Base','Politica'});
ylabel('Indice E'); title('Menor E: apreciacion'); grid on;

%% 10. Las dos ecuaciones reducidas en el plano (Y,Yf)
Ygraf = linspace(0.94*Y0,1.06*Y1,150);
bienes0 = (dr0(1)-Ar(1,1)*Ygraf)/Ar(1,2);
bienes1 = (dr1(1)-Ar(1,1)*Ygraf)/Ar(1,2);
monetaria = (dr0(2)-Ar(2,1)*Ygraf)/Ar(2,2);
figure(3);
plot(Ygraf,bienes0,'b-',Ygraf,bienes1,'r--',Ygraf,monetaria,'k-','LineWidth',1.7);
hold on; plot(Y0,Yf0,'bo','MarkerFaceColor','b'); plot(Y1,Yf1,'ro','MarkerFaceColor','r');
grid on; xlabel('Y local (u.m.)'); ylabel('Yf extranjero (u.m.)');
title('Sistema reducido: bienes agregados y compatibilidad monetaria');
legend('Bienes base','Bienes politica','Compatibilidad monetaria','Location','northeast');
hold off;

% Opcional: exportar las figuras abiertas, sin rutas personales.
% print(1,'p3_islm_dos_paises.pdf','-dpdf','-bestfit');
% print(2,'p3_cambios_externos.pdf','-dpdf','-bestfit');
% print(3,'p3_sistema_reducido.pdf','-dpdf','-bestfit');
