#!/usr/bin/env bash
# Check the Lean models and that the committed replay cases match the model.
set -euo pipefail
cd "$(dirname "$0")/../.."

if grep -RInE '\b(sorry|admit|native_decide)\b' --include='*.lean' docs/proofs; then
  echo 'Forbidden proof shortcut found' >&2
  exit 1
fi
if grep -RInE '^[[:space:]]*axiom\b' --include='*.lean' docs/proofs; then
  echo 'Unexplained axiom declaration found' >&2
  exit 1
fi

lean --version
lean docs/proofs/Volume.lean

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

lean -o "$work/FinishPolicy.olean" docs/proofs/FinishPolicy.lean

{
  cat docs/proofs/FinishPolicy.lean
  printf '\n#print axioms ios_android_same_rule\n'
  printf '#print axioms finish_iff_exists_complete\n'
  printf '#print axioms finish_ignores_warmup\n'
  printf '#print axioms warmup_zero\n'
  printf '#print axioms warmup_only_can_finish\n'
  printf '#print axioms incomplete_cannot_finish\n'
} > "$work/Axioms.lean"
lean "$work/Axioms.lean" > "$work/axioms.out"
cat "$work/axioms.out"
if grep -Eq 'sorryAx|ofReduceBool|trustCompiler' "$work/axioms.out"; then
  echo 'A theorem depends on an unsound axiom' >&2
  exit 1
fi
reports=$(grep -cE "^'(ios_android_same_rule|finish_iff_exists_complete|finish_ignores_warmup|warmup_zero|warmup_only_can_finish|incomplete_cannot_finish)' (does not depend on any axioms|depends on axioms: \[[^]]*\])$" "$work/axioms.out" || true)
if [ "$reports" -ne 6 ]; then
  echo 'Missing axiom report for a theorem' >&2
  exit 1
fi

LEAN_PATH="$work" lean --run docs/proofs/GenerateCases.lean > "$work/finish_policy_cases.json"
diff -u docs/proofs/finish_policy_cases.json "$work/finish_policy_cases.json"
echo 'Lean proofs and generated replay cases match.'
