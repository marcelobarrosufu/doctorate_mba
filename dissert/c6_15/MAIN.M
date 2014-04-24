% Marcelo Barros
% 09:04 PM 27/08/1998
%
% Arquivo geral de simulacao

% AVISO:
%        Através do comando 'cd', coloque o Matlab no diretório
%        onde está este programa, caso contrario a inicialização
%        do toolbox não será feita corretamente (ela usa 'pwd').

% carregando o toolbox para rbf ...
rbfHome = [ pwd '\rbf\'];
path([rbfHome 'ridgereg'], path)
path([rbfHome 'rbffuncs'], path)
path([rbfHome 'subsetsl'], path)
path([rbfHome 'tutorial'], path)
path([rbfHome 'utility' ], path)

% chamando a primeira simulacao ...
simrg3;

% chamando a segunda simulacao ...
simfs3;

% Ao final de cada simulação serão gerados três gráficos, que podem ser 
% simplesmente fechados (na realidade, serão gerados arquivos postscript).
%
% Arquivo que devem ser enviando ao final da simulação:
%
% - Todos os postscripts gerados (num total de seis)
% - Todos os tex gerados (dois)
% - Todos os arquivos de dados gerados (simrg3 e simfs3)


