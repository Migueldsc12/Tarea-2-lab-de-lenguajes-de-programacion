% prela(Materia, Prelacion)
prela(ci3661, ci2691). 
prela(ci2691, ci2525). 
prela(ci3641, ci2691). 
prela(ci3725, ci3641). 
prela(ci3825, ci3725). 
prela(ci2525, ma1111). 


% Prelacion directa:
prelacion_directa(A, B) :- prela(B, A).

% Prelacion total de una materia:

% Caso base: 
prelacion_total(A, B) :- prelacion_directa(A, B).

% Caso recursivo: 
prelacion_total(A, B) :- 
    prelacion_directa(A, C),
    prelacion_total(C, B).
