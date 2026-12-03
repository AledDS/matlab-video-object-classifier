function filtro = funcion_filtra_objetos(Ib, numPix)

    [Ietiq, N] = bwlabeln(Ib);
    
    stats = regionprops(Ietiq,'Area');
    areas = cat(1,stats.Area);

    areasOI = find(areas >= numPix);
    
    filtro = zeros(size(Ietiq));

    for i=1:length(areasOI)

        filtro = filtro | Ietiq == areasOI(i);

    end

end