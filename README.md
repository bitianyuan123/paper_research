# paper_research

顶会/预印本论文的**分析归档仓库**。每篇论文产出一份中文技术分析报告与一页纸汇报，随论文原文一并归档，便于按会议、年份与主题检索复用。

## 目录结构

```
papers/<venue>/<year>/<slug>/
├── paper.pdf              # 论文原文
├── report-<ShortName>.html   # 完整分析报告（IPADS 风格，图片内嵌，单文件可分发）
└── onepage-<ShortName>.html  # 单页汇报（A4 打印友好）
```

- `<venue>`：会议/来源缩写，小写，如 `osdi`、`sosp`、`sigcomm`、`arxiv`。
- `<year>`：发表/发布年份，如 `2026`。
- `<slug>`：论文短名（kebab-case），如 `no-buffer-no-bottleneck`。
- `<ShortName>`：报告文件中的论文简称，如 `SparseServe`、`DirectKV`。
- 报告 HTML 已内嵌全部图片（base64），可直接浏览器打开或打印为 PDF；图表版权归论文作者，仅用于内部学习交流。

## 论文索引

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| SparseServe: Unlocking Parallelism for Dynamic Sparse Attention in Long-Context LLM Serving | arXiv 2025 | LLM 服务 · KV Cache · 动态稀疏注意力 · 异构内存（HBM–DRAM） | [papers/arxiv/2025/sparseserve](papers/arxiv/2025/sparseserve) |
| No Buffer, No Bottleneck: Efficient Zero-Copy KV Cache Offloading for Long-Context LLMs（DirectKV） | OSDI 2026 | LLM 服务 · KV Cache 卸载 · 零拷贝 · NVLink-C2C 异构互连 | [papers/osdi/2026/no-buffer-no-bottleneck](papers/osdi/2026/no-buffer-no-bottleneck) |