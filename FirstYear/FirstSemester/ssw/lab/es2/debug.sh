#!/usr/bin/env bash
set -euo pipefail

BIN="${1:-/workspace/nextgen_safe}"
PORT="${GDB_PORT:-1234}"

if [[ ! -x "${BIN}" ]]; then
    echo "Error: binary '${BIN}' not found or not executable. Compile it first (e.g. ./compile.sh)." >&2
    exit 1
fi

ABS_BIN="$(realpath "${BIN}")"
if file -b "${ABS_BIN}" | grep -q "ELF 64-bit"; then
    QEMU_BIN="qemu-x86_64"
else
    QEMU_BIN="qemu-i386"
fi

SESSION="gdb-debug"
tmux kill-session -t "${SESSION}" 2>/dev/null || true

HEX_PORT="$(printf '%04X' "${PORT}")"

# Top pane: target running under QEMU gdbstub (interact with program stdin/stdout here)
tmux new-session -d -s "${SESSION}" \
    "${QEMU_BIN} -g ${PORT} '${ABS_BIN}'; echo ''; echo '[Program exited. Press Enter to close]'; read _"

# Bottom pane: GDB + GEF attached to QEMU gdbstub (use 'c'/'continue' instead of 'run')
tmux split-window -v -l 75% -t "${SESSION}" \
    "bash -c 'for _ in \$(seq 1 50); do grep -qi \":${HEX_PORT} \" /proc/net/tcp 2>/dev/null && break; sleep 0.1; done; exec gdb -q -ex \"gef-remote --qemu-user --qemu-binary ${ABS_BIN} localhost ${PORT}\" \"${ABS_BIN}\"'"

tmux set-option -t "${SESSION}" mouse on
tmux select-pane -t "${SESSION}.1"
exec tmux attach-session -t "${SESSION}"
