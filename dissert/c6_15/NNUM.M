function [m] = nnum(l,c)
% Retorna um vetor ou matriz com numeros entre 1 e a dimensao maxima

if nargin==1 c=l; l=1; end;
y=rand(l,c);
[y,i]=sort(y(:));
m=zeros(l,c);
m(:)=i;