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

按顶会/来源分类（会议 + 年份）。按研究方向归类的索引见 [sky_research README](https://gitcode.com/perfectwcy/sky_research#论文索引按研究方向归类)。

### OSDI / SOSP

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| No Buffer, No Bottleneck: Efficient Zero-Copy KV Cache Offloading for Long-Context LLMs（DirectKV） | OSDI 2026 | LLM 服务 · KV Cache 卸载 · 零拷贝 · NVLink-C2C 异构互连 | [papers/osdi/2026/no-buffer-no-bottleneck](papers/osdi/2026/no-buffer-no-bottleneck) |
| DiffKV: Differentiated Memory Management for LLMs with Parallel KV Compaction | SOSP 2025（arXiv 2024） | 三层差异化压缩 · per-head 页表 · GPU 并行 compaction · 近无损 | [papers/sosp/2025/diffkv](papers/sosp/2025/diffkv) |
| Jenga: Effective Memory Management for Serving LLM with Heterogeneity | SOSP 2025 | attention 感知分配 · 异构模型 · 内存复用 · 缓存驱逐 | [papers/sosp/2025/jenga](papers/sosp/2025/jenga) |

### ASPLOS / HPCA / ISCA

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| PIM Is All You Need: A CXL-Enabled GPU-Free System for Large Language Model Inference（CENT） | ASPLOS 2025 | CXL PIM · GPU-free 推理 · 近存计算 · LLM 服务 | [papers/asplos/2025/cent-pim-gpu-free](papers/asplos/2025/cent-pim-gpu-free) |
| vAttention: Dynamic Memory Management for Serving LLMs without PagedAttention | ASPLOS 2025 | CUDA 虚存 · 原生按需分页 · 消除应用层碎片 · 延迟绑定 | [papers/asplos/2025/vattention](papers/asplos/2025/vattention) |
| BitDecoding: Unlocking Tensor Cores for Long-Context LLMs with Low-Bit KV Cache | HPCA 2026 | KV Cache 量化 · Tensor Core · mpGEMM · 布局自诱导 · GPU 体系结构 | [papers/hpca/2026/bitdecoding](papers/hpca/2026/bitdecoding) |

### FAST / ATC / NSDI

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Mooncake: A KVCache-centric Disaggregated Architecture for LLM Serving | FAST 2025 最佳论文 | KVCache 中心 · PD 分离 · 全集群 KV 池（CPU/DRAM/SSD/NIC） · SLO 全局调度 | [papers/fast/2025/mooncake](papers/fast/2025/mooncake) |
| IMPRESS: An Importance-Informed Multi-Tier Prefix KV Storage System for LLM Inference | FAST 2025 | 重要性感知 · prefix KV · GPU/CPU/SSD 多层放置 · 语义存储 | [papers/fast/2025/impress](papers/fast/2025/impress) |
| KVCache Cache in the Wild: Characterizing and Optimizing KVCache Cache at a Large Cloud Provider | ATC 2025 | 生产负载特征化 · 负载感知驱逐 · prefix 复用 · 云厂商实践 | [papers/atc/2025/kvcache-wild](papers/atc/2025/kvcache-wild) |

### ICLR / ICML / NeurIPS / MLSys

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| IceCache: Memory-Efficient KV-Cache Management for Long-Sequence LLMs | ICLR 2026 | LLM 推理 · KV Cache 卸载 · 语义聚簇分页 · ANN 索引（DCI-tree） | [papers/iclr/2026/icecache](papers/iclr/2026/icecache) |
| EntroKV: Entropy-Guided Dynamic Budget Allocation for KV-Cache Compression | ICML 2026 | KV Cache 压缩 · 熵引导动态预算 · 长上下文推理 | [papers/icml/2026/entrokv-entropy-budget](papers/icml/2026/entrokv-entropy-budget) |
| SuperInfer: SLO-Aware Rotary Scheduling and Memory Management for LLM Inference on Superchips | MLSys 2026 | SLO 感知调度 · EEVDF 式轮转（VLT/LVF） · 全双工 KV 卸载 · NVLink-C2C · GH200 | [papers/mlsys/2026/superinfer](papers/mlsys/2026/superinfer) |

### SIGCOMM / SIGMOD

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| KVServe: Service-Aware KV Cache Compression for Communication-Efficient Disaggregated LLM Serving | SIGCOMM 2026 | KV 通信压缩 · 服务感知在线选型 · 贝叶斯剖析 · 上下文 bandit · PD/KV 分离 | [papers/sigcomm/2026/kvserve](papers/sigcomm/2026/kvserve) |
| Beluga: A CXL-Based Memory Architecture for Scalable and Efficient LLM KVCache Management | SIGMOD 2026 | CXL 2.0 交换机 · 内存语义访问（load/store） · 软件缓存一致性 · KVCache 池化 · DAX/mmap | [papers/sigmod/2026/beluga](papers/sigmod/2026/beluga) |

### 期刊与其他

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Semantic Tensor-Aware Paging (STAP): Re-Engineering the Linux Kernel for High-Efficiency Distributed LLM Inference | JSEE 期刊 2026 | Linux 内核 · 虚存管理 · 语义分页 · 内存回收（vmscan/LRU） | [papers/jsee/2026/stap](papers/jsee/2026/stap) |
| A Tiered Memory Architecture for Semantic OS: From 4-bit KV Compression to Cold-Storage Swapping | Zenodo 预印本 2025 | Semantic OS · 4-bit 对称量化 · 语义寻址（S-MMU） · 可验证拒绝 | [papers/zenodo/2025/semantic-os-tiered-memory](papers/zenodo/2025/semantic-os-tiered-memory) |

### arXiv 预印本

| 论文 | 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| SparseServe: Unlocking Parallelism for Dynamic Sparse Attention in Long-Context LLM Serving | 2025 | LLM 服务 · KV Cache · 动态稀疏注意力 · 异构内存（HBM–DRAM） | [papers/arxiv/2025/sparseserve](papers/arxiv/2025/sparseserve) |
| From Tensor Buffer to Distributed Memory Hierarchy: A Survey of KV Cache Management for LLM Serving | 2026 | KV Cache 综述 · 四轴分类法 · 五原型 · RDMA/CXL 异构互连 · 度量缺口 | [papers/arxiv/2026/kv-cache-management-survey](papers/arxiv/2026/kv-cache-management-survey) |
| MemExplorer: Navigating the Heterogeneous Memory Design Space for Agentic Inference NPUs | 2026 | 异构内存 · NPU 设计空间探索 · MOBO · PD 分解 · 3D-SRAM/HBF | [papers/arxiv/2026/memexplorer](papers/arxiv/2026/memexplorer) |
| A Photonic-CXL Memory Appliance for Scalable KV Cache Management in LLM Inference（Marvell PFMA） | 2026 | 光子 CXL · 无源光纤 shuffle · KV Cache 池化 · 32TB 共享内存 · 内存墙 | [papers/arxiv/2026/photonic-cxl-memory-appliance](papers/arxiv/2026/photonic-cxl-memory-appliance) |
| HiSparse: Scaling Sparse-Attention Decoding with Hierarchical KV Cache Management | 2026 | 稀疏注意力 · 层级 KV Cache 管理 · LRU 热缓存 · 长上下文解码 · SGLang | [papers/arxiv/2026/hisparse-hierarchical-kv](papers/arxiv/2026/hisparse-hierarchical-kv) |
| SAC: Disaggregated KV Cache System for Sparse Attention LLMs with CXL | 2026 | CXL 分解内存 · 稀疏注意力 KV Cache · 按需读取 · 分离式推理 | [papers/arxiv/2026/sac-cxl-sparse-attention-kv](papers/arxiv/2026/sac-cxl-sparse-attention-kv) |