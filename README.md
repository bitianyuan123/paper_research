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

### 2026-11-04 补齐归档（15 篇完整详解：原图解读 / 前后对比 / 时序 / IPO / 技术点总结）

覆盖六条证据链：L1 状态管理底座、L2 PD 分离、L3 非前缀复用、L4 单边远端内存、L5 PS 与训练通信、L6 GR 状态合流（EMB×KV）。综合分析另见 UB/URMA/UB.MEM 综合研究交付件（本仓库外）。

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Efficient Memory Management for LLM Serving with PagedAttention（vLLM） | SOSP 2023 | KV Cache · OS 分页范式 · 块表/CoW · token 占比 96.3% · 吞吐 2–4× | [papers/sosp/2023/vllm-pagedattention](papers/sosp/2023/vllm-pagedattention) |
| DistServe: Disaggregating Prefill and Decoding for Goodput-optimized LLM Serving | OSDI 2024 | PD 分离 · goodput min→加权和 · M/D/1 定标 · KV 传输 <0.1% | [papers/osdi/2024/distserve](papers/osdi/2024/distserve) |
| InfiniGen: Efficient KV Cache Management for Generative Inference with Dynamic Context Loading | OSDI 2024 | KV offloading · 层间预演 · 正交 skewing · 投机预取 <10% · 3.00× | [papers/osdi/2024/infinigen](papers/osdi/2024/infinigen) |
| CacheGen: KV Cache Compression and Streaming for Fast Generative LLM Serving | SIGCOMM 2024 | KV 码流化 · delta+分层量化+算术编码 · 3.5–4.3× · TTFT 3.2–4.7× | [papers/sigcomm/2024/cachegen](papers/sigcomm/2024/cachegen) |
| CacheBlend: Fast LLM Serving for RAG with Cached Knowledge Fusion | EuroSys 2025（最佳论文） | 非前缀 KV 复用 · HKVD 选择性重算 15% · TTFT 2.2–3.3× | [papers/eurosys/2025/cacheblend](papers/eurosys/2025/cacheblend) |
| EPIC: Efficient Position-Independent Caching（LegoLink） | ICML 2025 | PIC compile/link · attention sink 静态修复 O(kN) · 动态选点税删除 · TTFT 8× | [papers/icml/2025/epic-position-independent-caching](papers/icml/2025/epic-position-independent-caching) |
| Actions Speak Louder than Words（HSTU 生成式推荐） | ICML 2024 | GR 序列转导 · pointwise 聚合 · encoder KV caching · 在线 +12.4% | [papers/icml/2024/hstu-generative-recommenders](papers/icml/2024/hstu-generative-recommenders) |
| RACER: When KV Meets Embeddings | SC 2026 | EMB×KV 同构 · α 漂移 0.35 · 三层 PPO 32µs · 联合路由 P99 −24–38% | [papers/sc/2026/racer-emb-kv](papers/sc/2026/racer-emb-kv) |
| Scaling Distributed Machine Learning with the Parameter Server | OSDI 2014 | PS 奠基 · range 抽象 · τ 一致性谱系 · KKT 过滤 · <1s 恢复 | [papers/osdi/2014/parameter-server](papers/osdi/2014/parameter-server) |
| AdaEmbed: Adaptive Embedding Size for Deep Recommendation Models | OSDI 2023 | in-training 剪枝 · EI=freq×‖g‖ · 触发式 · VHPI 指针化 · 体积 −35–60% | [papers/osdi/2023/adaembed](papers/osdi/2023/adaembed) |
| Wukong: Towards a Scaling Law for Large-Scale Recommendation | ICML 2024 | 稠密 scaling · 堆叠 FMB 阶数 2^l · 0.1%/4× · 108 GFLOP/example | [papers/icml/2024/wukong-scaling-law](papers/icml/2024/wukong-scaling-law) |
| A Unified Architecture for Accelerating Distributed DNN Training in Heterogeneous GPU-CPU Clusters（BytePS） | OSDI 2020 | 通信调度 · Summation Service · all-reduce/PS 统一(k 维) · 256 GPU 快至 245% | [papers/osdi/2020/byteps](papers/osdi/2020/byteps) |
| FUSEE: A Fully Memory-Disaggregated Key-Value Store | FAST 2023 | 完全内存解耦 · 索引入池 · SNAPSHOT 协议 · 128 客户端 4.9× | [papers/fast/2023/fusee](papers/fast/2023/fusee) |
| FaRM: Fast Remote Memory | NSDI 2014 | 单边 RDMA KV · 锁自由读 1.04 RTT · 146M ops/s · region 三合一 | [papers/nsdi/2014/farm-fast-remote-memory](papers/nsdi/2014/farm-fast-remote-memory) |
| No Buffer, No Bottleneck（DirectKV） | OSDI 2026 | 零拷贝 KV offload · CPU-aware tiling · C2C 900GB/s · 传输 −50%/显存 −43% | [papers/osdi/2026/no-buffer-no-bottleneck](papers/osdi/2026/no-buffer-no-bottleneck) |

### 2026-11-05 补齐与升级归档（UB 生产系统 / CXL 池化·DB·KV / 图存储 / stub 重做）

本轮新增 9 篇完整归档并将 8 篇既有归档升级为 v2 十章结构（原始原理图解读 / 技术点前后对比 / IPO 变化表 / 方向特化节）。综合分析（硬件技术详解 / URMA vs UB.MEM / 短中长期路线图）另见本仓库外的三份交付物。重复目录处理：`arxiv/2025/ub-mesh`（仅 PDF）已删除，canonical 归档为 `micro/2025/ub-mesh-nd-fullmesh`（v2 完整版）。

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| CloudMatrix-384: Serving Large Language Models on Huawei CloudMatrix384 | arXiv 2025（2506.12708v3） | UB 超节点生产推理 · 逻辑单机（跨节点衰减 <3%）· Dispatch EP256 152 µs/54 GB/s vs H800 DeepEP 194/39 · AIV 直写内存语义 · EMS Context Cache 90% 复用 → 吞吐 2.28× | [papers/arxiv/2025/cloudmatrix384](papers/arxiv/2025/cloudmatrix384) |
| Huawei Cloud Model-as-a-Service on the CloudMatrix384 SuperPod（XDeepServe） | arXiv 2025（2508.02520v6） | 768 die SuperPod · MTE 内存语义（<1 MB send <20 µs）与 NPU-Direct URMA 分工 · 2,400 tokens/s/chip @TPOT 50 ms · MTP 接受率 90% · 生产 TTFT 900 ms | [papers/arxiv/2025/xdeepserve](papers/arxiv/2025/xdeepserve) |
| Pond: CXL-Based Memory Pooling Systems for Cloud Platforms | ASPLOS 2023 | CXL 池化奠基 · EMC 小池 8–16 socket +70–90 ns · zNUMA 零核节点 · 双 ML 预测 · DRAM −7~9%（PDM 5%/TP 98%）· Azure 生产 trace 驱动 | [papers/asplos/2023/pond](papers/asplos/2023/pond) |
| Tigon: A Distributed Database for a CXL Pod | OSDI 2025 | CXL pod 数据库 · 8 B HWcc 原子记录 + SWcc 分层 · 执行期 0 消息（基线 3.3–4.1 条/事务）· TPC-C +75%/2.5× · vs RDMA 型 Motor 15.9–18.5× | [papers/osdi/2025/tigon](papers/osdi/2025/tigon) |
| Duhu: Shared Disaggregated Memory for Distributed Data Processing | OSDI 2026 | SDM 共享不可变对象传引用 · Duhu-Channel 3.8 µs@3M RPS（RDMA 11.74 µs@1M）· fan-out 阻塞 1/2.80–4.29 · shuffle 后续阶段 3.59–13.81× | [papers/osdi/2026/duhu](papers/osdi/2026/duhu) |
| RapidStore: An Efficient Dynamic Graph Storage System for Concurrent Queries | PVLDB 2025（arXiv 2507.00839） | 动态图存储（图数据库方向）· 并发查询 | [papers/vldb/2025/rapidstore](papers/vldb/2025/rapidstore) |
| TuskFlow: An Efficient Graph Database for Long-Running Transactions | PVLDB 2025 Industry（Neo4j） | 长事务图数据库（图数据库方向） | [papers/vldb/2025/tuskflow](papers/vldb/2025/tuskflow) |
| CXL-ANNS: Software-Hardware Collaborative Memory Disaggregation and Computation for Billion-Scale ANN Search | USENIX ATC 2023（KAIST/Panmnesia；目录按 TOS 2024 扩展版归档） | CXL 内存分解 + 十亿级 ANN 检索 · 软硬协同 · 内存语义随机读适配向量检索 | [papers/tos/2024/cxl-anns](papers/tos/2024/cxl-anns) |
| No Compromises: Distributed Transactions with Consistency, Availability, and Performance（FaRM'15） | SOSP 2015（Microsoft Research） | RDMA one-sided 分布式事务奠基 · OCC + 单边读 · 90 机 140M TATP 事务/s · TPC-C 4.5M new-order/s · 恢复 <40 ms · 提交消息省 44% | [papers/susp/2015/farm-kv](papers/susp/2015/farm-kv) |

本轮升级为 v2 完整详解的既有归档（原索引条目仍有效）：Pond/Tigon/Duhu（旧版 7 章重写为 10 章）；Semantic OS（12K stub → 396K 全文核验版）；FederatedCoherence（77K/1 图 → 760K/5 图 6 SVG）；QPExhaustion（185K/4 图 → 836K/14 图）；Internet-for-KV（393K/2 图 → 632K/3 图 6 SVG）；TrEnv-X（138K → 624K v2）；RDMASyncGuidelines（59K → 484K v2）。

