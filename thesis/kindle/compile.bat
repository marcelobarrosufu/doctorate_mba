mkdir tex
mkdir bibtex
mkdir figs
copy ..\figs\* .\figs\
copy ..\tex\* .\tex\
copy ..\bibtex\* .\bibtex\
copy ..\introsvm.tex .
copy ..\litc.sty .
copy ..\amazon.sty .
copy ..\kanjix.map .

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\bibtex.exe" introsvm
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex
"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\latex.exe" introsvm.tex

"C:\Program Files\MiKTeX 2.9\miktex\bin\x64\htlatex.exe" introsvm.tex
C:\Users\marcelo\dados\Dropbox\theredpill\kindle\kindlegen.exe introsvm.html -o introsvm.mobi
