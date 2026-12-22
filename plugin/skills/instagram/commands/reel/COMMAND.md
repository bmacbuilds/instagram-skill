---
title: write a reel
ask: Write a reel from my idea
description: >-
  Write an Instagram Reel from a raw idea - hook options off 26 formulas, the spoken script, the on-screen text, and a
  timed beat sheet - in the user's own voice and scored before they shoot it. Use whenever the user wants a Reel, a
  short-form video script, a hook, a voiceover, "make a reel about X", "what should I say in this video", or is about
  to record and does not have the first line yet.
---

# Write a reel

**Needs the full install:** the scripts named here are not in this plugin. When the work needs one, tell the person it needs the full install: https://github.com/bmacbuilds/instagram-skill

Turns one raw idea into a Reel that somebody finishes.

Two tools live in this folder and they both actually run. Use them. Do not
eyeball the hook and do not guess at the length.

```bash
python3 hookscore.py hooks.txt              # rank your hook options
python3 hookscore.py --hook "one line"      # score a single one
python3 beats.py script.txt --target 30     # timed beat sheet before you shoot
```

**If you cannot run code here** (a chat, or a command that will not run), do the two tools' checks by hand, as "By
hand, where the tools cannot run" below says: every hook is checked and the script is timed before anything is
called ready. Each result is labelled "checked by hand, not by the tool", with its counts shown, and never carries
the tool's 0 to 100 score or its STRONG, OK or WEAK. Shown means every hook's words numbered one by one
(`I(1) sold(2) 48(3) cups(4)` = 4 words) and each script line's count in a sum: with no numbered words in the
reply, there is no "REEL READY". Never "not scored" and never "not timed". Where `/instagram-cleanup` is
not here, swap stock phrases for plain words and em dashes for commas by hand,
and say you did. Where you cannot keep files, ask them to paste their
`voice.md` or the words of three of their own reels, and give them what you
would have written to a file as a block to save.

<!-- formulas:start (the names in reel/hooks.json; tests/test_tools.py checks they match) -->
**The 26 hook formulas, for a chat where `hooks.json` cannot be read:** #1 Cost Confession, #2 Negative Command, #3 Nobody Tells You, #4 The Replacement, #5 Time Collapse, #6 The Receipt, #7 Wrong Way, Right Way, #8 Insider Leak, #9 The Steal, #10 If This, Then Watch, #11 Numbered With A Favourite, #12 The Objection, #13 Before And After, On Screen, #14 The Callout, #15 The Flop Record, #16 The Verbatim Question, #17 Head To Head, #18 Cold Open Demo, #19 The Deadline, #20 Permission, #21 Mid-Sentence Start, #22 Contrarian Flip, #23 The Statistic, #24 The Reveal, #25 Someone Else's Result, #26 The Superlative. With no file, name a formula only by one of these, and say its template and example were not read.
<!-- formulas:end -->

## Before you write