**缺原始论文、已移出交付范围的归档（1 篇）**：Anemoi（*Rethinking Virtual Machines Live Migration for Memory Disaggregation*，IEEE TPDS 36(11):2310–2324，2025-08-18 在线、2025-11 见刊，DOI 10.1109/TPDS.2025.3597149；前驱会议版为 IEEE CLUSTER 2023，DOI 10.1109/CLUSTER52292.2023.00020）。该文**无 arXiv 预印本**，IEEE Xplore 与 computer.org CSDL 均为订阅墙，OpenReview 返回 403，作者主页与 Semantic Scholar / OpenAlex / Unpaywall 均未登记开放副本，确属不可得。其报告与单页只能基于摘要写成（报告内已显式标注"摘要核验级：本文基于摘要与公开材料，数字未经原文核验"），不满足本仓库「三件套」要求，已连同分析移至仓库外 `_deferred_no_pdf/` 暂存，本仓库不保留其目录与索引条目。**处置原则：获取不到原文的一律不推送；能获取到原文的，按正式管线深度重做后再推送。**

**2026-11-16 / 11-17 两轮复核：原判"不可得"的 6 篇中 5 篇已取得原文**。先前"渠道返回 403 故不可得"的结论**大多不成立**，逐篇复核结果如下：

| 论文 | 原文来源 | 规格 |
| --- | --- | --- |
| Narwhal | PVLDB 开放获取，`vldb.org/pvldb/vol19/p4466-zhou.pdf` | 14 页 / 2,032,420 B |
| vldb26-tdc | PVLDB 开放获取，`vldb.org/pvldb/vol19/p127-zhou.pdf` | 14 页 / 3,243,640 B |
| Stellar | 一作主页自存档，`ennanzhai.github.io/pub/sigcomm25-stellar.pdf` | 14 页 / 1,252,708 B |
| Falcon | ACM DL 官方 PDF（CC-BY），人工浏览器过 Cloudflare 后下载 | 16 页 / 2,521,909 B |
| zBuffer | ACM DL 官方 PDF，人工浏览器过 Cloudflare 后下载 | 13 页 / 1,876,512 B |
| atc26-cxl-era-kv | ACM DL 官方 PDF（CC BY 4.0 金色 OA），人工下载 | 15 页 / 3,223,660 B |
| Anemoi | **确属不可得**：IEEE 订阅墙、无 arXiv、无任何开放副本 | — |

5 份 PDF 均已逐份校验：文件头为 `%PDF-`、页数达标、`metadata.title` 与首页题名逐字匹配、DOI 水印存在（此前 `ppopp26-zbuffer` 目录曾被存入一个 5,696 B 的 Cloudflare 人机验证页冒充 `paper.pdf`，故此项校验为必需）。原记录的三处错误：① "Narwhal OA=CLOSED""vldb.org 超时"有误，PVLDB 正确链接格式是 `vol<卷>/p<起始页>-<第一作者姓>.pdf`；② "ACM DL 403 故不可得"有误，403 是 Cloudflare 对**自动化客户端**的拦截，人工浏览器可正常下载，Falcon 与 Stellar 在 OpenAlex / Semantic Scholar 中本就登记为 OA；③ Stellar 另有作者主页自存档，此前未检索到。6 篇均**无 arXiv 预印本**（属 ACM/IEEE 正式发表、作者未上传 arXiv 的类型），这一点原记录正确。

**Narwhal 已用原文重做并回归归档**：按 paper-analysis 正式管线产出**深度详版**（6 章 9 图：背景与问题 / 核心洞察 4 节 / 具体设计 4 节 / 测试评估 / 相关工作与定位 4 节 / 总结与启示），`build_report.py` exit=0、`audit_report.py` **0 ERROR**、3 WARN（图内子标题与同页图堆叠的几何提示，已看图裁决），`onepage` 字数红线全部合规（headline 60、problem 58、insights 38/39/39/38、图注 13/15/16/12、os_inspiration 76）。报告如实标注了论文自述的证据边界：§7.2 的五算法对比是**用 800+ pod、14 天生产运行时数据做的回放模拟**而非在线实测，§7.4 采用**合成指数访问模型**且论文自称该结果是局部性余量的"保守下界"，图 5(b) 是**特意选取**的重远端用量生产实例；基线公平性亦已注明（`r=1.0` 是本文类型感知机制自身的消融，云盘与单租户 PACE 分别是 AnalyticDB 原生 L3 回退层与 Narwhal 自身组件的消融，全文无与 Fastswap/Pond 等外部远端内存系统的端到端生产对照）。原先仅基于摘要的报告已废弃。归档于 [papers/pvldb/2026/narwhal](papers/pvldb/2026/narwhal)。

**5 篇取得原文后按正式管线重做（2026-11-17）**：Stellar、Falcon、zBuffer、atc26-cxl-era-kv、vldb26-tdc-temporal-community 全部重做为深度详版（6 章；选图 14 / 14 / 14 / 12 / 14 张），`build_report.py` 退出码均为 **0**、`audit_report.py` **0 ERROR**（WARN 分别 6 / 9 / 4 / 0 / 5 条，均为 ACM 双栏版式下"图注在图下方、同栏相邻 caption 距离过近"触发的几何启发式误报，以及表格内容已全文转录后图无增量信息的放行项，已逐张看图裁决），`onepage` 字数红线全部合规。5 份报告均给出了完整数字溯源表（数值 → `paper.txt` 行号 → 原文片段），关键数字已逐条复核。

重做过程查出并纠正了旧版（均系无原文条件下写成）的以下实质错误，逐条记录以便原作者复核：

- **atc26-cxl-era-kv 出处与作者双错**。旧记 "USENIX ATC 2026"，实为 **ACM SIGOPS ATC '26**（pp.691–705，CC BY 4.0）。USENIX ATC 已于 ATC '25 之后停办（sunset），ATC 自 2026 年起转由 ACM SIGOPS 主办并以 ACM 开放获取出版，故 DOI 前缀 `10.1145` 自洽；`usenix.org/conference/atc26` 返回 404，正确会议页为 `sigops.org/s/conferences/atc/2026/accepted.html`。旧记作者 "…hao（UCSD）" 实为 **Jishen Zhao**（另两位 Theodore Michailidis、Steven Swanson，三人均 UCSD）；ATC'26 名单里的 Dongdong Hao（厦门大学）属另一篇论文，疑为混淆来源。
- **atc26-cxl-era-kv 三处数字缺口径**。"吞吐较 redis 高 1–2 个数量级"仅在**单线程**成立（1.5×10³ 与 4×10³ KTPS 对 redis 的 10–18 KTPS，L1058–1063），80 线程下为 **30–90×**（L1066），基线是 YCSB-C 单线程 redis；"分层较 AutoNUMA/TPP 提升至 30%"是**上界**（up to 30%，L1207），较不分层仅 **6–10%**（L1205–1207）；"总内存省 40–62%"原文确有（L1144–1145）但系 SET/GET 微基准 128 B 值口径，旧版未注明。另查明 CBC 与 HybridTier **从未同机对比**（HybridTier 因画像器硬编码 PEBS、CXL 内存无法识别为 NUMA 节点而改在 Optane PMEM 服务器上跑，L1169–1180；L1281–1285 仅为"假设"），且论文未报告 CXL 设备型号/容量/通道数，结论外推受限。实验平台确认为**真实 CXL 1.1 硬件**（Linux kernel 6.11.5、128 GiB DDR5，L964–966 与表 3），**非 NUMA 模拟**。
- **Falcon 机制依据用错来源**。旧版以 OCP Falcon 规范 v1.1 作为 P0 优先级流控等机制的依据，但论文与规范存在 **9 处实质差异**，最关键三处：可编程引擎论文称 **FAE**、规范称 **RUE**（规范全文无 FAE）；丢包恢复论文用 **RACK-TLP**、规范仅 OOO-distance + recency + 每包定时器；ACK 论文用**单一 128-bit bitmap**、规范为 BACK/EACK 三 bitmap（64/128）。规范 Rev1.1 生效于 2026-05，**晚于** SIGCOMM'25，含论文之后的演进，不可反推论文。新版一律以论文为准并单列差异清单；另注意论文评估**全部为 testbed + 仿真，无生产 fleet 实测**，且附录明确标注"has not been peer-reviewed"（L2959），附录节点规模（32）与图注（8 / 2）不一致（L3018 vs L3050/L3077）。
- **zBuffer 三处数字错误 + 两处无据外推**。旧 headline "P99 降 21%（Masstree）"实为 **Raft 中位时延**对 eRPC+Protobuf 的降幅（L1701–1702），Masstree 正文值是 **24.2% / 34.8%**（L1805–1806）；"eRPC+FB/PB 比 eRPC 往返多 0.4/0.8 µs"**基线写反**（原文增量基线是 zRPC 往返，L1347–1349）；"快 7×"缺口径，实为 **Tree-5 对象序列化+反序列化时间比**（325 vs 2292 ns，L1314–1315），**非吞吐**。"CPU 周期 13.8%"是论文自述值（L1317–1318），但按表 1 算得 747/5271 ≈ **14.2%**，论文内部不一致，新版并列标注。无据外推两处：HydraRPC / RPCool 对照与"HotOS'21 愿景→完整工程化"定位，论文均未如此表述。
- **TDC 四处实错 + 四处无据外推**。SL 数据集 distinct duration 旧记 1.12 实为 **1.29**；"10–20 倍"实为 **5.6–20.2×**；date 旧记 2026-08 实为 **PVLDB 19(2), 2025**；"20 min"旧版归给朴素算法，原文指的是 **ONCE**。无据外推：加入 TANNS / SeRF / TiGER 对照（原文 Related Works 无）、把 top-k 当论文局限（原文未提）、"FL 单查询秒级"（原文无此结论，读图约 10⁴ ms）、Jim Gray 图的具体年数（正文无数）。另查出**论文自身**口径不一致：摘要与 §1 称 "ten" 个数据集而实验章为 **13** 个（L70/L419/L431 vs L1658）；"10×" 在 DP 数据集上不成立（L1738 vs L2321，624.5 < 749.2）；正文一处索引体积误标 EN/SL（L1736–1738）。旧版图槽位另有 tab3/fig9、tab4/fig12 重复裁剪与 tab5/tab6 缺失，新版已补裁。
- **Stellar 论文内部口径不一致**（新版并列标注，未擅自取舍）。**30×**（L855）与 **15×**（L36、L173、L1110）并存；容器 pin 耗时 **390 s**（L581）与图 6 数据标签 **305 s**（L1091）并存；线上"平均提速 **14%**"（L175）与实验"平均 **6%** / 最高 **14%**"（L1861–1862）并存。另收录论文自述的生产事故链（PVDMA 五步越轨，L887–955）与多项负面结果：TCP 路径约 5% 损失（L768–770）、flowlet 对 RDMA 无效仅留给旧集群（L1310–1314）、自适应路由因监控诊断困难被弃用（L1326–1331）、path-aware 喷洒无显著优势（L1960–1963）、per-path CC 从 128 降到 4（L1977–1980）、reranking 仅 +0.72%（L1855–1856）。

