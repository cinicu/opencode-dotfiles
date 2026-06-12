---
name: memory-logger
description: Auto-logging to memory-keeper. Start session on load, available channels: work, research, note. Triggers: "/log", "запиши", "сохрани в память".
---

# Memory Logger

Автоматическое логирование в memory-keeper.

## Workflow

1. **Автоматически Start сессию** при первом вызове
2. **Сохраняй** ключевые точки работы
3. **Чекпоинт** перед важными изменениями

## Использование

| Trigger | Действие |
|---------|----------|
| "/log save KEY VALUE" | Сохранить в канал "work" |
| "/log note KEY VALUE" | Сохранить в канал "note" |
| "/log checkpoint" | Создать чекпоинт |
| "/log restore KEY" | Восстановить чекпоинт |
| "/log search QUERY" | Поиск по контексту |

## Доступные инструменты

- context_session_start
- context_save
- context_get
- context_checkpoint
- context_restore_checkpoint
- context_search

## Example

```
User: "/log save api-endpoints GET /api/users, POST /api/users, GET /api/posts"
AI: [Сохраняет в memory-keeper]

User: "что мы делаем?"
AI: Ищет в memory-keeper: context_search query="endpoints"
```