function Ib = calcula_deteccion_1esfera_en_imagen(I, centro_radio)

    %centro_radio(1:3) -> centro de la esfera.
    %centro_radio(4) -> radio de la esfera.

    % Función calcula_deteccion_1esfera_en_imagen: recibe como entradas una
    % imagen RGB (I) y un vector con 4 valores correspondientes al centro y radio de una esfera
    % (centro_radio). La función devuelve una matriz lógica de las mismas dimensiones que
    % la imagen, donde el  1  binario se corresponde con los píxeles de la imagen cuyos valores
    % RGB que se sitúan en el interior de la esfera en cuestión. 
    % 
    % Saco RGB de la imagen I.
    R = double(I(:,:,1));G=double(I(:,:,2));B=double(I(:,:,3));
    Rc = centro_radio(1);  Gc = centro_radio(2);  Bc = centro_radio(3);
    %Con la siguiente linea estoy calculando en cada pixel de la imagen su
    %distancia respecto al centro de la esfera.
    MD = sqrt ( (R-Rc).^2 + (G-Gc).^2 + (B-Bc).^2 );
    %Solo aceptaré los pixeles con distancia igual o menor al radio de la
    %esfera.
    Ib = MD <= centro_radio(4);

end

