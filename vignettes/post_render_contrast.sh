#!/usr/bin/env bash
# Quarto post-render shim: runs the laptop-only dark-mode contrast audit when
# the llm wrapper exists; otherwise (CI, r-universe) does nothing and exits 0.
WRAPPER="${HOME}/docs_gh/llm/.claude/scripts/quarto_post_render_contrast.sh"
if [ -x "$WRAPPER" ]; then
  exec "$WRAPPER"
fi
echo "post-render shim: $WRAPPER not found, skipping contrast audit" >&2
exit 0
