% Marcelo Barros de Almeida
% 11:11 AM 08/05/1998
%
% Gera a figura com a demonstracao das RBF mais comuns:
% gaussiana, multiquadratica, multiquadratica inversa ou pseudo cubica
%

% Gaussiana
gx = -3:.1:+3;
gr = 1;
gc = 0;
gy = exp(-((gx - gc).^2)/(gr^2));
h = subplot(2,2,1), plot(gx,gy);
set(h,'XLim',[-3 3]);
set(h,'XTick',[-3 -1.5 0 1.5 3]);
set(h,'YTick',[0 .25 .5 .75 1]);
title('Gaussiana');
xlabel('raio = 1  e  centro = 0');

% Multiquadrática
mqx = -3:.1:+3;
mqr = 2;
mqc = 0;
mqy = sqrt(mqr^2+(mqx - mqc).^2)/mqr;
h = subplot(2,2,2), plot(mqx,mqy);
set(h,'XLim',[-3 3]);
set(h,'XTick',[-3 -1.5 0 1.5 3]);
set(h,'YTick',[1 1.25 1.5 1.75 2]);
title('Multiquadratica');
xlabel('raio = 2  e  centro = 0');

% Multiquadrática Inversa
mqix = -3:.1:+3;
mqir = 1;
mqic = 0;
mqiy = mqir./sqrt(mqir^2+(mqix - mqic).^2);
h = subplot(2,2,3), plot(mqix,mqiy);
set(h,'XLim',[-3 3]);
set(h,'XTick',[-3 -1.5 0 1.5 3]);
set(h,'YTick',[0 .25 .5 .75 1]);
title('Multiquadratica Inversa');
xlabel('raio = 1  e  centro = 0');

% Pseudo Cubica
pcx = 0:.1:+6;
pcc = 0;
pcy = (pcx).^3 - pcc;
h = subplot(2,2,4), plot(pcx,pcy);
set(h,'XLim',[0 6]);
set(h,'XTick',[0 1.5 3 4.5 6]);
%set(h,'YTick',[0 .25 .5 .75 1]);
title('Pseudo Cubica');
xlabel('raio = 0:6  e  centro = 3');

figure;

% Efeito do centro da rbf
gx = -3:.1:+3;
gr = 1;
gc = 0;
gy1 = exp(-((gx - gc).^2)/(gr^2));
gc = .5;
gy2 = exp(-((gx - gc).^2)/(gr^2));
gc = -.5;
gy3 = exp(-((gx - gc).^2)/(gr^2));
h = subplot(1,2,1), plot(gx,gy1,'y',gx,gy2,'y--',gx,gy3,'y--');
set(h,'XLim',[-3 3]);
set(h,'XTick',[-3 -1.5 0 1.5 3]);
set(h,'YTick',[0 .25 .5 .75 1]);
title('Variando o centro');

% Efeito do raio
gc = 0;
gr = 1;
gy1 = exp(-((gx - gc).^2)/(gr^2));
gr = 1.5;
gy2 = exp(-((gx - gc).^2)/(gr^2));
gr = .5;
gy3 = exp(-((gx - gc).^2)/(gr^2));
h = subplot(1,2,2), plot(gx,gy1,'y',gx,gy2,'y--',gx,gy3,'y--');
set(h,'XLim',[-3 3]);
set(h,'XTick',[-3 -1.5 0 1.5 3]);
set(h,'YTick',[0 .25 .5 .75 1]);
title('Variando o raio');
