#!/usr/bin/env bash
# Protège `main` sur GitHub. À lancer une fois par projet : un modèle GitHub copie
# les fichiers, pas les réglages. Dépôt privé : GitHub Pro est nécessaire.
set -euo pipefail
cd "$(dirname "$0")/.."

name='Protection de main'
if gh api 'repos/{owner}/{repo}/rulesets' --jq '.[].name' | grep -qxF "$name"; then
  echo "« $name » existe déjà."
  exit 0
fi

# 15368 est GitHub Actions ; `check` est le nom du contrôle dans check.yml.
gh api -X POST 'repos/{owner}/{repo}/rulesets' --input - --jq '"« \(.name) » : \(.enforcement)"' <<JSON
{
  "name": "$name",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [{ "context": "check", "integration_id": 15368 }]
      }
    }
  ]
}
JSON
