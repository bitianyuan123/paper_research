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

## 提交规范

### Commit Message

格式 `<type>(<scope>): <中文描述>`，正文补充归档路径与核心结论。

- `type`：`research`（新增论文归档）/ `fix`（修复归档内容）/ `feat` / `docs` / `chore` / `refactor`
- `scope`：变更范围（必填），如 `papers`、`papers/osdi/2026/xxx`
- 示例：`research(papers): 新增 BROS（INFOCOM 2026）RT/BE 混部 LLM 服务分析报告`

本地启用 commit message 校验（每人一次性执行）：

```bash
git config core.hooksPath .githooks
```

### 归档 / PR 自查

1. 目录 `papers/<venue>/<year>/<slug>/`（venue 小写、slug kebab-case），三件套齐全（`paper.pdf` + `report-<ShortName>.html` + `onepage-<ShortName>.html`）；
2. README 对应分组新增索引行，目录列为目录链接 `[papers/...](papers/...)`，不使用 `[完整报告](….html) · [单页汇报](….html)` 形式；
3. commit message 符合上述格式；
4. 推送 / 提 PR 前运行 `scripts/check_pr.sh [base]` 自检（默认 `origin/main`，CI 复用同一套规则）。

## 论文索引

按顶会/来源分类（会议 + 年份）。

### OSDI / SOSP

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Taming Throughput-Latency Tradeoff in LLM Inference with Sarathi-Serve | OSDI 2024 | LLM 服务 · Chunked Prefill · 混合批处理 · TBT 尾延迟 · 流水线均衡 | [papers/osdi/2024/sarathi-serve](papers/osdi/2024/sarathi-serve) |
| No Buffer, No Bottleneck: Efficient Zero-Copy KV Cache Offloading for Long-Context LLMs（DirectKV） | OSDI 2026 | LLM 服务 · KV Cache 卸载 · 零拷贝 · NVLink-C2C 异构互连 | [papers/osdi/2026/no-buffer-no-bottleneck](papers/osdi/2026/no-buffer-no-bottleneck) |
| DiffKV: Differentiated Memory Management for LLMs with Parallel KV Compaction | SOSP 2025（arXiv 2024） | 三层差异化压缩 · per-head 页表 · GPU 并行 compaction · 近无损 | [papers/sosp/2025/diffkv](papers/sosp/2025/diffkv) |
| Jenga: Effective Memory Management for Serving LLM with Heterogeneity | SOSP 2025 | attention 感知分配 · 异构模型 · 内存复用 · 缓存驱逐 | [papers/sosp/2025/jenga](papers/sosp/2025/jenga) |
| Disentangling Graph Dependencies for Efficient Billion-Scale GPU Vector Search（FlowANN） | OSDI 2026 | 图向量检索 · 十亿级 ANNS · GPU 显存扩展 · 图分层 · 异步边抓取 · BAR/MMIO | [papers/osdi/2026/flowann-gpu-ann](papers/osdi/2026/flowann-gpu-ann) |
| Achieving Low-Latency Graph-Based Vector Search via Aligning Best-First Search Algorithm with SSD（PipeANN） | OSDI 2025 | 图向量检索 · SSD 图检索 · 伪依赖 · 异步流水线 · 动态并发度 | [papers/osdi/2025/pipeann](papers/osdi/2025/pipeann) |
| No Provisioned Concurrency: Fast RDMA-codesigned Remote Fork for Serverless Computing（MITOSIS） | OSDI 2023 | RPC 加速 · remote fork 原语 · 内核-RDMA 协同 · 部分状态迁移 · serverless 尾延迟 | [papers/osdi/2023/mitosis](papers/osdi/2023/mitosis) |
| Cornflakes: Zero-Copy Serialization for Microsecond-Scale Networking | SOSP 2023 | RPC 加速 · 零拷贝序列化 · NIC scatter-gather · 混合策略 · RcBuf/CFPtr | [papers/sosp/2023/cornflakes](papers/sosp/2023/cornflakes) |

### EuroSys / NeurIPS

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Stateful Large Language Model Serving with Pensieve | EuroSys 2025 | 有状态 LLM 服务 · 会话 KV 跨请求复用 · 多轮连续性 | [papers/eurosys/2025/pensieve](papers/eurosys/2025/pensieve) |
| KVFlow: Efficient Prefix Caching for Accelerating LLM-Based Multi-Agent Workflows | NeurIPS 2025 | 多 Agent 工作流 · Agent Step Graph · steps-to-execution 驱逐 · KV 预取 | [papers/neurips/2025/kvflow](papers/neurips/2025/kvflow) |

