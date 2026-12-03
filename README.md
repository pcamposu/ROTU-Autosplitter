# ROTU-Autosplitter

LiveSplit autosplitter for *The Incredibles: Rise of the Underminer* (the 2005 PC game), works for every full-game category (Any%, 100%, Glitchless, Upgradeless, NG+, Extended Cheat%). RTA, so no load removal, just the real clock.

It does what you'd do by hand, minus the part where you forget:

- **Start:** you pick "No" on the autosave prompt in New Game. For NG+ / Extended Cheat%, it's when you say "Yes" to re-enter stage 1. NG+ from a loaded save? Turn on the practice option below.
- **Split:** you close the upgrade screen at the end of a level.
- **End:** the Underminer crashes into his robot.
- **Reset:** you're back at the main menu. Not after a finished run, your time stays.

Every split can be turned off in the settings. There's also a practice option (off by default) that starts the timer when you load a level from the menu, handy when you're grinding one level from a save.

## Setup

Once it's in LiveSplit's list: open your splits, Edit Splits, hit **Activate**. Done.

Until then: grab `ROTU.asl`, then Edit Layout → + → Control → Scriptable Auto Splitter, and point it at the file.

Works with the stock `INCROTU.exe`. Windowed hooks like rotu-windowed don't get in the way, but you don't need one.

<details>
<summary>How it works, if you care</summary>

The exe has no ASLR, so everything is read from fixed addresses. The game keeps the current scene and the one it's about to load as 4-letter ids (stored backwards, so `UT01` reads as `10TU`). Answering the autosave prompt queues `UT01`, that's the start. Closing the upgrade screen queues the next level, that's a split. Levels are matched against the story order, so a weird transition can't double split.

The last one is trickier: the crash happens inside an in-engine cutscene, so it watches that cutscene's own clock and splits when it hits 4.2 s, which was lined up frame by frame against a 60 fps recording. The clock runs on game time, so your framerate doesn't move it.
</details>
