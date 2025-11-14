#!/bin/bash
#
# This script activates the Python virtual environment and loads variables
# from the .env file into your current shell session.
# To use it, run 'source load_env.sh' from your project root directory.

# --- Activate Virtual Environment ---
VENV_DIR="h2v-env"
if [ -d "$VENV_DIR" ]; then
  echo "Activating virtual environment..."
  source "$VENV_DIR/bin/activate"

  # Explicitly prepend the venv bin directory to the PATH to ensure it's found first.
  export PATH="/home/user/agentic-H2V/h2v-env/bin:$PATH"
else
  echo "❌ Error: Virtual environment directory '$VENV_DIR' not found."
  return 1 # Use return instead of exit for sourced scripts
fi

# --- Load .env File ---
if [ -f .env ]; then
  # Temporarily enable automatic exporting of all variables that are set
  set -a
  # Source the .env file, which will define and export the variables
  source .env
  # Disable automatic exporting
  set +a
  echo "✅ Environment variables from .env have been loaded."
else
  echo "⚠️  Warning: .env file not found. Skipping."
fi

echo "--------------------------------------------------"
echo "🚀 Project environment is ready."
echo "   - Python: $(which python)"
echo "   - pip:    $(which pip)"
echo "--------------------------------------------------"
