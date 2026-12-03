function vector_distancia = calcula_distancia_punto_a_nube_puntos(P, NP)

%{
- Función: vector_distancia = calcula_distancia_punto_a_nube_puntos(P, NP)
Función que recibe como entradas un punto P (vector columna) y una nube de
puntos NP (cada columna un punto). La función devuelve un vector fila con las
distancias de cada punto de la nube de puntos al punto P.

P -> vector columna(x,y,z)
NP -> matriz (atrib(x,y,z) x n) 
vector_distancia -> vector con la distancia de cada punto de NP a P
%}
NP = NP';
numDatos = size(NP,2);

vector_distancia = zeros(1,numDatos);

A = double(P);
for i=1:numDatos
    B = double(NP(:,i));
    vector_distancia(i) = sqrt (sum((A - B).^2));
end


end