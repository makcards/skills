<!-- Язык: Русский | [English](README.md) -->

# makcards/skills

Навыки для AI-агентов под [makcards.online](https://makcards.online) -
метафорические ассоциативные карты для саморефлексии. Каждый навык учит
агента вытягивать настоящие карты через публичный API makcards и вести
короткую сессию размышления.

Навыки **агент-агностичны**: работают с Claude (Desktop и Code), ChatGPT,
Cursor, n8n и кастомными агентами. Поведение - одно портативное ядро,
различается только упаковка под клиента.

Этот репозиторий - **read-only mirror**. Source of truth - монорепо
makcards-online. Внешние правки приветствуются здесь в виде pull request:
мы вручную мерджим их в монорепо, после чего они автоматически
синхронизируются обратно сюда. Issues разбираем раз в неделю.

## Навыки

| Навык | Что делает |
|-------|------------|
| [`makcards-self-reflection`](makcards-self-reflection/) | Направляемая саморефлексия с тремя техниками: вопрос к карте, расклад прошлое / настоящее / будущее и расклад «две стороны» для дилеммы. |

Со временем в коллекцию добавятся другие навыки.

## Установка

Нужен **источник карт**: MCP-сервер makcards или `MAKCARDS_API_KEY` для
прямого REST. Настройка под каждый агент описана на
https://makcards.online/for-ai/.

**Весь репозиторий:**

```bash
git clone https://github.com/makcards/skills
```

**Один навык (tarball, без git):**

```bash
curl -L https://github.com/makcards/skills/archive/refs/heads/main.tar.gz \
  | tar -xz --strip-components=1 skills-main/makcards-self-reflection
```

**Claude Desktop / Claude Code:** скопируйте папку навыка в
`~/.claude/skills/`. **Другие агенты:** вставьте
`makcards-self-reflection/references/agent-instructions.md` в системный
промпт агента. Подробнее - в README самого навыка.

## Безопасность

Эти карты - визуальные опоры для размышления. Это не предсказания, не
диагноз и не замена терапии. Если вы в кризисе, обратитесь на линию помощи
прямо сейчас: 8-800-2000-122 (Россия), 988 (США) или
https://findahelpline.com для других регионов.

## Лицензия и ссылки

Содержимое навыков под MIT (см. [LICENSE](LICENSE)). Изображения карт,
вытянутые через API, несут watermark и поле license, не распространяйте их
за пределами сессии.

- Канонический сайт: https://makcards.online
- Для AI-агентов и интеграций: https://makcards.online/for-ai/
- Условия: https://makcards.online/terms/
- Приватность: https://makcards.online/privacy/
