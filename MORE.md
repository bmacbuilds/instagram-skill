# Instagram

**Fourteen commands that run your Instagram account with you: today's round on one page, reels with a scored hook and a timed beat sheet, what is working in your niche, captions, carousels, stories, your profile, your week, comments, replies and DMs. It writes; you post.** Free and open source, for Claude and ChatGPT. Version 1.7.0.

No sign-up, no install and nothing sent to us.

`/instagram` is the whole skill, so you don't need to remember the commands. Each command also works on its own, and
the table links each one's own instructions.

<!-- directory:start (written by scripts/sync.py) -->
| What it does | Ask for | Command | Its instructions |
| --- | --- | --- | --- |
| **Run today's Instagram round** | Today's Instagram round | `/instagram-today` | [today](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-today/SKILL.md) |
| **Write a reel** | Write a reel from my idea | `/instagram-reel` | [reel](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-reel/SKILL.md) |
| **Find what is working in my niche** | Find the reels working in my niche | `/instagram-viral` | [viral](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-viral/SKILL.md) |
| **Write the caption** | Write the caption for my post | `/instagram-caption` | [caption](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-caption/SKILL.md) |
| **Build a carousel** | Turn this into a carousel | `/instagram-carousel` | [carousel](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-carousel/SKILL.md) |
| **Write today's stories** | Plan my stories for today | `/instagram-story` | [story](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-story/SKILL.md) |
| **Score and fix my profile** | Score and fix my profile | `/instagram-profile` | [profile](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-profile/SKILL.md) |
| **Plan my week** | Plan my week on Instagram | `/instagram-plan` | [plan](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-plan/SKILL.md) |
| **Clean up a draft** | Clean up this draft before it goes out | `/instagram-cleanup` | [cleanup](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-cleanup/SKILL.md) |
| **Comment on someone's post** | Write a comment on this post | `/instagram-comment` | [comment](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-comment/SKILL.md) |
| **Reply to my comments** | Reply to the comments on my post | `/instagram-reply` | [reply](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-reply/SKILL.md) |
| **Write a DM** | Write the DM to send | `/instagram-dm` | [dm](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-dm/SKILL.md) |
| **Turn one long piece into a week of posts** | Turn my video or post into a week of reels | `/instagram-repurpose` | [repurpose](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-repurpose/SKILL.md) |
| **Read what worked** | Tell me what worked in my posts | `/instagram-audit` | [audit](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/instagram-audit/SKILL.md) |
<!-- directory:end -->

## Install, update and remove

To start without installing, you can share the link with Claude or ChatGPT: that way is tried in each on the day this
release is published. Install Instagram to have `/instagram` ready in Claude Code, or keep it in the Claude app.

