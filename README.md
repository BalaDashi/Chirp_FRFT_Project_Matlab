# Chirp_FRFT_Project - Matlab

二维Chirp信号分析与FRFT处理项目

## 项目结构

```
├── main.m                      # 主程序：FRFT分析和可视化
├── requirements.txt            # 依赖说明
├── README.md                   # 本文件
│
├── core/                       # 核心配置和计算
│   ├── config.m               # 全局配置
│   ├── compute_frft_parameters.m  # FRFT参数计算
│   ├── compute_sfrft.m        # SFRFT计算
│   └── compute_nsfrft.m       # NSFRFT计算
│
├── signal/                     # 信号生成和处理
│   ├── generate_signal.m      # Chirp信号生成
│   ├── add_noise.m            # 加噪
│   └── apply_gaussian_window.m # 高斯窗
│
├── metrics/                    # 评价指标
│   ├── compute_metric.m       # 单个指标计算
│   └── compare_metrics.m      # 指标对比
│
├── search/                     # 参数评估函数
│   ├── eval_a1_S.m            # 评估a1对SFRFT的影响
│   ├── eval_a2_S.m            # 评估a2对SFRFT的影响
│   ├── eval_phi_NS.m          # 评估phi对NSFRFT的影响
│   ├── eval_a1_NS.m           # 评估a1对NSFRFT的影响
│   ├── eval_a2_NS.m           # 评估a2对NSFRFT的影响
│   ├── animate_a1_S.m         # 动画展示SFRFT的a1
│   ├── animate_a2_S.m         # 动画展示SFRFT的a2
│   ├── animate_phi_NS.m       # 动画展示NSFRFT的phi
│   ├── animate_a1_NS.m        # 动画展示NSFRFT的a1
│   └── animate_a2_NS.m        # 动画展示NSFRFT的a2
│
├── utils/                      # 底层工具函数
│   ├── sFRFT2D.m, nsFRFT2D.m  # FRFT算法
│   ├── gini_coefficient.m     # 基尼系数
│   ├── l1_l2_sparsity.m       # L1/L2稀疏度
│   ├── topk_energy_ratio.m    # Top-K能量比
│   └── ...
│
├── examples/                   # 使用示例
│   ├── example_basic_usage.m      # 基础使用
│   └── example_dual_component.m   # 双分量信号示例
│
└── results/                    # 结果输出
```

## 使用说明

### 1. 基础分析（已知参数）
运行 `main.m` 进行FRFT分析和可视化

### 2. 参数评估
运行 `examples/` 目录下的示例查看参数评估方法

## 功能区分

| 功能类型 | 说明 | 入口 |
|---------|------|------|
| **验证分析** | 已知参数，验证FRFT效果 | `main.m` |
| **参数评估** | 评估特定参数对结果的影响 | `search/` 系列函数 |

## 相关项目

- **FRFT_Parameter_Estimation**: 独立的参数估计项目（盲估计）
  - 位置: `../FRFT_Parameter_Estimation/`
  - 功能: 高精度FRFT参数盲估计