### ASPLOS / HPCA / ISCA

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| PIM Is All You Need: A CXL-Enabled GPU-Free System for Large Language Model Inference（CENT） | ASPLOS 2025 | CXL PIM · GPU-free 推理 · 近存计算 · LLM 服务 | [papers/asplos/2025/cent-pim-gpu-free](papers/asplos/2025/cent-pim-gpu-free) |
| vAttention: Dynamic Memory Management for Serving LLMs without PagedAttention | ASPLOS 2025 | CUDA 虚存 · 原生按需分页 · 消除应用层碎片 · 延迟绑定 | [papers/asplos/2025/vattention](papers/asplos/2025/vattention) |
| BitDecoding: Unlocking Tensor Cores for Long-Context LLMs with Low-Bit KV Cache | HPCA 2026 | KV Cache 量化 · Tensor Core · mpGEMM · 布局自诱导 · GPU 体系结构 | [papers/hpca/2026/bitdecoding](papers/hpca/2026/bitdecoding) |
| CXLfork: Fast Remote Fork over CXL Fabrics | ASPLOS 2025 | RPC 加速 · 跨节点 remote fork · 零拷贝 restore · 集群级去重 · CXL-porter 扩缩容 | [papers/asplos/2025/cxlfork](papers/asplos/2025/cxlfork) |
| TPP: Transparent Page Placement for CXL-Enabled Tiered Memory | ASPLOS 2023 | 分层内存 · 页级降级/提升 · 分配与回收解耦 · Linux 5.18 落地 | [papers/asplos/2023/tpp-asplos23](papers/asplos/2023/tpp-asplos23) |
| A4: Microarchitecture-Aware LLC Management for Datacenter Servers with Emerging I/O Devices | ISCA 2025 | LLC 管理 · DCA/inclusive ways 竞争 · CAT + 硬件计数器 · 高优先级 +51% | [papers/isca/2025/a4-llc](papers/isca/2025/a4-llc) |
| Revelator: Rapid Data Fetching via System-Software-Guided Hash-based Speculative Address Translation | ISCA 2026 | 推测式地址转换 · OS 分层哈希放置 · TLB miss 预测取数 · Linux 6.10.8 原型 · 16 核 1.50× | [papers/isca/2026/revelator](papers/isca/2026/revelator) |

### FAST / ATC / NSDI

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| FastServe: Iteration-Level Preemptive Scheduling for Large Language Model Inference | NSDI 2026 | LLM 服务 · 迭代级抢占 · Skip-join MLFQ · 调度感知 KV 迁移 | [papers/nsdi/2026/fastserve](papers/nsdi/2026/fastserve) |
| Mooncake: A KVCache-centric Disaggregated Architecture for LLM Serving | FAST 2025 最佳论文 | KVCache 中心 · PD 分离 · 全集群 KV 池（CPU/DRAM/SSD/NIC） · SLO 全局调度 | [papers/fast/2025/mooncake](papers/fast/2025/mooncake) |
| IMPRESS: An Importance-Informed Multi-Tier Prefix KV Storage System for LLM Inference | FAST 2025 | 重要性感知 · prefix KV · GPU/CPU/SSD 多层放置 · 语义存储 | [papers/fast/2025/impress](papers/fast/2025/impress) |
| KVCache Cache in the Wild: Characterizing and Optimizing KVCache Cache at a Large Cloud Provider | ATC 2025 | 生产负载特征化 · 负载感知驱逐 · prefix 复用 · 云厂商实践 | [papers/atc/2025/kvcache-wild](papers/atc/2025/kvcache-wild) |
| HydraRPC: RPC in the CXL Era | ATC 2024 | RPC 加速 · CXL HDM 共享内存 · 免序列化 · 队列传引用 · 免忙等通知 | [papers/atc/2024/hydrarpc](papers/atc/2024/hydrarpc) |
| FusionANNS: An Efficient CPU/GPU Cooperative Processing Architecture for Billion-scale Approximate Nearest Neighbor Search | FAST 2025 | 图向量检索 · 入门级 GPU+SSD · 多级索引 · 启发式重排 · I/O 去重 · 性价比 | [papers/fast/2025/fusionanns](papers/fast/2025/fusionanns) |
| BGL: GPU-Efficient GNN Training by Optimizing Graph Data I/O and Preprocessing | NSDI 2023 | 图神经网络训练 · 动态特征缓存 · 缓存-采样协同 · 图划分 · 资源隔离 | [papers/nsdi/2023/bgl](papers/nsdi/2023/bgl) |
| eRPC: Datacenter RPCs can be General and Fast | NSDI 2019 | 小包传输 · 轮询/批量 · 会话与信用 · 单核 10M RPC/s | [papers/nsdi/2019/erpc-nsdi19](papers/nsdi/2019/erpc-nsdi19) |
| Reexamining Direct Cache Access for Multi-hundred-gigabit Networks | ATC 2020 | DDIO 反向工程 · 2/11 路 LLC · in-flight 窗口 · 按设备关 DCA | [papers/atc/2020/ddio-atc20](papers/atc/2020/ddio-atc20) |
| NSight: How to diagnose nanosecond network latencies in rich end-host stacks | NSDI 2022 | 尾延迟 · 纳秒级全栈追踪 · 跨时钟域换算 · 中断合并 180 µs | [papers/nsdi/2022/nsight-nsdi22](papers/nsdi/2022/nsight-nsdi22) |

