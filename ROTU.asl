// The Incredibles: Rise of the Underminer (PC) - LiveSplit Autosplitter
// Author: pcamposu
// Categories: all full-game categories (RTA)
// Game version: INCROTU.exe (MD5 708711aad9e263d6077cc0eba27a0c0e)
//
// Start: choosing "No" on the autosave prompt when starting a New Game,
//        or "Yes" to re-enter stage 1 (NG+ / Extended Cheat%).
// Split: closing the upgrade screen at the end of each level.
// End:   the Underminer crashes into his robot at the end of Last Ditch Effort.
// Reset: returning to the main menu (except after a finished run).
//
// Installation: LiveSplit > Edit Layout > + > Control > Scriptable Auto Splitter,
// select this file and use the settings to enable or disable individual splits.

state("INCROTU")
{
    string4 scene   : 0x31C448;
    string4 next    : 0x33F094;
    uint    csId    : 0x2D94D0;
    float   csTime  : 0x2D94F4;
    int     csState : 0x2D94F8;
}

startup
{
    vars.Names = new[] { "Underminer Threat", "Digging Deeper", "Sludge Station", "Blizzard Backdoor",
        "Magnomizer Guardian", "Magnomizer", "Giant Robot Factory", "The Crustodian",
        "Underwater Station", "The Corrupterator" };

    settings.Add("splits", true, "Splits (after closing the upgrade screen)");
    for (int i = 0; i < 10; i++)
        settings.Add("split" + i, true, vars.Names[i], "splits");
    settings.Add("final", true, "Last Ditch Effort (Underminer crashes into his robot)", "splits");
    settings.Add("practice", false, "Practice: also start when a level loads from the menu");

    vars.Order = new[] { "10TU", "10DD", "10TM", "10BB", "101B", "10MM", "10FR", "102B", "10WU", "10CC", "103B" };
    vars.Level = 0;
    vars.EndCutsceneMask = 0xFFFF00FFu;
    vars.EndCutscene = 0x4C500031u;
    vars.CrashTime = 4.2f;
}

init
{
    if (modules.First().ModuleMemorySize != 0x406000)
        print("[ROTU] Unknown game version, the autosplitter may not work.");
}

onStart
{
    vars.Level = Math.Max(0, Array.IndexOf(vars.Order, current.scene));
}

start
{
    bool inMenu = current.scene == "SUNM" || current.scene == "";
    if (inMenu && (old.next == "SUNM" || old.next == "") && current.next == "10TU")
        return true;

    bool wasMenu = old.scene == "SUNM" || old.scene == "";
    return settings["practice"] && wasMenu && Array.IndexOf(vars.Order, current.scene) >= 0;
}

reset
{
    if (timer.CurrentPhase == TimerPhase.Ended)
        return false;
    return old.scene != "SUNM" && current.scene == "SUNM";
}

split
{
    if (vars.Level == vars.Order.Length - 1)
    {
        return settings["final"] && current.csState == 2
            && (current.csId & vars.EndCutsceneMask) == vars.EndCutscene
            && old.csTime < vars.CrashTime && current.csTime >= vars.CrashTime;
    }

    if (old.scene == current.scene)
        return false;
    int idx = Array.IndexOf(vars.Order, current.scene);
    if (idx <= vars.Level)
        return false;
    vars.Level = idx;
    return settings["split" + (idx - 1)];
}
