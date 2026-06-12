---
name: screenshot-capture
description: Make screenshot and recognize text (OCR). Triggers: "скриншот", "screenshot", "распознай текст", "OCR".
---

# Скриншот + OCR

## Использование

Запустить скрипт:
```
powershell -File "~/.config/opencode/scripts/screenshot.ps1"
```

Или просто: "сделай скриншот" / "распознай текст"

## Что делает
1. Делает скриншот всего экрана
2. Распознаёт текст через Tesseract OCR
3. Выводит распознанный текст

## Требования
- Tesseract OCR: `C:\Program Files\Tesseract-OCR\tesseract.exe` (установлен)
- Языки: eng + rus

## Результат
- Путь к скриншоту
- Распознанный текст