### ICLR / ICML / NeurIPS / MLSys

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| SOLA: Optimizing SLO Attainment for Large Language Model Serving with State-Aware Scheduling | MLSys 2025 | LLM 服务 · 状态感知调度 · TTFT/TPOT · SLO 达标率 | [papers/mlsys/2025/sola](papers/mlsys/2025/sola) |
| IceCache: Memory-Efficient KV-Cache Management for Long-Sequence LLMs | ICLR 2026 | LLM 推理 · KV Cache 卸载 · 语义聚簇分页 · ANN 索引（DCI-tree） | [papers/iclr/2026/icecache](papers/iclr/2026/icecache) |
| EntroKV: Entropy-Guided Dynamic Budget Allocation for KV-Cache Compression | ICML 2026 | KV Cache 压缩 · 熵引导动态预算 · 长上下文推理 | [papers/icml/2026/entrokv-entropy-budget](papers/icml/2026/entrokv-entropy-budget) |
| SuperInfer: SLO-Aware Rotary Scheduling and Memory Management for LLM Inference on Superchips | MLSys 2026 | SLO 感知调度 · EEVDF 式轮转（VLT/LVF） · 全双工 KV 卸载 · NVLink-C2C · GH200 | [papers/mlsys/2026/superinfer](papers/mlsys/2026/superinfer) |
| Marconi: Prefix Caching for the Era of Hybrid LLMs | MLSys 2025 | Hybrid LLM 前缀缓存 · 复用预测 admission/eviction · 循环状态不可回滚 · 命中率 34.4× | [papers/mlsys/2025/marconi](papers/mlsys/2025/marconi) |

