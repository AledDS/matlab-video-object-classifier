%% 2.1.1 Si quieres seleccionar mas partes, como son varias imagenes meter todo en un for

addpath("01_GeneracionMaterial\");
addpath("02_Extraer_Representar_Datos\VariablesGeneradas\");
addpath("02_Extraer_Representar_Datos\Funciones\");

load("01_GeneracionMaterial\MaterialGenerado\ImagenesEntrenamiento_Calibracion2.mat");

numRegiones = 1;
numImagenes = size(Imagenes,2);

DatosColor = [];
DatosFondo = [];

%Una iteración para los colores del objeto y una segunda iteración para los
%colores de fondo.
for i=1:numImagenes

        %Selecciono la imagen.
        %nombreImagen = [ruta 'Imagen' num2str(i) '.png'];
        I = Imagenes{i};

        %Saco las componentes RGB de la imagen.
        R = I(:,:,1);
        G = I(:,:,2);
        B = I(:,:,3);
    
        for j=1:numRegiones
            %Ahora de esas componentes RGB que saqué, me quedo con aquellos
            %pixeles que sacaré con la función roipoly.
            ROI = roipoly(I);
            if i==1
                DatosFondo = [DatosFondo;R(ROI) G(ROI) B(ROI)];
            else
                DatosColor = [DatosColor;R(ROI) G(ROI) B(ROI)];
            end
        end
end


%Matriz que contiene todos los puntos del color de seguimiento y del fondo.
%Cada columna representa R G B de cada punto respectivamente.
X = [DatosColor; DatosFondo];

%Vector columna de unos.
YColor = ones(size(DatosColor,1),1);
%Vector columna de ceros.
YFondo = zeros(size(DatosFondo,1),1);

%Al concatenar de esta manera, todos los unos de este vector columna se
%corresponderán con los pixeles de color y todos los ceros con los píxeles
%de fondo.
Y = [YColor; YFondo];

% X = [RColor,   GColor,   BColor]
%     [..........................]
%     [RNoColor,GNoColor,BNoColor]
%     [..........................]

% Y = [Vector columna 1]
%     [Vector columna 0]


save("02_Extraer_Representar_Datos\VariablesGeneradas\conjunto_de_datos_original",'X','Y','DatosColor', 'DatosFondo');

posOutliers = funcion_detecta_outliers_clase_interes(X,Y,2);

X(posOutliers,:) = [];
Y(posOutliers,:) = [];

save("02_Extraer_Representar_Datos\VariablesGeneradas\conjunto_de_datos",'X','Y','DatosColor', 'DatosFondo');

representa_datos_color_seguimiento_fondo(X,Y);





