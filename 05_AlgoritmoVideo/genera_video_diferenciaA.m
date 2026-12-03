clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/materialImplementacion.mat');

vInput = VideoReader("05_AlgoritmoVideo/VariablesRequeridas/videoEntrada2.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoDiferenciaA.avi');
vOutput.FrameRate = FPS;
open(vOutput);

I_anterior = readFrame(vInput);

criterio = 0;
umbralConectividad = numPix;
umbralDiferencia = 35;

prevFrameGray = [];  % Penúltimo frame en escala de grises

while hasFrame(vInput)
    I = readFrame(vInput);
    Igray = rgb2gray(I);  % Convertir el frame actual a escala de grises

    % Detectar agrupaciones (detectar los píxeles correspondientes al color de seguimiento)
    radios = datosMultiplesEsferas(:, 3 + criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I, [datosMultiplesEsferas(:,1:3) radios]);
    Ib = funcion_filtra_objetos(Ib, umbralConectividad);  % Filtra según el umbral de conectividad

    I_output = I;  % Copiar la imagen original para las modificaciones

    if ~isempty(prevFrameGray) && any(Ib(:))
        % Etiquetar las regiones conectadas
        [Ietiq, ~] = bwlabeln(Ib);
        stats = regionprops(Ietiq, 'Centroid', 'Area');  % Obtener el centroide y área de cada región

        maxArea = 0;
        idxMax = 0;

        for j = 1:length(stats)
            % Obtener las coordenadas de los píxeles de la región j
            [y, x] = find(Ietiq == j);  % Encuentra los píxeles de la región j

            % Comparar intensidad con el frame anterior
            dif = abs(double(Igray(sub2ind(size(Igray), y, x))) - double(prevFrameGray(sub2ind(size(prevFrameGray), y, x))));

            if any(dif > umbralDiferencia)  % Si hay alguna diferencia significativa
                if stats(j).Area > maxArea  % Si la región tiene un área mayor que la máxima
                    maxArea = stats(j).Area;
                    idxMax = j;
                end
            end
        end

        % Si se encontró alguna agrupación en movimiento
        if idxMax > 0
            % Mostrar agrupación en rojo
            Ib_mov = (Ietiq == idxMax);
            I_mov = funcion_visualiza(I_output, Ib_mov, [255 0 0]);

            % Mostrar el centroide con una caja blanca 7x7
            centroide = round(stats(idxMax).Centroid);
            y = centroide(2); x = centroide(1);  % Coordenadas del centroide
            halfBox = 3;  % Para caja de 7x7

            filaIni = max(y - halfBox, 1);
            filaFin = min(y + halfBox, size(Ib,1));
            colIni = max(x - halfBox, 1);
            colFin = min(x + halfBox, size(Ib,2));

            % Crear la caja blanca en el centroide
            Ibc = false(size(Ib));
            Ibc(filaIni:filaFin, colIni:colFin) = true;

            I_output = funcion_visualiza(I_mov, Ibc, [255 255 255]);
        end
    end

    % Actualizar el frame anterior
    prevFrameGray = Igray;

    % Escribir el resultado en el archivo de salida
    writeVideo(vOutput, I_output);
end

close(vOutput);