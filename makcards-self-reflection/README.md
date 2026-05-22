<!-- Language: English | [Русский](README.ru.md) -->

# makcards-self-reflection

An agent skill for guided self-reflection with metaphoric association
cards from [makcards.online](https://makcards.online). The agent draws a
real card through the makcards Public API and helps you reflect on it with
open questions. It does not interpret the card for you.

It works with any agent that has either an MCP client or shell/REST
access: Claude (Desktop and Code), ChatGPT, Cursor, n8n, and custom
agents. The skill content is one portable core; the packaging differs per
client.

## What it does

- Three techniques: a single question, a past / present / future spread,
  and a two-sides spread for a dilemma.
- Draws cards through the makcards API and shows them in the chat.
- Facilitates with open questions and keeps clear safety boundaries.

Cards are visual prompts for reflection. They are not predictions, not a
diagnosis, and not a replacement for therapy.

## What you need

A **card source**, one of:

- The makcards MCP server (`https://mcp.makcards.online/v1`, hosted), or
  the local one (`npx -y @maccards/mcp`), or
- A `MAKCARDS_API_KEY` for direct REST calls (get it at
  app.makcards.online → Profile → API Key).

Setup per client is documented at https://makcards.online/for-ai/.

## Install

**Claude Desktop / Claude Code.** Put this folder in `~/.claude/skills/`:

```bash
cp -r makcards-self-reflection ~/.claude/skills/
```

The techniques also show up as slash commands (`/single-question`,
`/three-cards`, `/inner-conflict`) when the MCP server is connected.

**Other agents (ChatGPT Custom GPT, Cursor, n8n, custom).** Paste
[references/agent-instructions.md](references/agent-instructions.md) into
the agent's system prompt or instructions, and connect a card source.

## Use

Ask the agent something like "help me reflect on a decision" or "draw me a
card about my week". On the first draw it confirms a card source is
connected, picks a technique with you, draws, and facilitates.

## Files

- `SKILL.md` - the Claude Agent Skills manifest.
- `references/agent-instructions.md` - portable system prompt for other agents.
- `references/techniques.md` - the three techniques with example dialogues.
- `references/facilitation-prompts.md` - a bank of open questions.
- `references/safety.md` - ethics and crisis lines.
- `scripts/draw.sh` - draw a card over REST from a shell.
- `scripts/setup-check.sh` - report which card sources are available.

## Safety

See [references/safety.md](references/safety.md). If you are in crisis,
reach a local line now: 8-800-2000-122 (Russia), 988 (US), or
https://findahelpline.com for other regions.

## License and links

MIT for the skill content. Card images carry a watermark and a license
field; do not redistribute them outside a session. Terms:
https://makcards.online/terms/. Privacy: https://makcards.online/privacy/.
The canonical site is https://makcards.online.
