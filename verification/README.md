# Протокол проверки GNU PSPP
29.12.2026. GNU PSPP 2.0.1, Debian GNU/Linux 13 (x86_64).
Данные условные, персональных данных нет. Исходный репозиторий клонирован с GitHub.
Проверки выполнены в отдельной тестовой среде, не на компьютере с Windows.

Команды из каталога verification (GNU PSPP должен быть установлен):

    pspp -o output.pdf -o output.txt analysis.sps
    pspp -o roundtrip.txt roundtrip.sps
    pspp -o revision.txt revise.sps
    pspp -o missing.txt missing.sps

В output.pdf — таблицы и графики, в output.txt — текстовые таблицы.
roundtrip.csv получен через повторное открытие data.sav, совпадает с исходными данными.
В data_revised.sav балл id=1 изменён с 55 до 58. Исходный data.sav не изменяется.
В missing.sps в рабочую копию вводится системный пропуск.
tests.json — протокол фактических запусков и повторяемости.

Для проверки Loginom: загрузить data.csv (UTF-8, запятая, заголовок в первой строке), добавить визуализатор «Статистика», сверить N=10, среднее баллов 77.5, min=55, max=100. Демостенд не загрузился при проверке, поэтому импорт в Loginom не подтверждён.
