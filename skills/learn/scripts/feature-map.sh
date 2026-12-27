#!/usr/bin/env bash
# 機能マップ: 公式ドキュメントの全ページと、受講者の状態を扱う
# 使い方: feature-map.sh <データフォルダ> check | summary | show <章のID> | set <状態> <ページ>... | note <ページ> <理由>
set -euo pipefail

here=$(cd "$(dirname "$0")/.." && pwd)
map="$here/feature-map.tsv"
data=${1:?データフォルダを指定してください}
cmd=${2:-summary}
shift; [ $# -gt 0 ] && shift
state="$data/feature-map-state.tsv"
[ -f "$state" ] && in_state=$state || in_state=/dev/null

die() { echo "$1" >&2; exit 1; }

known() { awk -F'\t' -v p="$1" '$1==p{f=1} END{exit !f}' "$map"; }

save() { # ページ 状態 理由
  mkdir -p "$data"
  local tmp; tmp=$(mktemp "$data/.map.XXXXXX")
  awk -F'\t' -v p="$1" '$1!=p' "$in_state" > "$tmp"
  printf '%s\t%s\t%s\n' "$1" "$2" "$3" >> "$tmp"
  mv "$tmp" "$state"; in_state=$state
}

case "$cmd" in
  check)
    tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
    curl -fsSL --max-time 30 https://code.claude.com/docs/llms.txt -o "$tmp/llms.txt" || die "公式の目次を取得できませんでした"
    { grep -oE '\(https://code\.claude\.com/docs/en/[^)]+\.md\)' "$tmp/llms.txt" || true; } | sed -E 's#.*/docs/en/(.*)\.md\)#\1#' | LC_ALL=C sort -u > "$tmp/now"
    [ "$(wc -l < "$tmp/now")" -ge 50 ] || die "公式の目次の形式が変わったようです。比較できませんでした"
    cut -f1 "$map" | LC_ALL=C sort -u > "$tmp/map"
    echo "公式: $(wc -l < "$tmp/now" | tr -d ' ')ページ / 機能マップ: $(wc -l < "$tmp/map" | tr -d ' ')ページ"
    echo "新しいページ:"; LC_ALL=C comm -23 "$tmp/now" "$tmp/map" | sed 's/^/  /'
    echo "なくなったページ:"; LC_ALL=C comm -13 "$tmp/now" "$tmp/map" | sed 's/^/  /'
    ;;
  summary)
    awk -F'\t' '
      FILENAME!=ARGV[2] { s[$1]=$2; next }
      { v=($1 in s)?s[$1]:"未確認"; if(!($2 in n)) o[++k]=$2; n[$2]++; c[$2,v]++; t[v]++; all++ }
      END {
        print "章\t全ページ\t未確認\t知っている\t使った\t説明できる\t使わない"
        for(i=1;i<=k;i++){ d=o[i]; print d "\t" n[d] "\t" c[d,"未確認"]+0 "\t" c[d,"知っている"]+0 "\t" c[d,"使った"]+0 "\t" c[d,"説明できる"]+0 "\t" c[d,"使わない"]+0 }
        print "合計\t" all "\t" t["未確認"]+0 "\t" t["知っている"]+0 "\t" t["使った"]+0 "\t" t["説明できる"]+0 "\t" t["使わない"]+0
      }' "$in_state" "$map"
    ;;
  show)
    id=${1:?章のIDを指定してください}
    awk -F'\t' -v id="$id" 'FILENAME!=ARGV[2] { s[$1]=$2; r[$1]=$3; next } $2==id { f=1; print (($1 in s)?s[$1]:"未確認") "\t" $1 "\t" $3 (r[$1]!=""?"\t理由: " r[$1]:"") } END { exit !f }' "$in_state" "$map" || die "その章のページはありません: $id"
    ;;
  set)
    v=${1:?状態を指定してください}; shift
    case "$v" in 未確認|知っている|使った|説明できる|使わない) ;; *) die "使えない状態です: $v" ;; esac
    [ $# -gt 0 ] || die "ページを指定してください"
    for p in "$@"; do known "$p" || die "機能マップにないページです: $p"; done
    for p in "$@"; do save "$p" "$v" ""; done
    echo "$#ページを「${v}」にしました"
    ;;
  note)
    p=${1:?ページを指定してください}; known "$p" || die "機能マップにないページです: $p"
    n=$(printf '%s' "${2:?理由を指定してください}" | tr '\t\n' '  ')
    save "$p" "使わない" "$n"; echo "「使わない」と理由を記録しました: $p"
    ;;
  *) die "使えない操作です: $cmd" ;;
esac
