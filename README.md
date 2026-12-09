# Szablon raportu ZPI-Day

Klasa LaTeX `zpiday` do raportów z projektów ZPI prezentowanych na ZPI-Day.
Wymagania dotyczące treści i długości raportu: <https://zpi-day.org/raport.html>.

## Użycie

```latex
\documentclass[polish,edition=2026]{zpiday}   % albo: english

\title{Pełny tytuł projektu}
\acronym{AKRONIM}
\members{Jan Kowalski\orcid{0000-0000-0000-0000} \and Anna Nowak}
\supervisor{dr inż. Imię Nazwisko}
\affiliation{Wydział ..., Uczelnia}            % opcjonalnie
\projectLogo{images/logo.pdf}
\zpiDayLogo{images/zpi-day-logo.png}           % opcjonalnie

\begin{document}
\maketitle
\begin{abstract} ... \end{abstract}
...
\end{document}
```

Kompilacja:

```sh
latexmk -pdf main.tex
```

Potrzebny jest pdfLaTeX z pakietami z TeX Live (m.in. `FiraSans`, `titlesec`, `orcidlink`).
Ikony popularnych technologii są w `icons/`.

## Przykładowy raport

`example-report/` zawiera kompletny raport fikcyjnego systemu OKAP, napisany zgodnie z wytycznymi:
tabele, wykres w pgfplots, diagram kontenerów C4 i bibliografię.

```sh
cd example-report
latexmk raport.tex
```

`latexmkrc` dodaje katalog nadrzędny do ścieżki, więc klasa, `images/` i `icons/` nie muszą być kopiowane.
