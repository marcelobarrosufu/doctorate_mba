sist = ['HeHe'; 
	'HeNe'; 
	'HeAr'; 
	'HeKr'; 
	'HeXe';
        'NeNe'; 
	'NeAr'; 
	'NeKr'; 
	'NeXe'; 
	'ArAr'; 
        'ArKr'; 
	'ArXe'; 
	'KrKr'; 
	'KrXe'; 
	'XeXe']; 

%%
%% Generalizando com 1 sistema
%% HeNe
%%

ig =  2;
it = [ 1 3:15  ];
ig1 = ig;
it1 = it;
% achando o melhor raio
E1=[1000000000 1000000000 1000000000];
ropt=[0 0 0];
for k=1:20
    r=[k k k]./20;
    E2=rg3(it,ig,r);
    ind=find(E2<E1);
    if(length(ind)) 
        ropt(ind)=r(ind); 
        E1(ind)=E2(ind);
    end;
end;
% treinando com raio otimo
ropt1 = ropt;
[nn1,yreal1,ysimul1,lambda1]=rg3(it,ig,ropt1);

%%
%% Generalizando com 2 sistemas
%% HeHe HeNe 
%%

% conjuntos de generalizacao e treinamento
ig = [ 1 2 ];
it = [ 3:15 ];
ig2 = ig;
it2 = it;
% achando o melhor raio
E1=[1000000000 1000000000 1000000000];
ropt=[0 0 0];
for k=1:20
    r=[k k k]./20;
    E2=rg3(it,ig,r);
    ind=find(E2<E1);
    if(length(ind)) 
        ropt(ind)=r(ind); 
        E1(ind)=E2(ind);
    end;
end;
% treinando com raio otimo
ropt2 = ropt;
[nn2,yreal2,ysimul2,lambda2]=rg3(it,ig,ropt2);

%%
%% Generalizando com 3 sistemas
%% HeAr HeKr HeNe
%%

% conjuntos de generalizacao e treinamento
ig = [ 3 4 2];
it = [ 1 5:15];
ig3 = ig;
it3 = it;
% achando o melhor raio
E1=[1000000000 1000000000 1000000000];
ropt=[0 0 0];
for k=1:20
    r=[k k k]./20;
    E2=rg3(it,ig,r);
    ind=find(E2<E1);
    if(length(ind)) 
        ropt(ind)=r(ind); 
        E1(ind)=E2(ind);
    end;
end;
% treinando com raio otimo
ropt3 = ropt;
[nn3,yreal3,ysimul3,lambda3]=rg3(it,ig,ropt3);


% conjuntos de generalizacao e treinamento
ig = [ 1 5 11 3 ];
it = [2 4 6:10 12:15 ];
ig4 = ig;
it4 = it;
% achando o melhor raio
E1=[1000000000 1000000000 1000000000];
ropt=[0 0 0];
for k=1:20
    r=[k k k]./20;
    E2=rg3(it,ig,r);
    ind=find(E2<E1);
    if(length(ind)) 
        ropt(ind)=r(ind); 
        E1(ind)=E2(ind);
    end;
end;
% treinando com raio otimo
ropt4 = ropt;
[nn4,yreal4,ysimul4,lambda4]=rg3(it,ig,ropt4);

% conjuntos de generalizacao e treinamento
ig = [ 1 6 4 5 7];
it = [ 2 3 8:15];
ig5 = ig;
it5 = it;
% achando o melhor raio
E1=[1000000000 1000000000 1000000000];
ropt=[0 0 0];
for k=1:20
    r=[k k k]./20;
    E2=rg3(it,ig,r);
    ind=find(E2<E1);
    if(length(ind)) 
        ropt(ind)=r(ind); 
        E1(ind)=E2(ind);
    end;
end;
% treinando com raio otimo
ropt5 = ropt;
[nn5,yreal5,ysimul5,lambda5]=rg3(it,ig,ropt5);



%% Gerando relatorio
%% 
cts = ['C6 ';'C8 ';'C10'];  % Label para as constantes
fptr = fopen('c6_15_jb.tex','w');
fprintf(fptr,'%%%% Marcelo Barros de Almeida\r\n');
y = zeros(1,1:5); x = 0:(5-1);
time = clock; 
fprintf(fptr,'%%%% %s\r\n%%%% %d:%d\r\n\r\n',date,time(4),time(5));
fprintf(fptr,'\\documentclass{article}\r\n\r\n');
fprintf(fptr,'\\usepackage{epsfig}\r\n\r\n');
fprintf(fptr,'\\begin{document}\r\n\r\n');
fprintf(fptr,'\\section{Resultados da simulacao para regularizcao}\r\n\r\n');

