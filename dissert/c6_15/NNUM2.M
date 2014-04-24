function [m] = nnum2(l,c)
% Retorna uma matriz com cada linha preenchida com numeros
% entre 1 e o numero de colunas
m=[];
for i=1:l
    m(i,:) = nnum(c);
end
