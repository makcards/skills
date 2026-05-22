<!-- Language: English | [Русский](README.ru.md) -->

# makcards/skills

Agent skills for [makcards.online](https://makcards.online) — metaphoric
association cards for self-reflection. Each skill teaches an AI agent to
draw real cards through the makcards Public API and facilitate a short
reflection session.

The skills are **agent-agnostic**: they work with Claude (Desktop and
Code), ChatGPT, Cursor, n8n, and custom agents. The behavior is one
portable core; the packaging differs per client.

This repository is a **read-only mirror**. The source of truth is the
makcards-online monorepo. External contributions are welcome here as pull
requests; we merge them back into the monorepo by hand, and they sync
forward to this repo automatically. Issues are triaged weekly.

## Skills

| Skill | What it does |
|-------|--------------|
| [`makcards-self-reflection`](makcards-self-reflection/) | Guided self-reflection with three card techniques: a single question, a past / present / future spread, and a two-sides spread for a dilemma. |

More skills will join this collection over time.

## Install

You need a **card source**: the makcards MCP server, or a
`MAKCARDS_API_KEY` for direct REST. Setup per agent is documented at
https://makcards.online/for-ai/.

**Whole repo:**

```bash
git clone https://github.com/makcards/skills
```

**One skill (tarball, no git):**

```bash
curl -L https://github.com/makcards/skills/archive/refs/heads/main.tar.gz \
  | tar -xz --strip-components=1 skills-main/makcards-self-reflection
```

**Claude Desktop / Claude Code:** copy the skill folder into
`~/.claude/skills/`. **Other agents:** paste
`makcards-self-reflection/references/agent-instructions.md` into the
agent's system prompt. See the skill's own README for details.

## Safety

These cards are visual prompts for reflection. They are not predictions,
not a diagnosis, and not a replacement for therapy. If you are in crisis,
reach a local line now: 8-800-2000-122 (Russia), 988 (US), or
https://findahelpline.com for other regions.

## License and links

Skill content is MIT (see [LICENSE](LICENSE)). Card images drawn through
the API carry a watermark and a license field; do not redistribute them
outside a session.

- Canonical site: https://makcards.online
- For AI agents and integrations: https://makcards.online/for-ai/
- Terms: https://makcards.online/terms/
- Privacy: https://makcards.online/privacy/
