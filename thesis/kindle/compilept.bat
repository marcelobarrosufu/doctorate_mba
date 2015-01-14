if not exist tex mkdir tex
if not exist bibtex mkdir bibtex
if not exist figs mkdir figs

copy ..\figs\* .\figs\
copy ..\tex\* .\tex\
copy ..\bibtex\* .\bibtex\
copy ..\introsvmpt.tex .
copy ..\amazon.sty .
copy ..\kanjix.map .

rem edite o arquivo tex4ht.env para mudar a resolucao das imagens geradas (pode estar no AppData da sua conta)
rem http://tex.stackexchange.com/questions/43772/latex-xhtml-with-tex4ht-bad-quality-images-of-equations

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvmpt.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\bibtex.exe" introsvmpt
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvmpt.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvmpt.tex

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\htlatex.exe" introsvmpt.tex
copy /y introsvm_mba.css introsvmpt.css

del /q /s introsvmpt.4ct
del /q /s introsvmpt.4tc
del /q /s introsvmpt.idv
del /q /s introsvmpt.lg
del /q /s introsvmpt.tmp
del /q /s introsvmpt.xref

del /q /s introsvmpt.aux
del /q /s introsvmpt.bbl
del /q /s introsvmpt.blg
del /q /s introsvmpt.dvi
del /q /s introsvmpt.lof
del /q /s introsvmpt.log
del /q /s introsvmpt.lot
del /q /s introsvmpt.out
del /q /s introsvmpt.toc

rem removendo unidades percentuais de pontos
c:\python27\python.exe fixhtml.py introsvmpt.html

rem abrir o html no sigil e salvar como epub
rem depois usar o kindlegen para converter

"C:\Program Files\Sigil\Sigil.exe" introsvmpt.html

pause

rem C:\Users\marcelo\dados\Dropbox\theredpill\kindle\kindlegen.exe introsvmpt.epub -o introsvmpt.mobi

del /q /s *.html
del /q /s intro*.png 
del /q /s cmsy*.png 
del /q /s introsvmpt.css 


del .\figs\   /q /s
del .\tex\    /q /s 
del .\bibtex\ /q /s
del introsvmpt.tex 
del amazon.sty 
del kanjix.map 
rmdir tex    /q /s
rmdir bibtex /q /s
rmdir figs   /q /s
