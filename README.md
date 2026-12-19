# 한양대학교 학위논문 LaTeX 템플릿

한양대학교 일반대학원 국문·영문 석사·박사학위논문 작성용 비공식 템플릿입니다. 2026년 12월 영문 박사학위논문 제출 경험과 당시 제공된 학교의 학위논문 작성방법(2025년 5월 23일 개정), 국문·영문 Word 양식 및 제출 안내 FAQ를 바탕으로 구성했습니다. 한양대학교 양식에 맞춰 작성했습니다.

`main.tex`(영문)와 `main-ko.tex`(국문)의 한국어 주석에 항목별 위치, 대소문자, 글꼴, 작성 순서, 쪽번호, 서약서와 서명본 삽입 방법을 적었습니다. 예제의 논문 제목, 이름(홍길동), 학과(예시공학과), 지도교수(김지도), 날짜(2029년 12월 출력 및 2030년 2월 학위수여), 연락처, 학번, 문헌 및 그림 데이터는 모두 더미 값입니다. 실제 정보로 변경하고 글자 길이에 따라 표지, 인준서, 요지 및 서류의 줄바꿈과 위치를 검토합니다.

**예제 PDF**

| 논문 언어 | 박사 | 석사 |
| --- | --- | --- |
| 영문 | [예제 PDF](example-doctor.pdf) | [예제 PDF](example-master.pdf) |
| 국문 | [예제 PDF](example-ko-doctor.pdf) | [예제 PDF](example-ko-master.pdf) |

## 빠른 시작

