# Bounty Scout demo GIF — Hermes wrote + improved its own skill.
# Render: vhs demo.tape  (outputs demo.gif)
Output "/Users/emaadshamsi/Documents/00_C_Work/Money_Maker/experiments/hermes-challenge/bounty-scout/demo.gif"
Set Shell "bash"
Set FontSize 16
Set Width 1280
Set Height 720
Set Theme "Dracula"
Set Padding 22
Set TypingSpeed 25ms

Hide
Type "cd /Users/emaadshamsi/Documents/00_C_Work/Money_Maker/experiments/hermes-challenge/bounty-scout && clear"
Enter
Show

Type "echo '🪙 Bounty Scout — a self-improving agent on Hermes Agent'"
Enter
Sleep 1500ms

Type "# 1) Hermes WROTE its own triage skill, just from doing the job:"
Enter
Sleep 600ms
Type "../.venv/bin/hermes skills list"
Enter
Sleep 3500ms

Type "# 2) it scouts real GitHub bounties + ranks them (pursue/maybe/avoid):"
Enter
Sleep 600ms
Type "cat shortlist.md"
Enter
Sleep 4s

Type "# 3) on run 2 it IMPROVED its own skill — unprompted:"
Enter
Sleep 600ms
Type "grep -n 'robustly parsed' SKILL.bounty-triage.md"
Enter
Sleep 3s

Type "echo '↳ wrote a skill, used it, then made it better. that is the loop.'"
Enter
Sleep 3s
