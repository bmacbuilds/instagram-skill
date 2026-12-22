---
title: write the caption
ask: Write the caption for my post
description: >-
  Write the Instagram caption - the line that survives the "... more" cut, the body, the single ask, the search terms
  and the three hashtags - and lint it before it goes out. Use when the user says "write the caption", "caption this",
  "what do I put in the description", has a reel or a carousel ready and needs the text, or asks about hashtags.
---

# Write the caption

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/instagram-skill

One tool lives in this folder and it runs:

```bash
python3 caption.py caption.txt
python3 caption.py caption.txt --keywords "client proposals,agency pricing"
```

**If you cannot run code here,** do the tool's checks by hand: count the first 125 characters, show them as the
feed would, and say the count is by hand. Then its eight checks: 2,200 characters or fewer; the first line is not
blank, a hashtag or a mention; a figure or a name in the first 125 characters; five hashtags or fewer, none of them
generic (`#viral`, `#fyp`, `#explore`, `#reels`, `#love`); no hashtag in the first 125 characters; no link; exactly
one ask; no more than 4 emoji in any 100 characters. With search terms from them, a ninth: each term is in the
caption. Fix what fails, then name any check that still fails. The caption is in the reply: write no file for a
tool that will not run. The receipt's last line reads
`linter:     by hand, 8 of 8 checks, not by the tool`, never the tool's READY, REVIEW or FIX.

It prints the caption the way the feed prints it: the first 125 characters in a
box, everything else behind the tap. Read that box before you read anything
else you wrote.

## First, decide which job this caption has

This is the decision that ruins captions when it is skipped.

**Job A: the video already hooked them.** A Reel carries its own hook in the
first two seconds, spoken and on screen. The caption is not a second hook and
competing with the video is how you lose both. Its job is the ask, the context
that makes the ask make sense, and the words people search.

**Job B: the caption is the content.** A photo, a single image, a carousel
cover that opens a loop. Here line one is the hook and it works exactly like a
Reel hook: concrete, short, and cut off at a cliff rather than mid-clause.

Ask which one you are writing. If the user has a Reel with a strong hook,
write A and say why.

## How people order, asked once

When they sell something, the caption ends on how people order from them, and that line is the caption's one ask.
Look for it first, as the main page's rule on their own facts says: this conversation, their notes, `voice.md`.
If it is in none of them, ask once before you draft, and ask nothing else in that message: "How do people order
from you: a DM, a call or text, a link in your bio, or in person?" Keep their answer with their facts in
`voice.md`, so no later caption or DM asks again. The last line above the hashtags says it in their own words:
they said "ppl text me the date they need", so it reads "To order, text me the date you need." Line 1 is then
never a second ask: in Job A it is the one true thing the reel is about. If they do not sell, or want no order
line, leave it out and never ask again.

## The shape

```
Line 1      125 characters of visible space. Job A: the ask, plainly, or,
            when the caption ends on how to order, the one true thing.
            Job B: the hook.
            Never a greeting, never a hashtag, never an emoji as the first
            character.
Body        short paragraphs, one line of white space between each. Two to six
            of them. This is where the search terms live.
The ask     one. When they sell something, how to order, as the last
            line. Otherwise comment a keyword, save it, or DM. One.
Hashtags    up to five, on their own line at the bottom, or none.
```

Limit is 2,200 characters and almost nothing needs 2,200. A caption that earns
the tap and then delivers 600 characters beats one that delivers 1,800.

## Hashtags, honestly

Hashtags are not a reach lever any more, and the platform has now said so with
a product change. **Instagram capped hashtags at five per post on 18 December
2025**, down from thirty, telling creators that "using fewer (up to 5) more
targeted hashtags, rather than many generic ones" performs better. Adam Mosseri
had already said in February 2025 that hashtags do not work to increase reach
and are a label, not a distribution lever.

So: up to five, specific, as topic labels. If the user has a block of twenty
saved in their notes app, that block is now dead weight and the linter will
fail it.

`#viral`, `#fyp`, `#explorepage`, `#foryou` describe nothing. Cut them.

## Search terms matter more than hashtags now

Instagram search reads the caption text. So the phrase the user wants to be
found for goes in the caption as a phrase a human would type, in a sentence
that reads normally. "Client proposals" as words in line three, not
"#clientproposals" in a block at the bottom.

Ask for two or three of those terms, then pass them to the linter:

```bash
python3 caption.py draft.txt --keywords "client proposals,agency pricing"
```

## Rules

- **No link in the caption.** Captions are not clickable. A URL in the body is
  dead text that says "I do not use this platform". Bio or DM.
- **One ask.** Two asks is the same as none. `caption.py` counts them.
- **The keyword ask needs a keyword people can type.** One word, no spaces, no
  emoji, and say it out loud in the video too. `Comment CONTRACT` works.
  `Comment "the contract guide"` does not.
- **Write the first comment separately** if there is a link. Say so in the
  receipt.
- **Emoji as punctuation, not decoration.** The linter flags anything over
  4 per 100 characters.
- **Alt text is worth 20 seconds.** For carousels and photos, write it. It is
  read by screen readers and by Instagram.

## The loop

1. Decide Job A or Job B and say which.
2. Draft it.
3. Run `/instagram-cleanup` on it. Captions are short, so slop is louder here than
   anywhere else in the pack.
4. Run `caption.py` with the user's search terms. Fix every FAIL. Decide on
   every WARN out loud rather than silently.
5. Print the copy-ready block, then the receipt:

```
CAPTION READY
job:        A - the reel carries the hook
visible:    118 of 125 characters used before the cut
ask:        one, comment CONTRACT
hashtags:   3
search:     "client proposals" in line 3, "agency pricing" in line 5
linter:     READY
```

Nothing is posted. The user pastes it.
