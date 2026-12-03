function representa_esfera(centro, radio)

%{
- Función: representa_esfera(centro, radio)
Recibe como entradas el centro (centroide, vector con 3 valores) y radio de la
esfera a representar. La función representa con plot3 la esfera de ese centro
y radio.
%}

Rc = centro(1);
Gc = centro(2);
Bc = centro(3);

[R,G,B] = sphere();

x = radio * R(:) + Rc;
y = radio * G(:) + Gc;
z = radio * B(:) + Bc;

plot3(x,y,z,'.b');
legend('Seguimiento','Fondo','Esfera');
end