To hear about new versions, choose **Watch**, then **Custom**, then **Releases** at the top of
[the repository](https://github.com/bmacbuilds/instagram-skill). A star helps other people find it.

<details>
<summary><b>Claude Code plugin</b></summary>

Type these two lines in Claude Code:

```text
/plugin marketplace add bmacbuilds/instagram-skill
/plugin install instagram@instagram-skill
```

Then type `/instagram`. If another skill already uses that name, type `/instagram:instagram` instead.

**Update:** `claude plugin update instagram@instagram-skill`. **Remove:**
`claude plugin uninstall instagram@instagram-skill`. Nothing you made with it is ever touched.

</details>

<details>
<summary><b>Install script (Mac, Linux, Windows)</b></summary>

**Mac or Linux.** Paste this into Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/instagram-skill/v1.7.0/install.sh | bash
```

**Windows.** Paste this into PowerShell:

```powershell
irm https://raw.githubusercontent.com/bmacbuilds/instagram-skill/v1.7.0/install.ps1 -OutFile "$env:TEMP\instagram-install.ps1"; powershell -ExecutionPolicy Bypass -File "$env:TEMP\instagram-install.ps1"
```

You can read the [Mac and Linux installer](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/install.sh) or the
[Windows installer](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/install.ps1) first. Each adds Instagram's own folders to
your Claude Code skills and changes nothing else, and never replaces a skill that is not Instagram without asking you.

Then open Claude Code and type `/instagram`.

**Update** to this version, 1.7.0 (Mac or Linux):

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/instagram-skill/v1.7.0/install.sh | bash -s -- --update
```

On Windows, add ` -Update` to the end of the Windows install line.

**Another skill already uses `/instagram`?** Install Instagram as `/bmac-instagram` instead:

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/instagram-skill/v1.7.0/install.sh | bash -s -- --name bmac-instagram
```

On Windows, add ` -Name bmac-instagram` to the end of the Windows install line.

**Remove it.** Nothing you made with it is ever touched.

```bash
curl -fsSL https://raw.githubusercontent.com/bmacbuilds/instagram-skill/v1.7.0/uninstall.sh | bash
```

On Windows, run [uninstall.ps1](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/uninstall.ps1) the same way as the installer.

</details>

<details>
<summary><b>Copy the folders</b></summary>

```bash
git clone https://github.com/bmacbuilds/instagram-skill.git
mkdir -p ~/.claude/skills && cp -R instagram-skill/instagram instagram-skill/instagram-* ~/.claude/skills/
```

To use it in one project only, copy the same folders into that project's `.claude/skills/` folder instead.

**Update:** copy them again from the newest release. **Remove:** delete the `instagram` folders.

</details>

<details>
<summary><b>Keep it in the Claude app</b></summary>

Claude can't save a skill to your account by itself, so you add it once:

1. Download [instagram.zip](https://github.com/bmacbuilds/instagram-skill/releases/download/v1.7.0/instagram.zip).
2. In Claude, open **Customize → Skills → Upload** and choose that file.

On a phone, you can instead start a new chat, paste that link, say "Download this and install it as a skill",
then tap Save. It does not update itself: to update it, do the same with the newest instagram.zip. To remove it,
delete it in Claude's skill settings.

</details>

<details>
<summary><b>Keep it in ChatGPT</b></summary>

On a ChatGPT Business, Enterprise, Healthcare or Edu plan, ChatGPT takes the same instagram.zip: open **Plugins**, the
**Skills** tab, then **Add → Upload from your computer**, and choose the file. ChatGPT checks it first; most skills
are ready right away. OpenAI does not offer skill uploads on Free, Plus or Pro yet ([OpenAI's page](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)): there,
paste this page's link into a new chat whenever you want Instagram.

</details>

## The rules it follows

- **It never posts.** It writes; you post, comment, reply and send every word yourself.
- It never logs into Instagram for you and never asks for your password.
- It never automates comments, replies or DMs, and never scrapes. When it looks at reels for you, it reads a few
  dozen, at a person's pace, in a browser you are already logged into, or from what you paste.
- It never makes up a number, a client or a result. Where it needs one you have not given, it leaves
  `{{your number}}` and says so.
- It copies a formula, never a video.
- It asks before it installs anything, and says what and where.
- It stops only what it started.
- You create every account and key. It never types a password or a card.

## What it runs, sends and fetches

- **Runs:** in Claude Code, your AI runs the skill's five small Python 3 helpers on the computer it works on: the hook
  scorer, the beat timer, the caption checker, the swipe file builder and the cleanup. They need nothing installed
  but Python 3. In a chat app that cannot run code, your AI does the same checks by hand and says so.
- **Keeps:** your voice profile, swipe file, weekly plan and log, as four small files in `~/.claude/instagram/` on
  your computer, or in your chat where there are no files.
- **Sends:** nothing to us. Instagram has no server, no account, no analytics and no tracking. What you type goes only
  to the AI app you use, as it always does.
- **Fetches:** when you start it from the link, your AI app opens this repository's files on GitHub. The
  install script downloads the release from GitHub. The skill's own helper scripts make no network
  requests. `/instagram-viral` looks at public reels only when you ask, in a browser your AI already has.

## Free and open source

Built by **[Brian MacDonald](https://github.com/bmacbuilds)**. [MIT license](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/LICENSE) · [Third-party notices](https://github.com/bmacbuilds/instagram-skill/blob/v1.7.0/NOTICE)

Instagram is free. Any usage limits or plan requirements are those of the AI app you use. This project is not
affiliated with Anthropic or OpenAI; Claude and ChatGPT are trademarks of their owners.

## More free skills

The same author's other free skills, each in its own repository, for Claude and ChatGPT unless it says otherwise.

- **[App Cloning](https://github.com/bmacbuilds/app-cloning-skill)**: Turns an idea, an app you like, or screenshots into a working, tested first version.
- **[Builder](https://github.com/bmacbuilds/builder-skill)**: Builds an AI agent for a real business, right in your Claude chat, tested on the business's own example.
- **[Closer](https://github.com/bmacbuilds/closer-skill)**: Runs a small sales team: leads from public listings, cold email drafted for your yes, follow-ups, proposals and the forecast.
- **[Founder](https://github.com/bmacbuilds/founder-skill)**: Tests a business before you launch it: a board, simulated buyers, pricing, a CFO and a business plan with a verdict.
- **[Funder](https://github.com/bmacbuilds/funder-skill)**: Takes a startup from idea to a funded round: market size, the model, the plan and deck, and investors ranked by fit.
- **[LinkedIn](https://github.com/bmacbuilds/linkedin-skill)**: Runs your LinkedIn with you: posts in your own voice, comments, replies, your profile, carousels and DMs.
- **[Owner](https://github.com/bmacbuilds/owner-skill)**: Helps run a small business: cash and payroll, bills, invoices, the month-end close, leads, contracts and hiring; nothing sent without your yes.
- **[Reel Editor](https://github.com/bmacbuilds/reel-editor-skill)**: Turns a video of yourself talking into a finished vertical reel, with captions in your own words.
- **[Trader](https://github.com/bmacbuilds/trader-skill)**: Trading research and hypothetical planning in Claude Code, with paper orders only, never live. Not investment advice.
- **[YouTube](https://github.com/bmacbuilds/youtube-skill)**: Runs your channel with you: scripts with a scored hook, the title and thumbnail, an edit list, Shorts and chapters.
