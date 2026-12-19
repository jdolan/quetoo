#!/bin/sh
# Run the Python tools' tests, as `make check` does, if a Python with their dependencies is found: the
# one `make install-tools` makes in .venv, or python3 on the path. Otherwise say they were skipped.
#
# usage: check_tools.sh [TOOLS_DIRECTORY]

dir=${1:-$(dirname "$0")}
imports="numpy, scipy, skimage, PIL, pygame, OpenGL, cv2, tkinter"

python=
for candidate in "$dir/.venv/bin/python3" python3; do
  if "$candidate" -I -c "import $imports" >/dev/null 2>&1; then
    python=$candidate
    break
  fi
done

if [ -z "$python" ]; then
  echo "SKIP: the tools' tests need a Python with $imports (see $dir/requirements.txt)"
  exit 0
fi

echo "Running the tools' tests with $python"
cd "$dir" || exit 1
PYTHONDONTWRITEBYTECODE=1 SDL_VIDEODRIVER=${SDL_VIDEODRIVER:-dummy} "$python" -I -m unittest discover -s . -p 'test_*.py'
