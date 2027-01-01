#!/usr/bin/env bash

set -Eeuo pipefail

BIN_DIR="$(brew --prefix)/bin"
QWIKGIT_BIN="$(brew --prefix qwikgit)/bin/qwikgit"

create_command() {
  local NAME="$1"
  local ACTION="$2"
  local TARGET="$BIN_DIR/$NAME"

  if [[ -e "$TARGET" || -L "$TARGET" ]] || command -v "$NAME" >/dev/null 2>&1; then
    return 1
  fi

  cat > "$TARGET" <<BASH
#!/usr/bin/env bash
exec "$QWIKGIT_BIN" "$ACTION" "\$@"
BASH

  chmod 0755 "$TARGET"
}

select_command() {
  local ACTION="$1"
  local DEFAULT="$2"
  local NAME

  while true; do
    read -r -p "$ACTION command [$DEFAULT]: " NAME
    NAME="${NAME:-$DEFAULT}"

    if [[ "$NAME" == */* || "$NAME" =~ [[:space:]] ]]; then
      printf '❌ Invalid command name.\n'
      continue
    fi

    if create_command "$NAME" "$ACTION"; then
      printf '✅ %s → qwikgit %s\n' "$NAME" "$ACTION"
      return 0
    fi

    printf '❌ Command "%s" is already in use.\n' "$NAME"
    DEFAULT=""
  done
}

printf '\nQwikGit Setup\n'
printf '%s\n\n' '────────────────────────────────────'

printf 'Create magic commands?\n\n'
printf '1) Yes, use default commands\n'
printf '2) Yes, customize commands\n'
printf '3) No, skip\n\n'

read -r -p 'Select option [1]: ' OPTION
OPTION="${OPTION:-1}"

case "$OPTION" in
  1)
    select_command commit 12
    select_command tag 23
    select_command release 34
    select_command pull 98
    ;;
  2)
    select_command commit 12
    select_command tag 23
    select_command release 34
    select_command pull 98
    ;;
  3)
    printf '\nℹ️ Magic commands skipped.\n'
    exit 0
    ;;
  *)
    printf '❌ Invalid option.\n' >&2
    exit 1
    ;;
esac

printf '\n✅ QwikGit setup completed.\n'
