#!/usr/bin/env bash
set -e

echo "🚀 Initializing Envictica repository reorganization..."

mkdir -p packages/runtime
mkdir -p packages/enterprise-bridge
mkdir -p control-plane/views
mkdir -p docs/specs
mkdir -p eval
mkdir -p .github/workflows

if [ -d ".github/workflows/.github/workflows" ]; then
  mv .github/workflows/.github/workflows/* .github/workflows/ 2>/dev/null || true
  rm -rf .github/workflows/.github
fi
[ -f "eval-pipeline.yml" ] && git mv eval-pipeline.yml .github/workflows/ 2>/dev/null || true

echo "📦 Moving Runtime files..."
[ -f "server.js" ] && git mv server.js packages/runtime/ 2>/dev/null || mv server.js packages/runtime/ 2>/dev/null || true
[ -f "db.js" ] && git mv db.js packages/runtime/ 2>/dev/null || mv db.js packages/runtime/ 2>/dev/null || true

echo "🛡️ Moving Enterprise Control Plane files..."
[ -f "app.py" ] && git mv app.py control-plane/ 2>/dev/null || mv app.py control-plane/ 2>/dev/null || true
[ -f "envictica-ui.js" ] && git mv envictica-ui.js control-plane/ 2>/dev/null || mv envictica-ui.js control-plane/ 2>/dev/null || true

for f in *.html; do
  [ -e "$f" ] || continue
  git mv "$f" control-plane/views/ 2>/dev/null || mv "$f" control-plane/views/ 2>/dev/null || true
done

echo "📊 Moving evaluation data..."
[ -f "envictica-eval-v1.3-holdout.json" ] && git mv envictica-eval-v1.3-holdout.json eval/ 2>/dev/null || mv envictica-eval-v1.3-holdout.json eval/ 2>/dev/null || true

echo "📋 Relocating documentation & specs..."
[ -f "BENCHMARK_RESULTS.md" ] && git mv BENCHMARK_RESULTS.md docs/ 2>/dev/null || mv BENCHMARK_RESULTS.md docs/ 2>/dev/null || true
[ -f "README_EVAL.md" ] && git mv README_EVAL.md docs/ 2>/dev/null || mv README_EVAL.md docs/ 2>/dev/null || true

for spec in *-spec.md; do
  [ -e "$spec" ] || continue
  git mv "$spec" docs/specs/ 2>/dev/null || mv "$spec" docs/specs/ 2>/dev/null || true
done

echo "✅ Envictica repo cleanly restructured!"
