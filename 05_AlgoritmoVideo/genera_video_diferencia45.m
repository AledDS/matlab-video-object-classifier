clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/materialImplementacion.mat');

vInput = VideoReader("05_AlgoritmoVideo/VariablesRequeridas/videoEntrada2.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoDiferencia45.avi');
vOutput.FrameRate = FPS;
open(vOutput);

% Calcular la imagen de fondo usando la mediana
fondo = median(imagenes_fondo, 4);  % Mediana de las imágenes

criterio = 0;
umbralConectividad = numPix;
umbralDiferencia = 40;  % Umbral para la diferencia de intensidad

prevFrameGray = [];  % Penúltimo frame en escala de grises
centroidePrevio = [];  % Centroide del objeto en el frame anterior

% Procesar frames
while hasFrame(vInput)  % Continuar mientras haya más fotogramas disponibles
    I = readFrame(vInput);  % Leer el siguiente frame
    Igray = rgb2gray(I);  % Convertir el frame actual a escala de grises

    % Detectar agrupaciones (detectar los píxeles correspondientes al color de seguimiento)
    radios = datosMultiplesEsferas(:, 3 + criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I, [datosMultiplesEsferas(:,1:3) radios]);
    Ib = funcion_filtra_objetos(Ib, umbralConectividad);  % Filtra según el umbral de conectividad

    I_output = I;  % Copiar la imagen original para las modificaciones

    % Calcular la diferencia entre el frame actual y el fondo
    difFondo = abs(double(Igray) - double(fondo));

    % Encontrar las agrupaciones de píxeles que están en movimiento
    if any(difFondo(:) > umbralDiferencia)  % Si hay alguna diferencia significativa
        % Etiquetar las regiones conectadas
        [Ietiq, ~] = bwlabeln(Ib);
        stats = regionprops(Ietiq, 'Centroid', 'Area');  % Obtener el centroide y área de cada región

        maxArea = 0;
        idxMax = 0;

        % Si es el primer frame, se selecciona la agrupación mayor
        if isempty(centroidePrevio)
            [maxArea, idxMax] = max([stats.Area]);
        else
            % Para frames posteriores, seleccionar la agrupación más cercana al centroide previo
            minDist = inf;
            for j = 1:length(stats)
                centroide = stats(j).Centroid;
                dist = sqrt((centroide(1) - centroidePrevio(1))^2 + (centroide(2) - centroidePrevio(2))^2);
                if dist < minDist
                    minDist = dist;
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

            % Actualizar el centroide del objeto
            centroidePrevio = centroide;
        end
    end

    % Escribir el resultado en el archivo de salida
    writeVideo(vOutput, I_output);
end

close(vOutput);