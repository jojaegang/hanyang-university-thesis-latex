"""합성 데이터로 만든 두 패널 그림. 실제 논문 데이터는 포함하지 않는다.

실행: python matplotlib-example.py
필요 패키지: numpy, matplotlib
결과: matplotlib-example.pdf (벡터 그래프와 컬러맵)
"""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib import font_manager


output = Path(__file__).resolve().with_suffix(".pdf")

# 논문에서 13.5 cm 너비로 포함할 때 그림 글자 크기가 7/8/9 pt가 되도록 설정한다.
font = "Arial" if any(f.name == "Arial" for f in font_manager.fontManager.ttflist) else "DejaVu Sans"
plt.rcParams.update({
    "font.family": font,
    "font.size": 8,
    "axes.labelsize": 8,
    "axes.titlesize": 8,
    "xtick.labelsize": 7,
    "ytick.labelsize": 7,
    "legend.fontsize": 7,
    "axes.linewidth": 0.6,
    "xtick.direction": "in",
    "ytick.direction": "in",
    "pdf.fonttype": 42,
})

# cm 단위의 그림 크기를 inch로 변환한다. 현재 완성 PDF는 13.5 x 5.4 cm이다.
# 전체 폭 13.5 cm, 개별 패널을 따로 만들 경우 약 6.5 cm를 권장한다.
# bbox_inches='tight'는 최종 크기를 바꿀 수 있다. 정확한 크기가 필요하면 사용하지 않는다.
fig, (left, right) = plt.subplots(1, 2, figsize=(13.5 / 2.54, 5.4 / 2.54), layout="constrained")

# (a) 합성 데이터 및 오차막대. 실험값에 맞게 x_sample, y_sample, error를 교체한다.
x = np.linspace(0, 5, 300)
x_sample = np.arange(0, 5.1, 0.5)
rng = np.random.default_rng(7)
y_sample = np.exp(-x_sample / 1.8) + rng.normal(0, 0.025, len(x_sample))
error = np.full_like(y_sample, 0.035)
left.plot(x, np.exp(-x / 1.8), color="#2468A2", linewidth=1, label="Model")
left.errorbar(x_sample, y_sample, yerr=error, fmt="o", markersize=2.8,
              color="#B83B36", markerfacecolor="white", capsize=1.8, label="Sample points")
left.set(xlabel="Time (s)", ylabel="Normalized signal (a.u.)", xlim=(-0.15, 5.15), ylim=(0, 1.12))
left.legend(frameon=False)

# (b) 유한한 범위와 색상 눈금을 가진 합성 2D 분포. 축과 colorbar에 물리량 또는 단위를 기재한다.
axis = np.linspace(-3, 3, 160)
xx, yy = np.meshgrid(axis, axis)
field = np.exp(-((xx - 0.5) ** 2 + (yy + 0.4) ** 2) / 1.4)
image = right.imshow(field, extent=(-3, 3, -3, 3), origin="lower", cmap="viridis", vmin=0, vmax=1)
right.set(xlabel="x (µm)", ylabel="y (µm)", aspect="equal")
colorbar = fig.colorbar(image, ax=right, pad=0.04, shrink=0.92)
colorbar.set_label("Normalized intensity")
colorbar.ax.tick_params(direction="in", length=2)

# 패널 문자는 그림 안 왼쪽 상단에 소문자 a, b의 굵은 글씨로 배치한다.
for label, axes in zip("ab", (left, right)):
    axes.text(0.02, 1.01, label, transform=axes.transAxes, fontsize=9,
              fontweight="bold", va="bottom", ha="left")

# PDF로 저장하면 선, 텍스트, 오차막대는 벡터로 유지된다.
# dpi=300은 PDF에 포함되는 래스터 이미지에 적용된다. PNG 출력 시 13.5 cm는 약 1,595 px이다.
fig.savefig(output, dpi=300, metadata={"Title": "Synthetic plot example"})
plt.close(fig)
print(output)
