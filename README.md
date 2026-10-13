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

按研究方向归类。跨方向论文在多个组下重复列出，标注 `(跨 X/Y)`。

### 方向总览

| 方向 | 归类关键字 | 篇数 |
| --- | --- | --- |
| A. 稀疏注意力与选择性 KV 管理 | 稀疏注意力 · top-k 选择 · 层级 KV 缓存 · 熵引导压缩预算 | 4 |
| B. CXL / PIM 分解式内存架构 | CXL 交换机 · PIM 近存计算 · 内存池化 · DAX/mmap · 光互连 | 4 |
| C. 主机-设备分层缓存与 KV 卸载 | 零拷贝 · KV offload · NVLink-C2C · LRU 热缓存 · 语义分页 · SLO 调度 | 11 |
| D. 异构内存架构与设计空间探索 | NPU 设计空间探索 · MOBO · PD 分解 · 3D-SRAM/HBF · 异构调度 | 1 |
| E. KV Cache 量化 | low-bit KV · Tensor Core · mpGEMM · 布局自诱导 | 4 |
| F. 综述与分类法 | KV Cache 综述 · 四轴分类法 · 五原型 · RDMA/CXL 互连 | 1 |

### A. 稀疏注意力与选择性 KV 管理

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| SparseServe: Unlocking Parallelism for Dynamic Sparse Attention in Long-Context LLM Serving | arXiv 2025 | 稀疏注意力 · 动态 top-k · HBM–DRAM 异构内存 | [papers/arxiv/2025/sparseserve](papers/arxiv/2025/sparseserve) |
| HiSparse: Scaling Sparse-Attention Decoding with Hierarchical KV Cache Management（跨 A/C） | arXiv 2026 | 稀疏注意力 · 层级 KV 缓存 · 长上下文解码 | [papers/arxiv/2026/hisparse-hierarchical-kv](papers/arxiv/2026/hisparse-hierarchical-kv) |
| EntroKV: Entropy-Guided Dynamic Budget Allocation for KV-Cache Compression | ICML 2026 | 熵引导动态预算 · KV 压缩 · 长上下文推理 | [papers/icml/2026/entrokv-entropy-budget](papers/icml/2026/entrokv-entropy-budget) |
| SAC: Disaggregated KV Cache System for Sparse Attention LLMs with CXL（跨 A/B） | arXiv 2026 | 稀疏注意力 KV Cache · 按需读取 · 分离式推理 | [papers/arxiv/2026/sac-cxl-sparse-attention-kv](papers/arxiv/2026/sac-cxl-sparse-attention-kv) |

### B. CXL / PIM 分解式内存架构

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| PIM Is All You Need: A CXL-Enabled GPU-Free System for Large Language Model Inference（CENT） | ASPLOS 2025 | CXL PIM · 近存计算 · GPU-free 推理 | [papers/asplos/2025/cent-pim-gpu-free](papers/asplos/2025/cent-pim-gpu-free) |
| Beluga: A CXL-Based Memory Architecture for Scalable and Efficient LLM KVCache Management | SIGMOD 2026 | CXL 2.0 交换机 · KVCache 池化 · DAX/mmap · 软件缓存一致性 | [papers/sigmod/2026/beluga](papers/sigmod/2026/beluga) |
| A Photonic-CXL Memory Appliance for Scalable KV Cache Management in LLM Inference（Marvell PFMA） | arXiv 2026 | 光子 CXL · 无源光纤 shuffle · KV Cache 池化 | [papers/arxiv/2026/photonic-cxl-memory-appliance](papers/arxiv/2026/photonic-cxl-memory-appliance) |
| SAC: Disaggregated KV Cache System for Sparse Attention LLMs with CXL（跨 A/B） | arXiv 2026 | CXL 分解内存 · 内存池化 · 分离式推理 | [papers/arxiv/2026/sac-cxl-sparse-attention-kv](papers/arxiv/2026/sac-cxl-sparse-attention-kv) |

