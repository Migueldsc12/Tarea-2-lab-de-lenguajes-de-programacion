% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(maria, ci3725).
dicta(pedro, ci2691).

% cursa(Estudiante, Materia)
cursa(ana, ci3661).
cursa(ana, ci3725).
cursa(juan, ci3661).
cursa(elena, ci2691).
cursa(elena, ci3725).

% nota(Estudiante, Materia, Nota)
nota(ana, ci3661, 88).
nota(ana, ci3725, 70).
nota(juan, ci3661, 40).
nota(elena, ci2691, 51).

% Este profesor dicta esta materia:
profesor_de(Prof, Est) :- 
    dicta(Prof, Materia), 
    cursa(Est, Materia).

% Estudiante aprobado:
aprobado(Est, Mat) :- 
    cursa(Est, Mat),
    nota(Est, Mat, Nota), 
    Nota >= 50.

% Estudiante reprobado:
aplazado(Est) :- 
    cursa(Est, Mat),
    nota(Est, Mat, Nota), 
    Nota < 50.

% Estudiante cursando sin nota:
cursando_sin_nota(Est, Mat) :-
    cursa(Est, Mat),
    \+(nota(Est, Mat, _)).