function generar_nube_RGB(XColor,XFondo)

    RojoColor = XColor(:,1);
    VerdeColor = XColor(:,2);
    AzulColor = XColor(:,3);

    RojoFondo = XFondo(:,1);
    VerdeFondo = XFondo(:,2);
    AzulFondo = XFondo(:,3);

    plot3(RojoColor,VerdeColor,AzulColor,'.y',RojoFondo,VerdeFondo,AzulFondo,'.g');

    xlabel('Rojo');
    ylabel('Verde');
    zlabel('Azul');
end