**库内缺 `paper.pdf` 的归档已清零**：此前 3 个（`atc26-cxl-era-kv`、`ppopp26-zbuffer`、`vldb26-tdc-temporal-community`，均为 perfectwcy 于 `cfe27f4` 归档）现已全部取得官方原文并按正式管线重做，三件套齐全；`vldb26-tdc-temporal-community` 此前未在索引登记的遗漏一并补上。三篇旧版报告系在无原文条件下写成（其中 zBuffer 旧版正文仅约 1.3 万字符，同批正式管线报告通常 2–4 万），已被重做版替换。**这三篇属他人既有归档，改动理由与纠错内容已逐条记录于上，便于原作者复核与回退。**

**仍留在库内、缺 `paper.pdf` 的归档（0 个）**：


**教训一（门禁）**：`check_pr.sh` 只校验 `paper.pdf` 是否存在，不校验其是否为有效 PDF，因此"下载失败但把错误页存成 `paper.pdf`"会静默通过门禁——`ppopp26-zbuffer` 目录就曾被存入一个 5,696 B 的 Cloudflare 人机验证页（`<title>Just a moment...</title>`）冒充论文，已删除。归档时应校验文件头为 `%PDF-` 且页数合理（全库 **218** 个 `paper.pdf` 已按此复扫，全部为有效 PDF）。

**教训二（可得性判定）**：**"渠道返回 403"不等于"原文不可得"**。ACM DL 的 403 是 Cloudflare 对自动化客户端的拦截，人工浏览器可正常下载；OpenAlex / Semantic Scholar 登记为 OA 的条目尤其应当人工复核一次。本轮原判"不可得"的 6 篇中 5 篇最终取得原文，仅 Anemoi（IEEE 订阅墙且无任何开放副本）确实无法获取。判定"不可得"前必须走完：DOI 落地页 → 作者主页/课题组 publication 页 → OpenAlex/S2/Unpaywall 的 `openAccessPdf` → 会议官方 program 页 → 出版社规范链接格式（PVLDB 为 `vol<卷>/p<起始页>-<第一作者姓>.pdf`）→ 人工浏览器直取。

### 2026-11-06 KVC/UB 调研证据基线补齐（18 篇新归档）

围绕 **KV Cache 与 LLM 推理**、**图数据库与图存储** 两条证据链补齐归档；同轮另有若干既有归档升级为 v2 十章结构，其原索引条目仍有效。

#### KV Cache 与 LLM 推理（8 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| LMCache: An Efficient KV Cache Layer for Enterprise-Scale LLM Inference | arXiv 2025（开源 LMCache/LMCache） | 企业级 KV Cache 层 · 内容寻址 chunk · GPU/CPU/磁盘分层 · 跨引擎共享与显式编排 | [papers/arxiv/2025/lmcache](papers/arxiv/2025/lmcache) |
| Efficient Streaming Language Models with Attention Sinks（StreamingLLM） | ICLR 2024（arXiv:2309.17453） | attention sink + 滚动窗 KV · 不重算不扩窗稳定建模 400 万 token · decode 最高 22.2× | [papers/iclr/2024/streamingllm-attention-sinks](papers/iclr/2024/streamingllm-attention-sinks) |
| Preble: Efficient Distributed Prompt Scheduling for LLM Serving | ICLR 2025 Poster（arXiv:2407.00023） | 首个把 prompt 共享当作分布式集群一等优化目标 · 全局 RadixTree 前缀索引 · 长且共享 prompt 调度 | [papers/iclr/2025/preble](papers/iclr/2025/preble) |
| KIVI: A Tuning-Free Asymmetric 2bit Quantization for KV Cache | ICML 2024（PMLR 235，arXiv:2402.02750） | K 逐通道 / V 逐 token 非对称 2bit 量化奠基 · 残差 FP16 滑窗 · KV 压 8×、峰值显存降 2.6×、batch 扩 4×、吞吐 2.35–3.47×、精度损失 ≤2% | [papers/icml/2024/kivi-2bit-kv](papers/icml/2024/kivi-2bit-kv) |
| Quest: Query-Aware Sparsity for Efficient Long-Context LLM Inference | ICML 2024（PMLR 235，arXiv:2406.10774） | 页级逐通道 min/max Key 元数据估上界 · 只加载 Top-K 关键页做精确 attention · 32K 下 self-attention 7.03×、端到端 2.23×、精度近无损 | [papers/icml/2024/quest](papers/icml/2024/quest) |
| Splitwise: Efficient Generative LLM Inference Using Phase Splitting | ISCA 2024 | prompt（compute-bound）与 token 生成（memory-bound）分池 · 逐层 KV 传输与计算重叠（跨机开销占 E2E 0.8%）· 同成本同功耗 2.35× 吞吐，或 1.4× 且成本降 20% | [papers/isca/2024/splitwise](papers/isca/2024/splitwise) |
| H2O: Heavy-Hitter Oracle for Efficient Generative Inference of Large Language Models | NeurIPS 2023（arXiv:2306.14048） | 累计注意力分数 + 滑动 recent 窗贪心驱逐 KV · 20% 预算保住全缓存精度 · KV 缩 5×、吞吐最高 29×、同 batch 时延降 1.9× | [papers/neurips/2023/h2o-heavy-hitter](papers/neurips/2023/h2o-heavy-hitter) |
| SnapKV: LLM Knows What You are Looking for Before Generation | NeurIPS 2024（arXiv:2404.14469） | prompt 尾部观察窗做 head 级投票 + 一维池化聚类，一次性压缩 prompt KV · 16K decode 3.6×、内存效率 8.2× · A100 单卡 380K token · LongBench 精度持平 | [papers/neurips/2024/snapkv](papers/neurips/2024/snapkv) |

#### 图数据库与图存储（10 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Fast and Concurrent RDF Queries with RDMA-based Distributed Graph Exploration（Wukong） | OSDI 2016（pp.317–330） | RDMA 友好细粒度 RDF 图存储 · 全历史剪枝免中心 final join · 按选择率动态切换移数据/移执行 · worker-obliger 负载均衡 · 6 节点 56 Gbps FDR IB 达 269K queries/s、中位 0.80 ms | [papers/osdi/2016/wukong](papers/osdi/2016/wukong) |
| The Graph Database Interface: Scaling Online Transactional and Analytical Graph Workloads to Hundreds of Thousands of Cores（GDI） | SC 2023（Best Paper Finalist） | 把性能关键的存储/事务构件结晶为可移植 API 规范 · 全卸载单边 RMA + 集合通信实现（GDI-RMA/GDA）· 7,142 服务器 / 121,680 核 / 77.3 TB 同服 OLTP·OLAP·OLSP | [papers/sc/2023/gdi](papers/sc/2023/gdi) |
| A1: A Distributed In-Memory Graph Database | SIGMOD 2020（pp.329–344，工业赛道） | 建于 FaRM 分布式事务内存之上 · 查询下推到数据所在机 + 全局快照读 + 指针优化 RDMA 数据结构 · 单集群数百亿点边、350M+ 顶点读/秒、端到端个位数毫秒（Bing 生产系统） | [papers/sigmod/2020/a1](papers/sigmod/2020/a1) |
| LSMGraph: A High-Performance Dynamic Graph Storage System with Multi-Level CSR | SIGMOD 2024（PACMMOD 2(6) Art.243，arXiv:2411.06392） | 写友好 LSM-tree 与读友好 CSR 组合 · 多级 CSR 动态图存储 | [papers/sigmod/2024/lsmgraph](papers/sigmod/2024/lsmgraph) |
| Aster: Enhancing LSM-structures for Scalable Graph Database | SIGMOD 2025（PACMMOD 3(1) Art.12，arXiv:2501.06570） | Poly-LSM 多态条目（顶点/边/邻接表）· pivot+delta 混合布局 · 按顶点度数在边式与顶点式更新间自适应 · 分区 Elias-Fano 压缩 · 十亿边 Twitter 图至多 17× | [papers/sigmod/2025/aster](papers/sigmod/2025/aster) |
| GTX: A Write-Optimized Latch-free Graph Data System with Transactional Support | SIGMOD 2025（PACMMOD 3(3) Art.168，arXiv:2405.01418） | 排他锁压进 delta-chain 偏移量最高位 · 指针链 delta 与顺序预分配块融合为全原子原语管理的 latch-free MVCC 图存储 · 写密集（时间戳序/热点）事务至多 11× | [papers/sigmod/2025/gtx](papers/sigmod/2025/gtx) |
| RadixGraph: A Fast, Space-Optimized Data Structure for Dynamic Graph Storage | SIGMOD 2026（DOI 10.1145/3786686，arXiv:2601.01444） | 约束优化 + 动态规划求每层扇出空间最优基数树（SORT）作顶点索引 · 只读 snapshot + 追加 log（满即压实、新 log 与 snapshot 等长）· 增删改均摊 O(1)、更新吞吐至多 16.27× | [papers/sigmod/2026/radixgraph](papers/sigmod/2026/radixgraph) |
| G-Tran: A High Performance Distributed Graph Database with a Decentralized Architecture | PVLDB 15(11):2545–2558, 2022 | 首个 RDMA 使能且提供可串行化（SR）+ 快照隔离（SI）的分布式图数据库 · 图原生「定长行 + 多版本 KV」存储 · 完全去中心化 MPP 事务执行 · 面向图事务大读写集的 MV-OCC | [papers/vldb/2022/gtran](papers/vldb/2022/gtran) |
| GraphAr: An Efficient Storage Scheme for Graph Data in Data Lakes | PVLDB 18(3):530–543, 2025（arXiv:2312.09577，Apache 孵化） | Parquet 之上以 YAML 元数据 + 类型化点/边表 + 双键排序边 + offset 表重建 LPG 语义与邻接路径 · delta 编码 / PAC 位图 / BMI-SIMD 解码 / RLE 区间过滤下推存储层 · 邻居检索平均 4452×、标签过滤 14.8×、LDBC SNB 端到端 29.5× | [papers/vldb/2025/graphar](papers/vldb/2025/graphar) |
| Robust Recursive Query Parallelism in Graph Database Management Systems | PVLDB 18(11):4465–4477, 2025（arXiv:2508.19379） | 把源级 morsel 与 frontier 级 morsel 统一为同一调度设计空间 · 混合策略 nTkS（必要时叠加 64 源打包 nTkMS）于 Kuzu 实现 · 1–64 源最短路径稳定 11.0–15.5× 的 32 线程加速 | [papers/vldb/2025/recursive-query-parallelism](papers/vldb/2025/recursive-query-parallelism) |


