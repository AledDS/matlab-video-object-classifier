%% Tiene que ser para un video grabado desde una webcam

video=videoinput('winvideo',1,'YUY2_320x240'); 
video.ReturnedColorSpace = 'rgb';
video.TriggerRepeat=inf; 
fpsMaximoWebcam = 30;
video.FrameGrabInterval=3;

set(video, 'LoggingMode', 'memory');

avi = VideoWriter("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi", 'Uncompressed AVI');
avi.FrameRate = round(fpsMaximoWebcam/video.FrameGrabInterval);

duracion = 20;
framesGrabacion = duracion * avivid.FrameRate;

figure,hold on

open(avi);
start(video);

for i=1:framesGrabacion
    I=getdata(video,1); 
    writeVideo(avi,I);
    imshow(I);
end

stop(video);
close(avi);

%% CAPTURA DE LAS IMÁGENES QUE OBSERVA LA WEBCAM.

% clear
% video=videoinput('winvideo',1,'YUY2_320x240');
% video.ReturnedColorSpace = 'rgb';
% preview(video);
% 
% % Ejecutar manualmente cuando sea necesario.
% I1 = getsnapshot(video);
% 
% I2 = getsnapshot(video);
% 
% I3 = getsnapshot(video);
% 
% I4 = getsnapshot(video);
% 
% Imagenes = {I1 I2 I3 I4};

%% CAPTURA DESDE EL VIDEO GRABADO

video = VideoReader("01_GeneracionMaterial\MaterialGenerado\VideoEntrada.avi");
Imagenes = cell(1,4);

i = 1;
j = 1;

while (i<=video.NumFrames)
    I = read(video,i);
    Imagenes{j} = I;
    imshow(I),title(i);
    pause;
    i = i + 50;
    j = j + 1;
end

save("01_GeneracionMaterial\MaterialGenerado\ImagenesEntrenamiento_Calibracion2",'Imagenes');
save("05_AlgoritmoVideo\VariablesRequeridas\VideoEntrada.avi");