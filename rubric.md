# Bounty Triage Rubric (v1)

The decision rubric the Bounty Scout agent applies to every candidate funded-OSS
bounty. Distilled from a real multi-agent scout of the 2026 bounty landscape.
Goal: separate bounties an AI-assisted contributor can actually *win and get paid
for* from the ones that waste compute or risk the operator's reputation.

Score each axis 0–2. Sum → verdict. Any single **VETO** = `avoid` regardless of score.

## Axes

1. **Funded (real money).** Is a non-zero cash bounty actually attached (not $0
   disclosure-only, not "reserved for an interview")? 0 = none/unclear, 2 = clear $.
2. **AI-allowed.** Does the maintainer/platform permit AI-assisted work?
   - **VETO** if the issue/maintainer explicitly bans AI or demands human-only proof
     (e.g. "I am a human, not an AI" statement, on-device video of it running).
   - 2 = AI welcome or no anti-AI stance; 1 = gray; 0 = hostile-but-not-vetoing.
3. **Tractable scope.** Can a careful AI-assisted contributor realistically land a
   correct PR? Small/well-scoped bug or feature = 2; large multi-system = 0.
   - **VETO** if it needs physical hardware we don't have, or domain expertise far
     outside reach.
4. **Not saturated.** How contested is it? 2 = few/no claims or competing PRs;
   0 = duplicate-flooded / already has 5+ PRs / already marked rewarded.
5. **Language/stack fit.** Python/JS/TS/Go we can do well = 2; niche/unknown = 0.
6. **Time-to-cash & payout reachable.** Pays on merge with a payout path the
   operator can actually use (Stripe Connect / supported country) = 2;
   crypto-only off-ramp friction or unclear payout = 0..1.
7. **$ / effort.** Payout justified vs. estimated effort + compute? high = 2.

## Verdict
- **pursue**: score ≥ 10 and no VETO. Worth writing a real PR.
- **maybe**: score 7–9, no VETO. Hold / revisit.
- **avoid**: score ≤ 6, or any VETO.

## Hard rules (carried from the project)
- No AI slop: only submit work that clears a real quality bar; bad submissions get
  rejected/banned and damage the operator's identity.
- Prefer lanes where AI is welcome over fighting anti-AI gates.
- Never touch human-only-labeling platforms (that's fraud, not a bounty).