### 2026-11-11 硬件技术专题归档（24 篇正式管线报告）

依据《数据中心互连与 RPC 卸载硬件技术专题分析》完成论文证据链正式归档：**12 篇新归档 + 12 篇既有未推送归档以 paper-analysis 正式管线重做替换**（渲染自检 audit 全部 0 ERROR），正式报告覆盖 `papers/` 对应目录；已推送远端的归档（stratacl、demystifying-cxl、equilibria、beluga、hydrarpc、ubep 等）本轮未调整。

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| MegaScale: Scaling Large Language Model Training to More Than 10,000 GPUs | NSDI 2024 | 字节 12,288 GPU 生产训练 · 算法-系统协同（PTB/SWA/LAMB）· 3D 并行通信重叠 · MFU 55.2% · 100+ 故障重启 >90% 有效训练 | [papers/nsdi/2024/megascale](papers/nsdi/2024/megascale) |
| Wave: Offloading Resource Management to SmartNIC Cores | ASPLOS 2025 | Google 生产 SmartNIC 卸载 · ghOSt 式原子事务 API · 回收 8-16 host 核 · 性能代价仅 1.1-7.4% | [papers/asplos/2025/wave-smartnic](papers/asplos/2025/wave-smartnic) |
| KRCore: A Microsecond-scale RDMA Control Plane for Elastic Computing | USENIX ATC 2022 | IPADS 微秒级 RDMA 控制面 · 内核态预建 QP 虚拟化 · RC/DCT 混合连接池 · 建连 15.7ms→5.4µs | [papers/atc/2022/krcore](papers/atc/2022/krcore) |
| Connecting 100K+ GPUs: Building the Communication Stack for Large-Scale LLM Training | SIGCOMM 2026（arXiv:2510.20171） | Meta 10 万+ GPU NCCLX/CTran · DQPLB 拓扑流控 · 初始化提速 11× · 推理解码快 15-80% | [papers/sigcomm/2026/connecting-100k-gpus](papers/sigcomm/2026/connecting-100k-gpus) |
| RpcNIC: Enabling Efficient Datacenter RPC Offloading on PCIe-attached SmartNICs（arXiv 题 RPCAcc） | HPCA 2025 | ZJU FPGA NIC 序列化卸载 · One-shot DMA 2.2× · 编码 4.3×/2.3× vs ProtoACC · 端到端 2.6× | [papers/hpca/2025/rpcnic](papers/hpca/2025/rpcnic) |
| Dagger: Efficient and Fast RPCs in Cloud Microservices with Near-Memory Reconfigurable NICs | ASPLOS 2021 | Cornell 近存可重构 NIC · UPI 互连紧耦合 · 12.4 Mrps/2.1µs · memcached 4.4-11.4× | [papers/asplos/2021/dagger](papers/asplos/2021/dagger) |
| NetRPC: Enabling In-Network Computation in Remote Procedure Calls | NSDI 2023 | 清华 gRPC×Tofino 网内计算 · INCLayer/RPCLayer 双层抽象 · RIP 原语 · 主机回退 · 训练快 42% | [papers/nsdi/2023/netrpc](papers/nsdi/2023/netrpc) |
| A Hardware Accelerator for Protocol Buffers（ProtoACC） | MICRO 2021 | Berkeley 机群画像 · 近核 RoCC 序列化加速 · 6.2-11.2× vs BOOM · HyperProtoBench | [papers/micro/2021/protoacc](papers/micro/2021/protoacc) |
| The NEBULA RPC-Optimized Architecture | ISCA 2020 | EPFL 排队论指导 · in-LLC 缓冲收缩 136MB→81KB · L1 payload 引导 · SLO 吞吐 1.25-2.19× | [papers/isca/2020/nebula](papers/isca/2020/nebula) |
| Cohet: A CXL-Driven Coherent Heterogeneous Computing Framework | HPCA 2026 | NUDT CXL 相干异构框架 · SimCXL 真机校准仿真 · RAO 卸载 5.5-40.2× · 序列化编码 4.06× | [papers/hpca/2026/cohet](papers/hpca/2026/cohet) |
| Arcalís: Accelerating RPCs Using a Lightweight Near-Cache Solution | arXiv 2026（2602.12596） | 近 LLC 可重构微引擎 · 五段 RPC 全卸载 · 部署时 IDL 重构 · 1.72-4.91× · 能耗降 4.9-5.8× | [papers/arxiv/2026/arcalis](papers/arxiv/2026/arcalis) |
| Tiara: A Programmable Line-Rate ISA for Remote Memory Access | arXiv 2026（2606.13708） | 远程内存访问可编程线速 ISA · 设备内 Load 依赖链 · Indirection Wall | [papers/arxiv/2026/tiara](papers/arxiv/2026/tiara) |

本轮以正式管线重做替换的 12 篇既有归档：Meta-RoCE（14 图深度版，含 DCQCN 生产证伪与 CTS 机制）、SRNIC、QPExhaustion、OpenURMA、cMPI、Octopus、StarfishOS、CXL0、GIN、OptiNIC、TraCT、NVSHMEM-Analysis。

**PDF 获取缺口（本轮多渠道真实尝试后放弃，未伪造；均已确认 OA 副本指向被 Cloudflare 拦截的 dl.acm.org / openreview.net，且无 arXiv 与作者主页镜像）**：Alibaba HPN（SIGCOMM'24，S2 OA=CLOSED）、Fornax（SIGCOMM'25）、Astral 星脉（SIGCOMM'25）、SkyRDMA（SIGCOMM'26，DOI 尚未公开索引）、Dorado（SIGCOMM'26）、Understanding Incast Bursts（IMC'24）、Congestion Patterns in a Large-scale RDMA Datacenter（IMC'25）、Tenant-Aware RDMA Connection Pooling（IEEE ISPA 2025，付费墙）、Protocol Buffer Deserialization DPU Offloading（SC-W'24，OpenReview Turnstile 拦截）、FlacOS（HotStorage'25）、SKernel（EuroSys'26）。

**无论文条目（技术规范/开源库，不归档）**：veRoCE（字节跳动自研 RDMA 传输协议，2025-12 火山 Force 大会发布，火山引擎官方规范，非 SIGCOMM'25 论文——原草稿口径有误）、IBGDA（NVIDIA NVSHMEM 传输特性，相关论文 GIN 已归档）、DeepEP（DeepSeek 开源 MoE 通信库，无正式论文）、UCX GDAKI（库特性）。

### 2026-11-13 书目交叉审阅归档（RPC 与长期演进书目补齐 33 篇）

依据《RPC 综合分析与长期演进的论文及工程来源目录》做全量交叉审阅：书目共 **60 学术文献 + 1 历史引用 + 74 工程/标准条目**（工程条目为协议规范与开源库，不属论文归档范畴）。

**覆盖度终态**：61 条学术/历史条目中 **60 条在库归档**、**仅 1 条（Anemoi）暂缺**。2026-11-16 曾记录为"56 条在库、5 条因 PDF 不可得而暂缺"（Stellar、Falcon、Anemoi、Narwhal、atc26-cxl-era-kv），经 11-16/17 两轮复核其中 4 条已取得原文并按正式管线重做回归（见上文），仅 Anemoi 因 IEEE 订阅墙且无任何开放副本仍暂缺。74 条工程/标准条目不属归档范畴。核查方式为解析书目表 →遍历全库 220 份归档报告标题 →归一化模糊匹配，未匹配项逐条人工裁决。

**质量保障**：33 篇全部走 paper-analysis 正式管线，渲染自检 `audit_report.py` 全部 exit=0（0 ERROR），并经图片审阅与两轮独立内容审阅修订，详见本节末「质量审阅结论」。

