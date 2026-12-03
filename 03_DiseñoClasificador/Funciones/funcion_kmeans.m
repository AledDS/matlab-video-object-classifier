function [idx, centroides] = funcion_kmeans(X, K)

%{
1. Inicialización:
1.1. Establecer de forma aleatoria K puntos de X, que actuarán como centroides iniciales
o semillas (para ello, se puede utilizar la función randsample de Matlab).
1.2. Generar una primera agrupación de los datos, idx_semilla, mediante la función
funcion_calcula_agrupacion, a partir de las semillas anteriores.
2. Repetir iterativamente:
2.1.- Calcular la matriz centroides para la idx resultante de la iteración anterior
(en la primera iteración, se toma la agrupación idx_semilla). Para ello utiliza la
función funcion_calcula_centroides.
2.2.- Calcula una nueva agrupación a partir de los centroides generados en el paso
anterior, utilizando la función funcion_calcula_agrupacion.
2.3. Compara la agrupación obtenida con la generada en la iteración anterior. Para ello
utiliza la una función funcion_compara_matrices.
2.4.- Salir si no hay cambios en las agrupaciones.
3. Almacenar la última agrupación y centroides obtenidos, los cuales están asociados a
la inicialización aleatoria realizada en el paso inicial del algoritmo.
%}

X = double(X);

numAgrup = K;
numDatos = size(X,1);

indSemillas = randsample(1:numDatos, numAgrup);

C_ini = X(indSemillas,:);
idx_semilla1 = funcion_calcula_agrupacion(X,C_ini);

Iguales = false;

while not(Iguales)
    C_ini = funcion_calcula_centroides(X,idx_semilla1);
    idx_semilla2 = funcion_calcula_agrupacion(X,C_ini);
    Iguales = funcion_compara_matrices(idx_semilla1,idx_semilla2);
    idx_semilla1 = idx_semilla2;
end

idx = idx_semilla2;
centroides = C_ini;

end

