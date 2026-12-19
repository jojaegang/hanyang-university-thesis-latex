% 한양대학교 일반대학원 국문 석사·박사학위논문 클래스.
% HYU.cls의 공통 조판 기능을 사용하고 학교 국문 양식별 표지·제출서·인준서와 장·절을 적용한다.
% 출처: 학위논문체제,형식(한글)_기준 (2025.05.23. 개정), 국문 Word 양식.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{HYU-ko}[2026/12/19 Hanyang University Korean thesis template]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{HYU}}
\ProcessOptions\relax
\LoadClass{HYU}

% 국문 표지에는 반드시 국문 제목과 영문 제목 모두 표시한다.
\newcommand{\englishtitle}[1]{\gdef\hyu@englishtitle{#1}}
\englishtitle{}
% 제출서의 전공 학위 유형(예: 공학, 이학, 문학). 학과명과 별도로 지정한다.
\newcommand{\degreefield}[1]{\gdef\hyu@degreefield{#1}}
\degreefield{공학}

\renewcommand{\etdTitlePage}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}
    \begin{center}\begin{singlespace}\bfseries\fontsize{16pt}{22pt}\selectfont
      \vspace*{0.5cm}
      \@degree 학위논문\par
      \vspace{3cm}
      {\fontsize{20pt}{27pt}\selectfont\@title\par
       \vspace{0.5cm}{\englishfont\hyu@englishtitle\par}}
      \vfill
      \@author\par
      \vspace{3.5cm}
      한양대학교 대학원\par
      \vspace{2.5cm}
      \@date\par
      \vspace{0.5cm}
    \end{singlespace}\end{center}
  \end{titlepage}\hypersetup{pageanchor=true}}

\renewcommand{\etdsubmitPage}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}
    \begin{center}\begin{singlespace}\bfseries\fontsize{16pt}{22pt}\selectfont
      \vspace*{0.3cm}
      \@degree 학위논문\par
      \vspace{2cm}
      {\fontsize{20pt}{27pt}\selectfont\@title\par
       \vspace{0.5cm}{\englishfont\hyu@englishtitle\par}}
      \vspace{1.5cm}
      지도교수 \@youradvisor\par
      \vspace{2cm}
      이 논문을 \hyu@degreefield\ \@degree 학위논문으로\par
      제출합니다.\par
      \vfill
      \@date\par
      \vspace{1cm}한양대학교 대학원\par
      \vspace{1cm}\@department\par
      \vspace{1.5cm}\@author\par
      \vspace{0.5cm}
    \end{singlespace}\end{center}
  \end{titlepage}\hypersetup{pageanchor=true}}

\renewcommand{\etdcommitteePage}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}
    \begin{center}\begin{singlespace}\bfseries\fontsize{16pt}{22pt}\selectfont
      \vspace*{1.5cm}
      이 논문을 \@author 의 \@degree 학위 논문으로 인준함\par
      \vspace{3cm}\hyu@approvaldate\par
      \vspace{2.5cm}
      % 위원장 포함 박사 5명, 석사 3명. (인)은 날인 또는 서명을 위한 자리.
      \begin{tabular}{@{}l@{\quad}c@{\quad}l@{}}
      심사위원장: & \underline{\makebox[5cm][c]{\@committeechair}} & (인)\\[0.6cm]
      심사위원: & \underline{\makebox[5cm][c]{\@committeememberi}} & (인)\\[0.6cm]
      심사위원: & \underline{\makebox[5cm][c]{\@committeememberii}} & (인)\\[0.6cm]
      \ifhyu@master\else
      심사위원: & \underline{\makebox[5cm][c]{\@committeememberiii}} & (인)\\[0.6cm]
      심사위원: & \underline{\makebox[5cm][c]{\@committeememberiv}} & (인)
      \fi
      \end{tabular}\par
      \vfill
      한양대학교 대학원\par
      \vspace{0.5cm}
    \end{singlespace}\end{center}
  \end{titlepage}\hypersetup{pageanchor=true}}

% 본문 제목은 제1장 서론 / 제1절 연구의 필요성처럼 같은 줄에 표시한다.
% 부록은 부록 A, 부록 B로 표시하면서 수식·그림 번호의 영문자를 유지한다.
\newif\ifhyu@appendix
\let\hyu@originalappendix\appendix
\renewcommand{\appendix}{\hyu@originalappendix\hyu@appendixtrue}
\renewcommand{\appendixname}{부록}
\renewcommand{\@makechapterhead}[1]{{%
  \normalfont\bfseries\fontsize{16pt}{20pt}\selectfont
  \begin{center}\ifhyu@appendix 부록~\thechapter\else 제\thechapter 장\fi\quad #1\end{center}}}
\renewcommand{\@makeschapterhead}[1]{{%
  \normalfont\bfseries\fontsize{16pt}{20pt}\selectfont
  \begin{center}#1\end{center}}}
\renewcommand{\thesection}{\arabic{section}}
\newcommand{\hyu@number@section}{제\thesection 절\quad}
\renewcommand{\@seccntformat}[1]{%
  \ifcsname hyu@number@#1\endcsname
    \csname hyu@number@#1\endcsname
  \else\csname the#1\endcsname\quad\fi}
\renewcommand{\contentsname}{차례}
\renewcommand{\listfigurename}{그림차례}
\renewcommand{\listtablename}{표차례}
\renewcommand{\figurename}{그림}
\renewcommand{\tablename}{표}
\renewcommand{\bibname}{참고문헌}
\providecommand{\refname}{참고문헌}
\renewcommand{\acknowledgments}{\etdFrontMatter{감사의 글}}
% 목차의 번호도 장·절 형식으로 표기한다. 수식·그림 번호는 기존 숫자 체계를 유지한다.
\ExplSyntaxOn
\cs_new_protected:Npn \hyuKoChapterNumber #1
  {\regex_match:nnTF {\A[0-9]+\Z} {#1} {제#1장} {부록\nobreakspace #1}}
\ExplSyntaxOff
\let\hyu@originalchaptertoc\l@chapter
\renewcommand{\l@chapter}[2]{\begingroup
  \renewcommand{\numberline}[1]{\makebox[3em][l]{\hyuKoChapterNumber{##1}}}%
  \hyu@originalchaptertoc{#1}{#2}\endgroup}
\let\hyu@originalsectiontoc\l@section
\renewcommand{\l@section}[2]{\begingroup
  \renewcommand{\numberline}[1]{\makebox[3em][l]{제##1절}}%
  \hyu@originalsectiontoc{#1}{#2}\endgroup}
\renewcommand{\listoffigures}{\begin{doublespace}\clearpage\phantomsection
  \addcontentsline{toc}{chapter}{그림차례}\oldlistoffigures\end{doublespace}}
\renewcommand{\listoftables}{\begin{doublespace}\clearpage\phantomsection
  \addcontentsline{toc}{chapter}{표차례}\oldlistoftables\end{doublespace}}
\renewcommand{\abbreviations}{\clearpage\phantomsection\addcontentsline{toc}{chapter}{약어차례}}