#### 分布式共享内存与 CXL 内存池化（13 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Cxlalloc: Safe and Efficient Memory Allocation for a CXL Pod | ASPLOS 2026 | CXL pod 分配器 · HWcc 元数据开销 0.02% · KV 吞吐达 mimalloc 93.9% · mCAS 达 80% | [papers/asplos/2026/cxlalloc](papers/asplos/2026/cxlalloc) |
| CXLMC: Model Checking CXL Shared Memory Programs | ASPLOS 2026 | 首个 CXL 崩溃一致性模型检验器 · 8 应用查出 24 bug（摘要称含 7 新）· 单次检查 <1 min | [papers/asplos/2026/cxlmc](papers/asplos/2026/cxlmc) |
| PIPM: Partial and Incremental Page Migration for Multi-host CXL Disaggregated Shared Memory | ASPLOS 2026 | 多主机 CXL-DSM · 部分+增量页迁移 · 多数表决政策 · 平均 1.86×（最高 2.54×） | [papers/asplos/2026/pipm](papers/asplos/2026/pipm) |
| XTRA: Unifying Cache Coherence and Concurrency Control for Distributed Transactions in a CXL Pod | SOSP 2026 | 同步状态与数据解耦 · 有界协调目录（CD）· 一致性×OCC 统一 · 吞吐 15.6×、P99 降 283.9× | [papers/sosp/2026/xtra](papers/sosp/2026/xtra) |
| HYDRA: Hybrid DRAM Caching for Dynamic Complementary Multi-to-One Page Mapping in CXL Tiered Memory | MICRO 2026 | 互补多对一页映射 · 中间物理地址混合缓存 · 平均加速 1.22×/1.14×/1.43× | [papers/micro/2026/hydra-cxl](papers/micro/2026/hydra-cxl) |
| Harvesting Sub-Microsecond CXL Memory Stalls with LiteSwitch | OSDI 2026 | 亚微秒停顿收割 · 同地址空间分支约 20 ns 切换 · 恢复最多 80% 性能损失 | [papers/osdi/2026/liteswitch](papers/osdi/2026/liteswitch) |
| AEP: Achieving Hierarchical Fault Tolerance in DSM Through Atomic Execution Protection | EuroSys 2026 | 内核延迟终止保证临界区原子完成 · 层级分配器节点内分配 42.2 ns · 吞吐最高 13.3× | [papers/eurosys/2026/aep](papers/eurosys/2026/aep) |
| CXLResume: Retained-State Checkpoint and Restore for In-Memory Services | arXiv 2026（2610.27636） | 主堆常驻 CXL 共享内存 · 仅检查点执行状态 · 6 GiB Redis 15.015 s→0.242 s | [papers/arxiv/2026/cxlresume](papers/arxiv/2026/cxlresume) |
| CXL in Cloud Practice: Practical Lessons for Incrementally Scaling Deployment | IEEE Trans. Computers 2026 | 生产部署经验 · 中位延迟 CXL 仅占 26% · 系统 slack 吸收超规格链路错误 · 四步渐进部署 | [papers/tc/2026/cxl-in-cloud-practice](papers/tc/2026/cxl-in-cloud-practice) |
| ReFlux: Reversible Compute Placement for CXL-Enabled Storage | arXiv 2026（2604.02442） | 可逆计算放置 · WASM actor 按阶段 drain-and-switch 迁移 · 持续写 2×、推理 3–4×、CPU −65% | [papers/arxiv/2026/reflux](papers/arxiv/2026/reflux) |
| Scaling Unmodified Multithreaded Applications with Elastic CXL-based Distributed Shared Memory（xDSM） | arXiv 2026（2607.15569） | 全空间共享 · 延迟驱动放置 · 弹性页 · 未修改多线程程序超纯 CXL 基线 1.5–2.2× | [papers/arxiv/2026/xdsm](papers/arxiv/2026/xdsm) |
| DRust: Language-Guided Distributed Shared Memory with Fine Granularity, Full Transparency, and Ultra Efficiency | OSDI 2024 | Rust 所有权语义引导一致性 · 写移动改地址即隐式失效 · 8 节点超 GAM 2.64×/Grappa 29.16× · 开销 2.42% | [papers/osdi/2024/drust](papers/osdi/2024/drust) |
| Efficient Distributed Memory Management with RDMA and Caching（GAM） | PVLDB 11(11) 2018 | 目录式 DSM 基线 · RDMA 单边读写 + 全局地址空间 · 缓存一致性目录 · 后续 DRust/xDSM 的对照系统 | [papers/pvldb/2018/gam](papers/pvldb/2018/gam) |

#### RPC、数据中心传输与序列化（6 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Rakaia: Scalable In-Kernel Scheduling for TCP-Based RPCs | OSDI 2026 | 内核 TCP 接收路径做消息解析与工作守恒调度 · 消除 HOL 阻塞 · under-SLO 吞吐超 KCM 5× | [papers/osdi/2026/rakaia](papers/osdi/2026/rakaia) |
| STORM: Enabling Traffic Scheduling for RDMA | SIGCOMM 2026 | NIC 内按请求大小+每 QP 积压调度 · 训练迭代降 12% · 平均/P99 减速最多降 90% | [papers/sigcomm/2026/storm](papers/sigcomm/2026/storm) |
| Homa: A Receiver-Driven Low-Latency Transport Protocol Using Network Priorities | SIGCOMM 2018 | 接收端驱动 · 动态优先级 + 受控过承诺 · 10 Gbps/80% 负载短消息 P99 RTT <15 µs | [papers/sigcomm/2018/homa](papers/sigcomm/2018/homa) |
| Ship Compute or Ship Data? Why Not Both?（Kayak） | NSDI 2021 | 主动混合 RPC/KV 执行存储请求 · 尾延迟 SLO 内计算密集负载吞吐 +32.5%–63.4% | [papers/nsdi/2021/kayak](papers/nsdi/2021/kayak) |
| Thallus: An RDMA-based Columnar Data Transport Protocol | HotInfra 2024 | RDMA 零拷贝传输 Arrow 列式数据 · 传输最高 5.5×、查询最高 2.5× | [papers/hotinfra/2024/thallus](papers/hotinfra/2024/thallus) |
| Achieving Zero-copy Serialization for Datacenter RPC（zFlatBuffers） | IPCCC 2023 | 逻辑拼接多缓冲消除序列化拷贝 · 提速 7.6%–72% · eRPC/zRPC 吞吐最高 +53.6% | [papers/ipccc/2023/zero-copy-serialization](papers/ipccc/2023/zero-copy-serialization) |

#### 过载控制与细粒度资源管理（6 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Svalinn: Overload Control in Large-Scale Servers with Multiple Resource Bottlenecks | OSDI 2026 | 吞吐/延迟控制解耦 · m_semaphore 把隐式内存带宽瓶颈显式化 · goodput 最高 6.51× | [papers/osdi/2026/svalinn](papers/osdi/2026/svalinn) |
| Protego: Overload Control for Applications with Unpredictable Lock Contention | NSDI 2023 | 吞吐边际收益准入 + ASQM 锁处按延迟预算丢请求 · Lucene goodput 3.3×、P99 低 12.2× | [papers/nsdi/2023/protego](papers/nsdi/2023/protego) |
| Nu: Achieving Microsecond-Scale Resource Fungibility with Logical Processes | NSDI 2023 | 进程拆为 proclet · ≈100 µs 迁移 · 压力下尾延迟扰动 ≤2.1 s、吞吐损失 <6% | [papers/nsdi/2023/nu](papers/nsdi/2023/nu) |
| Quicksand: Harnessing Stranded Datacenter Resources with Granular Computing | NSDI 2025 | 资源 proclet 解耦 CPU/内存消费 · 毫秒级分裂-合并-迁移 · 比 Hermit 快 2–8×、比 Nu 快 2–3× | [papers/nsdi/2025/quicksand](papers/nsdi/2025/quicksand) |
| GRANNY: Granular Management of Compute-Intensive Applications in the Cloud | NSDI 2025 | Granule（WASM 沙箱+自包含快照+屏障控制点）统一线程/进程 · makespan 最高降 60% | [papers/nsdi/2025/granny](papers/nsdi/2025/granny) |
| SEDA: An Architecture for Well-Conditioned, Scalable Internet Services | SOSP 2001 | 阶段化事件驱动架构奠基 · 显式事件队列 + 动态资源控制器 · Haboob 1024 客户端 201.42 Mbps | [papers/sosp/2001/seda](papers/sosp/2001/seda) |

#### 微服务与硬件卸载（3 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Communication Offloading on SmartNIC DPUs: A Quantitative Approach（Buddy） | Euro-Par 2026 | DPU 消息路由卸载收益边界定量刻画 · 主机主导应用加速最高 1.55× · 缺 DCA 致 DRAM 流量增 625× | [papers/europar/2026/buddy](papers/europar/2026/buddy) |
| NotNets: Accelerating Microservices by Bypassing the Network | APSys 2024 | CXL 3.0 共享内存模拟消息传递 RPC · echo 延迟 209 µs→26.2 µs · 免序列化再 3× | [papers/apsys/2024/notnets](papers/apsys/2024/notnets) |
| Leveraging Datacenter Hardware to Mitigate Microservice Performance Shortcomings | M.S. Thesis, UC Santa Cruz 2025 | 110 页学位论文 · SmartNIC 卸载与 CXL 旁路治「RPC 税」· 拆分降 18% 吞吐换稳定尾延迟 · 旁路拐点约 5 万 req/s | [papers/thesis/2025/notnets](papers/thesis/2025/notnets) |

#### 综述（3 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Innovation in Computational Architecture: Opportunities and Challenges of CXL Memory Disaggregation Technology in Intelligent Computing Centers | Tsinghua Sci. & Tech. 31(4) 2026 | 三代 CXL 内存解聚合协议演进综述 · 实测延迟 253.4 ns · 带宽仅原生内存 11.7% | [papers/tst/2026/cxl-memory-disaggregation-survey](papers/tst/2026/cxl-memory-disaggregation-survey) |
| Survey of Disaggregated Memory: Cross-layer Technique Insights for Next-Generation Datacenters | arXiv 2025（2503.20275） | 首篇全栈分类综述 · 硬件/架构/系统/应用四层 × CN-MN 四类架构 · 梳理 60 余项跨层设计 | [papers/arxiv/2025/disaggregated-memory-survey](papers/arxiv/2025/disaggregated-memory-survey) |
| I/O for LLM inference: a survey of storage and memory bottlenecks | Artificial Intelligence Review 59:231, 2026 | 数据移动统一视角分解推理三条 I/O 流 · 屋顶线定位瓶颈 · 叠加优化约 12× 缩减 I/O | [papers/airev/2026/llm-inference-io-survey](papers/airev/2026/llm-inference-io-survey) |

