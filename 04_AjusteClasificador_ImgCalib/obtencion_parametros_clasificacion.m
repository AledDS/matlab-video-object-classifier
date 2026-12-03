clear
addpath('04_AjusteClasificador_ImgCalib\Funciones');
load('03_DiseñoClasificador/VariablesGeneradas/datos_multiples_esferas.mat');
load('01_GeneracionMaterial/MaterialGenerado/ImagenesEntrenamiento_Calibracion2.mat');

%Obtener matriz binaria cuyos valores a nivel alto se correspondan con los
%los pixeles de la imagenes del color de seguimiento, es decir, aquellos
%pixeles dentro de las esferas.

numImagenes = numel(Imagenes);
%Criterio = 1 -> todo el color // Criterio = 2 -> Sin ruido // Criterio = 3 -> Compromiso
criterio = 2;

%Selecciono el numero de pixeles de la imagen en la que el objeto está en
%la posición más alejada.
%pixelesImagenes = zeros(1,numImagenes);
%for i=1:numImagenes
    %ROI = roipoly(Imagenes{i});
    %pixelesImagenes(1,i) = sum(ROI(:));
%end

%posiblesUmbrales = round([min(pixelesImagenes), min(pixelesImagenes)*0.7, min(pixelesImagenes)*0.6, min(pixelesImagenes)*0.1]);

%radios = DatosMultiplesEsferas(:,3+criterio);
%Color = [200, 160, 0];
%for i=1:numImagenes
    
    %I_clasif = cell(1,numImagenes);
    %Cojo una imagen de calibración y calculo aquellos pixeles
    %correspondientes a mi color de seguimiento.
    %I = Imagenes{i};
    %Ib = calcula_deteccion_multiples_esferas_en_imagen(I,[DatosMultiplesEsferas(:,1:3) radios]);
    %Ib = Ib > 0;
    
    %for j=1:length(posiblesUmbrales)
        %umbralConectividad = posiblesUmbrales(j);
        %Ib_final = funcion_filtra_objetos(Ib,umbralConectividad);
        %Ib_final = Ib_final > 0;
        %I_clasif{j} = funcion_visualiza(I,Ib_final,Color);  
        %  tmb se puede logical(Ib_final)
    %end
    %figure;
    %subplot(2,2,1), imshow(I_clasif{1}), subplot(2,2,2), imshow(I_clasif{2}),
    %subplot(2,2,3), imshow(I_clasif{3}), subplot(2,2,4), imshow(I_clasif{4});

%end

%umbralConectividad = posiblesUmbrales(1);

ROI = roipoly(Imagenes{4});
pixelesImagenes = sum(ROI(:));
umbral = round (pixelesImagenes/2);

radios = DatosMultiplesEsferas(:,3+criterio);
Color = [200, 160, 0];


for i=1:numImagenes
    
    %Cojo una imagen de calibración y calculo aquellos pixeles
    %correspondientes a mi color de seguimiento.
    I = Imagenes{i};
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I,[DatosMultiplesEsferas(:,1:3) radios]);
    Ib = Ib > 0;
    
    Ib_final = funcion_filtra_objetos(Ib,umbral);
    Ib_final = Ib_final > 0;
    
    figure;
    subplot(2,2,1), imshow(I), subplot(2,2,2), imshow(funcion_visualiza(I, Ib, [0, 255, 0], false));
    subplot(2,2,3), imshow(funcion_visualiza(I, Ib_final, [0, 255, 0], false));

end

umbralConectividad = umbral;

save('04_AjusteClasificador_ImgCalib/VariablesGeneradas/parametros_clasificador.mat','umbralConectividad', 'DatosMultiplesEsferas', 'criterio');
save('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat','umbralConectividad', 'DatosMultiplesEsferas', 'criterio');
