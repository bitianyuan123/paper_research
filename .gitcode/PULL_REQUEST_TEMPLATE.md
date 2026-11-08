<!-- paper_research PR 模板：提 PR 前逐项自查 -->

## 摘要

<!-- 简述本 PR 内容，如：新增 XXX（会议 年份）论文分析归档 -->

## 自查清单

- [ ] 目录为 `papers/<venue>/<year>/<slug>/`（venue 小写、slug kebab-case）
- [ ] 三件套齐全：`paper.pdf` + `report-<ShortName>.html` + `onepage-<ShortName>.html`
- [ ] README 对应分组新增索引行，目录列为目录链接 `[papers/...](papers/...)`（禁止 `[完整报告](*.html) · [单页汇报](*.html)` 形式）
- [ ] commit message 符合 `<type>(<scope>): <中文描述>` 格式（type: research / feat / fix / docs / chore / refactor）
- [ ] 已运行 `scripts/check_pr.sh` 自检通过
