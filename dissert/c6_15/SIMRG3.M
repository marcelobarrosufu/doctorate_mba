% Marcelo Barros de Almeida
% 08:34 PM 27/08/1998
%
% Dependencias:
%     rg2.m  dataj1.m  nnum.m  valoreal.m  normvc.m datapca.m

% Constantes globais utilizadas

itermax = 3276;             % Número de iteracoes que serao realizadas
ndata = 28;                 % Número de sistemas existentes
nnmax = 5;                  % Número de neurônios máximos a simular
ct = nnum2(itermax,ndata);  % Conjunto de treinamento aleatorio
                            % Labels para os conjuntos

sist = ['HeHe';'HeNe';'HeAr';'HeKr';'NeNe';'NeAr';'NeKr';'NeXe';'ArAr';'ArKr';'ArXe';
         'KrKr';'KrXe';'XeXe';'HeH ';'NeH ';'ArH ';'KrH ';'XeH ';'KrF ';'XeF ';'XeCl';
         'ArBr';'KrBr';'XeBr';'KrI ';'XeI ';'LiNe';'LiAr';'LiKr';'NaAr';'NaKr';'BeBe';
         'LiLi';'NaNa';'HH  '];	

sist = sist([ 1 2 3 4 5 6 7 8 12 13 14 15 16 17 18 19 20 21 22 24 25 26 28 30 32 34 35 36 ],:);

%sist = ['HeHe'; 'HeNe'; 'HeAr'; 'HeKr'; 'HeXe';
%        'NeNe'; 'NeAr'; 'NeKr'; 'NeXe'; 'ArAr'; 
%        'ArKr'; 'ArXe'; 'KrKr'; 'KrXe'; 'XeXe'];         

cts = ['C6 ';'C8 ';'C10'];  % Label para as constantes

% Gera nn1, nn2 ... nn(nnmax) que irao conter os erros de
% generalizacao medios para C6, C8 e C10, por iteracao realizada,
% ts1, ts2 ... ts(nnmax) que armazena os tempos gastos na execucao,
% yreal1, yreal2 ... yreal(nnmax) contem os valores reais de saída para
% C6, C8 e C10 para cada sistemas e
% ysimul1, ysimul2 ... ysimul(nnmax) contem os valores generalizados.

for i=1:nnmax
    eval(sprintf('nn%d     = zeros(itermax,3);'  ,i));
    eval(sprintf('ts%d     = zeros(1,itermax);'  ,i));
    eval(sprintf('yreal%d  = zeros(3*itermax,i);',i));
    eval(sprintf('ysimul%d = zeros(3*itermax,i);',i));
    eval(sprintf('raios%d  = zeros(itermax,3);'  ,i)); % raios otimos utilizados
    eval(sprintf('lambda%d = zeros(itermax,3);'  ,i)); % Valores do parametro de regularizacao retornado
end

% Início da simulacao

for i=1:itermax
    for j=1:nnmax
        %% 
        %% Pega os índices para treinamento e generalização
        %%
        ig = ct(i,1:j);
        it = ct(i,j+1:ndata);
        %% 
        %% treinamento do conjunto de dados (será usado o melhor raio) 
        %%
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
        %%	
        %% gera e armazena o resultado utilizando o raio ótimo
        %%
        eval(sprintf('ts%d(i) = cputime;',j));    
	[E1,yreal,ysimul,lambda]=rg3(it,ig,ropt);
        eval(sprintf('lambda%d(i,:) = lambda;',j));
        eval(sprintf('raio%d(i,:) = ropt;',j));
	eval(sprintf('ts%d(i) = cputime - ts%d(i);',j,j));
        eval(sprintf('yreal%d((i-1)*3+1:i*3,:) = yreal;',j));
        eval(sprintf('ysimul%d((i-1)*3+1:i*3,:) = ysimul;',j));
        eval(sprintf('nn%d(i,:) = E1;',j));
        %%	
        %% Atualiza arquivo de saida e progresso da simulacao
        %%
        home;
	disp(sprintf('Iteracao: %d \tSistemas:  %d \tConcluido: %2g',i,j,100*((i-1)*nnmax+j)/(nnmax*itermax)));
	save simrg3;
    end
