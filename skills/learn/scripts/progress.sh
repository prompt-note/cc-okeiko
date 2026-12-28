#!/usr/bin/env bash
# お稽古帳: 受講者の進捗を読み書きする
# 使い方: progress.sh <データフォルダ> show | folder <パス> | set <章のID> <項目> <値> [<項目> <値>]...
set -euo pipefail

here=$(cd "$(dirname "$0")/.." && pwd)
data=${1:?データフォルダを指定してください}
cmd=${2:-show}
shift; [ $# -gt 0 ] && shift
file="$data/progress.md"

die() { echo "$1" >&2; exit 1; }
line() { printf '%s' "$1" | tr '\r\n\t' '   '; }

prepare() {
  mkdir -p "$data"
  [ -f "$file" ] || printf '# お稽古帳\n\n練習フォルダ: （未定）\n' > "$file"
  tmp=$(mktemp "$data/.progress.XXXXXX")
  trap 'rm -f "$tmp"' EXIT
}

put() { # 章のID 項目 値
  ID=$1 KEY=$2 VAL=$3 awk '
    function add() { print "- " ENVIRON["KEY"] ": " ENVIRON["VAL"]; done=1 }
    function flush() { while (blank>0) { print ""; blank-- } }
    /^[ \t]*$/ { blank++; next }
    /^## / { if (inside && !done) add(); flush(); inside=($0 == "## " ENVIRON["ID"]); if (inside) found=1; print; next }
    { flush() }
    inside && index($0, "- " ENVIRON["KEY"] ":")==1 { if (!done) add(); next }
    { print }
    END { if (inside && !done) add(); if (!found) { print ""; print "## " ENVIRON["ID"]; add() } }
  ' "$file" > "$tmp"
  cat "$tmp" > "$file"
}

case "$cmd" in
  show)
    if [ -f "$file" ]; then cat "$file"; else echo "お稽古帳はまだありません"; fi
    ;;
  folder)
    v=$(line "${1:?フォルダを指定してください}")
    prepare
    VAL=$v awk '
      /^## / && !done { print "練習フォルダ: " ENVIRON["VAL"]; print ""; done=1 }
      /^練習フォルダ:/ { if (!done) print "練習フォルダ: " ENVIRON["VAL"]; done=1; next }
      { print }
      END { if (!done) print "練習フォルダ: " ENVIRON["VAL"] }
    ' "$file" > "$tmp"
    cat "$tmp" > "$file"
    echo "練習フォルダを記録しました: $v"
    ;;
  set)
    id=${1:?章のIDを指定してください}; shift
    grep -qF "| \`$id\` |" "$here/curriculum.md" || die "章の一覧にないIDです: $id"
    [ $# -ge 2 ] && [ $(($# % 2)) -eq 0 ] || die "項目と値を組にして指定してください"
    n=0
    for a in "$@"; do
      if [ $((n % 2)) -eq 0 ]; then
        key=$a
        case "$key" in ''|*:*|*$'\n'*) die "使えない項目名です: $key" ;; esac
      elif [ "$key" = "状態" ]; then
        case "$a" in 受講中|修了) ;; *) die "状態は「受講中」か「修了」にしてください: $a" ;; esac
      fi
      n=$((n + 1))
    done
    prepare
    while [ $# -gt 0 ]; do put "$id" "$1" "$(line "$2")"; shift 2; done
    put "$id" "更新日" "$(date +%Y-%m-%d)"
    echo "お稽古帳に記録しました: $id"
    ;;
  *) die "使えない操作です: $cmd" ;;
esac