for i=1:5
    fprintf(fptr,'\\subsubsection{Generalizando com %1d sistema(s)}\r\n\r\n',i);
for c=1:3
    fprintf(fptr,'\\begin{center}\r\n');
    fprintf(fptr,'\\begin{tabular}{|c|c|c|c|c|}\r\n');
    fprintf(fptr,'\\\\ \\hline \r\n');
    fprintf(fptr,'Sist & %s real & %s simul & Erro absoluto & Erro[\\%%] ',cts(c,:),cts(c,:));
    fprintf(fptr,'\\\\ \\hline \\hline \r\n\r\n');
    %
    % Inicio dos calculos
    %
    eval(sprintf('yreal = yreal%d;',i));
    eval(sprintf('ysimul = ysimul%d;',i));
    eval(sprintf('ig = ig%1d;',i));
    eval(sprintf('E = nn%1d;',i));
    for j=1:i
        fprintf(fptr,'%s ',sist(ig(j),:));
        fprintf(fptr,'& %1.10g ',[yreal(c,j) ysimul(c,j) abs(yreal(c,j)-ysimul(c,j)) ... 
            abs(100*(yreal(c,j)-ysimul(c,j))/yreal(c,j))]);
        fprintf(fptr,'\\\\ \\hline \r\n');
    end
    %
    % Fim dos cálculos
    %
    fprintf(fptr,'\r\n\\hline\r\n');
    fprintf(fptr,'\\end{tabular}\r\n\r\n');
    fprintf(fptr,'\\end{center}\r\n\r\n');

    fprintf(fptr,'Erro quadratico medio total = %5.5f \\\\ \r\n',E(c));
    eval(sprintf('lambda = lambda%d(c);',i));
    eval(sprintf('raio = ropt%d(c);',i));
    fprintf(fptr,'Parametro de regularizacao ($\\lambda$) utilizado = %g \\\\ \r\n',lambda);
    fprintf(fptr,'Raio para a RBF utilizado = %5.3f \\\\ \r\n',raio);
    fprintf(fptr,'Numero de nodos = %d (igual ao tamanho do conjunto de treinamento) \\\\ \r\n',15-i);
end
end

fprintf(fptr,'\\begin{center}\r\n');
fprintf(fptr,'\\begin{tabular}{|c|c|c|c|c|}\r\n');
fprintf(fptr,'\\\\ \\hline \r\n');
fprintf(fptr,'Num. de Sist. a Gen. & C6 & C8 & C10');
fprintf(fptr,'\\\\ \\hline \\hline \r\n\r\n');
for i=1:5
    eval(sprintf('yreal = yreal%d;',i));
    eval(sprintf('ysimul = ysimul%d;',i));
    if(i == 1)
	media = abs(yreal(:,1:i)-ysimul(:,1:i))';
    else
        media = mean(abs(yreal(:,1:i)-ysimul(:,1:i))');
	end
    fprintf(fptr,'%d \r\n',i);	
    fprintf(fptr,'& %1.10g \r\n',media);	
    fprintf(fptr,'\\\\ \\hline \r\n');
end
fprintf(fptr,'\r\n\\hline\r\n');
fprintf(fptr,'\\end{tabular}\r\n\r\n');
fprintf(fptr,'\\end{center}\r\n\r\n');

fprintf(fptr,'\\section{Dados gerais sobre a simulacao}\r\n\r\n');
fprintf(fptr,'Data =  %s \\\\ \r\nHora = %02d:%02d \\\\ \r\n',date,time(4),time(5));
fprintf(fptr,'Numero de sistemas utilizados = %2d \\\\ \r\n',15);
fprintf(fptr,'Numero maximo de sistemas utilizado para validacao = %2d \\\\ \r\n',5);
fprintf(fptr,'Numero de simulacoes realizadas = %4d \\\\ \r\n',150);
fprintf(fptr,' Sistemas utilizados: \\\\ \r\n');
fprintf(fptr,'\\begin{center}\r\n');
for i=1:15
    fprintf(fptr,'(%2d) \\hspace{1cm} %s \\\\ \r\n',i,sist(i,:));
end
fprintf(fptr,'\\end{center}\r\n\r\n');
fprintf(fptr,'\\end{document}\r\n');
fclose(fptr);