1. 템플릿의 전체 파일을 다운로드하고 압축을 풉니다. MacTeX, TinyTeX, MiKTeX 또는 TeX Live를 설치해 XeLaTeX, Biber, makeindex, latexmk 및 Perl을 사용할 수 있도록 구성합니다.
2. 논문 본문 언어에 따라 영문은 [main.tex](main.tex), 국문은 [main-ko.tex](main-ko.tex)를 엽니다. 해당 파일 상단에서 박사(`\MasterThesisfalse`) 또는 석사(`\MasterThesistrue`)를 선택하고 논문 제목, 저자, 학과, 학위명, 날짜, 지도교수, 심사위원을 수정합니다.
3. 선택한 TeX 파일을 열거나 두 파일이 있는 폴더에서 해당 빌드 명령을 실행합니다. 기존에 포함된 그림 및 서약서 PDF를 사용하므로 Python 설치 없이도 전체 논문을 빌드할 수 있습니다.

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error main-ko.tex
```

4. 영문은 `build/main.pdf`, 국문은 `build/main-ko.pdf`를 확인하고 각각 `chapters/`, `chapters-ko/`의 더미 본문과 요지를 실제 내용으로 교체합니다. 제출 전에 실제 서명된 인준서와 HY-in 연구윤리서약서를 삽입합니다.

Windows의 MiKTeX 설치 및 오류 해결, macOS 호환성, VS Code 빌드는 아래 [컴파일 환경과 호환성](#컴파일-환경과-호환성)을 참고합니다.

## 파일 구성

| 파일 또는 폴더 | 설명 |
| --- | --- |
| `main.tex`, `main-ko.tex` | 각각 영문·국문 전체 구성 및 편집 안내 |
| `HYU.cls`, `HYU-ko.cls` | 공통 조판 설정 및 국문 양식의 표지, 제출서, 인준서, 장·절, 차례 조판 설정 |
| `chapters/` | 본문, 수식, 인용, 그림, 표, 결론 작성 예제 및 각 장의 가상 BibLaTeX 문헌 파일 |
| `chapters-ko/` | 국문 본문, 수식, 인용, 그림, 표와 결론 예제. `chapters/`의 더미 문헌 파일 공유 |
| `figures/` | TikZ, PGFPlots, Python/Matplotlib 그림 소스 및 벡터 PDF, 외부 PNG 이미지 불러오기 예제 |
| `forms/research-ethics-pledges.tex` | HY-in 출력본에 맞춘 국문·영문 연구윤리서약서 LaTeX 예제 |
| `forms/research-ethics-pledges.pdf` | 국문·영문 연구윤리서약서 두 쪽의 PDF |
| `forms/research-ethics-pledges-master.tex`, `.pdf` | 석사 학위명 예제 서약서 소스 및 PDF |
| `forms/NanumGothic-Regular.ttf`, `NanumGothic-OFL.txt` | 서약서 재생성에 사용하는 나눔고딕 글꼴 및 OFL 라이선스 |
| `forms/논문심사결과보고서_회의록_빈양식.hwp` | 학교에서 배포한 원본 빈 한글 양식 |
| `example-doctor.pdf`, `example-master.pdf`, `example-ko-doctor.pdf`, `example-ko-master.pdf` | 영문·국문 박사 및 석사 전체 논문 컴파일 예시 |
| `.latexmkrc` | XeLaTeX, Biber, makeindex 빌드 설정 |
| `.vscode/` | Visual Studio Code의 LaTeX Workshop 빌드 및 확장 프로그램 추천 설정 |
| `CHANGELOG.md`, `CITATION.cff` | 버전별 변경 사항 및 인용 정보 |

## 석사·박사 학위과정 선택

| 항목 | 박사 | 석사 |
| --- | --- | --- |
| `main.tex`, `main-ko.tex` 학위과정 설정 | `\MasterThesisfalse` | `\MasterThesistrue` |
| 영문 학위명 예시 | Doctor of Philosophy | Master of Science |
| 국문 학위명 예시 | 박사 (학위 유형 공학 등) | 석사 (학위 유형 공학 등) |
| 인준서 심사위원 수 | 위원장 포함 5명 | 위원장 포함 3명 |
| 연구윤리서약서 더미 학위명 | 박사 / Doctor | 석사 / Master |

학위과정을 선택하면 학위명 예시와 인준서 위원 수, 기본 서약서 PDF가 함께 바뀝니다. 실제 수여 학위명은 해당 과정의 `DegreeName`을 수정하고, 국문 제출서의 학위 유형은 `DegreeField`를 설정합니다. `committeechair`에 위원장 이름을, `committeemembers`에 나머지 위원 이름을 입력합니다. 석사과정에서는 첫 두 위원만 인준서에 표시됩니다. 본문과 요지의 형식은 선택한 논문 언어의 학교 양식을 따릅니다.

석사 서약서 예제는 확인한 박사 HY-in 출력 양식에서 학위명을 바꾼 작성용 예시입니다. 실제 석사 HY-in 출력본의 문구와 학위명을 확인하고 서명한 PDF를 사용합니다.

## 국문 학위논문 작성

`main-ko.tex`는 한양대학교 일반대학원의 국문 학위논문 양식을 적용합니다. 학위논문 본문이 한국어이면 이 파일을 사용합니다. `MasterThesisfalse`와 `MasterThesistrue`로 각각 박사와 석사를 선택합니다.

- 표지와 제출서에 국문 및 영문 논문 제목을 모두 포함합니다. 국문 학위명은 `박사학위논문` 또는 `석사학위논문`입니다. 제출서의 `DegreeField`는 실제 학위 유형(공학, 이학, 문학 등)으로 지정합니다.
- 인준서의 심사위원장 포함 서명란은 박사 5명, 석사 3명입니다. 실제 국문 서명 인준서 PDF는 `private/approval-ko.pdf`에 보관합니다.
- 차례(그림차례, 표차례, 약어차례 포함), **국문요지**, 본문, 참고문헌, 부록(필요 시), **영문요지**, 감사의 글(작성 시), **국문 연구윤리서약서, 영문 연구윤리서약서** 순입니다.
- 국문 작성기준 양식 5·7에 따라 각 요지 제목을 상단 3 cm 위치에 16pt 굵게 가운데 정렬합니다. 국문요지에는 이름, 소속 또는 논문 제목을 따로 표시하지 않습니다. 영문요지는 `ABSTRACT`, 13pt 굵은 영문 제목, 우측 상단에 `Hong, Gil Dong`, `Dept. of Example Engineering`, `Graduate School of`, `Hanyang University`처럼 네 줄로 영문 저자와 소속을 적습니다. 각 요지는 두 쪽 이내입니다.
- 서론부터 아라비아 숫자 1, 앞부분은 로마자 소문자로 매깁니다. 본문은 바탕·명조 계열 11pt, 장 제목 16pt, 절 제목 13pt, 두 칸 들여쓰기, 2배 줄간격을 적용했습니다. 제목의 `제1장`, `제1절` 및 그림·표 번호는 자동으로 작성됩니다.
- `chapters-ko/`에서 각 장의 예제 본문을 수정하며, 그림 및 참고문헌 소스는 기존 템플릿과 공유합니다. 그림 내 글꼴과 크기 등은 아래 그림 작성 안내를 참고합니다.

국문 박사·석사 예제는 macOS에서 각각 빌드하여 표지, 위원 수, 요지 및 서약서 순서를 확인했습니다. 국문 박사·석사 템플릿의 Windows 직접 빌드도 검증했습니다.

## 영문 학위논문 작성 순서

1. 표지(표제지), 제출서, 인준서
2. Table of Contents, List of Figures, List of Tables, List of Abbreviations(필요한 경우)
3. 영문요지(ABSTRACT, 2쪽 이내)
4. 본문(서론부터 아라비아 숫자 1, 각 본문 장 끝에 References), Conclusion, 부록(필요한 경우)
5. 국문요지(2쪽 이내), 감사의 글(작성하는 경우)
6. 영문 연구윤리서약서, 국문 연구윤리서약서

목차부터 본문 직전까지 로마자 소문자 i, ii, iii로 쪽번호를 매깁니다. 표지·제출서·인준서에는 보이는 쪽번호를 넣지 않습니다. 본문은 A4 기준 좌우 3.5 cm, 상하 4 cm와 11 pt 본문, 첫 문단 들여쓰기 및 본문의 2배 줄간격을 적용합니다.

- 학위수여일은 표지와 제출서에 기재합니다. 인준서 날짜는 해당 학기 범위의 날짜를 기재합니다.
- 영문요지는 상단 중앙에 `ABSTRACT`, 13 pt 굵은 영문 제목을 놓습니다. 제목 바로 아래 오른쪽에 저자 영문 이름, `Dept. of [영문 학과명]`, `The Graduate School`, `Hanyang University`를 차례로 적습니다.
- 국문요지는 상단 중앙의 `국문요지` 제목 및 본문만 둡니다. 저자 이름이나 소속·학교명 및 논문 제목은 추가하지 않습니다.
- 영문 논문 제목과 이름은 표지, 제출서, 영문요지 및 제출 시스템에서 같은 대소문자와 표기를 유지합니다. 저자와 지도교수의 이름은 `Gil Dong Hong`, `Jido Kim`처럼 각 단어의 첫 글자만 대문자로 씁니다.
- 학교 지정 대문자 표기는 영문요지의 `ABSTRACT` 및 HY-in 영문 연구윤리서약서의 자동 출력 항목(저자 `HONG GILDONG`, 학과 `DEPARTMENT OF EXAMPLE ENGINEERING`, 월 이름 `DECEMBER`)에 적용합니다. 지도교수는 포털 표기 `Kim, Jido`를 따릅니다.
- 학교명은 `Hanyang University` 및 `Graduate School of Hanyang University`로 고정합니다.
- 영문 제출서 첫 줄은 2026년 5월 12일 양식 수정 공지에 따라 `Thesis for the [학위명]`으로 표시합니다. [학교 수정 공지](https://policy.hanyang.ac.kr/front/communication/notice/notice-view?id=2229&page=11)

Introduction과 Examples 장은 각각 `chapters/introduction.bib`, `chapters/examples.bib`를 사용합니다. 각 장의 `refsection` 안에서 인용한 문헌만 장 마지막의 `References`에 표시되며, 인용 번호는 장마다 [1]부터 시작합니다. Conclusion에는 별도로 참고문헌을 출력하지 않습니다. 새 장을 추가할 경우 해당 장의 `.bib` 파일을 만들고 같은 방식으로 `refsection`을 구성합니다.

## 컴파일 환경과 호환성

| 항목 | macOS | Windows |
| --- | --- | --- |
| 권장 TeX 배포판 | MacTeX/TeX Live 또는 TinyTeX | MiKTeX 또는 TeX Live |
| 컴파일러 | XeLaTeX | XeLaTeX |
| 참고문헌 | Biber | Biber |
| 약어 목록 | makeindex | makeindex |
| 자동 빌드 | latexmk 및 Perl | latexmk 및 Perl(필요할 경우 Strawberry Perl 설치) |
| 영문 본문 | Times New Roman 우선 | Times New Roman 우선 |
| 국문 본문·국문요지 | Batang 설치 시 우선, 대체 AppleMyungjo | Batang 우선, 대체 Noto Serif CJK KR |
| 과학 그림 | Arial 우선 | Arial 우선 |
| HY-in 서류 예제 | 포함된 Nanum Gothic Regular | 포함된 Nanum Gothic Regular |

### Windows 실제 빌드 검증 (2026-12-19)

- 최신 영문·국문 석사·박사 4종을 Windows에서 독립된 새 출력 및 보조 파일 폴더로 클린 빌드했습니다. 박사·석사 서약서와 TikZ·PGFPlots·Matplotlib 그림도 먼저 재생성하여 포함했습니다. 네 논문 모두 A4 16쪽, 종료 코드 0, 최종 XeLaTeX 경고 0개이며, 전체 64쪽 렌더링과 박사 5명·석사 3명 인준서, 학위명, 언어별 서약서 순서를 확인했습니다.

- Windows x64 (OS 빌드 26300), MiKTeX 26.5/XeLaTeX, latexmk 4.88, Biber 2.21, makeindex 2.18, Git for Windows의 Perl 환경에서 PowerShell로 검증했습니다.
- 한글 경로가 포함된 OneDrive 폴더에서 `build/`가 없는 상태부터 전체 자동 빌드를 실행했습니다. Biber가 두 장의 참고문헌을 처리하고 makeindex가 약어 2개를 생성했으며, 최종 PDF는 A4 16쪽입니다. 최종 XeLaTeX 로그에 오류나 경고가 없었고 전체 16쪽을 렌더링하여 표지, 목차, 약어, 그림, 국문요지 및 영문·국문 서약서 순서를 확인했습니다. makeindex는 배포판의 `nomencl.ist`에서 구버전용 `lethead_*` 설정 3개를 무시했지만 약어 목록을 정상 출력했습니다.
- TikZ 및 PGFPlots 예제도 각각 XeLaTeX로 재빌드했습니다. Matplotlib 예제는 Python 3.11.9, NumPy 1.26.4 및 Matplotlib 3.10.5에서 PDF 생성에 성공했습니다.
- 서약서 소스도 XeLaTeX 두 번 실행으로 A4 2쪽을 생성했습니다. 첫 검증에서 나타난 영문 본문의 추가 줄바꿈과 글꼴 대체 경고는 Windows 재검증에서 해소되었습니다. 재검증 PDF는 나눔고딕 Regular에 약 0.27bp 외곽선을 적용한 형태였습니다. HY-in 원본의 국문 하단 0.6bp 및 영문 제목 약 0.667bp 외곽선과 글자 좌표를 측정한 뒤 소스의 굵기와 국문 자간을 추가 조정했습니다. 굵기·자간 수정본은 macOS와 Windows에서 각각 재생성하였으며, Windows 박사·석사 서약서 모두 A4 2쪽, 최종 XeLaTeX 경고 0개를 확인했습니다. 기본 제공 서약서는 MiKTeX의 Poppler 도구에서 Adobe-Korea1 CMap 경고가 나왔으나 PyMuPDF에서 영문·국문 페이지 모두 정상적으로 렌더링되었습니다.
- Windows 재검증(2026-12-19): 출력 폴더와 보조 파일 폴더를 모두 새 경로로 지정하여 전체 XeLaTeX, Biber, makeindex 빌드를 다시 실행했습니다. A4 16쪽, 종료 코드 0, 최종 XeLaTeX 로그 오류·경고 0개를 확인했습니다. TikZ·PGFPlots·Matplotlib의 수정된 소스도 모두 다시 빌드했습니다.
- macOS TinyTeX에서도 전체 논문 및 예제 빌드를 수행했습니다. Windows의 TeX Live 및 다른 버전의 Windows/MiKTeX 조합은 별도 실행 검증이 필요합니다.
- 현재 국문·영문 템플릿은 macOS TinyTeX와 Windows MiKTeX에서 석사·박사 네 가지 조합의 전체 빌드를 검증했습니다.

### Windows 설치 및 주요 요구사항

| 구분 | 요구사항 |
| --- | --- |
| TeX 배포판 | Windows용 MiKTeX 또는 TeX Live 중 하나. 패키지와 실행 도구가 서로 같은 배포판을 사용하도록 PATH를 구성합니다. |
| 실행 도구 | `xelatex`, `xdvipdfmx`, `biber`, `makeindex`. 자동 빌드는 `latexmk` 및 실행 가능한 Perl도 필요합니다. |
| 기본 LaTeX 클래스 및 패키지 | LaTeX 기본 `report`, `article`, `setspace`, `footmisc`, `lmodern`, `fontspec`, `geometry`, `graphicx`, `subcaption`(caption 포함), `placeins`, `pgf`(TikZ 포함), `mathtools`, `amsmath`, `amssymb`(amsfonts), `siunitx`, `booktabs`, `indentfirst`, `nomencl`(nomencl.ist 포함), `enumitem`, `hyperref`, `xurl`, `biblatex`. 배포판이 제공하는 하위 의존성도 함께 설치합니다. |
| 추가 그림용 패키지 | TikZ/PGFPlots PDF를 새로 만들 때 `standalone`, `pgfplots` 1.18 호환, `unicode-math`, Latin Modern Math 글꼴(`latinmodern-math.otf`)을 설치합니다. |
| 본문·요지 글꼴 | 영문 Times New Roman 권장, 없으면 TeX Gyre Termes. 국문 Batang 권장, 없으면 AppleMyungjo 또는 Noto Serif CJK KR 중 하나 필요. |
| 그림 및 서약서 글꼴 | 그림은 Arial 및 Arial Italic 권장, 대체 Latin Modern Sans. 서약서 재생성은 포함된 Nanum Gothic Regular 파일을 사용하며, 파일이 없으면 시스템 글꼴을 선택합니다. |
| 작업 폴더 | 템플릿 전체 파일, 숨김 설정 파일, 그림 PDF 및 서약서 PDF를 상대 경로 그대로 보관합니다. 작업 폴더와 임시 폴더에 읽기·쓰기 권한 및 충분한 여유 공간이 필요합니다. |
| Python (선택) | Matplotlib 그림을 다시 생성할 때만 Python, NumPy 및 Matplotlib이 필요합니다. 현재 예제에는 Matplotlib의 `layout="constrained"`가 지원되는 버전을 사용합니다. |
| 편집 도구 (선택) | VS Code 및 LaTeX Workshop, PDF 뷰어. HWP 서류 편집에는 HWP 호환 편집기가 필요합니다. |

MiKTeX Console에서 패키지 업데이트를 완료하고 필요한 누락 패키지의 자동 설치를 허용하거나 직접 설치합니다. 인터넷 연결이 제한된 환경에서는 필요한 패키지와 글꼴을 미리 설치합니다. Windows 설정의 글꼴 목록에서 영문·한글 글꼴과 굵은 글꼴이 실제로 설치되었는지 확인합니다. Batang이 없는 경우 한국어 보조 글꼴 기능 또는 Noto Serif CJK KR을 설치합니다.

PowerShell에서 다음 명령으로 도구를 확인합니다. 같은 이름의 실행 파일이 여러 개 검색되면 실제 사용되는 첫 번째 경로가 예상한 배포판인지 확인합니다.

```powershell
Get-Command xelatex, xdvipdfmx, biber, makeindex, latexmk, perl -All
xelatex --version
biber --version
latexmk -v
perl -v
```

MiKTeX의 latexmk 실행 파일이 있어도 Perl은 별도로 필요할 수 있습니다. 실제 검증에서 처음에는 Perl이 PATH에 없어 자동 빌드가 실패했습니다. Strawberry Perl을 설치해 PATH에 추가하거나, Git for Windows가 기본 위치에 설치되어 있고 해당 Perl이 있는 경우 아래와 같이 현재 PowerShell 세션에서 사용할 수 있습니다.

```powershell
$env:Path = 'C:\Program Files\Git\usr\bin;' + $env:Path
Get-Command perl
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
```

이 경우 시스템 전체 PATH를 수정할 필요는 없습니다. VS Code에서 자동 빌드할 때는 VS Code가 Perl이 포함된 PATH를 상속하도록 설정 후 다시 시작합니다. 수동 XeLaTeX/Biber/makeindex 빌드에는 별도 Perl 설치가 필요하지 않습니다.

### Windows 변경 버전 검증

새 버전을 검증할 때는 템플릿의 별도 복사본에서 각 조합을 빌드합니다. 기본 설정은 박사이며, 석사 검증 시 해당 진입 파일의 `\MasterThesisfalse`를 `\MasterThesistrue`로 변경합니다. 검증용 복사본의 출력 파일은 구분된 폴더에 저장합니다.

| 검증 조합 | 진입 파일 | 학위과정 설정 | 확인할 예제 |
| --- | --- | --- | --- |
| 영문 박사 | `main.tex` | `\MasterThesisfalse` | `example-doctor.pdf` |
| 영문 석사 | `main.tex` | `\MasterThesistrue` | `example-master.pdf` |
| 국문 박사 | `main-ko.tex` | `\MasterThesisfalse` | `example-ko-doctor.pdf` |
| 국문 석사 | `main-ko.tex` | `\MasterThesistrue` | `example-ko-master.pdf` |

PowerShell에서 박사 설정으로 먼저 실행한 뒤 석사로 변경하여 나머지 두 명령을 실행합니다.

```powershell
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build/windows-en-doctor main.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build/windows-ko-doctor main-ko.tex
# 석사 설정으로 변경한 후
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build/windows-en-master main.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build/windows-ko-master main-ko.tex
```

각 출력 PDF에서 학위명, 인준서의 서명란(박사 5개, 석사 3개), 국문·영문 요지 위치와 서약서 순서, PNG 이미지와 그림 목록, 장별 인용 및 약어차례를 확인합니다. 제공하는 macOS 더미 예제는 네 조합 모두 16쪽이며 글꼴에 따른 페이지 나눔 차이는 발생할 수 있습니다. `forms/`에서 서약서 두 파일을 직접 재빌드하여 포함된 나눔고딕, 빨간색 우측 안내 및 원래 테두리와 본문 위치도 확인합니다.

### Windows 빌드 오류 해결

다음은 실제 확인된 오류 및 템플릿 의존성과 빌드 구조에서 예상되는 오류입니다.

| 증상 또는 오류 메시지 | 원인 및 해결 방법 |
| --- | --- |
| `MiKTeX could not find the script engine 'perl'` | 실제 발생한 오류입니다. Perl 설치 및 PATH 확인 후 latexmk를 다시 실행합니다. 아래 수동 빌드도 가능합니다. |
| `xelatex` / `biber` / `latexmk` is not recognized | TeX 배포판 또는 해당 도구가 없거나 PATH가 갱신되지 않은 상태입니다. 배포판 설치, PATH 확인 후 PowerShell과 VS Code를 다시 엽니다. |
| `LaTeX Error: File '...sty' not found` / 패키지 설치 대화상자에서 멈춤 | MiKTeX Console에서 누락 패키지를 미리 설치하고 업데이트합니다. 자동 설치 허용 여부, 네트워크 연결 및 패키지 저장소도 확인합니다. |
| `fontspec requires either XeTeX or LuaTeX` / `The font ... cannot be found` | 본 템플릿은 XeLaTeX로 빌드합니다. 필요한 시스템 글꼴 또는 대체 글꼴을 설치하고 TeX 프로세스를 다시 실행합니다. |
| `Missing character` / 한글이 네모나 빈칸으로 표시됨 | 선택된 글꼴의 한글 글리프 누락 여부를 확인합니다. Batang 또는 Noto Serif CJK KR을 설치하고 국문요지 및 서약서 PDF를 확인합니다. |
| `Font shape ... undefined` / `Underfull hbox` | 이전 서약서 재생성에서 실제 발생했습니다. 현재 서약서의 굵은 글자는 Regular 외곽선 보정과 고정 좌표로 처리합니다. 글꼴 변경 후 줄 폭·서명란을 확인하고 필요한 경우 줄바꿈을 조정합니다. |
| `biblatex` / Biber control file version mismatch | Biber와 biblatex 버전 불일치입니다. 같은 TeX 배포판에서 함께 업데이트한 뒤 보조 파일을 정리하고 다시 빌드합니다. |
| Biber가 오래 걸림 / `perl: warning: Setting locale failed` | 실제 최초 Biber 실행이 오래 걸렸고 로캘 경고 후 성공했습니다. 먼저 실행이 완료될 때까지 기다립니다. 실패하는 경우 임시 폴더 쓰기 권한, 디스크 공간, Biber 실행 파일 및 로캘 설정을 확인합니다. |
| 인용이 `[?]` / `Empty bibliography` / `Please (re)run Biber` | 첫 XeLaTeX 실행에서는 정상적으로 발생할 수 있습니다. Biber와 XeLaTeX 후속 실행을 완료합니다. 지속되면 `build/main.blg`, 각 장의 .bib 경로·인용키·문법을 확인합니다. |
| `No file main.nls` / 약어 목록이 비어 있음 | 첫 실행에서는 정상입니다. makeindex와 `nomencl.ist` 설치 여부를 확인하고 `build/main.nlo`에서 `build/main.nls`를 생성한 뒤 다시 XeLaTeX를 실행합니다. |
| `Unknown specifier lethead_prefix` / `lethead_suffix` / `lethead_flag` | MiKTeX 26.5의 makeindex에서 실제 발생했습니다. `nomencl.ist`의 구버전 호환 설정에서 나오는 메시지입니다. `main.ilg`에 입력 항목이 정상 처리되었는지 확인하고 약어 목록이 표시되면 별도 조치는 필요하지 않습니다. |
| `File ... not found` / PDF 페이지 번호 오류 | `template/` 루트에서 빌드하는지, 그림·서약서 PDF가 포함되어 있는지, 서약서 지정 페이지가 실제 PDF 범위 안에 있는지 확인합니다. 대소문자 및 UTF-8 파일명도 확인합니다. |
| `Permission denied` / `I can't write on file` / PDF 저장 실패 | OneDrive 파일이 온라인 전용이거나 동기화 중인지, 출력 파일이 다른 뷰어에서 잠겼는지, 폴더 쓰기 권한이 있는지 확인합니다. 필요하면 전체 템플릿을 짧은 로컬 경로에 복사하여 재현 여부를 확인합니다. |
| `xdvipdfmx` PDF 변환 실패 / 암호화된 PDF 삽입 오류 | 삽입 PDF의 유효성, 페이지 범위, 암호 및 읽기 권한을 확인합니다. 열려 있는 출력 PDF를 닫고 다시 빌드합니다. |
| `Adobe-Korea1` mapping / `Unknown font tag` (Poppler) | 기본 제공 서약서 PDF 검사에서 실제 발생했습니다. Poppler의 한국어 CMap 데이터 설치 여부를 확인하거나 다른 PDF 뷰어로 페이지 표시를 검증합니다. 이 경고가 있으면 Poppler의 텍스트 추출 결과만으로 서약서 누락 여부를 판단하지 않습니다. |
| `ModuleNotFoundError: numpy/matplotlib` / Python 명령 실행 실패 | 그림 재생성에 사용할 Python 실행 파일을 확인한 뒤 같은 환경에서 `python -m pip install numpy matplotlib`을 실행합니다. Windows에서는 Python 설치 방식에 따라 `py` 명령도 사용할 수 있습니다. |
| VS Code에서만 빌드 실패 / 잘못된 문서 빌드 | `template/` 폴더를 VS Code 작업 폴더로 열고 기본 레시피를 선택합니다. PowerShell과 VS Code의 PATH 및 LaTeX Workshop Output 로그를 비교합니다. |
| 빌드 후 목차·인용이 계속 이전 상태 | 영문은 `build/main.log`, `build/main.blg`, `build/main.ilg`, 국문은 `build/main-ko.log`, `build/main-ko.blg`, `build/main-ko.ilg`를 확인합니다. 필요하면 해당 진입 파일에 `latexmk -C main.tex` 또는 `latexmk -C main-ko.tex`로 생성물을 정리한 뒤 다시 빌드합니다. |

