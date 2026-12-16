* Учебный анализ условной выборки.
* Файл data.csv должен находиться в текущем рабочем каталоге.

GET DATA
  /TYPE=TXT
  /FILE='data.csv'
  /DELCASE=LINE
  /DELIMITERS=','
  /FIRSTCASE=2
  /VARIABLES=id F8.0 hours F8.0 score F8.0.

DATASET NAME StudyData.

DESCRIPTIVES VARIABLES=score hours
  /STATISTICS=MEAN STDDEV MIN MAX.

FREQUENCIES VARIABLES=score hours
  /STATISTICS=MEDIAN.

CORRELATIONS
  /VARIABLES=hours score.

* При необходимости сохраните данные в формате PSPP/SPSS:
* SAVE OUTFILE='data.sav'.