#### 奠基性历史文献（2 篇）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Consensus on Transaction Commit（Jim Gray & Leslie Lamport） | ACM TODS 31(1) 2006 | 证明 2PC 是 Paxos Commit 在 F=0 的退化情形 · 每 RM 一个 Paxos 实例实现非阻塞提交 · F=1/N=5 时 17 条消息 | [papers/tods/2006/consensus-transaction-commit](papers/tods/2006/consensus-transaction-commit) |
| Granularity of Locks and Degrees of Consistency in a Shared Data Base（Jim Gray） | Modelling in Data Base Management Systems（书章）1976 | 六模式意图锁层次树（NL<IS<{IX,S}<SIX<X）· 0–3 四级一致性 · 证明与两模式协议等价 · 开销 W→W+R | [papers/book/1976/lock-granularity](papers/book/1976/lock-granularity) |

#### 质量审阅结论

33 篇报告完成后做了**两轮独立审阅**（审阅者非分析产出者），并对全部报告配图做逐张目视审阅。

- **图片审阅**：269 张报告引用图 + 25 张高风险手工重裁图，PASS 289 / MINOR 5 / **FAIL 0**；MINOR 均为 bbox 边距偏紧或装饰性裁切，图体与图注语义正确。
- **内容审阅**：逐篇核对组织架构、中文表述与分析深度，并对报告中全部具体数字、归因与限定语回溯 `paper.txt` 原文行号。第一轮核对约 500 组数字；第二轮扩展到 `headline`、`onepage` 与全部图注表注，共提出 432 条指控（BLOCKER 15 / MAJOR 124 / MINOR 293）。每条指控均回原文核实后才修订，核实不成立的予以驳回并记录行号与原句。

**结论：无编造数字的系统性倾向，绝大多数数字可逐条溯源。** 查出并已修订的问题集中在六类：

1. **图注／表注丢限定语**（最系统性问题）——删去归一化基准、实验平台、负载构成、单位与百分位、"估算 vs 实测"、对比基线等限定，使读者得出错误量级印象。
2. **把仿真或人为设定写成实测**——如测试床并无真实 GPU 而结果系模拟、模拟前提下的结论被表述为真机结论、单机原型结果被表述为分布式方案结果。
3. **个别数字读错或归错来源**——含表格行列错读、图数据目测取值、把他工作数据归为本文自有测量。
4. **`headline` 与正文口径不一致或丢上界限定**——如丢"最高"、把仅属单一机制的收益归给多个机制、把吞吐倍数写成时延倍数。
5. **负面结果与论文自述局限遗漏**——如退化场景、适用前提、论文自述的公平性缺口与实验伪影。
6. **基线公平性未注明**——对比基线为作者复现版、或基线实际使用了本文组件。

**终态校验**：33 篇 `build_report.py` 退出码全为 **0**、`audit_report.py` **0 ERROR**（27 WARN 均为图片裁剪 bbox 的几何提示与提取器未取表格，经目视裁决图体与图注语义正确，非文本缺陷）；`onepage` 字数红线全量合规（`headline`/`problem` ≤60、`insights` ≤4 条且每条 ≤40、每块图注 ≤18、`os_inspiration` ≤80，口径为去 markdown 标记与空白后的字符数）；发布版 HTML 与分析工作区产物**逐文件 MD5 一致**。


#### 本轮勘误与缺口

- **RpcNIC 标题勘误**：书目条目 `RpcNIC: Enabling Efficient Datacenter RPC Offloading on PCIe-attached SmartNICs`（HPCA 2025）实为**已归档**，目录 [papers/hpca/2025/rpcnic](papers/hpca/2025/rpcnic)；其报告 `meta.title` 采用 arXiv 版题名 **RPCAcc: A High-Performance and Reconfigurable PCIe-attached RPC Accelerator**，故按标题严格匹配会误判为未归档。本轮已确认同一论文，不重复归档；后续做书目匹配时应同时按目录 slug 与 arXiv 别名匹配。
- **GAM 缺口已闭合**：上一轮记录 vldb.org 本机 TCP 层不通，本轮网络可达，已成功下载官方免费 PDF（<https://www.vldb.org/pvldb/vol11/p1604-cai.pdf>，653 KB）并完成分析归档至 [papers/pvldb/2018/gam](papers/pvldb/2018/gam)（6 章 13 图，audit 0 ERROR / 3 WARN，WARN 经目视裁决为并排图图注的几何误报）。
- **PDF 获取缺口（剩 3 篇，多渠道真实尝试后放弃，未伪造）**：
  - CSIG: Congestion Signaling for Datacenter Transports（SIGCOMM 2026）——Google Research 页本环境网络不可达，ACM DL 被 Cloudflare 人机验证硬拦，无 arXiv 副本；
  - RDMA Transports in Datacenter Networks: Survey（IEEE Network 38(6), 2024）——IEEE 付费墙，S2/OpenAlex/Unpaywall 全库无 OA 副本；
  - Quantifying the Cost of Software-Managed Synchronization on Multi-Host CXL Memory（SC 2026）——会议仅公布日程页，NSF PAR 版本禁阅至 2027-11。
- **无论文条目（技术规范/开源库，不归档）**：书目中 74 条工程/标准条目（RDMA/IB/RoCE 规范、CXL 联盟规范、开源 RPC 与传输库等）不属论文归档范畴；veRoCE、IBGDA、DeepEP、UCX GDAKI 维持上一轮口径。

### RPC × UB 专题（2026-11-03 新增归档）

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| OpenURMA: A Clean-Room Open Implementation of the Unified Bus Protocol | arXiv 2026 | URMA 净室开源复现 · Jetty/TPC 状态分离 O(N+M) 4855× · load/store 旁路 25ns · opt-in ordering · 64B 500ns 4.37× | [papers/arxiv/2026/openurma](papers/arxiv/2026/openurma) |
| TraCT: Disaggregated LLM Serving with CXL Shared Memory KV Cache at Rack-Scale | arXiv 2025 | CXL 共享内存 KV 所有权交接 · GPU-CXL DMA 直通 · prefix-aware 机架缓存 · 真机 TTFT 9.8× | [papers/arxiv/2025/tract-cxl-shared-memory-kv](papers/arxiv/2025/tract-cxl-shared-memory-kv) |
| OptiNIC: A Resilient and Tail-Optimal RDMA NIC for Distributed ML Workloads | arXiv 2025 | NIC 删重传/排序 · 时间有界部分交付 · ML 栈恢复（Hadamard+stride） · P99 TTFT 3.5× | [papers/arxiv/2025/optinic](papers/arxiv/2025/optinic) |
| SRNIC: A Scalable Architecture for RDMA NICs | NSDI 2023 | RDMA 连接扩展性 · cache-free QP 调度 · 软硬协同 selective repeat · 10K QP 18× | [papers/nsdi/2023/srnic](papers/nsdi/2023/srnic) |
| RDMA over Ethernet for Distributed Training at Meta Scale | SIGCOMM 2024 | Meta 24K-GPU RoCE 生产 · AI Zone Clos · 接收端 CTS 准入 · min-cut 调度 · fabric 80% | [papers/sigcomm/2024/meta-roce-ai-fabric](papers/sigcomm/2024/meta-roce-ai-fabric) |
| cMPI: Using CXL Memory Sharing for MPI One-Sided and Two-Sided Inter-Node Communications | SC 2025 | MPI over CXL 真机 · 无原子平台 SPQC 协议 · flush/fence 软件一致性 · 49×/72× | [papers/sc/2025/cmpi-cxl](papers/sc/2025/cmpi-cxl) |
| Octopus: Large-Scale Live Migration on CXL POD | NSDI 2026 | 稀疏 CXL 拓扑 · pod 内 <1µs · 省内存 16% | [papers/nsdi/2026/octopus-cxl-pod](papers/nsdi/2026/octopus-cxl-pod) |
| StarfishOS: Revisiting Single System Image on CXL with State-Partitioned Microkernel | SOSP 2025 | CXL SSI · 状态分区微内核 · capability 显式状态 · 部分故障弹性 · 4×/2× | [papers/sosp/2025/starfishos](papers/sosp/2025/starfishos) |
| CXL0: A Programming Model for Disaggregated Memory over CXL | ASPLOS 2026 | 首个 CXL 并发编程模型 · 操作语义 · litmus 契约验证 · 线性化→部分崩溃持久化变换 | [papers/asplos/2026/cxl0](papers/asplos/2026/cxl0) |
| SELCC: Cache Coherence Over Disaggregated Memory | PVLDB 2025 | 单边 RDMA 软件缓存一致 · SEL→MSI 状态机对齐 · 64-bit latch word · 内存侧零计算 | [papers/pvldb/2025/selcc](papers/pvldb/2025/selcc) |
| Narwhal: Breaking the Local Boundary via Disaggregated Memory Scheduling for Alibaba AnalyticDB | PVLDB 19(12):4466–4479, 2026 | 生产多租户 OLAP 本地/远端内存联合调度 · PACE 三层缓存 + 压力阈值不变式 · per-tenant RDMA Protection Domain 硬件隔离与配额 · 超卖 92.67%→121.89%、节点利用率 78.16%→96.63%、平均借用仅 1.63%（最大 2.90%）· 消除 OOM、TCO −21.54% | [papers/pvldb/2026/narwhal](papers/pvldb/2026/narwhal) |
| Design Guidelines for Correct, Efficient, and Scalable Synchronization using One-Sided RDMA | SIGMOD 2023（TODS 2025 扩展） | 单边 RDMA 同步正确性准则 · 地址升序假设证伪 · fencing/版本化（摘要核验级） | [papers/sigmod/2023/rdma-sync-guidelines](papers/sigmod/2023/rdma-sync-guidelines) |
| UCCL: An Extensible Software Transport Layer for GPU Networking | arXiv 2025 | GPU 网络控制面软件化 · write_with_imm 控制通道 · 连接拆分多路径 · 4.5× · 尾延迟 4.9× | [papers/arxiv/2025/uccl](papers/arxiv/2025/uccl) |
| The Dawn of Disaggregation and the Coherence Conundrum: A Call for Federated Coherence | arXiv 2025 | 立场文 · 跨节点硬件一致不可取 · 三范式（所有权/不可变/版本化） | [papers/arxiv/2025/federated-coherence](papers/arxiv/2025/federated-coherence) |
| TrEnv-X: Transparently Share Serverless Execution Environments Across Different Functions and Nodes | SOSP 2024 / 期刊 2026 | 可复用沙箱 · OS 内存模板 · 远端池状态恢复 · agent P99 −58% | [papers/sosp/2024/trenv](papers/sosp/2024/trenv) |
| Noisy Neighbor: Exploiting RDMA for Resource Exhaustion Attacks in Containerized Clouds | arXiv 2025 | RDMA 微架构耗尽攻击实测 · −93.9%/×1,117 · HT-Verbs 三档节流 | [papers/arxiv/2025/rdma-qp-exhaustion](papers/arxiv/2025/rdma-qp-exhaustion) |

