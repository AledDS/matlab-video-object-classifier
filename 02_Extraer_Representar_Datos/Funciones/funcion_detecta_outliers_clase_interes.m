function posOutliers = funcion_detecta_outliers_clase_interes(X, Y, posClaseInteres)

    valores = unique(Y);  % valores = [0 1], por ejemplo
    claseObjetivo = valores(posClaseInteres);

    % Índices en X de la clase de interés
    idxClase = find(Y == claseObjetivo);

    FoI = double(X(idxClase, :));  % Subconjunto de X para la clase

    posOutliers_local = [];

    % ----------- R (Tukey: Q1 - 1.5*RI to Q3 + 1.5*RI) -------------
    x = FoI(:,1);
    xOrd = sort(x);
    n = length(x);

    Q1 = xOrd(round(0.25 * n));
    Q3 = xOrd(round(0.75 * n));
    RI = Q3 - Q1;

    limInf_R = Q1 - 1.5 * RI;
    limSup_R = Q3 + 1.5 * RI;

    posOutliers_local = [posOutliers_local; find(x < limInf_R | x > limSup_R)];

    % ----------- G (μ ± 2.5σ) -------------
    x = FoI(:,2);
    mu = mean(x);
    sigma = std(x);

    posOutliers_local = [posOutliers_local; find(x < mu - 2.5*sigma | x > mu + 2.5*sigma)];

    % ----------- B (< μ - 3σ) -------------
    x = FoI(:,3);
    mu = mean(x);
    sigma = std(x);

    posOutliers_local = [posOutliers_local; find(x < mu - 3*sigma)];

    % Quitar duplicados
    posOutliers_local = unique(posOutliers_local);

    % Convertir a índices en X
    posOutliers = idxClase(posOutliers_local);
end