\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{zpiday}[2026/12/09 ZPI Day report class]


\RequirePackage{kvoptions}  % Pakiet do obsługi opcji klucz-wartość
\SetupKeyvalOptions{family=zpi, prefix=zpi@}

% Definicje opcji klucz-wartość
\DeclareStringOption[\the\year]{edition}

% Opcje językowe i przekierowanie pozostałych opcji do klasy bazowej
\newif\ifzpi@english
\zpi@englishfalse
\DeclareVoidOption{english}{\zpi@englishtrue}
\DeclareVoidOption{polish}{\zpi@englishfalse}
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessKeyvalOptions*
\LoadClass{article}


\RequirePackage[a4paper,top=1.85cm,left=2.5cm,right=2.5cm,bottom=2cm,headheight=18pt,headsep = 5mm]{geometry}
\RequirePackage{setspace}
\singlespacing
\RequirePackage[T1]{fontenc}

\RequirePackage[sfdefault,light]{FiraSans} %% option 'sfdefault' activates Fira Sans as the default text font
\renewcommand*\oldstylenums[1]{{\firaoldstyle #1}}

%% The font package uses mweights.sty which has som issues with the
%% \normalfont command. The following two lines fixes this issue.
\let\oldnormalfont\normalfont
\protected\def\normalfont{\oldnormalfont\mdseries}
\RequirePackage{etoolbox}
\RequirePackage{ragged2e}
% Dwujęzyczna konfiguracja babel oraz polskie etykiety tabel i abstraktu
\ifzpi@english
  \RequirePackage[polish,main=english]{babel}
\else
  \RequirePackage[english,main=polish]{babel}
\fi
\addto\captionspolish{%
  \renewcommand{\tablename}{Tabela}%
  \renewcommand{\abstractname}{Abstrakt}%
}

\RequirePackage{pgffor}
\RequirePackage{graphicx}
% Typografia matematyki, mikrotypografia, łamanie URL, tabele i podpisy
\RequirePackage{mathastext}
\ifzpi@english\else
  \RequirePackage{icomma}
\fi
\RequirePackage{microtype}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{xurl}
\PassOptionsToPackage{table}{xcolor}
\RequirePackage{xcolor}
\RequirePackage{booktabs}
\RequirePackage{caption}
\captionsetup{font=small, labelfont=bf, labelsep=period, skip=6pt}
\captionsetup[table]{position=top}
% header
\RequirePackage{fancyhdr}

%for ORCID formating
\newcommand{\orcid}[1]{\textsuperscript{\orcidlink{#1}}}
% Opcjonalna rola autora w metryczce
\newcommand{\role}[1]{\unskip\ {\normalsize(#1)}}


\fancypagestyle{fancy}{
       \fancyhf{} %Clear Everything.
       \fancyfoot[C]{\thepage} %Page Number
       \renewcommand{\headrulewidth}{1pt}
       \renewcommand{\footrulewidth}{0pt}
       \fancyhead[C]{ZPI \zpi@edition}
}
\pagestyle{fancy}
% Definicja zmiennej title

% Bufory metadanych PDF
\def\zpi@pdftitle{}
\def\zpi@pdfacronym{}
\def\zpi@pdfmembers{}

\renewcommand{\title}[1]{\gdef\@title{#1}\gdef\zpi@pdftitle{#1}}
\def\@title{\@latex@error{No \noexpand\title given}\@ehc}

\newcommand{\acronym}[1]{\gdef\@acronym{#1}\gdef\zpi@pdfacronym{#1}}
\def\@acronym{\@latex@error{No \noexpand\acronym given}\@ehc}

\newcommand{\projectLogo}[1]{\gdef\@projectLogo{#1}}
\def\@projectLogo{\@latex@error{No \noexpand\projectLogo given}\@ehc}

\newcommand{\members}[1]{\gdef\@members{#1}\gdef\zpi@pdfmembers{#1}}
\def\@members{\@latex@error{No \noexpand\members given}\@ehc}

\newcommand{\supervisor}[1]{\gdef\@supervisor{#1}}
% afiliacja (opcjonalna) -- drukowana pod opiekunem, jeśli podana
\newcommand{\affiliation}[1]{\gdef\@affiliation{#1}}
\def\@affiliation{}
\def\@supervisor{\@latex@error{No \noexpand\supervisor given}\@ehc}

\newcommand{\projectDescription}[1]{\gdef\@projectDescription{#1}}
\def\@projectDescription{\@latex@error{No \noexpand\projectDescription given}\@ehc}

\newcommand{\techStackIcons}[1]{\gdef\@techStackIcons{#1}}
\def\@techStackIcons{\@latex@error{No \noexpand\techStackIcons given}\@ehc}

\newcommand{\techStackDescription}[1]{\gdef\@techStackDescription{#1}}
\def\@techStackDescription{\@latex@error{No \noexpand\techStackDescription given}\@ehc}

\newcommand{\roadMap}[1]{\gdef\@roadMap{#1}}
\def\@roadMap{\@latex@error{No \noexpand\roadMap given}\@ehc}

\newcommand{\zpiDayLogo}[1]{\gdef\@zpiDayLogo{#1}}
\def\@zpiDayLogo{images/zpi-day-logo.png}

\renewcommand{\and}{~\textbullet~}%
\renewcommand{\headruleskip}{2pt}
%\RequirePackage{showframe}

\RequirePackage{titlesec}
\RequirePackage{multicol}

\titleformat{\section}{\normalfont\Large\bfseries}{\thesection\hspace*{1em}}{0pt}{\MakeUppercase}[\vspace{2pt}\titlerule]
% Formatowanie podsekcji i akapitów
\titleformat{\subsection}{\normalfont\large\bfseries}{\thesubsection\hspace*{0.75em}}{0pt}{}
\titleformat{\paragraph}[runin]{\normalfont\normalsize\bfseries}{}{0pt}{}
\titlespacing*{\paragraph}{0pt}{1.5ex plus 0.5ex minus 0.2ex}{0.75em}

\newcommand\OnRight[1]{%
  \unskip           % (1)
  \hfill            % (2)
  \penalty100\relax % (3)
  \hspace*{0.5em}%    (4)
  \hspace*{\fill}%    (5)
  \mbox{#1}%          (6)
}

% Skład listy autorów (bezpieczne łamanie długich wpisów, symetryczne odstępy)
\newcommand{\zpi@renderMembers}{%
  \begingroup
    \def\and{\unskip~\textbullet\ \ignorespaces}%
    \ignorespaces\@members\unskip
  \endgroup
}

% Blok tytułowy (układ tabularx, limit wysokości logotypów, interlinia wielowierszowa)
\renewcommand{\maketitle}{%
    \begingroup
        \renewcommand{\tabularxcolumn}[1]{m{##1}}%
        \noindent\begin{tabularx}{\textwidth}{@{} >{\centering\arraybackslash}m{2cm} >{\centering\arraybackslash}X >{\centering\arraybackslash}m{2cm} @{}}
            \includegraphics[width=2cm,height=2cm,keepaspectratio]{\@projectLogo}%
          & {\Huge\bfseries\@acronym\par}\vspace{2mm}{\LARGE\bfseries\@title\par}%
          & \includegraphics[width=2cm,height=2cm,keepaspectratio]{\@zpiDayLogo}%
        \end{tabularx}%
    \endgroup
    \par\vspace{2mm}%
    \noindent\rule{\linewidth}{0.5pt}%
    \par\vspace{2mm}%
    {\raggedright\large
    \textbf{\TheMembers:} \zpi@renderMembers\\[0.5em]%
    \textbf{\TheSupervisor:} \@supervisor%
    \ifdefempty{\@affiliation}{}{%
      \\[0.5em]\textbf{\TheAffiliation:} \@affiliation%
    }%
    \par}%
    \vspace{2mm}\noindent\rule{\linewidth}{0.5pt}\par\vspace{4mm}%
}



\newcommand{\TheSupervisor}{%
    \iflanguage{polish}{Opiekun}{Supervisor}%
}

\newcommand{\TheAffiliation}{%
    \iflanguage{polish}{Afiliacja}{Affiliation}%
}

\newcommand{\TheMembers}{%
    \iflanguage{polish}{Autorzy}{Authors}%
}

\newcommand{\TheDescription}{%
    \iflanguage{polish}{Opis projektu}{Project description}%
}

\newcommand{\TheTechStack}{%
    \iflanguage{polish}{Technologie}{Tech Stack}%
}

\newcommand{\TheRoadMap}{%
    \iflanguage{polish}{Mapa drogowa}{The Roadmap}%
}

\RequirePackage{abstract}

\setlength{\absleftindent}{0.2cm} 
\setlength{\absrightindent}{0.2cm}
\RequirePackage{cite}

% hyperref ładowany jako ostatni
% Opóźnienie na koniec preambuły, brak ramek linków, metadane PDF
\AtEndPreamble{%
  \RequirePackage[hidelinks]{hyperref}%
  \RequirePackage{orcidlink}%
  \pdfstringdefDisableCommands{%
    \def\orcid#1{}%
    \def\role#1{}%
    \def\and{, }%
    \def\\{ }%
    \def\newline{ }%
  }%
  \ifdefempty{\zpi@pdftitle}{}{%
    \ifdefempty{\zpi@pdfacronym}{%
      \hypersetup{pdftitle={\zpi@pdftitle}}%
    }{%
      \hypersetup{pdftitle={\zpi@pdfacronym\ -- \zpi@pdftitle}}%
    }%
  }%
  \ifdefempty{\zpi@pdfmembers}{}{%
    \hypersetup{pdfauthor={\zpi@pdfmembers}}%
  }%
}