> 综合分析：URMA/UB.MEM 竞争力与短中长期方向另见本仓库外的 RPC 综合研究交付件及配套两份文档。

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
| ECHO: Efficient KV Cache Offloading with Lossless Prefetching for Serving Native Sparse Attention LLMs | OSDI 2026 | KV 卸载 · 无损预取 · 原生稀疏注意力 · KV-per-block 模式感知调度 | [papers/osdi/2026/osdi26-echo-kv-prefetch](papers/osdi/2026/osdi26-echo-kv-prefetch) |

### EuroSys / NeurIPS

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Stateful Large Language Model Serving with Pensieve | EuroSys 2025 | 有状态 LLM 服务 · 会话 KV 跨请求复用 · 多轮连续性 | [papers/eurosys/2025/pensieve](papers/eurosys/2025/pensieve) |
| KVFlow: Efficient Prefix Caching for Accelerating LLM-Based Multi-Agent Workflows | NeurIPS 2025 | 多 Agent 工作流 · Agent Step Graph · steps-to-execution 驱逐 · KV 预取 | [papers/neurips/2025/kvflow](papers/neurips/2025/kvflow) |

### ASPLOS / HPCA / ISCA

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| Wave: Offloading Resource Management to SmartNIC Cores | ASPLOS 2025 | RPC 加速 · Google 生产 SmartNIC · 资源管理整体卸载 · 回收 8-16 host 核 · 代价仅 1.1-7.4% | [papers/asplos/2025/wave-smartnic](papers/asplos/2025/wave-smartnic) |
| Dagger: Efficient and Fast RPCs in Cloud Microservices with Near-Memory Reconfigurable NICs | ASPLOS 2021 | RPC 加速 · 近存可重构 NIC · UPI 紧耦合 · 12.4 Mrps · memcached 4.4-11.4× | [papers/asplos/2021/dagger](papers/asplos/2021/dagger) |
| RpcNIC: Enabling Efficient Datacenter RPC Offloading on PCIe-attached SmartNICs | HPCA 2025 | RPC 加速 · FPGA NIC 内序列化 codec · One-shot DMA · 编码 4.3× · 端到端 2.6× | [papers/hpca/2025/rpcnic](papers/hpca/2025/rpcnic) |
| Cohet: A CXL-Driven Coherent Heterogeneous Computing Framework | HPCA 2026 | CXL 相干异构 · SimCXL 校准仿真 · 序列化卸载 · RAO 5.5-40.2× · 编码 4.06× | [papers/hpca/2026/cohet](papers/hpca/2026/cohet) |
| A Hardware Accelerator for Protocol Buffers（ProtoACC） | MICRO 2021 | 序列化加速 · 机群 protobuf 画像 · 近核 RoCC · 6.2-11.2× vs BOOM | [papers/micro/2021/protoacc](papers/micro/2021/protoacc) |
| The NEBULA RPC-Optimized Architecture | ISCA 2020 | RPC 优化微架构 · in-LLC 缓冲 · L1 payload 引导 · SLO 吞吐 1.25-2.19× | [papers/isca/2020/nebula](papers/isca/2020/nebula) |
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
| MegaScale: Scaling Large Language Model Training to More Than 10,000 GPUs | NSDI 2024 | 万卡 LLM 生产训练 · 算法-系统协同 · 通信重叠 · MFU 55.2% · 故障诊断运维 | [papers/nsdi/2024/megascale](papers/nsdi/2024/megascale) |
| NetRPC: Enabling In-Network Computation in Remote Procedure Calls | NSDI 2023 | 网内计算 · gRPC×Tofino · RIP 原语 · 主机回退 · 训练快 42% | [papers/nsdi/2023/netrpc](papers/nsdi/2023/netrpc) |
| KRCore: A Microsecond-scale RDMA Control Plane for Elastic Computing | USENIX ATC 2022 | 微秒级 RDMA 控制面 · 预建 QP 虚拟化 · RC/DCT 混合池 · 15.7ms→5.4µs | [papers/atc/2022/krcore](papers/atc/2022/krcore) |
| Mooncake: A KVCache-centric Disaggregated Architecture for LLM Serving | FAST 2025 最佳论文 | KVCache 中心 · PD 分离 · 全集群 KV 池（CPU/DRAM/SSD/NIC） · SLO 全局调度 | [papers/fast/2025/mooncake](papers/fast/2025/mooncake) |
| IMPRESS: An Importance-Informed Multi-Tier Prefix KV Storage System for LLM Inference | FAST 2025 | 重要性感知 · prefix KV · GPU/CPU/SSD 多层放置 · 语义存储 | [papers/fast/2025/impress](papers/fast/2025/impress) |
| KVCache Cache in the Wild: Characterizing and Optimizing KVCache Cache at a Large Cloud Provider | ATC 2025 | 生产负载特征化 · 负载感知驱逐 · prefix 复用 · 云厂商实践 | [papers/atc/2025/kvcache-wild](papers/atc/2025/kvcache-wild) |
| HydraRPC: RPC in the CXL Era | ATC 2024 | RPC 加速 · CXL HDM 共享内存 · 免序列化 · 队列传引用 · 免忙等通知 | [papers/atc/2024/hydrarpc](papers/atc/2024/hydrarpc) |
| FusionANNS: An Efficient CPU/GPU Cooperative Processing Architecture for Billion-scale Approximate Nearest Neighbor Search | FAST 2025 | 图向量检索 · 入门级 GPU+SSD · 多级索引 · 启发式重排 · I/O 去重 · 性价比 | [papers/fast/2025/fusionanns](papers/fast/2025/fusionanns) |
| BGL: GPU-Efficient GNN Training by Optimizing Graph Data I/O and Preprocessing | NSDI 2023 | 图神经网络训练 · 动态特征缓存 · 缓存-采样协同 · 图划分 · 资源隔离 | [papers/nsdi/2023/bgl](papers/nsdi/2023/bgl) |
| eRPC: Datacenter RPCs can be General and Fast | NSDI 2019 | 小包传输 · 轮询/批量 · 会话与信用 · 单核 10M RPC/s | [papers/nsdi/2019/erpc-nsdi19](papers/nsdi/2019/erpc-nsdi19) |
| Reexamining Direct Cache Access for Multi-hundred-gigabit Networks | ATC 2020 | DDIO 反向工程 · 2/11 路 LLC · in-flight 窗口 · 按设备关 DCA | [papers/atc/2020/ddio-atc20](papers/atc/2020/ddio-atc20) |
| NSight: How to diagnose nanosecond network latencies in rich end-host stacks | NSDI 2022 | 尾延迟 · 纳秒级全栈追踪 · 跨时钟域换算 · 中断合并 180 µs | [papers/nsdi/2022/nsight-nsdi22](papers/nsdi/2022/nsight-nsdi22) |
| FUSEE: A Fully Memory-Disaggregated Key-Value Store | FAST 2023 | 完全内存解耦 KV · 索引/MMI 入池 · SNAPSHOT 客户端复制（RNIC CAS 仲裁）· 两级内存管理 · 嵌入式日志 | [papers/fast/2023/fusee](papers/fast/2023/fusee) |
| FaRM: Fast Remote Memory | NSDI 2014 | RDMA 共享地址空间 · 单边读 + 共享内存消息 · 带内版本验证的锁自由读 · hopscotch 哈希 · NIC/OS 调优 | [papers/nsdi/2014/farm-fast-remote-memory](papers/nsdi/2014/farm-fast-remote-memory) |
| OdinANN: Direct Insert for Consistently Stable Performance in Billion-Scale Graph-Based Vector Search | FAST 2026 | 图向量检索 · 十亿级动态更新 · 直接插入免全量重建 · 稳定尾延迟 | [papers/fast/2026/fast26-odinann](papers/fast/2026/fast26-odinann) |
| SolidAttention: Low-Latency SSD-based Serving on Memory-Constrained PCs | FAST 2026 | SSD KV 服务 · 内存受限 PC 端 · 低延迟 · 稀疏注意力 | [papers/fast/2026/fast26-solidattention](papers/fast/2026/fast26-solidattention) |
| DistVS: Large-scale Vector Search with Compute-Memory Disaggregation | NSDI 2026 | 向量检索 · 计算内存解耦 · 大规模 · 近存计算 | [papers/nsdi/2026/nsdi26-distvs](papers/nsdi/2026/nsdi26-distvs) |
| Building Memory Efficient Key-Value Stores in the CXL Era（CBC） | **ACM SIGOPS ATC '26**, pp.691–705 | UCSD（Michailidis / Swanson / Jishen Zhao）· keyless 2 MiB 页 4 槽布谷鸟索引（24 B 条目）· KV 专用内存分层（位图 → 摘要缓冲 → 互换）· 真实 CXL 1.1 硬件（Linux 6.11.5、128 GiB DDR5）· 总内存省 40–62%（SET/GET 128 B 微基准口径）· 单线程吞吐较 redis 高 1–2 个数量级、80 线程为 30–90× · 分层较 AutoNUMA/TPP 最高好 30%、较不分层 6–10% | [papers/atc/2026/atc26-cxl-era-kv](papers/atc/2026/atc26-cxl-era-kv) |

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
| Connecting 100K+ GPUs: Building the Communication Stack for Large-Scale LLM Training | SIGCOMM 2026 | Meta 10 万+ GPU 通信栈 · NCCLX/CTran · DQPLB · 初始化 11× · 跨楼宇 RoCE | [papers/sigcomm/2026/connecting-100k-gpus](papers/sigcomm/2026/connecting-100k-gpus) |
| KVServe: Service-Aware KV Cache Compression for Communication-Efficient Disaggregated LLM Serving | SIGCOMM 2026 | KV 通信压缩 · 服务感知在线选型 · 贝叶斯剖析 · 上下文 bandit · PD/KV 分离 | [papers/sigcomm/2026/kvserve](papers/sigcomm/2026/kvserve) |
| UBEP: Re-architecting Expert Parallelism Communication Library for Production Superpods | SIGCOMM 2026 | RPC 加速 · MoE All-to-All 重构 · 内核分解 · Data-as-Flag 同步 · 层级 token 调度 | [papers/sigcomm/2026/ubep](papers/sigcomm/2026/ubep) |
| Alibaba Stellar: A New Generation RDMA Network for Cloud AI | SIGCOMM 2025, pp.453–466 | 阿里云生产 400G RDMA 虚拟化框架（FPGA RNIC 部署逾一年）· vStellar + SF 去 SR-IOV · PVDMA 按需 pin 消除 390 s 冷启动 · eMTT 消除 MTT 冗余（每 VF 63 队列 × 5000 MTU 占 2.4 GB）· 128 路径 OBS + 短 RTO（250 µs）· 容器初始化降 15×、交换机队列长度降 90%、训练平均提速 14%、RDMA 吞吐 +1.37% | [papers/sigcomm/2025/stellar](papers/sigcomm/2025/stellar) |
| Falcon: A Reliable, Low Latency Hardware Transport | SIGCOMM 2025, pp.248–263 | Google 200G 硬件传输层（CC-BY 开放获取）· 机制在硬件 / 策略在软件（FAE 可编程引擎）· bitmap SACK（128-bit）+ RACK-TLP · fcwnd/ncwnd 双窗口 · 拥塞感知多路径 · on-NIC 资源划分防死锁 + DT 动态背压 · 120 Mops/s 峰值、拥塞下时延最高低 8×、丢包 goodput 最高高 65% · 代价 die +5–6% / 功耗 +3–4% | [papers/sigcomm/2025/falcon](papers/sigcomm/2025/falcon) |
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
| Effective Durable Community Search in Large Temporal Graph（TDC） | PVLDB Vol.19 No.2, pp.127–140（2025） | CUHK-Shenzhen（Yingli Zhou / Yige Jiang 共同一作，Yixiang Fang 通讯）· 时序持久社区搜索 · ASF/ASFIC 近似算法 · ATG/ATGIC 索引（核单调合并）· 较在线算法最快快 5 个数量级、较 BIT 快 3 个数量级 · 13 个真实时序图验证（约 50% 场景 ASF 会 OOM） | [papers/vldb/2026/vldb26-tdc-temporal-community](papers/vldb/2026/vldb26-tdc-temporal-community) |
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

