#!/bin/sh -eu
# Обновить libkdtree++ до новой версии ALT (ветка afalina = тег ALT + наш
# коммит). Общий скрипт ../update-alt-fork.sh, подробности в
# README-AFALINA.md. Версия берётся из Sisyphus (ключ -s): в p11 старее.
#   ./update-sources.sh [-t ТЕГ] [-c]   (-c: ещё сборка и выкладка)
D="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
case " $* " in *" -t "*) exec "$D/../update-alt-fork.sh" -d "$D" -b "libkdtree++-devel" "$@" ;; esac
exec "$D/../update-alt-fork.sh" -d "$D" -b "libkdtree++-devel" -s "$@"