글꼴 선택 순서 및 대체 글꼴은 `main.tex`, `main-ko.tex`, `forms/research-ethics-pledges.tex`, `figures/figfonts.tex`에 작성했습니다. 글꼴에 따라 줄바꿈과 글자 폭이 달라질 수 있으므로 최종 PDF의 표지, 요지, 목차 및 전체 페이지를 확인합니다. 서약서에는 `forms/NanumGothic-Regular.ttf`를 포함하여 시스템 설치 없이 동일한 글꼴을 사용할 수 있도록 했습니다. [Nanum Gothic 원본 글꼴](https://github.com/google/fonts/tree/main/ofl/nanumgothic)

### 전체 논문 빌드

터미널, PowerShell 또는 VS Code에서 이 폴더(`main.tex`, `main-ko.tex`, `.latexmkrc`가 있는 곳)를 작업 디렉터리로 엽니다. TeX 배포판의 `xelatex`, `biber`, `makeindex`, `latexmk`가 PATH에 있어야 합니다. 작성할 논문 언어에 해당하는 명령을 사용합니다.

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error main-ko.tex
```

출력 파일은 영문 `build/main.pdf`, 국문 `build/main-ko.pdf`입니다. 자동 빌드가 어려운 Windows 환경에서는 아래 영문 수동 빌드 명령을 차례로 실행할 수 있습니다. 국문은 모든 `main`을 `main-ko`로 바꿔 실행합니다. macOS에서도 같은 명령을 사용할 수 있습니다. `build` 폴더가 없으면 먼저 만듭니다.

```bash
mkdir build
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
biber build/main
makeindex -s nomencl.ist -o build/main.nls build/main.nlo
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
```

Windows PowerShell에서 한글·공백이 있는 경로를 사용할 때는 각 경로를 따옴표로 묶습니다. MiKTeX는 필요한 패키지 설치를 허용하거나 MiKTeX Console에서 설치합니다. 예제에 필요한 주요 패키지는 `fontspec`, `geometry`, `hyperref`, `biblatex`, `nomencl`, `siunitx`, `mathtools`, `booktabs`, `pgf`, `pgfplots`, `standalone`, `unicode-math`입니다.

### Visual Studio Code에서 작성하기

1. VS Code에서 `main.tex`와 `main-ko.tex`가 있는 템플릿 폴더를 **폴더 열기**로 엽니다.
2. 확장 프로그램 추천 목록에 표시되는 LaTeX Workshop을 설치합니다.
3. 영문 `main.tex` 또는 `chapters/`, 국문 `main-ko.tex` 또는 `chapters-ko/`의 `.tex` 파일을 열고 명령 팔레트의 **LaTeX Workshop: Build LaTeX project**를 실행합니다. 기본 빌드 레시피 `HYU thesis (XeLaTeX, Biber, makeindex)`가 `.latexmkrc`를 통해 필요한 빌드 단계를 처리합니다.
4. 같은 명령 팔레트의 **LaTeX Workshop: View LaTeX PDF file**에서 해당 PDF(`build/main.pdf` 또는 `build/main-ko.pdf`)를 확인합니다. 챕터 파일의 `!TeX root` 주석이 각 언어의 전체 논문을 빌드하도록 지정합니다.

저장할 때마다 자동 컴파일하지 않도록 설정했습니다. 그림과 서약서의 독립적인 PDF를 갱신할 때는 아래에 설명한 각 폴더의 터미널 명령을 사용합니다. VS Code 설정은 사용자별 절대 경로 없이 작성되어 macOS 및 Windows의 PATH에 등록된 TeX 도구를 사용합니다. [LaTeX Workshop 빌드 설정 문서](https://github.com/James-Yu/LaTeX-Workshop/wiki/Compile)

### 그림 예제 재생성

`figures/` 디렉터리에서 실행합니다. 이미 빌드된 PDF도 포함되어 있으므로 본문 컴파일에 Python은 필수가 아닙니다.

```bash
xelatex tikz-schematic.tex
xelatex tikz-plot.tex
python -m pip install numpy matplotlib
python matplotlib-example.py
```

macOS에서 `python` 명령이 없으면 `python3`를 사용합니다. Windows에서는 Python 설치 후 `py -m pip install numpy matplotlib`, `py matplotlib-example.py`를 사용할 수 있습니다. 모든 예제는 합성 데이터만 사용합니다.

TikZ와 PGFPlots에는 공통 `figfonts.tex`가 적용되어 있고, Python 예제에는 글꼴·눈금·범례 크기, PDF 저장 등의 설정을 코드 안에 작성했습니다. 원래 크기로 그림을 삽입할 때 본문에 맞도록 최대 약 13.5 cm 너비로 구성했습니다. 이미지 포함 방법, 그림 아래 캡션, 표 위 캡션 및 라벨 규칙은 `chapters/examples.tex`의 주석을 참고합니다.

### 그림 크기와 인쇄 글꼴

A4 용지는 21 × 29.7 cm이며, 학교 양식의 좌우 3.5 cm 및 상하 4 cm 여백을 적용하면 본문 영역은 **14 × 21.7 cm**입니다. 그림의 권장 크기와 내부 글꼴은 아래와 같이 구성했습니다. 그림마다 내용과 캡션 길이에 맞게 높이를 정합니다. 13.5 cm 너비 및 내부 글꼴 수치는 본 템플릿의 제작 권장값입니다.

| 항목 | 제작 크기 또는 권장값 |
| --- | --- |
| 전체 폭 그림 | 최대 13.5 cm 권장, 본문 폭 14 cm 이내 |
| 가로 2패널 그림 | 각 패널 약 6.5 cm, 패널 간 간격 확보 |
| TikZ 모식도 PDF | 13.4 × 3.5 cm |
| PGFPlots 그래프 PDF | 약 13.15 × 5.36 cm |
| Matplotlib 2패널 PDF | 13.5 × 5.4 cm (`figsize=(13.5/2.54, 5.4/2.54)`) |
| 외부 PNG 이미지 예제 | 1200 × 800 px, 인쇄 폭 6.5 cm에서 약 469 dpi |
| 그림 내부 글꼴 | Arial 권장, 눈금·범례 7 pt, 축 제목·설명 8 pt, 패널 문자 9 pt 굵게 |
| 선 두께 | 축 약 0.6 pt, 주요 곡선 약 0.9–1 pt |
| 래스터 이미지 | 최종 인쇄 크기에서 300 dpi 권장 (13.5 cm 폭 약 1,595 px, 600 dpi 약 3,189 px) |

위 세 PDF의 크기는 macOS와 Windows에서 각각 생성한 결과를 확인했습니다. 그림은 처음부터 최종 인쇄 크기로 설계하고 PDF를 자연 크기로 삽입하면 글꼴과 선 두께를 유지할 수 있습니다. 예를 들어 18 cm 폭에서 8 pt로 제작한 축 제목을 13.5 cm로 축소하면 실제 인쇄 시 6 pt가 됩니다.

```latex
\includegraphics{figures/tikz-plot.pdf} % 자연 크기로 삽입
\includegraphics[width=6.5cm]{figures/dummy-image.png} % 외부 PNG 이미지 불러오기
\includegraphics[width=\linewidth]{figures/my-figure.pdf} % 본문 폭에 맞추기
\includegraphics[width=\linewidth,height=17cm,keepaspectratio]{figures/my-figure.pdf} % 가로·세로 상한
```

`\textwidth`는 본문 전체 폭(14 cm)이고, `\linewidth`는 현재 영역의 폭입니다. `subfigure` 안에서는 `\linewidth`로 그림을 포함하면 해당 패널의 폭에 맞습니다. 두 패널을 별도 파일로 만들 때는 각각 약 `0.47\textwidth`의 `subfigure`를 배치하고 그 사이에 `\hfill`을 사용합니다. 그림 캡션은 아래에 두고 그림 번호와 본문 참조를 확인합니다. PNG의 픽셀 수는 `인쇄 너비(cm) / 2.54 × dpi`로 계산합니다. 모식도·그래프의 선과 글자는 PDF 벡터 형식을 우선 사용합니다.

`figures/dummy-image.png`는 실제 연구 자료와 무관한 합성 테스트 패턴입니다. 영문과 국문 예제 모두에서 PNG 파일을 직접 포함하고, 사진이나 현미경 이미지로 교체할 수 있도록 `\includegraphics[width=6.5cm]` 예시와 캡션·라벨을 제공합니다. JPEG도 동일한 방식으로 포함할 수 있습니다.

## HY-in 연구윤리서약서 및 인준서

`forms/research-ethics-pledges.tex`는 2026년 12월 18일 HY-in 박사과정 출력 PDF에 근거한 작성용 예제이며, 국문(1쪽), 영문(2쪽) 연구윤리서약서로 구성됩니다. 국문·영문 서약서 모두 동일한 테두리 및 본문 좌우 경계를 적용했습니다. 국문 본문은 양쪽 정렬, 영문 본문은 왼쪽 정렬입니다. macOS에서 나눔고딕 대신 Apple SD Gothic Neo를 사용하는 경우 본문 장평을 보정합니다. 실제 출력 PDF와 완전히 동일한 글꼴·줄폭까지 보장할 수는 없습니다. 석사과정도 개인의 HY-in에서 출력된 서류를 사용합니다.

원본 PDF는 나눔고딕 Regular 글자 외곽선을 굵게 그리는 방식으로 국문 하단과 영문 제목을 출력합니다. 예제에도 같은 방식으로 국문 18bp 글자에 0.6bp 외곽선, 영문 20bp 글자에 약 0.667bp 외곽선을 적용했습니다. `forms/`에 포함한 원본 `NanumGothic-Regular.ttf`를 우선 사용합니다. 글꼴 파일에는 [SIL Open Font License 1.1](forms/NanumGothic-OFL.txt)이 적용됩니다.

서약서의 양식과 학위명, 날짜, 영문 이름/학과 표기는 포털에서 자동으로 채워집니다. 최종 제출에 사용할 연구윤리서약서는 HY-in의 `신청 > 논문 > 논문심사결과보고서`에서 출력한 서류에 서명한 뒤 사용합니다. 예제 서약서 PDF 대신 실제 서명 PDF 페이지를 삽입하면 원래 서류의 글꼴, 테두리, 내용 및 배치가 유지됩니다.

예제 서약서의 오른쪽 테두리 바깥에 HY-in 출력 후 서명·스캔 안내 및 다운로드 경로를 빨간색으로 표시했습니다. 최종 제출본에는 실제 서명한 HY-in PDF를 삽입합니다.

1. 서명받은 인준서 한 쪽을 영문 논문은 `private/approval.pdf`, 국문 논문은 `private/approval-ko.pdf`로 저장합니다. 존재하면 표지·제출서 다음의 인준서 자리에 삽입됩니다.
2. 영문·국문 연구윤리서약서를 서명받아 PDF로 스캔합니다.
3. 작성 중인 `main.tex` 또는 `main-ko.tex` 상단의 `EnglishPledgeFile`, `EnglishPledgePage`, `KoreanPledgeFile`, `KoreanPledgePage`를 실제 파일과 쪽번호로 변경합니다. 예를 들어 HY-in 4쪽 출력을 사용하면 국문 3쪽과 영문 4쪽을 지정합니다.
4. 다시 컴파일하고 영문 논문은 영문→국문, 국문 논문은 국문→영문 순서인지 확인합니다. 두 페이지에 본문 쪽번호와 빨간 예제 안내가 없어야 합니다.

서약서 예제만 재빌드하려면 `forms/`에서 박사는 `xelatex research-ethics-pledges.tex`, 석사는 `xelatex research-ethics-pledges-master.tex`를 두 번 실행합니다. 두 소스는 동일한 본문 및 조판 설정을 공유합니다. 논문심사결과보고서와 회의록은 논문 본문에 넣지 않습니다. 개인 서명 및 학번 등은 `private/`에 보관하고 공개 리포지토리에 올리지 않습니다.

학교에서 배포한 편집 가능한 HWP 심사결과보고서·회의록 원본은 `forms/논문심사결과보고서_회의록_빈양식.hwp`입니다. 실제 작성 시에는 `private/`에 빈 HWP 파일을 복사하고 양식에 학생 정보, 심사위원 이름과 점수, 판정, 서명 및 회의록을 작성합니다.

## 제출 전 최종 확인

- 표지, 제출서, 인준서의 학위명과 학과명, 등록한 논문 제목이 HY-in과 일치하는지 확인합니다.
- 표지·제출서·인준서 사이의 빈 페이지, 목차의 실제 페이지 번호, 영문·국문 요지 각각 2쪽 이내, 논문 언어별 요지 및 서약서 순서를 확인합니다.
- 인준서 및 연구윤리서약서는 실제 서명한 원본 또는 사본을 삽입합니다. 예제 더미 값은 실제 정보로 변경합니다.
- 제출 안내에 따라 파일명을 학번으로 지정한 PDF 1개를 준비하고, 암호 없이 제출합니다. 대용량 파일의 제출 절차는 해당 학기 안내를 확인합니다.
- [한양대학교 학위논문 제출 안내](https://site.hanyang.ac.kr/documents/portlet_file_entry/11002490/%EB%B6%99%EC%9E%846.%2B2025-2%ED%95%99%EA%B8%B0%2B%ED%95%99%EC%9C%84%EB%85%BC%EB%AC%B8%2B%EC%A0%9C%EC%B6%9C%EC%95%88%EB%82%B4.pdf/2aac55e1-5d74-b2ad-8708-da9846b812a9?download=true&status=0#page=2)

## 출처

- 한양대학교 대학원 「학위논문체제, 형식(한글)_기준」 및 「학위논문체제, 형식(영문)_기준」(2025년 5월 23일 개정), 국문·영문 학위논문 Word 양식.
- 한양대학교 「학위논문 제출 안내(FAQ)」의 페이지 번호, 날짜 및 연구윤리서약서 순서.
- HY-in에서 2026년 12월 18일 출력한 논문심사결과보고서 및 연구윤리서약서.
- 기존 `HYU.cls`의 직접 원본은 Yu Zhao의 [Hanyang University Ph.D. dissertations template](https://www.overleaf.com/latex/templates/hanyang-university-ph-dot-d-dissertations-template/rryjnmjxdzzd)이며, 공개 페이지에 CC BY 4.0으로 표기되어 있습니다. 본 템플릿에서는 한양대학교 최신 제출 양식, XeLaTeX 글꼴, 인준서 및 서약서 삽입, 챕터별 인용과 그림 예제 등을 수정·추가했습니다.
- 상위 원본인 [uchicago-dissertation](https://github.com/uchicago-library/uchicago-dissertation)은 Kartik Singhal의 [MIT License](https://github.com/uchicago-library/uchicago-dissertation/blob/main/LICENSE)를 포함합니다.

학기별 변경 사항은 한양대학교 일반대학원 자료실에서 최신 양식을 확인합니다.

## 라이선스

템플릿의 LaTeX 소스, 설명 문서 및 직접 작성한 예제는 원본 템플릿과 동일한 [CC BY 4.0](LICENSE)을 적용합니다. 기존 MIT 라이선스 고지는 [LICENSE-uchicago.txt](LICENSE-uchicago.txt)에, 출처와 수정 내역 및 학교 제공 자료의 범위는 [NOTICE.md](NOTICE.md)에 명시했습니다. 학교에서 배포한 HWP 양식과 공식 서약 문구의 권리는 해당 권리자에게 귀속됩니다. 포함된 나눔고딕 글꼴에는 별도의 [OFL 1.1](forms/NanumGothic-OFL.txt)이 적용됩니다.
