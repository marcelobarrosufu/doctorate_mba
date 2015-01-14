if not exist tex mkdir tex
if not exist bibtex mkdir bibtex
if not exist figs mkdir figs

copy ..\figs\* .\figs\
copy ..\tex\* .\tex\
copy ..\bibtex\* .\bibtex\
copy ..\introsvm.tex .
copy ..\amazon.sty .
copy ..\kanjix.map .

rem edite o arquivo tex4ht.env para mudar a resolucao das imagens geradas (pode estar no AppData da sua conta)
rem http://tex.stackexchange.com/questions/43772/latex-xhtml-with-tex4ht-bad-quality-images-of-equations

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\bibtex.exe" introsvm
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\htlatex.exe" introsvm.tex
copy /y introsvm_mba.css introsvm.css

del /q /s introsvm.4ct
del /q /s introsvm.4tc
del /q /s introsvm.idv
del /q /s introsvm.lg
del /q /s introsvm.tmp
del /q /s introsvm.xref

del /q /s introsvm.aux
del /q /s introsvm.bbl
del /q /s introsvm.blg
del /q /s introsvm.dvi
del /q /s introsvm.lof
del /q /s introsvm.log
del /q /s introsvm.lot
del /q /s introsvm.out
del /q /s introsvm.toc

rem removendo unidades percentuais de pontos
c:\python27\python.exe fixhtml.py introsvm.html

rem abrir o html no sigil e salvar como epub
rem depois usar o kindlegen para converter

"C:\Program Files\Sigil\Sigil.exe" introsvm.html

pause

rem C:\Users\marcelo\dados\Dropbox\theredpill\kindle\kindlegen.exe introsvm.epub -o introsvm.mobi

del /q /s *.html
del /q /s intro*.png 
del /q /s cmsy*.png 
del /q /s introsvm.css 


del .\figs\   /q /s
del .\tex\    /q /s 
del .\bibtex\ /q /s
del introsvm.tex 
del amazon.sty 
del kanjix.map 
rmdir tex    /q /s
rmdir bibtex /q /s
rmdir figs   /q /s
