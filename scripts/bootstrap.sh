
#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "======================================"
echo " AI Engineering Skills Bootstrap"
echo "======================================"

echo ""
echo "Step 1: Validating skills"

bash "$ROOT_DIR/scripts/validate-skills.sh"

echo ""
echo "Step 2: Installing skills"

bash "$ROOT_DIR/scripts/install-skills.sh" "${1:-all}"

echo ""
echo "======================================"
echo " Bootstrap completed successfully"
echo "======================================"
