clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat');

vInput = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoCentroides.avi');
vOutput.FrameRate = FPS;
open(vOutput);


for i=1:numFrames

    I = readFrame(vInput);
    radios = DatosMultiplesEsferas(:, 3 + criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I, [DatosMultiplesEsferas(:,1:3) radios]);

    % Filtrar objetos pequeños
    Ib = funcion_filtra_objetos(Ib, umbralConectividad);
    
    I_output = I;

    if any(Ib(:))  % Si hay alguna agrupación
        [Ietiq, N] = bwlabeln(Ib);
        stats = regionprops(Ietiq, 'Centroid');

        % Creamos máscara para pintar luego todas las cajas
        Ibc_total = false(size(Ib));
        halfBox = 3;  % Para 7x7

        for j = 1:N
            centroide = round(stats(j).Centroid);
            x = centroide(1);
            y = centroide(2);

            % Limitar coordenadas a los bordes de la imagen
            filaIni = max(y - halfBox, 1);
            filaFin = min(y + halfBox, size(Ib,1));
            colIni = max(x - halfBox, 1);
            colFin = min(x + halfBox, size(Ib,2));

            % Acumular la caja del centroide en la máscara final
            Ibc_total(filaIni:filaFin, colIni:colFin) = true;
        end

        % Visualizar todas las cajas sobre la imagen original
        I_output = funcion_visualiza(I, logical(Ibc_total), [255 255 255]);
    end

    writeVideo(vOutput, I_output);

end

close(vOutput);