### SIGCOMM / INFOCOM / SIGMOD

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| BROS: Efficient LLM Serving on Hybrid Real-time and Best-effort Requests | INFOCOM 2026 | LLM 服务 · RT/BE 混部 · 迭代级优先级打包调度 · 自适应批大小 · 双向 KV 块布局 · 惰性检查点 | [papers/infocom/2026/infocom26-bros](papers/infocom/2026/infocom26-bros) |
| KVServe: Service-Aware KV Cache Compression for Communication-Efficient Disaggregated LLM Serving | SIGCOMM 2026 | KV 通信压缩 · 服务感知在线选型 · 贝叶斯剖析 · 上下文 bandit · PD/KV 分离 | [papers/sigcomm/2026/kvserve](papers/sigcomm/2026/kvserve) |
| UBEP: Re-architecting Expert Parallelism Communication Library for Production Superpods | SIGCOMM 2026 | RPC 加速 · MoE All-to-All 重构 · 内核分解 · Data-as-Flag 同步 · 层级 token 调度 | [papers/sigcomm/2026/ubep](papers/sigcomm/2026/ubep) |
| Beluga: A CXL-Based Memory Architecture for Scalable and Efficient LLM KVCache Management | SIGMOD 2026 | CXL 2.0 交换机 · 内存语义访问（load/store） · 软件缓存一致性 · KVCache 池化 · DAX/mmap | [papers/sigmod/2026/beluga](papers/sigmod/2026/beluga) |
| High-Throughput, Cost-Effective Billion-Scale Vector Search with a Single GPU（GustANN） | SIGMOD 2026 | 图向量检索 · 单 GPU 十亿级 · CPU 辅助传输 · pivot 图负载均衡 · QPS/$ 性价比 | [papers/sigmod/2026/gustann](papers/sigmod/2026/gustann) |
| CMANNS: GPU-Accelerated Graph Index Construction for ANNS via Compute–Memory Disaggregation | SIGMOD 2026 | 图索引构建 · 计算内存分解 · Tensor Core GEMM · 双缓冲流水线 · 片上局部性 | [papers/sigmod/2026/cmanns](papers/sigmod/2026/cmanns) |
| SWIFT: Enabling Large-Scale Temporal Graph Learning on a Single Machine | SIGMOD 2025 | 时序图学习 · 二级存储 T-GNN 训练 · 桶式流水线 · GPU/主存/SSD 三级数据流 | [papers/sigmod/2025/swift](papers/sigmod/2025/swift) |
| Sherman: A Write-Optimized Distributed B+Tree Index on Disaggregated Memory | SIGMOD 2022 | 解耦内存 · 条目级双版本 · NIC 片上锁表 · 偏斜写 24.7×/35.8× | [papers/sigmod/2022/sherman-sigmod22](papers/sigmod/2022/sherman-sigmod22) |

### WWW

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Think Then Recommend: An LLM-Powered Multi-Agent Framework for Personalized Conversational Recommender System in E-Commerce（TTR） | WWW 2026 | 电商对话式推荐 · LLM 多智能体 · 对话意图 + 历史行为生成式补全 · 结构化意图对齐商品 schema · 偏好对齐重排 · 可解释/可控/鲁棒 · 京东生产部署 A/B +12.3% | [papers/www/2026/ttr-conversational-recommendation](papers/www/2026/ttr-conversational-recommendation) |

### ICDE / VLDB

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| CAGRA: Highly Parallel Graph Construction and Approximate Nearest Neighbor Search for GPUs | ICDE 2024 | 图向量检索 · GPU 原生图 · 秩重排序 · 定度有向图 · 已入 cuVS/RAFT | [papers/icde/2024/cagra](papers/icde/2024/cagra) |
| GPU-Native Approximate Nearest Neighbor Search with IVF-RaBitQ: Fast Index Build and Search | VLDB 2026 | 图向量检索 · IVF+RaBitQ 量化 · 1-bit 码即计算格式 · 融合内核 · 已入 cuVS | [papers/vldb/2026/ivfrabitq-gpu](papers/vldb/2026/ivfrabitq-gpu) |
| Timestamp Approximate Nearest Neighbor Search over High-Dimensional Vector Data（TANNS） | ICDE 2025 | 时间戳 ANNS · 时间戳图 · 历史邻居树 · 时间局部性 · 版本化索引 | [papers/icde/2025/tanns](papers/icde/2025/tanns) |
| TGL: A General Framework for Temporal GNN Training on Billion-Scale Graphs | PVLDB 2022 | 时序图神经网络 · 十亿级时序边 · Temporal-CSR · 随机分块调度 · 多 GPU 训练 | [papers/pvldb/2022/tgl](papers/pvldb/2022/tgl) |
| PetPS: Supporting Huge Embedding Models with Persistent Memory | VLDB 2023 | 参数服务器 · PM 哈希索引（单次介质读） · NIC DMA 聚合 · 快手生产 TCO −30% | [papers/vldb/2023/petps](papers/vldb/2023/petps) |

### IPDPS

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Reforge: Low-Latency Distributed GNN Serving with Selective Embedding Recomputation | IPDPS 2026 | GNN 在线服务 · 预计算 embedding 选择性重计算 · 计算图并行 · 数据依赖感知 | [papers/ipdps/2026/reforge](papers/ipdps/2026/reforge) |

