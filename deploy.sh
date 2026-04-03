#!/bin/bash
# deploy.sh — Deploy arscontexta skills to OpenClaw skill directory
set -euo pipefail

SKILL_DIR="$HOME/odyssey/skills"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

deploy_skill() {
  local src_dir="$1"
  local skill_name="$2"

  if [[ ! -f "$src_dir/SKILL.md" ]]; then
    echo "SKIP: $src_dir/SKILL.md not found"
    return
  fi

  mkdir -p "$SKILL_DIR/$skill_name"
  ln -sf "$src_dir/SKILL.md" "$SKILL_DIR/$skill_name/SKILL.md"
  echo "DEPLOYED: $skill_name"
}

# Plugin-level skills
deploy_skill "$REPO_DIR/skills/setup"      "kg-setup"
deploy_skill "$REPO_DIR/skills/add-domain" "kg-add-domain"
deploy_skill "$REPO_DIR/skills/ask"        "kg-ask"
deploy_skill "$REPO_DIR/skills/health"     "kg-health"
deploy_skill "$REPO_DIR/skills/help"       "kg-help"
deploy_skill "$REPO_DIR/skills/recommend"  "kg-recommend"
deploy_skill "$REPO_DIR/skills/architect"  "kg-architect"
deploy_skill "$REPO_DIR/skills/reseed"     "kg-reseed"
deploy_skill "$REPO_DIR/skills/tutorial"   "kg-tutorial"
deploy_skill "$REPO_DIR/skills/upgrade"    "kg-upgrade"

# Pipeline skills (skill-sources)
deploy_skill "$REPO_DIR/skill-sources/reduce"   "kg-reduce"
deploy_skill "$REPO_DIR/skill-sources/reflect"  "kg-reflect"
deploy_skill "$REPO_DIR/skill-sources/reweave"  "kg-reweave"
deploy_skill "$REPO_DIR/skill-sources/verify"   "kg-verify"
deploy_skill "$REPO_DIR/skill-sources/pipeline" "kg-pipeline"
deploy_skill "$REPO_DIR/skill-sources/ralph"    "kg-ralph"
deploy_skill "$REPO_DIR/skill-sources/seed"     "kg-seed"
deploy_skill "$REPO_DIR/skill-sources/tasks"    "kg-tasks"
deploy_skill "$REPO_DIR/skill-sources/stats"    "kg-stats"
deploy_skill "$REPO_DIR/skill-sources/graph"    "kg-graph"
deploy_skill "$REPO_DIR/skill-sources/next"     "kg-next"
deploy_skill "$REPO_DIR/skill-sources/learn"    "kg-learn"
deploy_skill "$REPO_DIR/skill-sources/remember" "kg-remember"
deploy_skill "$REPO_DIR/skill-sources/rethink"  "kg-rethink"
deploy_skill "$REPO_DIR/skill-sources/refactor" "kg-refactor"
deploy_skill "$REPO_DIR/skill-sources/validate" "kg-validate"

echo ""
echo "Done. Run 'openclaw gateway restart' to pick up new skills."