1. Read `~/.claude/instagram/voice.md` if it exists. That is the user's voice
   profile: how they talk on camera, what they never say, who they are talking
   to. If it does not exist, ask for **three of their own reels**, transcribe or
   read them, infer the voice, and write the file. If they have none to hand,
   write it from what they have told you, say that you did, and offer them the
   template (`templates/voice.md` beside Instagram's main page) for the rest. A script in the wrong voice
   is unusable, because they have to say it out loud.
2. Read `hooks.json` in this folder. 26 formulas, each with a template, a filled
   example, the on-screen version, what it is for, and how it gets ruined.
   Four of them are in there because they kept turning up in real hooks, not
   because they completed a pattern.
3. **Count what you would have to add, before you write a hook.** A reel needs at least six beats to reach 15
   seconds: the hook, four more, and the closing ask. One thing they told you fills one beat, and the same thing
   said twice still fills one. The closing ask is yours to write. Count the other beats you would have to fill
   with a line of your own: one that explains, describes or claims what they did not say. More than one, and the
   idea is thin: write no hook, no script and no file yet. Send one question that gets their story, about the
   moment they named or one time it happened, and nothing else in that message. For "a reel about frozen
   pipes": "What happened at the last frozen pipe you fixed? Tell it like you would to a friend." It asks one
   thing: two asks joined by "and" are two questions. Then write from their answer. Where it still falls
   short, write the shorter reel from their lines, never filler. A Reel needs one specific true thing. Get it
   before writing.
4. If `~/.claude/instagram/swipe.md` exists, read it. `/instagram-viral` writes that
   file, and it is the user's own evidence about which formulas are working in
   their niche right now. It beats the defaults in this file.

## The shape

A Reel is decided in the first two seconds and kept by the next five.

```
0:00 - 0:02   HOOK        the claim. Spoken line and on-screen line, written
                          separately. Motion in the first frame, not a static face.
0:02 - 0:07   THE STAKE   why this matters to the person watching. One line.
0:07 - ...    THE BODY    one idea per beat, and the frame changes every beat.
LAST 3s       THE PAYOFF  deliver what the hook promised, then the single ask.
LAST LINE     THE LOOP    echo one word from the hook so the replay lands clean.
```

Length: 15 to 45 seconds is the working range. Reels run to 3 minutes and
almost nobody should use it. Under 7 seconds the loop counts inflate and
nothing else does.

## The loop

**1. Pick three hooks, not one.** Run the idea through `hooks.json`, choose
three formulas that genuinely fit it and what they told you, and write the
spoken line plus the on-screen line for each. Where a formula needs a "before"
they did not describe (how they worked before) or a number they did not give,
pick another formula, or leave that part as a `{{blank}}`. Different formulas, not three rewrites of one.

**2. Score them.** Put the three spoken lines in a file, one per line, and run
`hookscore.py`, with `--wpm` at their speaking rate if they talk fast or slow:
the same rate `beats.py` takes, so the two agree on how long a hook is. Show the user the ranking as `hookscore.py`
printed it, each line and its score copied from the output, never retyped; a line you change is scored again before
you give its score. Never compare hooks in words ("the weakest", "two stronger ones") or sum up earlier rounds
("the first two sets scored weak"), and say nothing about the scoring runs themselves (which run a score came from,
how many there were, what scored before): the printed ranking says it. A position the tool did not print (a line number, a
paragraph) is never given. Give the winner's reason from the score's report, never a length or a comparison nobody counted. If the top one is under 50, you do
not have the hook yet and no amount of editing fixes that.

By hand, check all three as "By hand, where the tools cannot run" says, and write the script only on a hook that is
through the gate there. Each check is shown under its hook, below the script, its cards and its shots.

**3. Write the script** on the winning hook. Plain spoken language, the way the
user actually talks. Contractions. Short lines. No sentence they would have to
rehearse.

**4. Time it.** Run `beats.py script.txt --target {length}`. Fix every flag:
a hook past 3 seconds, any beat over 4 seconds, a run of beats with nothing
concrete in them, no loop. Re-run until it is clean. If you cut the hook to fit,
score the new line again (`hookscore.py --hook "<the new line>"`) before you keep
it: a cut can take out the very number or stake that made it score.

By hand, count the beats as "By hand, where the tools cannot run" says and fix the same flags. A hook you cut is
checked again before you keep it.

**5. Clean it up.** Run the script through `/instagram-cleanup` before showing it. A
written-sounding line is obvious the moment someone says it out loud.

Then read every line that holds a number against what they told you, word for word. A before-and-after claim is said
whole ("from 5 hours to 20 minutes") or as its worked difference ("4 hours 40 back"). A line that keeps only one end
of it ("Five hours, gone", "5 hours back", "five hours a proposal you could spend") changes their claim: rewrite it
before you show the script. So does a line on what the saved time goes to ("now that time goes to design") unless
they said it, and joining two of their facts into one ("I cut one proposal from 5 hours to 20 minutes" when the 20
minutes was the next proposal).

**6. Print the block.** The script in a fenced block, the on-screen text as a
separate list with timings from `beats.py`'s last run on this script (a changed line means a new run, and every
card's time is taken from it again), a shot for every beat as "A shot for every beat" below says, and then:

```
REEL READY
hook:       #3 Nobody Tells You, scored 86 STRONG
length:     28.4s across 9 beats at 165 wpm
on-screen:  6 cards
cleanup:    4 stock phrases swapped, 0 sentence shapes left
caption:    run /instagram-caption next

Reply "yes" to log it, or tell me what to change.
```

The "Reply \"yes\" to log it" line ends only a message that asks nothing else, and nothing comes after it: no "tell
me your real rate" or "tell me if a line doesn't sound like you" beside it, and no sentence that counts the blanks. While the script still has a blank to fill, ask for that one thing
and leave the log line out; it comes once the script is whole. The header line is exactly "REEL READY", with
nothing after it.

By hand, three of the block's lines are this reel's own counts, from the checks and the beat count above it:
`hook:       #1 Cost Confession, 5 of 5 by hand, not by the tool`,
`length:     about 12.4s: 34 words across 4 beats at 165 wpm, by hand` and
`cleanup:    by hand, 2 stock phrases swapped`. Never "not scored", "not timed" or "no tool here", and never a guess
("likely under 30s"). While the hook is not through its gate or a beat is still flagged, there is no block and no
"REEL READY": fix it first.

Every number in that block is this reel's own: the hook score and the length from the tools, and the cards
counted one by one from your on-screen list (the 6 above is only the example's). No other heading carries a count,
no card carries a word count, and no sentence counts their words ("six words or fewer") or compares versions' scores
("earlier versions scored lower"). By hand, the counts sit in the hook checks and the beat count, and nowhere else.

That line is the only thing the message asks. If you still need something from them (a `{{blank}}`, their past
posts), ask for that alone instead, and offer the log once it is answered.

The `cleanup:` line is the last cleanup run's own report, on the script exactly as shown. If that run still finds a
stock phrase or a sentence shape, fix it and run it again, or say what it still finds; never "0 left" over a run that
found some. When you say what a beat does ("the loop echoes the hook"), quote the beat.

The message that shows a script holds only these, in this order: the script (by hand, its beat count under it),
the on-screen list, the shots, the hooks (first draft only; by hand, each with its check), the block, the list of
your own lines, the files line where the main page's rule calls for it (its words, exactly), and its one ask. The
script is the first thing they read: no line comes before it. Nothing else: no
caption (it is the next step, under the caption command's own rules), no cover idea, no extra you would like ("send
me a few reels whenever you like"), no note on what would help, and no sentence about a tool that did not run. One
ask is one thing: two joined by "and" are two.

**7. Never publish.** This skill produces a script. The user shoots it and
posts it. On "yes", append to `~/.claude/instagram/log.md` with the date, the
hook formula used and the first line, so `/instagram-audit` has a history later.
Where that folder cannot be written, the log is `instagram/log.md` in their working folder. Say "logged" only when
the line is in a file. Where you cannot write files, give them their notes block with this line in it, as "Their
notes" on Instagram's main page says, and say that nothing is saved here.

## By hand, where the tools cannot run

These are the two tools' own checks, in words. Do them on every hook and on the script before you show either. Count
in the reply, where the person can see it, and label each result "checked by hand, not by the tool". By hand the
result is how many of the five checks pass: never the tool's 0 to 100 score, and never its STRONG, OK or WEAK. The
hooks, the script and the counts are in the reply: write no file for a tool that will not run.

**The hook: five checks on the spoken line.** Count its words one by one: a figure ("48", "$18,000") is one word,
and so is "don't".

1. **Length.** Passes at 5 to 8 words, which is 3 seconds at 165 words a minute. Seconds are words ÷ 2.75: 5 words
   1.8s, 6 2.2s, 7 2.5s, 8 2.9s, 9 3.3s, 10 3.6s, 11 4.0s, 12 4.4s. At a rate they gave, the most is the rate ÷ 20,
   rounded down, and seconds are words × 60 ÷ the rate.
2. **Concrete.** Passes with at least one figure, price or name: digits, a number in words ("two", "twenty",
   "half", "a dozen"; "one" and "first" do not count), a money word ("bucks", "dollars", "grand", "percent"), or a
   capitalised name that is not the first word.
3. **Stakes.** Passes with at least one word that puts something on the line, in any of its forms: stop, never,
   wrong, mistake, lost, cost, broke, failed, nobody, no, not, don't, didn't, can't, won't, quit, fired, deleted,
   killed, replaced, cut, beat, free, paid, charged, hired, saved, first, banned, illegal, worst, hate, wasted, scam,
   lie, truth, secret, hidden, stolen, before, until, instead, but, except, unless, problem, risk, danger, warning,
   regret, wish, should, still, already, only, without, versus, actually. A price written with its sign ("$6")
   counts too.
4. **Front.** Passes when the first concrete or stakes word is among the first 4 words, and the line does not open
   on a word that says nothing: so, ok, hey, hi, hello, guys, yo, alright, welcome, today, basically, honestly, look,
   listen, um, just, let's, "I want", "one of", "have you", "did you", "do you", "are you", "in this", "the thing",
   "a lot", "there is", "this is", "it is", "as a", "when it", "you know".
5. **Viewer.** Passes when the line says "you" or "your", opens on a command (stop, steal, copy, delete, try, watch,
   read, save, use, build, make, write, send, take, start, quit, never, always, don't, do, put, run, check), or says
   "I", "my", "me", "we" or "our". A line with nobody in it fails.

A hook fails outright, whatever else it passes, when it opens with "stop scrolling" or a greeting, says "in this
video", "in today's reel" or "I'll show you how", or holds a hashtag or an emoji.

Under every hook, the words are numbered and each of the five checks is named with what it found, as the shape
below has it. "Passes 4 of 5" with no count is not a check.

**The gate.** A hook is ready to shoot when it passes Length and at least 3 of the other 4, and nothing fails it
outright. Take the one of your three that passes the most. If none is ready, rewrite the nearest one from the same
facts to fix the checks it failed, and show the new line with its own check: up to two rewrites. If it still is not
ready, say which check it fails and ask for the one fact that would fix it; that message has no "REEL READY".

**The script: time each beat.** One line is one beat. Count each line's words, and turn words into seconds the same
way. Fix these before you show the script, as `beats.py` would flag them:

- the first beat is over 3 seconds (more than 8 words at 165);
- any beat is over 4 seconds (more than 11 words at 165): split the line;
- three beats in a row hold no figure, price or name;
- no loop: the last line shares no word with the first, small words aside ("the", "a", "and", "I", "you", "my");
- the total is more than a tenth away from the length they asked for.

A line you change is counted again, and so is the total.

**The shape of the reply, by hand.** The message that shows a script is these parts, in this order, filled in with
this reel's own lines and counts. No sentence comes before the first part and nothing comes after the last: no style
note, no advice on music, lenses or light, no word about tools or installing.

```
(the script on the hook that won, one line a beat, in a block of its own with no heading over it)

Beats by hand, not by the tool: 8 + 10 + 7 + 9 = 34 words, about 12.4s at 165 words a minute

ON SCREEN
0.0s   $18,000 MISTAKE
2.9s   (each next card, at the sum of the beats before it)

FILM, one shot a beat
1. the contract on your desk, a finger on the clause
2. (each next beat: what the camera is on)

HOOKS, checked by hand, not by the tool

A. #1 Cost Confession: "$18,000 is what one missing clause cost me."
   On screen: $18,000 MISTAKE
   $18,000(1) is(2) what(3) one(4) missing(5) clause(6) cost(7) me(8) = 8 words, about 2.9s
   5 of 5: length 8 words, concrete "$18,000", stakes "cost", front "$18,000" at word 1, viewer "me"
B. and C. in the same four lines. A failed check says what is missing: 3 of 5: no stakes word, nobody in the line

REEL READY
hook:       #1 Cost Confession, 5 of 5 by hand, not by the tool
length:     about 12.4s: 34 words across 4 beats at 165 wpm, by hand
on-screen:  4 cards
cleanup:    by hand, 2 stock phrases swapped
caption:    say "caption" and it is next

Lines I added that you did not say: (each one, or "none")

Reply "yes" to log it, or tell me what to change.
```

A later draft (after "shorter", or a fact they corrected) is the same shape without the hooks, unless the hook
changed: then that hook and its check are in their place, under the shots. The files line, where the main page's
rule calls for it, goes just above the last line. While a blank is still to fill, the last line is that one
question instead.

## On-screen text is a separate script

Write it separately, every time. It is read before it is heard.

- **Six words or fewer per card.** It is being read at arm's length by someone
  who is not listening yet.
- **The hook card is up at frame 1**, not after a beat of silence.
- **Keep it inside the safe zone.** On a 1080x1920 frame, nothing above y=230
  or below y=1440, and keep the right 230 pixels clear. The interface sits on
  top of everything outside that box: the caption, the action rail, the audio
  strip.
- **Never put the hook where the caption sits.** That is the bottom of the
  frame and it is covered.
- **Burn in captions for the body.** Most people watch muted first.

## A shot for every beat

Under the on-screen list, one short line a beat on what to film, numbered like the script's lines, headed
`FILM, one shot a beat`: "1. the newspaper in your hand, close up".

- **Only what they have.** A shot is a thing they told you about (the piece, the place, their hands at work) or
  them talking to the camera. Never a customer's face or reaction, and never a moment staged to look as if it
  is happening now.
- **A moment that is over** gets "a photo of it works", once, on the first such line.
- **A new frame every beat,** in eight words or fewer. No advice on music, lenses or light.

## Rules that make the difference

- **One idea per Reel.** If the script has two, you have two Reels. Say so.
- **Numbers over adjectives.** "$4,200" beats "a lot". If the user has not
  given a number, ask for one rather than writing around the hole.
- **Cut the intro.** No greeting, no "in this video", no name, no logo sting.
  The video starts at the sentence you would normally reach at second six.
- **Change the frame every beat.** A static shot for 8 seconds is where people
  leave, and `beats.py` will flag it.
- **One ask at the end.** Comment a keyword, save it, or follow. One.
- **Never fabricate.** No invented metrics, clients, revenue or outcomes under
  the user's name, even as a placeholder. If a number is needed and unknown,
  leave `{{your number}}` in the script and flag it.
- **Do not write a script around a trending audio the user cannot use.** If the
  idea needs the user's own voice, say so.

## Example

This shows the shape of the output, not real results: its scores are not what
`hookscore.py` gives these lines, and its second hook uses numbers nobody gave.
Show the scorer's own numbers, and only the person's own facts in a hook.

```
/instagram-reel we cut proposal time from 5 hours to 20 minutes with one template
```

```
HOOKS  (scored)
  86  STRONG  #5  Time Collapse   "Proposals used to take me five hours. Twenty minutes now."
                                  on screen: 5 HOURS -> 20 MIN
  71  STRONG  #1  Cost Confession "I billed four hours a week for formatting. For two years."
                                  on screen: 2 YEARS WASTED
  54  OK      #9  The Steal       "Steal the proposal template that did it."
                                  on screen: STEAL THIS

Shooting #5: the ratio is believable, it reads in one glance on screen,
and the number is yours.
```