### 期刊与其他

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Semantic Tensor-Aware Paging (STAP): Re-Engineering the Linux Kernel for High-Efficiency Distributed LLM Inference | JSEE 期刊 2026 | Linux 内核 · 虚存管理 · 语义分页 · 内存回收（vmscan/LRU） | [papers/jsee/2026/stap](papers/jsee/2026/stap) |
| A Tiered Memory Architecture for Semantic OS: From 4-bit KV Compression to Cold-Storage Swapping | Zenodo 预印本 2025 | Semantic OS · 4-bit 对称量化 · 语义寻址（S-MMU） · 可验证拒绝 | [papers/zenodo/2025/semantic-os-tiered-memory](papers/zenodo/2025/semantic-os-tiered-memory) |
| Modular Intelligence Spaces (MIS): An eBPF-Based Secure Execution Environment for Autonomous AI Agents | Zenodo 预印本 2026 | eBPF-LSM · inode 级 TOCTOU 免疫 · 双 Bloom 过滤器（CVE 响应 <30s） · 三路日志防投毒 · 对抗测试零逃逸 | [papers/zenodo/2026/mis-ebpf-agent-sandbox](papers/zenodo/2026/mis-ebpf-agent-sandbox) |
| Agent-Warden: eBPF-Based Kernel-Native Process-File Provenance Tracking for LLM Agents | IEEE TPS-ISA 2026 | eBPF 溯源 · 六原子操作因果代数 · 返回侧钩子 · task/inode local storage 双后端 · 开销 0.2–3.5% | [papers/tps/2026/agent-warden](papers/tps/2026/agent-warden) |
| Grimlock: Guarding High-Agency Systems with eBPF and Attested Channels（Roblox） | AgenticOS@ASPLOS 2026 | Agent 间通信安全 · eBPF 无旁路强制 · kTLS 通道绑定 · 后握手远程证明 · Scope Token（无实验数据） | [papers/arxiv/2026/grimlock](papers/arxiv/2026/grimlock) |
| Tales of the Tail: Hardware, OS, and Application-level Sources of Tail Latency | SoCC 2014 | 尾延迟归因 · CFS 非 FIFO · 中断集中专核 · C-state/NUMA | [papers/socc/2014/tales-of-the-tail](papers/socc/2014/tales-of-the-tail) |
| Demystifying CXL Memory with Genuine CXL-Ready Systems and Devices | MICRO 2023 | CXL 实测 · 真器件 vs NUMA 模拟 · Caption 运行时页比例 | [papers/micro/2023/demystifying-cxl](papers/micro/2023/demystifying-cxl) |

### arXiv 预印本

