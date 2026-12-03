
%% Calcular los datos de las esferas

clear
addpath('03_DiseñoClasificador\Funciones\');
load('02_Extraer_Representar_Datos\VariablesGeneradas\conjunto_de_datos.mat');

[idx, centroides] = funcion_kmeans(DatosColor,5);


numAgrup = max(idx);
DatosMultiplesEsferas = zeros(numAgrup,size(X,2)+3);
% 5 esferas con sus 3 coordenadas y 3 radios diferentes
for i=1:numAgrup
    DatosMultiplesEsferas(i,:) = calcula_datos_esfera(DatosColor(idx==i,:),DatosFondo);
end

close all
figure
generar_nube_RGB(DatosColor,DatosFondo);
%Criterio = 1 -> todo el color // Criterio = 2 -> Sin ruido // Criterio = 3 -> Compromiso
criterio = 2;
for i=1:numAgrup
    radio = DatosMultiplesEsferas(i,3+criterio);
    hold on,representa_esfera(DatosMultiplesEsferas(i,1:3),radio);
end

save('03_DiseñoClasificador\VariablesGeneradas/datos_multiples_esferas.mat', 'DatosMultiplesEsferas');