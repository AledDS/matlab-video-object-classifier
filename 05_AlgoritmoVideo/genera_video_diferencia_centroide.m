clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat');

vInput = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoDiferenciaCentroide.avi');
vOutput.FrameRate = FPS;
open(vOutput);

I_anterior = readFrame(vInput);
radios = DatosMultiplesEsferas(:,3+criterio);
Ib_anterior = calcula_deteccion_multiples_esferas_en_imagen(I_anterior,[DatosMultiplesEsferas(:,1:3) radios]);

%Elimino las componentes más pequeñas que no sobrepasan el umbral
%establecido.
Ib_anterior = funcion_filtra_objetos(Ib_anterior,umbralConectividad);

umbralDiferencia = 35;

for i=2:numFrames

    %Calculo los pixeles de la imagenes pertenecientes a mi color de
    %seguimiento.
    I_actual = readFrame(vInput);
    Ib_actual = calcula_deteccion_multiples_esferas_en_imagen(I_actual,[DatosMultiplesEsferas(:,1:3) radios]);

    %Elimino las componentes más pequeñas que no sobrepasan el umbral
    %establecido.
    Ib_actual = funcion_filtra_objetos(Ib_actual,umbralConectividad);
 
    Idif = imabsdiff(I_anterior,I_actual);
    Ib_diff = Idif >= umbralDiferencia;
    %Pixeles de seguimiento en movimiento.
    Ib_mov = Ib_actual ~= Ib_anterior;

    %Quiero los pixeles en movimiento Y que superen el umbral de
    %diferencia.
    Ib_final = Ib_mov & Ib_diff;
    
    I_output = I_anterior;
    if not(isequal(unique(Ib_final), 0))
    
        % Etiqueto para poder el marcar el centroide de las
        % agrupaciones obtenidas.
        Ietiq = bwlabeln(Ib_final);
        stats = regionprops(Ietiq,'Centroid','Area');
        areas = cat(1,stats.Area);
        [areaOrd, indA] = sort(areas,'descend');
        c = uint8(cat(1,stats.Centroid));
    
        Ibc = false(size(Ib_final));

        x = c(indA(1),2); y = c(indA(1),1); z = c(indA(1),3);
        Ibc(y:y+2,x:x+2,z:z+2) = true;

        Ibc = (Ibc(:,:,1) + Ibc(:,:,2) + Ibc(:,:,3)/3);
        I_output = funcion_visualiza(I_anterior,logical(Ibc),[255 0 0]);

    end

    I_anterior = I_actual;

    writeVideo(vOutput, I_output);

end

close(vOutput);