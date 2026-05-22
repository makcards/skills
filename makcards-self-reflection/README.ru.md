<!-- Язык: Русский | [English](README.md) -->

# makcards-self-reflection

Навык для AI-агента, который ведёт сессию саморефлексии с метафорическими
ассоциативными картами из [makcards.online](https://makcards.online).
Агент вытягивает настоящую карту через публичный API makcards и помогает
поразмышлять над ней с помощью открытых вопросов. Карту за вас он не
толкует.

Навык работает с любым агентом, у которого есть MCP-клиент или доступ к
shell/REST: Claude (Desktop и Code), ChatGPT, Cursor, n8n и кастомные
агенты. Содержимое навыка - одно портативное ядро, различается только
упаковка под клиента.

## Что делает

- Три техники: вопрос к карте, расклад прошлое / настоящее / будущее и
  расклад «две стороны» для дилеммы.
- Вытягивает карты через API makcards и показывает их в чате.
- Ведёт сессию открытыми вопросами и держит понятные границы безопасности.

Карты - это визуальные опоры для размышления. Это не предсказания, не
диагноз и не замена терапии.

## Что нужно

**Источник карт**, один из:

- MCP-сервер makcards (`https://mcp.makcards.online/v1`, хостед) или
  локальный (`npx -y @maccards/mcp`), либо
- `MAKCARDS_API_KEY` для прямых REST-запросов (взять в app.makcards.online
  → Profile → API Key).

Настройка под каждый клиент описана на https://makcards.online/for-ai/.

## Установка

**Claude Desktop / Claude Code.** Положите эту папку в `~/.claude/skills/`:

```bash
cp -r makcards-self-reflection ~/.claude/skills/
```

Когда MCP-сервер подключён, техники также появляются как slash-команды
(`/single-question`, `/three-cards`, `/inner-conflict`).

**Другие агенты (ChatGPT Custom GPT, Cursor, n8n, кастомный).** Вставьте
[references/agent-instructions.md](references/agent-instructions.md) в
системный промпт или инструкции агента и подключите источник карт.

## Использование

Попросите агента «помоги разобраться с решением» или «вытяни мне карту про
эту неделю». На первом запросе он проверит, что источник карт подключён,
выберет с вами технику, вытянет карту и поведёт сессию.

## Файлы

- `SKILL.md` - манифест Claude Agent Skills.
- `references/agent-instructions.md` - портативный системный промпт для
  других агентов.
- `references/techniques.md` - три техники с примерами диалогов.
- `references/facilitation-prompts.md` - банк открытых вопросов.
- `references/safety.md` - этика и кризисные линии.
- `scripts/draw.sh` - вытянуть карту через REST из shell.
- `scripts/setup-check.sh` - показать, какие источники карт доступны.

## Безопасность

См. [references/safety.md](references/safety.md). Если вы в кризисе,
обратитесь на линию помощи прямо сейчас: 8-800-2000-122 (Россия), 988
(США) или https://findahelpline.com для других регионов.

## Лицензия и ссылки

MIT для содержимого навыка. Изображения карт несут watermark и поле
license, не распространяйте их за пределами сессии. Условия:
https://makcards.online/terms/. Приватность:
https://makcards.online/privacy/. Канонический сайт -
https://makcards.online.
