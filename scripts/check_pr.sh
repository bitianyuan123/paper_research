#!/usr/bin/env bash
# paper_research PR / 推送自检（CI 与本地共用同一套规则）：
#   1) commit message 格式（base..HEAD 全部提交，合并提交跳过）
#   2) 涉及的 papers/<venue>/<year>/<slug>/ 三件套齐全
#   3) README 索引风格：目录列必须为目录链接，禁止 [完整报告](*.html) 形式
#   4) 新增 slug 目录必须在 README 索引登记
# 用法: scripts/check_pr.sh [base]    （默认 origin/main）
set -u
cd "$(git rev-parse --show-toplevel)"
base="${1:-origin/main}"
range="${base}...HEAD"
fail=0

if ! git rev-parse -q --verify "$base" >/dev/null; then
    echo "✗ base 不存在: $base"; exit 1
fi

commit_re='^(research|feat|fix|docs|chore|refactor|test|style|perf)\([^)]+\): .+'

# 1) commit message
while IFS= read -r line; do
    echo "$line" | grep -q ' Merge ' && continue
    subject="${line#* }"
    if ! echo "$subject" | grep -qE "$commit_re"; then
        echo "✗ [commit] 不符合规范: $subject"
        echo "           格式: <type>(<scope>): <中文描述>"
        fail=1
    fi
done < <(git log --format='%h %s' "${base}..HEAD")

# 2) 三件套 & 4) README 登记（对 diff 涉及的 slug 目录逐一检查）
dirs=$(git diff --name-only --diff-filter=ACMR "$range" -- 'papers/' \
        | cut -d/ -f1-4 | sort -u \
        | grep -E '^papers/[^/]+/[^/]+/[^/]+$' || true)
for d in $dirs; do
    missing=""
    [ -f "$d/paper.pdf" ]        || missing="$missing paper.pdf"
    ls "$d"/report-*.html  >/dev/null 2>&1 || missing="$missing report-*.html"
    ls "$d"/onepage-*.html >/dev/null 2>&1 || missing="$missing onepage-*.html"
    if [ -n "$missing" ]; then
        echo "✗ [archive] $d 缺少:$missing"
        fail=1
    fi
    grep -Fq -- "($d)" README.md || { echo "✗ [readme] $d 未在 README 索引登记"; fail=1; }
done

# 3) README 索引风格（新增行禁止文件链接写法）
if bad=$(git diff "$range" -- README.md | grep -E '^\+.*\[(完整报告|单页汇报)\]'); then
    echo "✗ [readme] README 目录列请使用目录链接 [papers/...](papers/...)，不要使用 [完整报告](*.html) · [单页汇报](*.html)："
    echo "$bad" | head -5
    fail=1
fi

if [ "$fail" -eq 0 ]; then
    echo "✓ check_pr 通过（base=$base）"
fi
exit "$fail"
