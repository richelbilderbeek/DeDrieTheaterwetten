#!/bin/bash
#
# Check for broken links in all Markdown files,
# using the same settings as the GitHub Actions workflow
# .github/workflows/check_links.yaml
#
# Usage, from the root folder of this repository:
#
#   ./scripts/check_links.sh
#
# Needs npx, which comes with Node.js
#
if [[ "$PWD" =~ scripts$ ]]; then
  echo "FATAL ERROR."
  echo "Please run the script from the project root."
  echo "Present working director: $PWD"
  echo " "
  echo "Tip: like this"
  echo " "
  echo "  ./scripts/check_links.sh"
  echo " "
  exit 42
fi

find . -name "*.md" -not -path "./.git/*" -print0 \
  | xargs --null npx --yes markdown-link-check --quiet --config mlc_config.json
