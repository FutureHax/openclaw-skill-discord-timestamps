# openclaw-skill-discord-timestamps

An [OpenClaw](https://clawd.bot) agent skill that converts any date, time, or timestamp into [Discord's dynamic timestamp format](https://discord.com/developers/docs/reference#message-formatting-timestamp-styles). Every timestamp renders natively in each user's local timezone — no more "what timezone is that?" confusion.

## What it does

When this skill is active, the agent will automatically format all dates and times using Discord's `<t:UNIX:STYLE>` syntax. Every timestamp includes:

- **Full Date/Time** (`<t:UNIX:F>`) — e.g., *Saturday, February 15, 2026 6:00 PM*
- **Relative Time** (`<t:UNIX:R>`) — e.g., *in 3 days*

Combined format: `<t:1771117200:F> (<t:1771117200:R>)`

## Installation

### Via scp (manual)

Copy the skill to the OpenClaw skills directory:

```bash
# Shared (all agents)
scp -r discord-timestamps your-vps:~/.openclaw/skills/discord-timestamps

# Per-agent (e.g., zordon only)
scp -r discord-timestamps your-vps:~/.openclaw/workspaces/zordon/skills/discord-timestamps
```

Restart the gateway after installing:

```bash
openclaw gateway restart
```

### Verify installation

```bash
openclaw skills list | grep discord-timestamps
```

Should show `✓ ready`.

## Skill contents

```
discord-timestamps/
├── SKILL.md           # Skill definition and agent instructions
├── README.md          # This file
└── tools/
    └── convert.sh     # Date-to-Discord-timestamp converter
```

## Tool usage

The `convert.sh` tool accepts flexible date input and returns all Discord timestamp formats as JSON:

```bash
bash tools/convert.sh "2026-02-15 18:00:00 EST"
```

Output:

```json
{
  "unix": 1771117200,
  "iso": "2026-02-15T23:00:00Z",
  "human": "Saturday, February 15, 2026 06:00 PM EST",
  "full": "<t:1771117200:F>",
  "relative": "<t:1771117200:R>",
  "recommended": "<t:1771117200:F> (<t:1771117200:R>)"
}
```

### Accepted input formats

| Format | Example |
|--------|---------|
| ISO 8601 | `2026-02-15T18:00:00-05:00` |
| Natural language | `next Thursday at 6pm` |
| Relative | `+2 hours`, `tomorrow 3pm` |
| Unix timestamp | `1771117200` |
| Date only | `2026-03-01` |

## Discord timestamp styles

| Style | Syntax | Example |
|-------|--------|---------|
| Short Time | `<t:UNIX:t>` | 4:20 PM |
| Long Time | `<t:UNIX:T>` | 4:20:30 PM |
| Short Date | `<t:UNIX:d>` | 02/20/2026 |
| Long Date | `<t:UNIX:D>` | February 20, 2026 |
| Short Date/Time | `<t:UNIX:f>` | February 20, 2026 4:20 PM |
| **Long Date/Time** | **`<t:UNIX:F>`** | **Friday, February 20, 2026 4:20 PM** |
| **Relative** | **`<t:UNIX:R>`** | **in 8 days** |

## Requirements

- GNU `date` (standard on Linux, available via coreutils on macOS)
- `bash` 4+

## License

MIT
