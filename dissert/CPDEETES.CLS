

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cpdeetes}[1998/04/03 - Pacote para preparacao de dissertacao - CPDEE - UFMG]
\RequirePackage{epsfig}
\LoadClass{book}

\DeclareOption{dvips}{\input{dvips.def}}
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{book}%
}
\ProcessOptions

\renewcommand\tablename{Tabela}
\setlength{\paperheight}{297mm}
\setlength{\paperwidth}{210mm}
\setlength{\baselinestretch}{1.3}

% arquivo(#1), legenda(#2), label(#3), posicao na pagina(#4),
% comprimento(#5), altura(#6), angulo (opcional) (#7)
\newcommand{\figura}[7][angle=0]{%
  \begin{figure}[#4]%
  \begin{center}%
  \includegraphics[width=#5cm,height=#6cm]{#1}%
  \caption{#2}%
  \label{#3}%
  \end{center}%
  \end{figure}%
}