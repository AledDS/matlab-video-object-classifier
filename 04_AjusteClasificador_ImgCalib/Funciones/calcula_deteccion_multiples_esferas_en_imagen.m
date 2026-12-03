function Ib = calcula_deteccion_multiples_esferas_en_imagen(I, centroides_radios)

% Función calcula_deteccion_multiples_esferas_en_imagen: recibe
% como entradas una imagen RGB (I) y una matriz con los datos de centros-radios de un
% número de esferas (centroides_radios), tantas filas como esferas y 4 columnas con
% los datos de centro y radio de cada una de ellas. La función devuelve una matriz lógica de
% las mismas dimensiones que la imagen, donde el ‘1’ binario se corresponde con los píxeles
% de la imagen cuyos valores RGB que se sitúan en el interior de cualquiera de las esferas
% pasadas por parámetro. Esta función hace uso de la anterior
% (calcula_deteccion_1esfera_en_imagen).


%centro_radio(i,1:3) -> centro de la esfera.
%centro_radio(i,4) -> radio de la esfera.

numEsferas = size(centroides_radios,1);

[nF, nC, ~] = size(I);
Ib = zeros(nF, nC);

for i=1:numEsferas
    Ib = Ib | calcula_deteccion_1esfera_en_imagen(I,centroides_radios(i,:));
    %Hago un OR para disponer en la imagen binaria de todos los puntos
    %que se situen dentro de cualquier esfera.
end

end


