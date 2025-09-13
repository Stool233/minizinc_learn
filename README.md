# MiniZinc 学习项目

本项目是 MiniZinc 约束编程语言的学习实践仓库，通过实际案例掌握约束编程的核心概念。

## 项目结构

```
minizinc_learn/
├── README.md                 # 项目概述（本文件）
├── setup.md                  # 环境安装与配置指南
├── hello_world.md            # HelloWorld 排班示例详解
├── schedule_basic.mzn        # 排班问题模型文件
└── schedule_basic.dzn        # 排班问题数据文件
```

## 快速开始

### 1. 环境准备
参考 [环境安装指南](setup.md) 完成 MiniZinc 和求解器的安装配置。

### 2. 运行 HelloWorld 示例
```bash
# 使用默认求解器（Gecode）
minizinc schedule_basic.mzn schedule_basic.dzn

# 查看求解统计信息
minizinc --statistics schedule_basic.mzn schedule_basic.dzn
```

### 3. 学习示例
阅读 [HelloWorld 详解](hello_world.md) 了解：
- MiniZinc 基础语法
- 约束编程核心概念
- 求解器性能对比
- 实际问题建模方法

## 学习路径

### 已完成 ✅
- [x] 环境搭建和求解器配置
- [x] 基础排班问题建模
- [x] Gecode vs COIN-BC 性能对比
- [x] MiniZinc 语法入门

### 计划中 🎯
- [ ] N皇后问题
- [ ] 数独求解器  
- [ ] 背包优化问题
- [ ] 车辆路径规划
- [ ] 生产调度优化

## 核心概念

**约束编程 vs 传统编程**：
- 传统编程：写**如何**计算
- 约束编程：写**什么**是正确答案

**MiniZinc 的优势**：
- 声明式建模语言
- 多种求解器支持
- 丰富的全局约束
- 工业级性能

## 求解器说明

本项目配置了两种类型的求解器：

| 求解器 | 类型 | 用途 | 推荐场景 |
|--------|------|------|----------|
| Gecode | 约束编程 (CP) | 通用约束问题 | 学习、复杂约束 |
| COIN-BC | 混合整数规划 (MIP) | 线性规划问题 | 大规模线性优化 |

## 文档说明

- **setup.md**: 详细的环境配置步骤，包括常见问题解决
- **hello_world.md**: 排班问题的完整解析，MiniZinc 语法教程
- **.mzn 文件**: MiniZinc 模型文件，包含变量、约束和求解指令
- **.dzn 文件**: 数据文件，实现模型与数据分离

## 贡献指南

欢迎提交新的学习案例和改进建议：
1. Fork 本项目
2. 创建新的示例文件夹
3. 添加 .mzn 模型文件和对应文档
4. 提交 Pull Request

## 参考资源

- [MiniZinc 官方文档](https://www.minizinc.org/)
- [MiniZinc 教程](https://www.minizinc.org/tutorial/minizinc-tute.html)
- [Gecode 求解器](https://www.gecode.org/)
- [约束编程基础](https://en.wikipedia.org/wiki/Constraint_programming)

## 许可证

本项目采用 MIT 许可证，详见 LICENSE 文件。