end

% Inicia a geracao do relatorio em TeX

fptr = fopen('simrg3.tex','w');
fprintf(fptr,'%%%% Marcelo Barros de Almeida\r\n');
y = zeros(1,1:nnmax); x = 0:(nnmax-1);
time = clock; 
fprintf(fptr,'%%%% %s\r\n%%%% %d:%d\r\n\r\n',date,time(4),time(5));
fprintf(fptr,'\\documentclass{article}\r\n\r\n');
fprintf(fptr,'\\usepackage{epsfig}\r\n\r\n');
fprintf(fptr,'\\begin{document}\r\n\r\n');

fprintf(fptr,'\\section{Resultados da simulacao para regularizacao}\r\n\r\n');

for c=1:3
    fprintf(fptr,'\\subsection{Melhores resultados para a %s}\r\n\r\n',cts(c,:));
    for i=1:nnmax
        fprintf(fptr,'\\subsubsection{Generalizando com %1d sistema(s)}\r\n\r\n',i);
	%fprintf(fptr,'\\begin{table}[!]\r\n');
        fprintf(fptr,'\\begin{center}\r\n');
        fprintf(fptr,'\\begin{tabular}{|c|c|c|c|c|}\r\n');
        fprintf(fptr,'\\\\ \\hline \r\n');
        fprintf(fptr,'Sist & %s real & %s simul & Erro absoluto & Erro[\\%%] ',cts(c,:),cts(c,:));
        fprintf(fptr,' \\\\ \\hline \\hline \r\n\r\n');
        %%	
        %% Cálculos e confecção da tabela
        %%
	eval(sprintf('nn = nn%d;',i));
        eval(sprintf('ts = ts%d;',i));
        k = find(nn(:,c) == min(nn(:,c)));
        k = k(1);
        y(i) = nn(k,c);
        eval(sprintf('yreal = yreal%d((k-1)*3+1:k*3,:);',i));
        eval(sprintf('ysimul = ysimul%d((k-1)*3+1:k*3,:);',i));
        ig = ct(k,1:i);
	for j=1:i
            fprintf(fptr,'%s ',sist(ig(j),:));
            fprintf(fptr,'& %1.10g ',[yreal(c,j) ysimul(c,j) abs(yreal(c,j)-ysimul(c,j)) ... 
                abs(100*(yreal(c,j)-ysimul(c,j))/yreal(c,j))]);

            fprintf(fptr,'\\\\ \\hline \r\n');
        end
        %%	
        %% Fim dos cálculos
        %%
        fprintf(fptr,'\r\n\\hline\r\n');
        fprintf(fptr,'\\end{tabular}\r\n\r\n');
	%fprintf(fptr,'\\caption{Melhores resultados para a %s}\r\n',cts(c,:));
	%fprintf(fptr,'\\label{TAB-%d-%s}',i,cts(c,:));
        fprintf(fptr,'\\end{center}\r\n\r\n');
	%fprintf(fptr,'\\end{table}\r\n');

        fprintf(fptr,'Tempo de simulacao [s] = %5.2f \\\\ \r\n',ts(k));
        fprintf(fptr,'Erro quadrático medio total = %5.5f \\\\ \r\n',nn(k,c));
        eval(sprintf('lambda = lambda%d(k,c);',i));
        eval(sprintf('raio = raio%d(k,c);',i));
        fprintf(fptr,'Parametro de regularizacao ($\\lambda$) utilizado = %g \\\\ \r\n',lambda);
        fprintf(fptr,'Raio para a RBF utilizado = %5.3f \\\\ \r\n',raio);
        fprintf(fptr,'Numero de nodos = %d (igual ao tamanho do conjunto de treinamento) \\\\ \r\n',ndata-i);

    end

    fprintf(fptr,'\\subsubsection{Analise do erro medio por nodo}\r\n\r\n');

    %% tabela com os erros medios por nodo
    fprintf(fptr,'\\begin{center}\r\n');
    fprintf(fptr,'\\begin{tabular}{|c|c|c|c|}\r\n');
    fprintf(fptr,'\\\\ \\hline \r\n');
    fprintf(fptr,'Num. sist generalizados & Erro ');
    fprintf(fptr,' \\\\ \\hline \\hline \r\n\r\n');
    for i=1:nnmax
        fprintf(fptr,'%d & %5.10g \\\\ \\hline \r\n',i,y(i));
    end
    fprintf(fptr,'\r\n\\hline\r\n');
    fprintf(fptr,'\\end{tabular}\r\n\r\n');

    h = figure;
    plot(1:nnmax,y,'y',1:nnmax,y,'yo');
    title(sprintf('Influencia do numero de sistemas a generalizar no erro de %s',cts(c,:)));
    xlabel('Numero de nodos');
    ylabel('Erro (unidades reais)');
    eval(sprintf('print -dps rg2_c%d;',c));

    fprintf(fptr,'\\begin{figure}[!] \r\n');
    fprintf(fptr,'\\begin{center}\r\n');
    fprintf(fptr,'\\includegraphics[width=8.5cm,height=7.5cm]{rg2_c%d.ps} \r\n',c);
    fprintf(fptr,'\\end{center}\r\n\r\n');
    fprintf(fptr,'\\end{figure} \r\n\r\n');

