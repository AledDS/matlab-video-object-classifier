clear
addpath('05_AlgoritmoVideo\Funciones');
load('05_AlgoritmoVideo/VariablesRequeridas/parametros_clasificador.mat');

vInput = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
propiedadesVideo = get(vInput);

numFrames = vInput.Duration * vInput.FrameRate;
filasFrame = vInput.Height;
columnasFrame = vInput.Width;
FPS = vInput.FrameRate;

vOutput = VideoWriter('VideoResultadoPixeles.avi');
vOutput.FrameRate = FPS;
open(vOutput);


for i=1:numFrames

    %Calculo los pixeles de la imagenes pertenecientes a mi color de
    %seguimiento.
    I = readFrame(vInput);
    radios = DatosMultiplesEsferas(:,3+criterio);
    Ib = calcula_deteccion_multiples_esferas_en_imagen(I,[DatosMultiplesEsferas(:,1:3) radios]);

    %Elimino las componentes más pequeñas que no sobrepasan el umbral
    %establecido.
    Ib = funcion_filtra_objetos(Ib,umbralConectividad);

    Ib = (Ib(:,:,1) + Ib(:,:,2) + Ib(:,:,3)/3);
    I_output = funcion_visualiza(I,logical(Ib),[255 0 0]);
    
    writeVideo(vOutput, I_output);

end

close(vOutput);