### C. 主机-设备分层缓存与 KV 卸载

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| No Buffer, No Bottleneck: Efficient Zero-Copy KV Cache Offloading for Long-Context LLMs（DirectKV） | OSDI 2026 | 零拷贝 · KV offload · NVLink-C2C | [papers/osdi/2026/no-buffer-no-bottleneck](papers/osdi/2026/no-buffer-no-bottleneck) |
| IceCache: Memory-Efficient KV-Cache Management for Long-Sequence LLMs | ICLR 2026 | KV 卸载 · 语义聚簇分页 · ANN 索引（DCI-tree） | [papers/iclr/2026/icecache](papers/iclr/2026/icecache) |
| SuperInfer: SLO-Aware Rotary Scheduling and Memory Management for LLM Inference on Superchips | MLSys 2026 | SLO 感知调度 · 全双工 KV 卸载 · NVLink-C2C | [papers/mlsys/2026/superinfer](papers/mlsys/2026/superinfer) |
| Semantic Tensor-Aware Paging (STAP): Re-Engineering the Linux Kernel for High-Efficiency Distributed LLM Inference | JSEE 期刊 2026 | Linux 内核 · 语义分页 · 内存回收（vmscan/LRU） | [papers/jsee/2026/stap](papers/jsee/2026/stap) |
| HiSparse: Scaling Sparse-Attention Decoding with Hierarchical KV Cache Management（跨 A/C） | arXiv 2026 | 层级 KV 缓存 · LRU 热缓存 · 主机内存沉底 | [papers/arxiv/2026/hisparse-hierarchical-kv](papers/arxiv/2026/hisparse-hierarchical-kv) |
| A Tiered Memory Architecture for Semantic OS: From 4-bit KV Compression to Cold-Storage Swapping（跨 C/E） | Zenodo 预印本 2025 | 语义分层内存 · 冷存储换页 · 阈值寻址 · 可验证拒绝 | [papers/zenodo/2025/semantic-os-tiered-memory](papers/zenodo/2025/semantic-os-tiered-memory) |
| Mooncake: A KVCache-centric Disaggregated Architecture for LLM Serving | FAST 2025 最佳论文 | KVCache 中心 · PD 分离 · 全集群 KV 池 · SLO 全局调度 | [papers/fast/2025/mooncake](papers/fast/2025/mooncake) |
| IMPRESS: An Importance-Informed Multi-Tier Prefix KV Storage System for LLM Inference | FAST 2025 | 重要性感知 · prefix KV · GPU/CPU/SSD 分层放置 | [papers/fast/2025/impress](papers/fast/2025/impress) |
| KVCache Cache in the Wild: Characterizing and Optimizing KVCache Cache at a Large Cloud Provider | ATC 2025 | 生产负载特征化 · 负载感知驱逐 · prefix 复用 | [papers/atc/2025/kvcache-wild](papers/atc/2025/kvcache-wild) |
| Jenga: Effective Memory Management for Serving LLM with Heterogeneity | SOSP 2025 | attention 感知分配 · 异构模型 · 缓存驱逐 | [papers/sosp/2025/jenga](papers/sosp/2025/jenga) |
| vAttention: Dynamic Memory Management for Serving LLMs without PagedAttention | ASPLOS 2025 | CUDA 虚存原生分页 · 消除应用层碎片 · 延迟绑定 | [papers/asplos/2025/vattention](papers/asplos/2025/vattention) |

### D. 异构内存架构与设计空间探索

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| MemExplorer: Navigating the Heterogeneous Memory Design Space for Agentic Inference NPUs | arXiv 2026 | 异构内存 · NPU 设计空间探索 · MOBO · PD 分解 · 3D-SRAM/HBF | [papers/arxiv/2026/memexplorer](papers/arxiv/2026/memexplorer) |

### E. KV Cache 量化

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| BitDecoding: Unlocking Tensor Cores for Long-Context LLMs with Low-Bit KV Cache | HPCA 2026 | KV Cache 量化 · Tensor Core · mpGEMM · 布局自诱导 | [papers/hpca/2026/bitdecoding](papers/hpca/2026/bitdecoding) |
| A Tiered Memory Architecture for Semantic OS: From 4-bit KV Compression to Cold-Storage Swapping（跨 C/E） | Zenodo 预印本 2025 | 4-bit 对称量化 · 语义地址 · S-MMU | [papers/zenodo/2025/semantic-os-tiered-memory](papers/zenodo/2025/semantic-os-tiered-memory) |
| KVServe: Service-Aware KV Cache Compression for Communication-Efficient Disaggregated LLM Serving | SIGCOMM 2026 | 服务感知压缩选型 · 贝叶斯剖析 · 在线 bandit · KV 通信压缩 | [papers/sigcomm/2026/kvserve](papers/sigcomm/2026/kvserve) |
| DiffKV: Differentiated Memory Management for LLMs with Parallel KV Compaction | SOSP 2025（arXiv 2024） | 三层差异化压缩 · GPU 并行 compaction · 近无损 | [papers/sosp/2025/diffkv](papers/sosp/2025/diffkv) |

### F. 综述与分类法

| 论文 | 会议 / 年份 | 归类关键字 | 目录 |
| --- | --- | --- | --- |
| From Tensor Buffer to Distributed Memory Hierarchy: A Survey of KV Cache Management for LLM Serving | arXiv 2026 | KV Cache 综述 · 四轴分类法 · 五原型 · RDMA/CXL 互连 | [papers/arxiv/2026/kv-cache-management-survey](papers/arxiv/2026/kv-cache-management-survey) |