%    fprintf(fptr,'\\vspace{1cm}\r\n');

%    y = round(150*y/(norm(y,inf)));
%    x = round(200*x/(norm(x,inf)));

%    fprintf(fptr,'\\begin{picture}(200,150)(0,0)\r\n');
%    fprintf(fptr,'\\put(0,0){\\framebox(200,150)}\r\n');
%    fprintf(fptr,'\\multiput(0,0)(10,0){20}{\\line(0,1){150}}\r\n');
%    fprintf(fptr,'\\multiput(0,0)(0,10){15}{\\line(1,0){200}}\r\n');
%    fprintf(fptr,'\\put(0,-10){\\makebox(0,0){1}}\r\n');
%    fprintf(fptr,'\\put(-10,0){\\makebox(0,0){0}}\r\n');
%    fprintf(fptr,'\\put(195,-10){\\makebox(0,0){%3d}}\r\n',nnmax);
%    fprintf(fptr,'\\put(-10,145){\\makebox(0,0){100}}\r\n');
%    for i=1:nnmax
%        fprintf(fptr,'\\put(%3d,%3d){\\circle*{5}}\r\n',x(i),y(i));
%    end
%   fprintf(fptr,'\\end{picture}\r\n');

   fprintf(fptr,'\\end{center}\r\n\r\n');
   fprintf(fptr,'\r\n\\pagebreak\r\n');

end

fprintf(fptr,'\\section{Dados gerais sobre a simulacao}\r\n\r\n');
fprintf(fptr,'Data =  %s \\\\ \r\nHora = %02d:%02d \\\\ \r\n',date,time(4),time(5));
fprintf(fptr,'Numero de sistemas utilizados = %2d \\\\ \r\n',ndata);
fprintf(fptr,'Numero maximo de sistemas utilizado para validacao = %2d \\\\ \r\n',nnmax);
fprintf(fptr,'Numero de simulacoes realizadas = %4d \\\\ \r\n',itermax);
tt = 0;
for i=1:nnmax
    eval(sprintf('tt = tt + sum(21*ts%d);',i));
end
tt = tt / 3600;
fprintf(fptr,'Tempo total aproximado [h] = %3.3f \\\\ \r\n',tt);
fprintf(fptr,' Sistemas utilizados: \\\\ \r\n');
fprintf(fptr,'\\begin{center}\r\n');
for i=1:ndata
    fprintf(fptr,'(%2d) \\hspace{1cm} %s \\\\ \r\n',i,sist(i,:));
end
fprintf(fptr,'\\end{center}\r\n\r\n');
fprintf(fptr,'\\end{document}\r\n');
fclose(fptr);

