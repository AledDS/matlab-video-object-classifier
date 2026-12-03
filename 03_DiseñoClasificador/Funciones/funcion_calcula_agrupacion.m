function idx = funcion_calcula_agrupacion(X, Centroides)

%% Calcula el numero de agrupaciones de una nube de puntos y una serie de semillas/centroides

numDatos = size(X,1);
numAgrup = size(Centroides,1);
idx = zeros(numDatos,1);
 
matrizD = zeros(numAgrup, numDatos);
    
%Calculo la distancia de cada uno de los centroides al resto de puntos
% de tal forma que en MatrizD tengo tantos vectores fila distancia como
%indique numAgrup.
for i=1:numAgrup

    P = Centroides(i,:)';
    matrizD(i,:) = calcula_distancia_punto_a_nube_puntos(P,X);

end
 
for i=1:numDatos
    v = matrizD(:,i);
    [~, ind] = min(v);
    idx(i) = ind;
end

%RECORDAR:  [Vmin, ind] = min(v)
% Sabemos que el indice se calcula por columnas, por lo que compara todos los elementos 
% de cada una de estas para obtener el minimo. Ahora, en ->"ind"<- se almacenará la posicion
% del minimo dentro de la columna de la que este proviene.



end

