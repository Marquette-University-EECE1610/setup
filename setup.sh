#!/usr/bin/env bash
# Configure an existing EECE 1610 assignment folder for the course container.
# Usage: ./setup.sh PATH_TO_ASSIGNMENT
# Exit codes: 0 success or already configured; 1 setup error; 2 usage error.
set -u

usage() {
  cat <<'EOF'
usage: ./setup.sh PATH_TO_ASSIGNMENT

Run this command from the setup folder. PATH_TO_ASSIGNMENT is the existing
folder for one homework assignment or the course project.
EOF
}

say() {
  printf '%s\n' "$*"
}

fail() {
  printf 'setup: %s\n' "$*" >&2
  exit 1
}

script_dir="$(CDPATH='' cd -P -- "$(dirname "$0")" && pwd -P)" || fail "cannot locate the setup files"
template="$script_dir/devcontainer.json"

[ -f "$template" ] || fail "the setup files are incomplete: devcontainer.json is missing"

if [ "$#" -ne 1 ]; then
  usage >&2
  exit 2
fi

case "$1" in
-h | --help)
  usage
  exit 0
  ;;
esac

target="$1"
[ -n "$target" ] || {
  usage >&2
  exit 2
}
[ -d "$target" ] || fail "the assignment folder was not found: $target"

target_abs="$(CDPATH='' cd -P -- "$target" && pwd -P)" || fail "cannot read the assignment folder: $target"
devcontainer_dir="$target_abs/.devcontainer"
config_file="$devcontainer_dir/devcontainer.json"

# Validate the existing configuration before downloading anything.
if [ -L "$devcontainer_dir" ]; then
  fail "the assignment has an unsafe .devcontainer symlink: $devcontainer_dir"
fi
if [ -e "$devcontainer_dir" ] && [ ! -d "$devcontainer_dir" ]; then
  fail "the assignment has a .devcontainer entry that is not a folder: $devcontainer_dir"
fi

if [ -d "$devcontainer_dir" ]; then
  if [ ! -r "$devcontainer_dir" ] || [ ! -x "$devcontainer_dir" ]; then
    fail "cannot read $devcontainer_dir; check the folder permissions"
  fi

  if [ -L "$config_file" ]; then
    fail "the assignment has an unsafe devcontainer.json symlink: $config_file"
  fi

  if [ -f "$config_file" ]; then
    if ! cmp -s "$template" "$config_file"; then
      fail "this folder already has a different .devcontainer/devcontainer.json; setup did not change it"
    fi
    for entry in "$devcontainer_dir"/* "$devcontainer_dir"/.[!.]* "$devcontainer_dir"/..?*; do
      [ -e "$entry" ] || [ -L "$entry" ] || continue
      if [ "$entry" != "$config_file" ]; then
        fail "this folder already has a .devcontainer configuration; setup did not change it"
      fi
    done
    say "This folder is already configured:"
    say "  $target_abs"
    say ""
    say 'Open it in VS Code, then choose "Reopen in Container".'
    exit 0
  fi

  for entry in "$devcontainer_dir"/* "$devcontainer_dir"/.[!.]* "$devcontainer_dir"/..?*; do
    [ -e "$entry" ] || [ -L "$entry" ] || continue
    fail "this folder already has a .devcontainer configuration; setup did not change it"
  done
fi

# The image reference is the single value in the template that both the pull
# and the generated configuration use.
image_reference="$(sed -n 's/^[[:space:]]*"image"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$template")"
[ -n "$image_reference" ] || fail "the setup template has no image reference"
image_count="$(printf '%s\n' "$image_reference" | wc -l | tr -d ' ')"
[ "$image_count" -eq 1 ] || fail "the setup template has more than one image reference"

command -v docker >/dev/null 2>&1 ||
  fail "Docker is not available. Install Docker Desktop and start it, then run setup again. The assignment was not changed."
if ! docker version --format '{{.Server.Version}}' >/dev/null 2>&1; then
  fail "Docker Desktop is not running. Start it, then run setup again. The assignment was not changed."
fi

if ! docker image inspect "$image_reference" >/dev/null 2>&1; then
  say "Downloading the course image..."
  if ! docker pull "$image_reference"; then
    fail "could not download the course image. Check your internet connection and that Docker Desktop is running, then run setup again. The assignment was not changed."
  fi
fi

# Create the folder and the file without overwriting a concurrent run.
if ! mkdir -p "$devcontainer_dir"; then
  fail "cannot create $devcontainer_dir; check the folder permissions"
fi

temporary_file="$devcontainer_dir/.devcontainer.json.$$"
cleanup() {
  # This function runs from the EXIT trap below.
  # shellcheck disable=SC2317
  rm -f "$temporary_file"
}
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

if ! cp "$template" "$temporary_file"; then
  fail "cannot write to $devcontainer_dir; check the folder permissions"
fi

if ln "$temporary_file" "$config_file" 2>/dev/null; then
  say "Created .devcontainer/devcontainer.json in:"
  say "  $target_abs"
  say ""
  say 'Open this folder in VS Code, then choose "Reopen in Container".'
  exit 0
fi

# Another run may have created the file after the validation above.
if [ -L "$config_file" ]; then
  fail "an unsafe devcontainer.json symlink appeared while setup was running; setup did not overwrite it"
fi
if [ -f "$config_file" ] && cmp -s "$template" "$config_file"; then
  say "This folder is already configured:"
  say "  $target_abs"
  say ""
  say 'Open it in VS Code, then choose "Reopen in Container".'
  exit 0
fi
if [ -e "$config_file" ]; then
  fail "the assignment configuration changed while setup was running; setup did not overwrite it"
fi

fail "cannot create $config_file; check the folder permissions"
