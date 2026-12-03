clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat');

vInput = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoCentroidesMayorArea.avi');
vOutput.FrameRate = FPS;
open(vOutput);

for i = 1:numFrames

    I = readFrame(vInput);
    radios = DatosMultiplesEsferas(:, 3 + criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I, [DatosMultiplesEsferas(:,1:3) radios]);

    % Filtrar objetos pequeños
    Ib = funcion_filtra_objetos(Ib, 1000);
    
    I_output = I;

    if any(Ib(:))
        [Ietiq, N] = bwlabeln(Ib);
        stats = regionprops(Ietiq, 'Area', 'Centroid');

        % Buscar la agrupación con mayor número de píxeles
        areas = [stats.Area];
        [~, idxMax] = max(areas);

        % Obtener máscara de la agrupación más grande
        Ib_max = Ietiq == idxMax;

        % Obtener centroide de esa agrupación
        centroide = round(stats(idxMax).Centroid);
        x = centroide(1);
        y = centroide(2);

        % Dibujar caja blanca 7x7 en el centroide
        Ibc = false(size(Ib));
        halfBox = 3;
        filaIni = max(y - halfBox, 1);
        filaFin = min(y + halfBox, size(Ib,1));
        colIni = max(x - halfBox, 1);
        colFin = min(x + halfBox, size(Ib,2));
        Ibc(filaIni:filaFin, colIni:colFin) = true;

        % Pintar la agrupación con un color visible (verde) y el centroide en blanco
        I_temp = funcion_visualiza(I, Ib_max, [0 255 0]);
        I_output = funcion_visualiza(I_temp, Ibc, [255 255 255]);
    end

    writeVideo(vOutput, I_output);
end

close(vOutput);