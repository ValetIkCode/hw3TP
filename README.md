# Домашнее задание №3. Docker. Bash

Проект генерирует CSV-файл и строит HTML-отчёт по этим данным.

- `generator` скрипт для создания `data.csv`.
- `reporter` скрипт для создания `report.html`.
- `run.sh` основной скрипт с командами для запуска проекта.


## Структура

```text
.
├── generator
│   ├── Dockerfile
│   └── generate.py
├── reporter
│   ├── Dockerfile
│   ├── package.json
│   └── report.js
├── .gitignore
├── README.md
└── run.sh
```

## Запуск

Сначала нужно дать права на запуск:

```bash
chmod +x run.sh
```

Собрать образ генератора:

```bash
./run.sh build_generator
```

Запустить генератор. Файл появится в `data/data.csv`:

```bash
./run.sh run_generator
```

Создать CSV локально для проверки Python-скрипта:

```bash
./run.sh create_local_data
```

Собрать образ аналитика:

```bash
./run.sh build_reporter
```

Запустить аналитика. Файл появится в `data/report.html`:

```bash
./run.sh run_reporter
```

Показать структуру проекта:

```bash
./run.sh structure
```

Очистить папку `data`:

```bash
./run.sh clear_data
```

Проверить содержимое `/data` из контейнера генератора:

```bash
./run.sh inside_generator
```

Проверить содержимое `/data` из контейнера аналитика:

```bash
./run.sh inside_reporter
```

## Полная проверка

```bash
./run.sh build_generator
./run.sh run_generator
./run.sh build_reporter
./run.sh run_reporter
ls data
```

После запуска в папке `data` должны быть файлы:

```text
data.csv
report.html
```
