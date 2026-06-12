# OpenCode Research Skills

Адаптировано из [co-researcher](https://github.com/poemswe/co-researcher) (MIT License)

## Доступные навыки

| Навык | Описание |
|-------|----------|
| **screenshot** | Скриншот + OCR (распознавание текста) |
| **research-methodology** | Подбор и валидация дизайна исследования |
| **literature-review** | Систематический поиск и цитирование |
| **critical-analysis** | Выявление ошибок и предвзятости |
| **hypothesis-testing** | Дизайн эксперимента и маппинг переменных |
| **quantitative-analysis** | Статистическая мощность и размер эффекта |
| **qualitative-research** | Тематический анализ и кодирование |
| **peer-review** | Критический разбор рукописей |
| **ethics-review** | IRB compliance и оценка рисков |
| **grant-writing** | Написание заявок на гранты |
| **lateral-thinking** | Креативное решение проблем |
| **academic-writing** | Устранение AI-isms в научном тексте |
| **systematic-review** | PRISMA-совместимые систематические обзоры |
| **research-synthesis** | Синтез результатов исследований |
| **research-manager** | Управление исследовательскими проектами |

## Использование

Загрузить навык:
```
skill name=literature-review
```

## Доступные инструменты

- `tavily_tavily_search` — веб-поиск (основной для исследований)
- `tavily_tavily_extract` — извлечение контента с URL
- `fetch_page` — получение и очистка страниц
- `read`, `grep`, `glob` — работа с локальными файлами

## Пользовательские инструменты

Инструменты в `./tools/` или `~/.local/bin/`:

| Инструмент | Путь | Назначение |
|------------|------|------------|
| **7z** | `tools/7z/x64/7za.exe` | Архиватор |
| **jq** | `tools/jq/jq.exe` | JSON процессор |
| **ffmpeg** | `tools/ffmpeg/bin/ffmpeg.exe` | Видео/аудио |
| **yt-dlp** | `tools/yt-dlp.exe` | YouTube загрузка |
| **bat** | `tools/bat/bat.exe` | cat с подсветкой |
| **fd** | `tools/fd/fd.exe` | Поиск файлов |

Вызывать через bash с полным путём.