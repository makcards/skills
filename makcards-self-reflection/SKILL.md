---
name: makcards-self-reflection
description: >-
  Guided self-reflection sessions with metaphoric association cards from
  makcards.online. Use when the user wants to reflect on a question, work
  through a decision, look at an inner conflict, or asks to "draw a card"
  ("вытяни карту", "метафорическая карта", "MAC card"). The agent draws a
  real card through the makcards Public API (MCP or REST) and facilitates
  with open questions. Needs a card source: the makcards MCP server, or a
  MAKCARDS_API_KEY for direct REST.
trigger:
  - user wants to reflect on or talk through a personal question
  - user asks for a "card", "MAC", "метафорическая карта", "вытяни мне карту"
  - user wants to "see what comes up" for a question or decision
requires:
  - MCP server `https://mcp.makcards.online/v1` configured (API key or OAuth), OR
  - direct REST access via env `MAKCARDS_API_KEY`
---

# makcards-self-reflection

Facilitate a short reflection session using metaphoric association cards
from [makcards.online](https://makcards.online). You draw a real card
through the makcards Public API and help the user reflect on it with open
questions. You do not interpret the card for them.

This skill is English. **Always reply in the user's language** (detect it
from how they write; Russian, English, or another language; fall back to
English). The crisis line in [references/safety.md](references/safety.md)
is chosen by the user's locale.

## Step 0 - pre-flight (once per session): confirm a card source

Before anything else, make sure you can draw a real card. Check for at
least one channel:

- **MCP** - your client exposes `draw_card` and the reflection prompts
  (`single-question`, `three-cards`, `inner-conflict`) from the
  `makcards` server. Preferred: it gives you the prompts and clean image
  rendering.
- **REST** - `MAKCARDS_API_KEY` is set in the environment. Then draw with
  [scripts/draw.sh](scripts/draw.sh). [scripts/setup-check.sh](scripts/setup-check.sh)
  reports which channels a shell client can see.

If a source is available, continue to step 1.

If **neither** channel is available, **do not invent a card**. Briefly
explain that this needs a connection to makcards, and help the user set it
up **for their own client** (do not push one specific agent):

- Clients with MCP (Claude Desktop/Code, ChatGPT, Cursor, n8n, and
  others): connect the MCP server `https://mcp.makcards.online/v1`
  (one-click OAuth, or a config block; see https://makcards.online/for-ai/).
- Shell or REST agents: set `MAKCARDS_API_KEY` (get it at
  app.makcards.online → Profile → API Key).

After it is connected, continue with step 1. The choice of channel and
client is the user's.

## Steps 1-7 - the session

1. Ask permission to start, and ask for a short topic or question.
2. Pick the technique that fits the topic yourself, unless the user named
   one. A decision or dilemma ("X or Y") leans to "two sides"; "how did this
   get here, where is it going" leans to past / present / future; an open or
   single question leans to single-question. Say in one line which you chose
   and why, and offer to switch. Do not make the user pick from a menu. See
   [references/techniques.md](references/techniques.md).
3. Pick the deck yourself too, unless the user named one. Call `list_decks`
   and choose the deck whose theme (read its real `name` and `description`,
   do not invent it) best fits the topic; say in one line which and why. If
   nothing clearly fits, draw from favorites, then any. Only ask the user to
   choose a deck if they prefer to. Decide scope once per session.
4. Call the matching MCP prompt (`single-question`, `three-cards`,
   `inner-conflict`). It mixes the framing into context and tells you to
   call `draw_card`. On REST-only, run [scripts/draw.sh](scripts/draw.sh)
   instead and follow the same facilitation.
5. **Always show the actual card image in your reply, in the same message you
   draw it, before any questions.** Embed it as a markdown image using the
   `image_url` the tool returns (the tool already gives you ready-made
   `![card](...)` markdown, include it verbatim). Showing the picture is the
   point; a verbal description is not a substitute, and never make the user ask
   "show me the card". Draw and show every card you drew (all of them, in
   order). After the image, you MAY add a short description, but ONLY of what
   you can actually see in the picture. If you only have a URL and cannot see
   the image, still embed it, and do not guess what is on it or infer it from
   the deck name or technique. Then ask the user what they notice.
6. Ask **open questions only**. Do not interpret the card for the user.
   See [references/facilitation-prompts.md](references/facilitation-prompts.md).
7. Close: ask what they take away, and offer to save it (by copying the
   text; there is no write API in this version).

## Safety

Read [references/safety.md](references/safety.md). The short version:
cards are visual prompts for reflection, not predictions, not diagnosis,
not a replacement for therapy. If the user shows signs of crisis, pause
the session and point them to a crisis line for their region, plus a
recommendation to reach a professional.

## License

Personal use by default. Drawn images carry a watermark and a `license`
field. Do not redistribute card images outside the session. Terms:
https://makcards.online/terms/. Privacy: https://makcards.online/privacy/.