| 论文 | 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| PEEK: Predictive Queue-Informed KV Cache Management for LLM Serving | 2026（v2） | 前缀复用 · 队列感知调度 · KV 淘汰 · 公平性 | [papers/arxiv/2026/peek](papers/arxiv/2026/peek) |
| Lynx: Progressive Speculative Quantization for accelerating KV Transfer in Long-Context Inference | 2026 | KV 传输加速 · PD 分离推理 · Anchor/Residual 双流渐进传输 · 分层非线性量化 · 投机解码验证 · Ascend NPU | [papers/arxiv/2026/lynx-speculative-kv-transfer](papers/arxiv/2026/lynx-speculative-kv-transfer) |
| SparseServe: Unlocking Parallelism for Dynamic Sparse Attention in Long-Context LLM Serving | 2025 | LLM 服务 · KV Cache · 动态稀疏注意力 · 异构内存（HBM–DRAM） | [papers/arxiv/2025/sparseserve](papers/arxiv/2025/sparseserve) |
| From Tensor Buffer to Distributed Memory Hierarchy: A Survey of KV Cache Management for LLM Serving | 2026 | KV Cache 综述 · 四轴分类法 · 五原型 · RDMA/CXL 异构互连 · 度量缺口 | [papers/arxiv/2026/kv-cache-management-survey](papers/arxiv/2026/kv-cache-management-survey) |
| MemExplorer: Navigating the Heterogeneous Memory Design Space for Agentic Inference NPUs | 2026 | 异构内存 · NPU 设计空间探索 · MOBO · PD 分解 · 3D-SRAM/HBF | [papers/arxiv/2026/memexplorer](papers/arxiv/2026/memexplorer) |
| A Photonic-CXL Memory Appliance for Scalable KV Cache Management in LLM Inference（Marvell PFMA） | 2026 | 光子 CXL · 无源光纤 shuffle · KV Cache 池化 · 32TB 共享内存 · 内存墙 | [papers/arxiv/2026/photonic-cxl-memory-appliance](papers/arxiv/2026/photonic-cxl-memory-appliance) |
| HiSparse: Scaling Sparse-Attention Decoding with Hierarchical KV Cache Management | 2026 | 稀疏注意力 · 层级 KV Cache 管理 · LRU 热缓存 · 长上下文解码 · SGLang | [papers/arxiv/2026/hisparse-hierarchical-kv](papers/arxiv/2026/hisparse-hierarchical-kv) |
| SAC: Disaggregated KV Cache System for Sparse Attention LLMs with CXL | 2026 | CXL 分解内存 · 稀疏注意力 KV Cache · 按需读取 · 分离式推理 | [papers/arxiv/2026/sac-cxl-sparse-attention-kv](papers/arxiv/2026/sac-cxl-sparse-attention-kv) |
| DASC: Decay-Aware State Compression for Hybrid Linear-Attention Serving | 2026 | 混合线性注意力 · 状态检查点压缩 · retention horizon · ragged 布局 · TP 均衡 | [papers/arxiv/2026/dasc-state-compression](papers/arxiv/2026/dasc-state-compression) |
| ReplaySSM: Cache SSM Inputs, Not State | 2026 | SSM/GDN 状态管理 · 检查点+输入缓冲 · 访存减半 · 投机回滚指针化 · 读写精度分离（已入 TRT-LLM/vLLM/FlashInfer） | [papers/arxiv/2026/replayssm](papers/arxiv/2026/replayssm) |
| LinearKV: One Cached State Suffices for Position-Independent Caching in Hybrid LLMs | 2026 | Hybrid PIC · 解耦初始化 · 单状态足够 · 训练无关 | [papers/arxiv/2026/linearkv](papers/arxiv/2026/linearkv) |
| DeltaLog: Deferred Materialization of Recurrent States for Linear Attention Decoding | 2026 | 循环状态延迟物化 · 基状态+更新日志 · 写流量 1/7.83 · GDN/KDA/RWKV6 | [papers/arxiv/2026/deltalog](papers/arxiv/2026/deltalog) |
| KVBuffer: IO-aware Serving for Linear Attention | 2026 | 线性注意力 IO-aware serving · KV 缓冲分块更新 · 以读换写 · 投机解码 5× | [papers/arxiv/2026/kvbuffer](papers/arxiv/2026/kvbuffer) |
| DAMP: Decay-Aware Mixed-Precision Recurrent-State Quantization | 2026 | GDN/KDA 状态 PTQ · 衰减感知混合精度 · 9.9 bit 近无损 · 状态存储 −69.1% | [papers/arxiv/2026/damp](papers/arxiv/2026/damp) |
| Just Let Linear States Forget the Distant Past: Prefix Caching via Suffix Replay（SuffixReplay） | 2026 | 免检查点前缀缓存 · 稀疏 anchor + 后缀重放 · 任意页边界复用 · SGLang 集成 | [papers/arxiv/2026/suffixreplay](papers/arxiv/2026/suffixreplay) |
| SketchSSM: Write to the Full State, Read from a Compact Sketch | 2026 | 状态读侧近似 · 固定 query 基底 sketch · 读流量 ~10×↓ · Mamba-2/GDN/KDA | [papers/arxiv/2026/sketchssm](papers/arxiv/2026/sketchssm) |
| HYPIC: Accelerating Hybrid-Attention LLM Serving with Position-Independent Caching | 2026 | Hybrid PIC 首创 · segment-cumulative 转移算子 · seam window 修复 · 段并行 · TTFT −3.25× | [papers/arxiv/2026/hypic](papers/arxiv/2026/hypic) |
| Continnum: Efficient and Robust Multi-Turn LLM Agent Scheduling with KV Cache Time-to-Live | 2026（PVLDB 2027） | Agent 多轮调度 · KV TTL 钉住 · 工具调用停顿 · program 级 FCFS · JCT 8.18× | [papers/arxiv/2026/continuum-kv-ttl](papers/arxiv/2026/continuum-kv-ttl) |
| Irminsul: MLA-Native Position-Independent Caching for Agentic LLM Serving | 2026 | 内容寻址缓存 · MLA δ 旋转修正 · CDC 分块 · agentic 位置漂移 · 恢复 ~83% | [papers/arxiv/2026/irminsul-agentic-pic](papers/arxiv/2026/irminsul-agentic-pic) |
| RedKnot-MLA: Multi-Head Offline-Online Reuse for DeepSeek-V4 Long-Context Serving | 2026 | MLA 单 latent 流按头复用 · MLA-Off/Online · RoPE 重定位 · 证据分级评估 | [papers/arxiv/2026/redknot-mla](papers/arxiv/2026/redknot-mla) |
| Equilibria: Fair Multi-Tenant CXL Memory Tiering At Scale | 2026 | CXL 分层 · 多租户公平（保底/上限） · promotion 四次方节流 · thrashing 抑制 · Meta 生产 · 补丁进上游 | [papers/arxiv/2026/equilibria](papers/arxiv/2026/equilibria) |
| DeepSeek Elastic Compute (DSec): A Sandbox Infrastructure for Effective Agentic Training at Scale | 2026 | Agentic RL 沙箱平台 · 四后端统一 SDK · 可组合 EROFS 环境层 · 按需镜像加载 · 高密度超配（pmem/DAMON/core scheduling） · RL 抢占协同 · 日建 300 万沙箱 | [papers/arxiv/2026/dsec-deepseek](papers/arxiv/2026/dsec-deepseek) |
| Jasper: ANNS Quantized for Speed, Built for Change on GPU | 2026 | GPU 图索引 · Vamana · RaBitQ 量化 · 无锁流式插入 · 融合查询内核 | [papers/arxiv/2026/jasper](papers/arxiv/2026/jasper) |
| GrAND: GPU-based Dynamic Graph Indexes for Approximate Nearest Neighbour Search | 2026（PVLDB 2027 投稿） | GPU 图索引动态更新 · 批量无锁修复 · 按需 CSR 反向图 · 原位删除 · Vamana/CAGRA | [papers/arxiv/2026/grand](papers/arxiv/2026/grand) |
| Governing the KV Cache: Preventing Timing Side-Channel Leakage in Multi-Tenant LLM Inference（KVGov） | 2026 | 多租户 KV 时序侧信道 · HMAC 命名空间隔离 · 三攻击族防御 · 保留 93% 缓存收益 | [papers/arxiv/2026/kvgov-multitenant](papers/arxiv/2026/kvgov-multitenant) |
| An Internet for the KV Cache: Rethinking Classical Infrastructure Boundaries in the LLM Inference Age | 2026（愿景） | KV 内容分发 · 跨云算存解耦 · Store Anywhere Use Everywhere · 网络一等资源 | [papers/arxiv/2026/internet-for-kv](papers/arxiv/2026/internet-for-kv) |
| RiftANN: Efficient Graph Traversal for Vector Search with RDMA-Based Memory Disaggregation | 2026 | 图向量检索 · RDMA 分解内存 · 压缩向量导航 · impact gate · 单边 RDMA 流水线 | [papers/arxiv/2026/riftann](papers/arxiv/2026/riftann) |
| Telepathic Datacenters: Fast RPCs using Shared CXL Memory（RPCool） | 2024 | RPC 加速 · CXL 共享内存指针传递 · 免序列化 · seal/sandbox 隔离 · RDMA fallback | [papers/arxiv/2024/rpcool](papers/arxiv/2024/rpcool) |
| Making Caches Work for Graph Analytics（Cagra） | arXiv 2016 / IEEE BigData 2017 | 图分析 · CSR 分段 · 顶点聚簇 · cache-aware merge · 最高 5× | [papers/arxiv/2018/making-caches-work](papers/arxiv/2018/making-caches-work) |
| DMG: A Scalable and Efficient Memory-Disaggregated Graph Processing System | arXiv 2026 | 图处理 · 解耦内存 · 32 B 索引 · 合并取数 · 4.9×/18.9× | [papers/arxiv/2026/dmg](papers/arxiv/2026/dmg) |
| StrataCL: Fabric-Native Communication Library for Production Supernodes | 2026 | RPC 加速 · 超节点 Fabric-Native 通信库 · registration-on-allocation · NPU SDMA 卸载 · CloudMatrix384 | [papers/arxiv/2026/stratacl](papers/arxiv/2026/stratacl) |
| gpu_ext: Extensible OS Policies for GPUs via eBPF | 2025-12（ASPLOS '27 工作） | GPU eBPF · SM 级负载失衡刻画（127×） · warp-uniform 验证 · MoE expert offload decode 4.8× · 多租户 P99 −95% | [papers/arxiv/2025/gpu-ext-ospolicies](papers/arxiv/2025/gpu-ext-ospolicies) |
| The Fabric Is the Cluster Driver: Cross-Layer eBPF Policies for GPU–CXL Fabrics（fabric_ext） | 2026 | 跨设备 eBPF 策略 · 语义移动图 · 一致性分级 BPF map · 跨设备 effect verifier · 建模数据搬运加速 2.34×（拷贝路径优化后 3.47×） | [papers/arxiv/2026/fabric-ext-cluster-driver](papers/arxiv/2026/fabric-ext-cluster-driver) |
| FlowPrefill: Decoupling Preemption from Prefill Scheduling Granularity to Mitigate Head-of-Line Blocking in LLM Serving | 2026 | 算子级抢占 · 事件驱动调度 · S-EDF · SLO 感知批处理 · goodput 5.6× · 抢占阻塞 <4.5ms | [papers/arxiv/2026/flowprefill](papers/arxiv/2026/flowprefill) |
| Agent.xpu: Efficient Scheduling of Agentic LLM Workloads on Heterogeneous SoC | ICCD 2026 | 异构 SoC（NPU/iGPU）Agent 调度 · HEG 异构执行图 · 细粒度抢占 <100ms · slack 感知搭载 · 主动吞吐 4.9× · 响应延迟 −91% | [papers/arxiv/2026/agent-xpu](papers/arxiv/2026/agent-xpu) |
| Cuprobe: Precise and Efficient GPU Profiling with eBPF-enabled Instrumentation | 预印本（匿名投稿稿） | eBPF 字节码动态 PTX 注入 GPU kernel · Cuprobe Gate（MPK+CFI） · 自修改代码 patch <20µs · 单探针 <1µs · MemTrace 开销 <3% | [papers/preprint/2026/cuprobe](papers/preprint/2026/cuprobe) |
| AgentCgroup: Understanding and Controlling OS Resources of AI Agents | 2026（v3） | Agent 资源刻画（OS 层占延迟 55–60%） · 工具调用粒度 cgroup v2 · sched_ext/memcg_bpf_ops · 意图驱动双向协同 · P95 −29% | [papers/arxiv/2026/agentcgroup](papers/arxiv/2026/agentcgroup) |
| AKTS: Sub-Microsecond Kernel Policy Switching for Language-Model Agents | NeurIPS 2026 MLSys WS（预印本） | 策略切换执行器 · 加载时验证 + 尾调用派发 · 写整数生效 p50 920ns · 无效索引 60217 次安全回落 | [papers/arxiv/2026/akts](papers/arxiv/2026/akts) |
| ActPlane: Programmable OS-Level Policy Enforcement for Agent Harnesses | 2026 | eBPF 内核策略引擎 · Agent harness 挂载 · 决策合规率 75.8%（+22–31pp） · 阻止 74% 不安全行为 · 开销 1.9–8.4% | [papers/arxiv/2026/actplane](papers/arxiv/2026/actplane) |
| AgentSentinel: An End-to-End and Real-Time Security Defense Framework for Computer-Use Agents | 2025-09 | eBPF 轨迹采集 · LLM 审计 · 计算机使用 Agent 实时拦截 · 60 场景防御成功率 79.6% | [papers/arxiv/2025/agentsentinel](papers/arxiv/2025/agentsentinel) |
| ContractWarden: Kernel-Enforced Damage Boundaries for AI Agents via Human-Authorized Contracts | 2026-09（预印本） | eBPF LSM 人类授权资产合约 · 授权三分离 · task/inode storage 状态 · 19 属性 570 次全过 · VM 开销 11.96% 低于 ActPlane | [papers/arxiv/2026/contractwarden](papers/arxiv/2026/contractwarden) |
| eBPF-PATROL: Protective Agent for Threat Recognition and Overreach Limitation | 2025-11（预印本） | eBPF 系统调用拦截 · 参数+容器上下文策略 · YAML 声明式 · 响应 23µs · 开销 <2.5% | [papers/arxiv/2025/ebpf-patrol](papers/arxiv/2025/ebpf-patrol) |
| eInfer: Unlocking Fine-Grained Tracing for Distributed LLM Inference with eBPF | eBPF Workshop@SIGCOMM 2025 | 分布式推理逐请求追踪 · CoTrace trace_id 四路传播 · CUPTI 偏差 <20µs · 开销 0.51% | [papers/ebpf-sigcomm/2025/einfer](papers/ebpf-sigcomm/2025/einfer) |