clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat');

vInput = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultado43.avi');
vOutput.FrameRate = FPS;
open(vOutput);

for i = 1:numFrames

    I = readFrame(vInput);
    radios = DatosMultiplesEsferas(:, 3 + criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I, [DatosMultiplesEsferas(:,1:3) radios]);

    Ib = funcion_filtra_objetos(Ib, umbralConectividad);
    I_output = I;

    if any(Ib(:))
        [Ietiq, ~] = bwlabeln(Ib);
        stats = regionprops(Ietiq, 'Area', 'Centroid');
        areas = [stats.Area];

        % Obtener índices de agrupaciones ordenadas por tamaño (descendente)
        [~, orden] = sort(areas, 'descend');

        % ----------------- Visualización en CIAN de todas las agrupaciones -----------------
        I_cian = funcion_visualiza(I_output, Ib, [0 255 255]);

        % ----------------- Visualización de agrupación mayor (AZUL + centroide blanco) ----
        Ib_max = Ietiq == orden(1);
        centroide_max = round(stats(orden(1)).Centroid);
        I_azul = funcion_visualiza(I_cian, Ib_max, [0 0 255]);

        Ibc1 = false(size(Ib));
        halfBox = 3;
        y1 = centroide_max(2); x1 = centroide_max(1);
        filaIni1 = max(y1 - halfBox, 1); filaFin1 = min(y1 + halfBox, size(Ib,1));
        colIni1 = max(x1 - halfBox, 1); colFin1 = min(x1 + halfBox, size(Ib,2));
        Ibc1(filaIni1:filaFin1, colIni1:colFin1) = true;

        I_azul_centroide = funcion_visualiza(I_azul, Ibc1, [255 255 255]);

        % ----------------- Visualización de segunda agrupación mayor (VERDE + centroide blanco) ----
        if length(orden) >= 2
            Ib_second = Ietiq == orden(2);
            centroide_second = round(stats(orden(2)).Centroid);
            I_verde = funcion_visualiza(I_azul_centroide, Ib_second, [0 255 0]);

            Ibc2 = false(size(Ib));
            y2 = centroide_second(2); x2 = centroide_second(1);
            filaIni2 = max(y2 - halfBox, 1); filaFin2 = min(y2 + halfBox, size(Ib,1));
            colIni2 = max(x2 - halfBox, 1); colFin2 = min(x2 + halfBox, size(Ib,2));
            Ibc2(filaIni2:filaFin2, colIni2:colFin2) = true;

            I_output = funcion_visualiza(I_verde, Ibc2, [255 255 255]);
        else
            I_output = I_azul_centroide;
        end
    end

    writeVideo(vOutput, I_output);
end

close(vOutput);