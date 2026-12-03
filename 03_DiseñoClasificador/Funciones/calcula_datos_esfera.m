function datosEsfera = calcula_datos_esfera(XColor, XFondo)

%{
- Función: datosEsfera = calcula_datos_esfera(XColor, XFondo)
Pasos de la función:
1.- Calcula centroide de la nube de puntos del color de seguimiento: Rc,Gc,
Bc
2.- Calcula los vectores distancias entre el centroide anterior y cada uno de
los puntos de XColor y XFondo:
- Por una parte los valores de distancia entre el centroide y las muestras
del color del objeto dadas por XColor
- Por otra, los valores de distancia entre el centroide y las muestras de
fondo dadas por XFondo.
3.- Calcular r1 y r2 a partir de los vectores distancia anteriores (ver
apartado de la práctica 3.1)
4.- Calcular el radio de compromiso r12
5.- Devolver datosEsfera = [Rc, Gc, Bc, r1, r2, r12] (vector fila)
Esta función utiliza la función: calcula_distancia_punto_a_nube_puntos

XColor -> NP -> matriz (atrib(x,y,z) x n) 
XFondo -> NP -> matriz (atrib(x,y,z) x n) 
%}

centroide = mean(XColor)';
Rc = centroide(1);
Gc = centroide(2);
Bc = centroide(3);
 
vectorDistanciaColor = calcula_distancia_punto_a_nube_puntos(centroide, XColor);
vectorDistanciaFondo = calcula_distancia_punto_a_nube_puntos(centroide, XFondo);

r1 = max(vectorDistanciaColor); %Distancia del centro al punto de color más lejano. 
r2 = min(vectorDistanciaFondo); %Distancia del centro al punto del fondo más cercano.

%En r1 priorizo que se siga al objeto en todo momento a pesar del
%ruido mientras que en r2 se prioriza evitar ruido aunque se pierda el
%seguimiento del objeto.

r12 = mean([r1 r2]);

datosEsfera = [Rc, Gc, Bc, r1, r2, r12];

end