function centroides = funcion_calcula_centroides(X,idx)

numAgrup = max(idx);
numDim = size(X,2);
centroides = zeros(numAgrup,numDim);

for i=1:numAgrup
    X_i = X(idx==i,:);
    centroides(i,:) = mean(X_i);
end

end

