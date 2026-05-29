---
name: bounty-triage
description: Evaluate open-source bounties based on specific criteria for AI-assisted development.
author: Hermes Agent
version: 0.1
category: bounty-scout
---

# Bounty Triage Evaluation Method

This skill provides a rubric and process for evaluating open-source bounties to determine their suitability for AI-assisted development.

## Steps:

1.  **Retrieve Bounties:**
    *   Use `gh search issues --label bounty --state open --limit 20 --json title,repository,url,labels` to get a list of funded open issues. (Adjust limit as needed).

2.  **Triage Rubric (Score 0-2 per criterion):**

    *   **Funded (non-zero cash attached)?**
        *   0: No explicit funding or only token/non-cash reward.
        *   1: Funding mentioned but amount unclear or very low.
        *   2: Clear cash payout explicitly stated (now robustly parsed from title, including decimals).
    *   **AI-allowed (mark a VETO if the issue bans AI or demands human-only proof)?**
        *   VETO: Explicitly bans AI, requires human proof (e.g., "I am a human" statement, hardware video), or raises significant ethical/ToS concerns for AI use.
        *   1: No explicit mention of AI, requires careful review for implicit restrictions.
        *   2: AI use is explicitly allowed or the task is purely technical with no human-in-the-loop requirement for proof.
    *   **Tractable small scope for an AI-assisted PR?**
        *   0: Very broad or ambiguous scope, requires extensive research/design beyond a single PR.
        *   1: Moderate scope, might require some prior context or multiple PRs.
        *   2: Clearly defined, self-contained task achievable within a single, focused PR.
    *   **NOT saturated/already-claimed?**
        *   0: Recent comments indicate active work or a claim.
        *   1: Some activity, but no clear claim or recent updates.
        *   2: No recent activity, issue seems open for new contributors.
    *   **Stack fit (python/js/ts/go)?**
        *   0: Unfamiliar or niche stack.
        *   1: Minor parts match familiar stacks, but main task uses unfamiliar tech.
        *   2: Primarily Python, JavaScript, TypeScript, or Go.
    *   **Payout reachable on merge?**
        *   0: Complex process, many unclear steps beyond code merge to get paid.
        *   1: Some extra steps (e.g., specific testing, external platform), but clear path.
        *   2: Payment directly tied to PR merge or a straightforward verification.
    *   **Dollars-vs-effort?**
        *   0: Low payout for high effort, or unclear effort for given payout.
        *   1: Decent balance, but could be better.
        *   2: High payout for what appears to be a manageable effort (scoring now includes type check for numerical estimated dollar amount).

3.  **Score and Rank:** Sum the scores for each non-VETO candidate. A VETO means automatic rejection.

4.  **Top 5 Selection:** Pick the top 5 highest-scoring bounties.

5.  **Verdict and Reasoning:** For each of the top 5, provide:
    *   **Verdict:** `pursue`, `maybe`, or `avoid`.
    *   **Estimated Dollar Amount:** The explicit payout.
    *   **One-line Reason:** A concise justification for the verdict.

6.  **Output:** Format the ranked top-5 as a markdown table.

## Pitfalls:

*   **Vague descriptions:** Prioritize bounties with clear acceptance criteria.
*   **External platforms:** Bounties managed on external platforms often require more setup/verification.
*   **Security vulnerabilities:** Often require human ethical judgment and could have high-blast-radius consequences.

## Verification:

*   The generated markdown table accurately reflects the top 5 ranked bounties.
*   Each of the top 5 has a verdict, estimated dollar amount, and a one-line reason.
*   The raw output from `gh search issues` is used as the input for evaluation.
