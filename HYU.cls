% 한양대학교 일반대학원 영문 학위논문용 클래스. 2026년 12월 제출 경험 및 2025년 5월 개정 학교 양식을 참고했다.
% 기존 HYU.cls를 기반으로 하며, 일반적인 다른 대학의 양식을 지원하지 않는다.
% 기존 템플릿 주석에 표시된 출처: Yu Zhao, uchicago-dissertation에서 각색.
% Yu Zhao, Hanyang University Ph.D. dissertations template (CC BY 4.0):
% https://www.overleaf.com/latex/templates/hanyang-university-ph-dot-d-dissertations-template/rryjnmjxdzzd
% https://github.com/k4rtik/uchicago-dissertation
% 원본 저자, 수정 사항 및 라이선스 범위: NOTICE.md, LICENSE, LICENSE-uchicago.txt 참조.
\NeedsTeXFormat{LaTeX2e}[1995/06/01]
\ProvidesClass{HYU}[2026/12/18 Hanyang University English thesis template]

%%%%%%%%%%%%%%%%%%%%%%%%% Helper commands %%%%%%%%%%%%%%%%%%%%%%%%%

% These commands deal with options that set variables
\newcommand{\etdDeclVarArg}[2]{\newcommand{#1}{#2}}
\newcommand{\etdVarArg}[3]{\DeclareOption{#2}{\renewcommand{#1}{#3}}}

% These commands deal with options that execute latex
\newcommand{\etdDeclArg}[2]{#2}
\newcommand{\etdArg}[2]{\DeclareOption{#1}{#2}}

% Declare a super class and pass it remaining unprocessed arguments
\newcommand{\etdSuperClass}[2]{
	\DeclareOption*{\PassOptionsToClass{\CurrentOption}{#1}}
	\ProcessOptions\relax
	\LoadClass[#2]{#1}
}

% Default copyright text
% \newcommand{\etdCopyrightText}{
% 	\null\vfill
% 	\centerline{Copyright \copyright\ \number\year\ by \@author}
% 	\centerline{All Rights Reserved}
% 	\vskip 15pt\relax
% }

% Preliminary sections following the table of contents and preceding the body are front matter
\newcommand{\etdFrontMatter}[1]{
	\chapter*{#1}
	\addcontentsline{toc}{chapter}{#1}
}

\newcommand{\abstractkor}[1]{
	\chapter*{}
	\addcontentsline{toc}{chapter}{#1}
}

% Special front matter that appears before the table of contents
\newcommand{\etdPreTOCMatter}[1]{
	\chapter*{}
	\thispagestyle{empty}
	\begin{center}
		#1
	\end{center}
}

% Starts the main matter of the document
\newcommand{\etdMainMatter}{
	\clearpage
	%Switch to arabic numbers on pages
	\pagenumbering{arabic}
}

% Commands to follow the title page
\newcommand{\etdPostTitle}{
	% Setup page numbering
	\pagenumbering{roman}
	\addtocounter{page}{1}
}

% title page format
% 표지: 학위명 16 pt, 논문 제목 약 20 pt, 이름/대학원명/학위수여일 16 pt.
% 학교명 Graduate School of Hanyang University는 수정하지 않는다.
\newcommand{\etdTitlePage} {
        %\thispagestyle{empty}


	\hypersetup{pageanchor=false}
	\begin{titlepage}


        \newcommand{\bigsize}{\fontsize{16pt}{\baselineskip}\selectfont}
		\begin{center}
                \rule{0cm}{2cm}

			\textbf{{\fontsize{16pt}{16} \selectfont Thesis for the \@degree} }\\
                %{\bigsize Thesis for the \@degree}\\
			\vspace{3cm}

                \textbf{{\fontsize{20pt}{16} \selectfont  \@title}}\\

			\vfill

			\textbf{{\fontsize{16pt}{16} \selectfont  \@author}}\\
			\vspace{3.5cm}
			\textbf{{\fontsize{16pt}{16} \selectfont  Graduate School of Hanyang University} }\\
                \vspace{2.5cm}
			\textbf{{\fontsize{16pt}{16} \selectfont  \@date}}
		\end{center}
	\end{titlepage}
	\hypersetup{pageanchor=true}
}

% submit page format
% 제출서: 제목과 저자는 표지와 정확히 동일하게, 학위수여일은 졸업 년/월.
% 2026-05-12 공지에서 첫 문장을 "Thesis for the [degree]"로 수정했다. the를 유지한다.
\newcommand{\etdsubmitPage} {
        %\thispagestyle{empty}

	\hypersetup{pageanchor=false}
	\begin{titlepage}


        \newcommand{\bigsize}{\fontsize{16pt}{\baselineskip}\selectfont}
		\begin{center}

            \rule{0cm}{2cm}
            %\textbf{\bigsize Thesis for the \@degree}\\
            \textbf{{\fontsize{16pt}{16} \selectfont Thesis for the \@degree} }\\

            \vspace{2cm}

            %\textbf{\bigsize{\@title}}\\
            \textbf{{\fontsize{20pt}{16} \selectfont  \@title}}\\

		\vfill

            \textbf{{\fontsize{16pt}{16} \selectfont  Thesis Supervisor: \@youradvisor}}

            \vspace{1.5cm}

            \textbf{{\fontsize{16pt}{16} \selectfont  A Thesis submitted to the graduate school of Hanyang University in partial fulfillment of the requirements for the degree of \@degree}}

            \vspace{3cm}

            %\textbf{\bigsize{\@author}}\\
            \textbf{{\fontsize{16pt}{16} \selectfont  \@author}}\\

            \vspace{1cm}

            %\textbf{\bigsize{\@date}}
            \textbf{{\fontsize{16pt}{16} \selectfont  \@date}}

            \vspace{1cm}

            \textbf{{\fontsize{16pt}{16} \selectfont  Department of \@department \\
Graduate School of Hanyang University}}


		\end{center}
	\end{titlepage}
	\hypersetup{pageanchor=true}
}


% committee page format
% 인준서: 박사 5명(위원장 포함), 석사 3명(위원장 포함).
% 초안 인준서를 인쇄하여 실제 서명을 받은 뒤 스캔한 인준서를 제출본에 포함한다.
\newcommand{\etdcommitteePage} {
        %\thispagestyle{empty}

	\hypersetup{pageanchor=false}
	\begin{titlepage}

        \newcommand{\bigsize}{\fontsize{16pt}
        {\baselineskip}\selectfont}
		\begin{center}

            \rule{0cm}{2cm}
            \textbf{{\fontsize{16pt}{16} \selectfont  This thesis, written by \@author,\\ has been approved as a thesis for the degree of \@degree.} }\\

            \vspace{3cm}

            %\textbf{\bigsize{\@date}}\\
            \textbf{{\fontsize{16pt}{16} \selectfont  \hyu@approvaldate}}

		\vspace{2.5cm}
            % Names come from \committeechair and \committeemembers in main.tex.
            {\bfseries\fontsize{16pt}{16}\selectfont
            \begin{tabular}{@{}l@{\ }c@{\ }l@{}}
            Committee Chairman: & \underline{\makebox[\hyu@signwidth][c]{\@committeechair}} & (Signature)\\[0.6cm]
            Committee member: & \underline{\makebox[\hyu@signwidth][c]{\@committeememberi}} & (Signature)\\[0.6cm]
            Committee member: & \underline{\makebox[\hyu@signwidth][c]{\@committeememberii}} & (Signature)\\[0.6cm]
            \ifhyu@master\else
            Committee member: & \underline{\makebox[\hyu@signwidth][c]{\@committeememberiii}} & (Signature)\\[0.6cm]
            Committee member: & \underline{\makebox[\hyu@signwidth][c]{\@committeememberiv}} & (Signature)
            \fi
            \end{tabular}}

            \vfill

            \textbf{{\fontsize{16pt}{16} \selectfont  Graduate School of Hanyang University}}

		\end{center}
	\end{titlepage}

	\hypersetup{pageanchor=true}
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%



%%
%% Load required packages
%%

\RequirePackage{setspace}[1998/04/8]

%%
%% Default Settings
%%

% Default font point size
\newcommand{\etdDefaultPointSize}{12pt}

% Default line spacing
%\newcommand{\etdDefaultSpacing}{\setstretch{1.37}}
\newcommand{\etdDefaultSpacing}{\doublespacing}

% Parent document class
\newcommand{\etdParentClass}{report}

% Adds to the margin size (initially 1in)
\newcommand{\etdMarginAdjust}{0.0in}
\newcommand{\etdHeadingMarginAdjust}{0.0in}
%%
%% Declare arguments/options
%%

% TOC Options
\let\iftocflag=\iffalse
\DeclareOption{tocchapterhead}{\let\iftocflag=\iftrue}

% Chapter Style Options
%\newcommand{\etdChapterStyle}[1]{\MakeUppercase{#1}}
\newcommand{\etdChapterStyle}[1]{#1}
\DeclareOption{plainchapterheads}{\renewcommand{\etdChapterStyle}[1]{#1}}

% Options for setting point size
\etdDeclVarArg{\etdPtSize}{\etdDefaultPointSize}
\etdVarArg{\etdPtSize}{10pt}{10pt}
\etdVarArg{\etdPtSize}{11pt}{11pt}
\etdVarArg{\etdPtSize}{12pt}{12pt}

% Option for using letter paper
\etdArg{letterpaper}{\PassOptionsToClass{letterpaper}{report}}

% Options to set spacing
\etdDeclVarArg{\etdSpacing}{\etdDefaultSpacing}
\etdVarArg{\etdSpacing}{doublespace}{\doublespacing}
\etdVarArg{\etdSpacing}{defaultspace}{\etdDefaultSpacing}
\etdVarArg{\etdSpacing}{onehalfspace}{\onehalfspace}
\etdVarArg{\etdSpacing}{singlespace}{\singlespace}

% Options to set chapter head style
%\newcommand{\etdChapterHeadFormat}[1]{\MakeUppercase{#1}}
\newcommand{\etdChapterHeadFormat}[1]{#1}
\etdArg{plainchaptertitles}{\renewcommand{\etdChapterHeadFormat}[1]{#1}}
\etdArg{capschaptertitles}{\newcommand{\etdChapterHeadFormat}[1]{\MakeUppercase{#1}}}

% Enable/Disable printing of CHAPTER and APPENDIX in TOC
\let\iftocflag=\iffalse
\etdArg{tocchapterhead}{\let\iftocflag=\iftrue}

%%
%% Load superclass for document
%%

\etdSuperClass{\etdParentClass}{\etdPtSize}

%%
%% Do some init stuff
%%

% Ported from old file, sets up spacing between footnotes
\RequirePackage[splitrule]{footmisc}
\setlength{\footnotesep}{\baselineskip}
\let\oldfootnoterule = \footnoterule
\renewcommand{\footnoterule}{\kern 0.4\footnotesep\oldfootnoterule\kern-0.4\footnotesep}
\renewcommand{\@makefntext}[1]{\noindent\makebox[2.5em][r]{\@thefnmark.\ }#1}

% Setup default size of math text
\AtBeginDocument{\DeclareMathSizes{11}{11}{9}{7}}

% Setup spacing
\etdSpacing

%%%%%%%%%%%%%%%%%%%%%%%%% User Commands %%%%%%%%%%%%%%%%%%%%%%%%%%

% Define text to go on the dedication/copyright/epigraph page

% Usage:
%	\dedication{dedication text}
\newcommand{\dedication}[1]{\newcommand{\etdDedicationText}{#1}}
% Usage:
%	\epigraph{epigraph text}
\newcommand{\epigraph}[1]{\newcommand{\etdEpigraphText}{#1}}

% Output a dedication/copyright/epigraph page
\newcommand{\makededication}{\etdPreTOCMatter{\etdDedicationText}}
\newcommand{\makecopyright}{\etdPreTOCMatter{\etdCopyrightText}}
\newcommand{\makeepigraph}{\etdPreTOCMatter{\etdEpigraphText}}

% Begin an abstract or acknowledgements page
\renewcommand{\abstract}{\etdFrontMatter{Abstract}}
% \newcommand{\abstractinkorean}{\abstractkor{
% \begin{CJK}{UTF8}{}
% \CJKfamily{mj}
% 국문요지
% \end{CJK}
% }}
\newcommand{\acknowledgments}{\etdFrontMatter{Acknowledgments}}
\newcommand{\abstractinkorea}{\abstractkor{Abstract in Korean}}
\newcommand{\publications}{\etdFrontMatter{Publications}}
\newcommand{\appendixs}{\etdFrontMatter{Appendix A}}

% Start the main thesis body
\newcommand{\mainmatter}{\etdMainMatter}

% Bibliography
\newcommand{\makebibliography}{
	\cleardoublepage
	\phantomsection
	\addcontentsline{toc}{chapter}{References}
	\begin{singlespace}
		% Add/change your bibliography file(s) here
		\bibliography{references}
		\bibliographystyle{ieeetr}
	\end{singlespace}
}


%
% Title page related commands
%

% Basic information
\renewcommand{\title}[1]{\gdef\@title{#1}}
\renewcommand{\author}[1]{\gdef\@author{#1}}
\newcommand{\department}[1]{\gdef\@department{#1}}
\newcommand{\division}[1]{\gdef\@division{#1}}
\newcommand{\degree}[1]{\gdef\@degree{#1}}
\renewcommand{\date}[1]{\gdef\@date{#1}}
\newcommand{\youradvisor}[1]{\gdef\@youradvisor{#1}}
% 인준일은 해당 학기 범위의 월/연도로 설정한다. 기본값은 표지 날짜다.
\newcommand{\hyu@approvaldate}{\@date}
\newcommand{\approvaldate}[1]{\gdef\hyu@approvaldate{#1}}
\newif\ifhyu@master
\newcommand{\masterthesis}{\hyu@mastertrue}
% Committee page: chair, then four members in the order printed
\newcommand{\committeechair}[1]{\gdef\@committeechair{#1}}
\newcommand{\committeemembers}[4]{%
  \gdef\@committeememberi{#1}\gdef\@committeememberii{#2}%
  \gdef\@committeememberiii{#3}\gdef\@committeememberiv{#4}}
\committeechair{}
\committeemembers{}{}{}{}
\newcommand{\hyu@signwidth}{5cm}

% 연구윤리서약서는 HY-in에서 출력하여 서명한 PDF 페이지를 main.tex에서 삽입한다.
% 이전 작성 기준의 문구를 재작성한 페이지 대신, 2026년 12월 출력된 양식의
% 예제 PDF(forms/research-ethics-pledges.pdf)를 초안에 사용한다. 공식 제출 시 서명본을 지정한다.

% Output title page
\renewcommand{\maketitle}{
	\etdTitlePage
	\etdPostTitle
        \etdsubmitPage
        \etdcommitteePage
}

% You MUST call this command where the title would normally be emitted if you omit the title page
\newcommand{\omittitle}{\etdPostTitle}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%




%%%%%%%%%%%%%%%%%%%%%%%%% Internal Formatting %%%%%%%%%%%%%%%%%%%%%%%%%
%
% The following was mostly ported from ccw_chithesis_YH with a few modifications
%


% Chapter/Section formatting
\renewcommand{\@makechapterhead}[1]{{

        \setlength{\topmargin}{0.5in}  	% really 1.5in, added by bph
        % to meet OAP standards
        \normalfont\fontsize{16pt}{20pt}\selectfont\bfseries
        \begin{center}
        \etdChapterStyle{\@chapapp{ \thechapter}}  %  CHAPTER # or APPENDIX


        \etdChapterStyle{#1}                       %     TITLE OF CHAPTER
        \end{center}
        \setlength{\topmargin}{0in}   % back to 1in

}}
\renewcommand{\@makeschapterhead}[1]{{
        \setlength{\topmargin}{0.5in}
        \normalfont\fontsize{16pt}{20pt}\selectfont\bfseries
        \begin{center}
        \etdChapterHeadFormat{#1}
        \end{center}
        \setlength{\topmargin}{0in}
}}
\renewcommand\section{\@startsection {section}{1}{\z@}%
                                {-3.5ex \@plus -1ex \@minus -.2ex}%
                                {2.3ex \@plus.2ex}%
                                {\normalfont\fontsize{13pt}{16pt}\selectfont\bfseries}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
                                {-3.25ex\@plus -1ex \@minus -.2ex}%
                                {1.5ex \@plus .2ex}%
                                {\normalfont\large\itshape}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
                                {-3.25ex\@plus -1ex \@minus -.2ex}%
                                {1.5ex \@plus .2ex}%
                                {\normalfont\large}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}%
                                {3.25ex \@plus1ex \@minus.2ex}%
                                {-1em}%
                                {\normalfont\normalsize\bfseries}}
\renewcommand\subparagraph{\@startsection{subparagraph}{5}{\parindent}%
                                {3.25ex \@plus1ex \@minus .2ex}%
                                {-1em}%
                                {\normalfont\normalsize\itshape}}

\renewcommand*\l@part[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 1.0em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      {\bf \etdChapterHeadFormat{#1}}\nobreak
      \hfil \nobreak\hb@xt@\@pnumwidth{\hss}\par
      \penalty\@highpenalty
    \endgroup
  \fi}


\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 1.0em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode
      \advance\leftskip\@tempdima
      \hskip -\leftskip
      \etdChapterHeadFormat{#1}\nobreak
% CCW: The following 3 lines add dots to the chapter TOC listings
      \leaders\hbox{$\m@th
        \mkern \@dotsep mu\hbox{.}\mkern \@dotsep
        mu$}\hfill
      \hfil \nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi}

% Add "CHAPTER"/"APPENDIX" headings to TOC before first of each.
% If you want these words to be a bit bigger, remove "\normalsize"
% from the definition below.  If you want the words to be bold,
% remove "\mdseries". (CCW)

\iftocflag
\let\old@chapter = \@chapter
\def\@chapter[#1]#2{\ifnum\c@chapter=\z@%
  \addtocontents{toc}{\protect\contentsline{part}%
    {\mdseries\normalsize\etchapterheadstyle{\@chapapp}}{}}%
  \fi%
  \old@chapter[{#1}]{#2}}
\fi

% Change names of table of contents and bibliography

\renewcommand{\contentsname}{{\fontsize{16pt}{16} \selectfont  Table of Contents}}
\renewcommand{\bibname}{{\fontsize{16pt}{16} \selectfont  References}}
%\renewcommand{\abbreviations}{List of Abbreviations}

% Change the margins to fit requirements

%%\setlength{\oddsidemargin}{-0.325in}  % really 1.5in
%%\setlength{\evensidemargin}{-0.325in}  % really 1.5in
%\setlength{\oddsidemargin}{0.in}
%\setlength{\evensidemargin}{0.in}
%%\setlength{\textwidth}{6.875in}
%\setlength{\textwidth}{6.5in}
%%\setlength{\topmargin}{0.in}   % really 1in
%\setlength{\headheight}{-0.375in}
%\setlength{\headsep}{0.in}
%%\setlength{\textheight}{8.5in}
%\setlength{\textheight}{9.3in}
%\setlength{\footskip}{0.3in}

%%%%%%
%% Completely re-doing margins --mvz
%%%%%%

% Main text box is the width/height of the paper minus 2in
\setlength{\textwidth}{6.5in}
\setlength{\textheight}{8.75in} % + footskip (0.25) = 9.00in

% Only the left and top margins can be defined
% 1in is added to given values
\setlength{\topmargin}{0.0in}
\setlength{\evensidemargin}{0.0in}
\setlength{\oddsidemargin}{0.0in}

% The top margin is also affected by the headhight and headsep
\setlength{\headheight}{0.0in}
\setlength{\headsep}{0.0in}

% The bottom margin is also affected by the footskip
% i.e. the length of the page has the following markers:
% top of text at 1.00in, bottom of text at 9.75in,
% page number at 10.00in, bottom of page at 11.00in
\setlength{\footskip}{0.25in}

% Making sure absolutely nothing passes the right margin
\setlength{\hfuzz}{0.0pt}

% Changing where the page numbers go on pages that aren't the first
% page of a chapter.

%\pagestyle{myheadings}
%\pagestyle{plain}
%\markright{}

% Make the table of contents, etc.,  single spaced
%
% bph added lists of tables/figures to table of contents.
% CCW fixed bug where multipage LOT/LOF were listed in TOC with wrong
% page number.

\let\oldtableofcontents = \tableofcontents
\renewcommand{\tableofcontents}{
  \begin{onehalfspace}
    \oldtableofcontents
  \end{onehalfspace}
}

% The following defines the list of tables and figures and removes any
% indentations. If your latex compiler has different default options, you'll
% need to change the following.


\renewcommand*{\l@table}{\@dottedtocline{1}{0em}{2.3em}}
\let\oldlistoftables = \listoftables
\renewcommand{\listoftables}{
  \begin{doublespace}
    \cleardoublepage
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Tables}
    \oldlistoftables
  \end{doublespace}
}

\renewcommand*{\l@figure}{\@dottedtocline{1}{0em}{2.3em}}
\let\oldlistoffigures = \listoffigures
\renewcommand{\listoffigures}{
  \begin{doublespace}
    \cleardoublepage
    \phantomsection
    \addcontentsline{toc}{chapter}{List of Figures}
    \oldlistoffigures
  \end{doublespace}
}

%ABBREVIATIONS
\newcommand{\abbreviations}{
        \begin{onehalfspace}
	     \cleardoublepage
	   \phantomsection
	   \addcontentsline{toc}{chapter}{List of Abbreviations}
        \end{onehalfspace}
}