### 集合通信 / 互连 / RPC 传输底座（UB 研究专题）

围绕"广义 RPC（集合通信 + 点对点 RPC + 单边内存访问）× 华为 UnifiedBus（URMA/UB.MEM）"调研补齐的谱系论文，覆盖 UB 自身架构、集合算法合成、EP 通信、设备发起通信、RDMA 奠基、传输层重构、共享内存 KV 与对称内存测量。

| 论文 | 会议 / 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| UB-Mesh: A Hierarchically Localized nD-FullMesh Data Center Network Architecture | IEEE Micro 2025（arXiv:2503.20377） | UB 自身架构 · nD-FullMesh 层级拓扑 · UB 统一总线（同步 Load/Store/Atomic + 异步 Read/Write/Message）· CCU 片上 SRAM 线内归约 · APR 全路径路由 · 成本效率 2.04×/HRS −98% | [papers/micro/2025/ub-mesh-nd-fullmesh](papers/micro/2025/ub-mesh-nd-fullmesh) |
| TACCL: Guiding Collective Algorithm Synthesis using Communication Sketches | NSDI 2023 | 集合算法自动合成 · communication sketch 四件套 · MILP 三步求解 · α-β profiler · 较 NCCL 至 6.7× | [papers/nsdi/2023/taccl-collective-algorithm-synthesis](papers/nsdi/2023/taccl-collective-algorithm-synthesis) |
| SIRD: A Sender-Informed, Receiver-Driven Datacenter Transport Protocol | NSDI 2025 | 接收端驱动传输 · single-owner 调度/shared 反应式二分 · credit 桶准入 · 免 PFC · 峰值排队 1/12 Homa | [papers/nsdi/2025/sird-receiver-driven-transport](papers/nsdi/2025/sird-receiver-driven-transport) |
| FaRM: Fast Remote Memory | NSDI 2014 | RDMA 奠基 · 共享内存环形缓冲消息 · 单边锁自由读（cacheline 版本）· OCC 事务 · UBVA 共享段历史源头 | [papers/nsdi/2014/farm-fast-remote-memory](papers/nsdi/2014/farm-fast-remote-memory) |
| FaSST: Fast, Scalable and Simple Distributed Applications with Two-sided RDMA Datagram RPCs | OSDI 2016 | two-sided UD 数据报 RPC · 免状态设计指南 · 批 Doorbell/廉价 RECV · 单核 3.4–4.3 Mrps · Jetty 双边语义谱系 | [papers/osdi/2016/fasst-fast-steady-state-protocols](papers/osdi/2016/fasst-fast-steady-state-protocols) |
| IRN: Revisiting Network Support for RDMA | SIGCOMM 2018 | RDMA 有损网络 · SACK 选择性重传 · BDP-FC 免 PFC · OOO 四类问题清单 · 较 RoCE 2.8–3.7× | [papers/sigcomm/2018/irn-revisiting-network-support-rdma](papers/sigcomm/2018/irn-revisiting-network-support-rdma) |
| DODOCO: Diagnosing Overhead in Dispatch Operations: Cross-architecture Observatory | arXiv 2026（2605.20982） | MoE dispatch 负载画像 · EP 不变偏斜（4→32 变化 ≤5%）· mock 基准证伪（高估 Gini 2.35×）· 架构两带（resilient/persistent） | [papers/arxiv/2026/dodoco-moe-dispatch-overhead](papers/arxiv/2026/dodoco-moe-dispatch-overhead) |
| UCCL-EP: Portable Expert-Parallel Communication | arXiv 2026（2512.19849） | 可移植 EP 通信 · GPU-CPU 代理控制通道 · imm 排序语义仿真 · 无锁 MPSC 命令环 · EFA dispatch/combine 至 2.1× | [papers/arxiv/2026/uccl-ep-portable-expert-parallel](papers/arxiv/2026/uccl-ep-portable-expert-parallel) |
| GPU-Initiated Networking for NCCL（GIN） | arXiv 2025（2511.15076） | NCCL 2.28 Device API · LSA/Multimem/GIN 三模式 · GDAKI + Proxy 双后端 · 设备发起通信 · 代理税个位数 % | [papers/arxiv/2025/gin-gpu-initiated-networking-nccl](papers/arxiv/2025/gin-gpu-initiated-networking-nccl) |
| Demystifying NVSHMEM: A System-Level Analysis on Symmetric Memory and Device-Initiated Operations | arXiv 2026（2606.05951） | 对称堆（VA 预留+按需提交）· 偏移寻址 Eq.1 · fast/slow 双路径 · 四象限测量协议 · DeepEP 案例 · UBVA 对称段对标 | [papers/arxiv/2026/demystifying-nvshmem](papers/arxiv/2026/demystifying-nvshmem) |
| TraCT: Disaggregated LLM Serving with CXL Shared Memory KV Cache at Rack-Scale | arXiv 2025（2512.18194） | CXL 共享内存 KV · P/D 免传输所有权交接 · 两层锁 + clflush 可见性 · 真器件 640ns/10.1GB/s · TTFT 9.83× | [papers/arxiv/2025/tract-cxl-shared-memory-kv](papers/arxiv/2025/tract-cxl-shared-memory-kv) |
| SwiftEP: Accelerating MoE Inference with Buffer Fusion and TMA Offloading | NSDI 2026 | MoE prefill 通信库 · RDMA/NVLink buffer fusion 真零拷贝 · WQE 合并 + QP 并行 · TMA offload 释放通信 SM · 带宽较 DeepEP 至 +119.7% | [papers/nsdi/2026/nsdi26-swiftep](papers/nsdi/2026/nsdi26-swiftep) |
| zBuffer: Zero-Copy and Metadata-Free Serialization for Fast RPC with Scatter-Gather Reflection | PPoPP '26, pp.342–354 | 免 metadata 零拷贝序列化 · C++ 编译期静态反射 + NIC scatter-gather · 包头/数据双环缓冲 · Tree-5 序列化+反序列化时间比 Cornflakes 快 7×（325 vs 2292 ns，非吞吐）· CPU 周期 13.8%（论文自述；按表 1 算得 14.2%）· Masstree p99 −24.2%/−34.8%、吞吐 +61.9% · Raft 中位时延 −12%/−21% | [papers/ppopp/2026/ppopp26-zbuffer](papers/ppopp/2026/ppopp26-zbuffer) |

### arXiv 预印本

| 论文 | 年份 | 主题标签 | 目录 |
| --- | --- | --- | --- |
| PEEK: Predictive Queue-Informed KV Cache Management for LLM Serving | 2026（v2） | 前缀复用 · 队列感知调度 · KV 淘汰 · 公平性 | [papers/arxiv/2026/peek](papers/arxiv/2026/peek) |
| Arcalís: Accelerating RPCs Using a Lightweight Near-Cache Solution | 2026 | RPC 加速 · 近 LLC 可重构微引擎 · 五段 RPC 全卸载 · 1.72-4.91× · 能耗降 4.9-5.8× | [papers/arxiv/2026/arcalis](papers/arxiv/2026/arcalis) |
| Tiara: A Programmable Line-Rate ISA for Remote Memory Access | 2026 | 可编程线速 ISA · 远程内存访问 · 设备内 Load 依赖链 · Indirection Wall | [papers/arxiv/2026/tiara](papers/arxiv/2026/tiara) |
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