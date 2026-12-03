-----------------------------------------------------------------------------------------------------
Practica 2
Funcion Visualiza
1. Comprueba si es una imagen de color o en escala de grises
2. Separa la imagen en RGB si es de color y si es en grises la misma imagen son todas las capas RGB
3. Concatena con cat
4. Si flagRepresenta las muestra

Funcion Etiquetar
1. Recorre la imagen y por cada valor diferente de 0 le asigna una etiqueta e incrementa la var etiqueta
   Amplia la Imagen con un marco
2. Recorre la imagen de arriba-abajo y der-izq, comprueba que el pixel sea diferente de 0, 
   calcula los vecinos segun la conectividad y los devuelve como vector fila, devuelve aquellos diferentes de 0,
   calcula el valor minimo y si no es igual al del pixel central, realiza el cambio
3. Se obtienen las etiquetas diferentes mayores de 0 con unique,
   se quita el marco de la Imagen ampliada y se recorren todos las etiquetas, asignando las nuevas etiquetas 
   desde 1 hasta lenght(etiquetas) a las posiciones con la etiqueta anterior

Funcion Area
1. Por cada area calcula la suma de la suma de todos los pixeles que sean iguales al valor de la etiqueta

Funcion Centroide
1. Por cada etiqueta encuentra todas las posiciones de esa agrupacion
2 Calcula la suma de todas esas posiciones y las divide por el numero de posiciones

Funcion Filtra
1. Etiqueta
2. Calcula area, el area 1 corresponde a la etiqueta 1, etc
3. Se recorren las etiquetas y se comprueba que cada area sea menor q el numPix,
   n ese caso se guardan las posiciones con esa etiqueta y se declaran como 0 en la Imagen Binaria a devolver

---------------------------------------------------------------------------------------
Practica 3
% Grabar
video=videoinput
video.ReturnedColorSpace = 'rgb'
video.TriggerRepeat=inf
Decidir fps
Decidir video.FrameGrabInterval (cada cuantos coge un frame)
Set(video, 'LoogingMode', 'Memory')

Crear avi
avi=VideoWriter
Decidir fps
Decidir duracion
Decidir fps totales

open(avi)
start(video)
for i=1:numFrames
    I=getdata(video,1)
    writeVideo(avi,I)
stop(video)
close(avi)

% Leer
aviI=VideoReader
get(aviI)
avi=VideoWriter
avi.FrameRate = fps video
open(avi)
aviI.currentTime=0
for i=1:numFrames
    I = readFrame(aviI)
    writeVideo(avi,I)
close(avi)

Alternativa a las funciones Practica 2
stats=regionprops(Ib, 'Area', 'Centroid')
areas=cat(1,stats.Area)
centroides=cat(1,stats,Centroid)
[IEtiq, N] ? bwlabeln(Ib)

--------------------------------------------------------------------------------
Practica Final
Parte 1
Guardo 4 imagenes, con una diferencia de 50 frames

Parte 2
Por cada imagen hago roipoly(I) y guardo los datos en datosColor o datosFondo concatenando
Detectar outliers devuelve las posiciones de los outliers y se eliminan

--------------------------------------------------------------------------------
Consejos
detectar_multiples_esferas debe devolver una matriz binaria, convertir en logical(Ib) antes de funcion_visualiza
[y, x] = find(Ietiq == j) encuentra las coordenadas de los pixeles de la region j
idxClase = find(Y == claseObjetivo) encuentra los indices de los pixeles de la clase Objetivo
indices = IEtiq == i genera una mascara binaria de los pixeles de la region i