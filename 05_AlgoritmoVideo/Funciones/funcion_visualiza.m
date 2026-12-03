function Imagen_salida = funcion_visualiza(I,Ib,Color,flagRepresenta)

[ ~, ~, numMatrices] = size(I);
%% Hay que diferenciar si es de color(3 matrices) o de intensidad(1 matriz)

if numMatrices == 1
    R = I;
    G = I;
    B = I;
else
    R = I(:,:,1);
    G = I(:,:,2);
    B = I(:,:,3);
end

R(Ib) = Color(1);
G(Ib) = Color(2);
B(Ib) = Color(3);

Imagen_salida = cat(3,R,G,B);

if nargin == 4 && flagRepresenta 

    figure, imshow(Imagen_salida);
end


