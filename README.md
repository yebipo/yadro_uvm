# # Data Comparator UVM Testbench

Проект верификации RTL-модуля `data_comparator`. Окружение написано на SystemVerilog с использованием методологии UVM. В качестве симулятора используется опенсорсный Verilator.

## ## Зависимости (Linux)
Для сборки, симуляции и генерации отчетов требуются следующие пакеты:
- - **Verilator** (версия 5.0+)
- - **Z3** (SAT-solver, необходим Верилятору для решения UVM constraints при рандомизации)
- - **LCOV** (для формирования HTML-отчета по покрытию)
- - **make**, **g++**, **wget**

Установка зависимостей в Ubuntu/Debian/Kali:
```bash
sudo apt update
sudo apt install verilator z3 lcov build-essential wget
```

## ## Структура проекта
- `rtl/` — исходный код тестируемого модуля (DUT).
- `tb/` — компоненты UVM-окружения (agent, driver, monitor, scoreboard, sequence и т.д.).
  - `comparator_model.cpp` — эталонная модель (Golden Model) на C++, интегрированная со Scoreboard через SystemVerilog DPI-C.
- `sim/` — директория сборки, содержит конфигурационный `Makefile`.

## ## Подготовка к запуску
Библиотека UVM не включена в репозиторий для экономии места. Перед первым запуском скачайте и распакуйте официальную библиотеку UVM (Accellera 1.0) в корень проекта:

```bash
wget https://www.accellera.org/images/downloads/standards/uvm/Accellera-1800.2-2017-1.0.tar.gz
tar -xzvf Accellera-1800.2-2017-1.0.tar.gz
rm -rf 1800.2-2017-1.0/docs/
rm Accellera-1800.2-2017-1.0.tar.gz
```

## ## Запуск симуляции
Все скриптовые команды выполняются из директории `sim/`.

```bash
cd sim/
```

**1. Компиляция проекта (RTL + Testbench):**
```bash
make build
```

**2. Запуск единичного теста:**
```bash
make run_test
```

**3. Запуск регрессии (набора тестов):**
```bash
make run_regression
```

**4. Очистка проекта от артефактов сборки:**
```bash
make clean
```

## ## Отчеты и логи
После успешного запуска симуляции результаты сохраняются в директории `sim/logs/`:
- `base_test.log` — полный лог выполнения UVM теста.
- **`html_report/index.html`** — интерактивный LCOV отчет по покрытию кода (Code Coverage). Отчет отфильтрован и содержит статистику только по тестируемому RTL-дизайну. Достигнутое покрытие: **100%**.

