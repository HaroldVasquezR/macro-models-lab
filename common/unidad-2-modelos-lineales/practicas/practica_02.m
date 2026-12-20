%% PRACTICA 2 - PLANTILLA PARA COMPLETAR
% Seleccione practicas/ como carpeta actual y ejecute: practica_02
% La unica funcion auxiliar suministrada es ../scripts/jacobi.m.
% Esta plantilla no calcula las soluciones: complete los TODO.
clear; close all; clc;
addpath(fullfile('..','scripts'));

%% 1. Parametros y exogenas
c = 0.63; cf = 0.63;
b = 1500; bf = 1500;
k = 0.6; kf = 0.6; h = 2700; hf = 2700;
j = 0.1; ell = 10;
Cbar = 55; Cfbar = 55; Ibar = 47; Ifbar = 47;
G = 150; Gf = 150; T = 150; Tf = 150;
M = 210; Mf = 210; P = 1; Pf = 1;
NXbar = -10;
m = M/P; mf = Mf/Pf;
% Montos: u.m. reales comunes por periodo. R,Rf en tanto por uno.
% E es un indice: mayor E significa depreciacion local.

%% 2. TODO: construir el sistema completo A*x=d0
% Orden: x=[Y;C;I;NX;R;Yf;Cf;If;NXf;Rf;E].
% Escriba las once ecuaciones en su informe y organice cada fila.
% A = ... ;
% d0 = ... ;

%% 3. TODO: LU de la base, con permutacion explicita
% [L,U,Pperm] = lu(A);
% y0 = L\(Pperm*d0);
% x0 = U\y0;
% Compare con A\d0 y calcule norm(A*x0-d0,inf).

%% 4. TODO: derivar el sistema equivalente en [Y;Yf]
S0 = Cbar-c*T+Ibar+G;
Sf = Cfbar-cf*Tf+Ifbar+Gf;
% Sume los mercados de bienes y use NX+NXf=0, R=Rf y R=(kY-m)/h.
% Ar = ... ;
% dr0 = ... ;
% Compruebe diagonal no nula y radio espectral menor que uno.

%% 5. TODO: Jacobi y recuperacion de las once variables
tol = 1e-10; maxit = 5000;
% [z0,iter0,convergio0] = jacobi(Ar,dr0,zeros(2,1),tol,maxit);
% Use z0(1)=Y y z0(2)=Yf para recuperar R,C,I,NX,Rf,Cf,If,NXf,E.
% Guarde el vector completo como x0j y compare con x0 de LU.
% Verifique tambien norm(A*x0j-d0,inf), NX+NXf, R-Rf y E>0.

%% 6. Politica: reducir solo impuestos locales en 20 unidades
T1 = T-20;
S1 = Cbar-c*T1+Ibar+G;
% TODO: construir d1 y dr1; A y Ar no cambian en este experimento.
% Reutilice L,U,Pperm para calcular x1 por LU.
% Resuelva dr1 por Jacobi y recupere x1j.

%% 7. TODO: comparar e interpretar
% Presente base, politica y cambio de todas las variables.
% Muestre R y Rf en porcentaje (100*R); sus cambios en puntos porcentuales.
% No calcule porcentajes de NX ni NXf si su nivel inicial es cero.
% Grafique el sistema reducido y ambos diagramas IS-LM con sus equilibrios.
% Cada IS debe utilizar E y el producto extranjero DE SU PROPIO escenario.
% Explique los canales de producto, consumo, inversion, comercio y E.
% Adjunte su version de MATLAB/Octave e instrucciones para reproducir.
disp('Parametros preparados. Complete los TODO para resolver la practica.');
