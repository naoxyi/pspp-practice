"""Независимый контрольный расчёт для учебной выборки."""

import numpy as np
from scipy.stats import pearsonr

score = np.array([55, 60, 65, 70, 75, 80, 85, 90, 95, 100], dtype=float)
hours = np.array([2, 3, 3, 4, 4, 5, 5, 6, 7, 8], dtype=float)

print(f"Количество наблюдений: {len(score)}")
print(f"Среднее баллов: {score.mean():.2f}")
print(f"Медиана баллов: {np.median(score):.2f}")
print(f"Выборочное стандартное отклонение баллов: {score.std(ddof=1):.6f}")
print(f"Корреляция Пирсона: {pearsonr(hours, score).statistic:.6f}")
