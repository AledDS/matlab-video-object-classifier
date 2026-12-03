function representa_datos_color_seguimiento_fondo(X,Y)

    XColor = X(Y==1,:);
    XFondo = X(Y==0,:);

    RojoColor = XColor(:,1);
    VerdeColor = XColor(:,2);
    AzulColor = XColor(:,3);

    RojoFondo = XFondo(:,1);
    VerdeFondo = XFondo(:,2);
    AzulFondo = XFondo(:,3);

    plot3(RojoColor,VerdeColor,AzulColor,'.r',RojoFondo,VerdeFondo,AzulFondo,'.b');

    xlabel('Rojo');
    ylabel('Verde');
    zlabel('Azul');

end

