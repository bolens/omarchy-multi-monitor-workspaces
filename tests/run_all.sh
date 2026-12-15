#!/usr/bin/env bash
set -euo pipefail
plugin_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$plugin_dir"
portable=false
if [[ ${1:-} == --portable ]]; then portable=true; shift; fi
[[ $# -eq 0 ]] || { printf 'Usage: tests/run_all.sh [--portable]\n' >&2; exit 2; }
quickshell_bin=${QUICKSHELL_BIN:-$(command -v quickshell || command -v qs || true)}

# The full gate lints and runs against the pinned, prepared Omarchy imports
# (OMARCHY_SHELL_ROOT, set by woodpecker-plugin.sh and with-qml-imports.sh).
# Omarchy exports OMARCHY_PATH in every desktop session, so it never selects
# the host shell here. Without prepared imports, run the identical CI gate in
# its isolated container: an owned headless compositor, never the host desktop.
shell_root=${OMARCHY_SHELL_ROOT:-}
if [[ $portable == false && -z $shell_root && ${MMW_QML_TESTS:-never} == always ]]; then
  # The container never sees the host display, so a session run cannot be
  # delegated; refuse instead of silently dropping the explicit request.
  # shellcheck disable=SC2016 # the command is printed literally for the user
  printf 'MMW_QML_TESTS=always needs prepared imports: %s\n' \
    'bash scripts/with-qml-imports.sh "$OMARCHY_PATH/shell" npm test' >&2
  exit 2
fi
if [[ $portable == false && -z $shell_root ]]; then
  printf 'No prepared Omarchy imports; running the full gate headless (scripts/test-headless).\n'
  exec bash "$plugin_dir/scripts/test-headless" plugin
fi

persistent_shell_inventory() {
  [[ -n $quickshell_bin ]] || return 0
  "$quickshell_bin" list --all 2>/dev/null | awk '
    /^Process ID:/ { pid=$3 }
    /^Config path:/ {
      sub(/^[[:space:]]+/, "")
      path=$0
      sub(/^Config path: /, "", path)
      if (index(path, "/tmp/") != 1) {
        print "Process ID: " pid
        print "Config path: " path
      }
    }
  ' | sort
}
for test_file in tests/*.test.js; do
  node "$test_file"
done
python3 -m unittest discover -s tests -p 'test_*.py'
if [[ $portable == true ]]; then
  printf 'Portable validation passed; Qt, plugin archive, and QML runtime checks run in the full headless gate (npm test).\n'
  exit 0
fi
"$plugin_dir/scripts/lint-qml"
if [[ ${OMARCHY_SKIP_VALIDATE:-0} != 1 ]]; then
  validation_dir=$(mktemp -d)
  trap 'rm -rf -- "$validation_dir"' EXIT
  git archive HEAD | tar -x -C "$validation_dir"
  # Compatibility runs use the selected Omarchy revision's own validator.
  if [[ -n ${OMARCHY_PLUGIN_VALIDATE:-} ]]; then "$OMARCHY_PLUGIN_VALIDATE" "$validation_dir"
  else omarchy plugin validate "$validation_dir"
  fi
  rm -rf -- "$validation_dir"
  trap - EXIT
fi
# Session harnesses are opt-in only: they attach to the current Wayland session
# and are visible there. The owned headless runtime suite is the default gate.
qml_mode=${MMW_QML_TESTS:-never}
case "$qml_mode" in always|never|auto) ;; *) printf 'MMW_QML_TESTS must be always or never.\n' >&2; exit 2 ;; esac
if [[ $qml_mode == always ]]; then
  printf 'Running session QML harnesses on the current Wayland display (MMW_QML_TESTS=always).\n'
  [[ -w "${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/quickshell" ]] || {
    printf 'Quickshell runtime directory is not writable.\n' >&2; exit 2;
  }
  before=$(persistent_shell_inventory)
  tests/run_qml_runtime.sh
  after=$(persistent_shell_inventory)
  [[ $before == "$after" ]] || { printf 'Persistent Quickshell inventory changed during tests.\n' >&2; exit 1; }
else
  printf 'Session QML harnesses skipped; the owned headless runtime runs in scripts/test-headless.\n'
fi
