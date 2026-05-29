#!/usr/bin/env bash
# ============================================================================
# Bounty Scout — a self-improving funded-OSS-bounty triage agent built on
# Nous Research's open-source Hermes Agent, backed by OpenRouter.
#
# It scouts GitHub for funded bounty issues, triages them against a rubric,
# and — the point — writes, reuses, and IMPROVES its own Hermes "skill" across
# runs (Hermes's self-improving closed loop).
#
# Prereqs: uv (https://docs.astral.sh/uv), gh (GitHub CLI, authenticated),
#          and OPENROUTER_API_KEY in your environment.
# Usage:   ./scout.sh
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")"

MODEL="${HERMES_MODEL:-google/gemini-2.5-flash}"
HERMES=".venv/bin/hermes"

if [ ! -x "$HERMES" ]; then
  echo "==> Installing Hermes Agent into an isolated venv (Python 3.11)…"
  uv venv --python 3.11 .venv
  uv pip install --python .venv/bin/python hermes-agent
  "$HERMES" postinstall
fi

echo "==> Configuring OpenRouter…"
"$HERMES" config set OPENROUTER_API_KEY "$OPENROUTER_API_KEY" >/dev/null

echo "==> Run 1: scout + triage + let Hermes write its own 'bounty-triage' skill…"
"$HERMES" -z "$(cat prompts/scout.txt)" --yolo -m "$MODEL" --provider openrouter

echo "==> Run 2: Hermes REUSES + IMPROVES the skill it just wrote…"
"$HERMES" -z "$(cat prompts/scout-run2.txt)" --yolo -m "$MODEL" --provider openrouter

echo "==> Done. See shortlist.md (output) and: $HERMES skills list"
