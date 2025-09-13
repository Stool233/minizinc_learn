# MiniZinc 环境安装与配置指南

## 安装 MiniZinc

### macOS 用户
```bash
# 使用 Homebrew 安装（推荐）
brew install minizinc
```

**注意**: Homebrew 的 MiniZinc 包会自动安装 Gecode 依赖，但默认配置可能不完整。

## 验证安装

### 检查基本安装
```bash
# 检查 MiniZinc 版本
minizinc --version

# 查看可用求解器
minizinc --solvers
```

### 检查 Gecode 安装
```bash
# 检查 Gecode 是否可用
which fzn-gecode
fzn-gecode --help
```

## 配置 Gecode 求解器

如果 `minizinc --solvers` 显示的求解器列表中**没有 Gecode**，需要手动配置：

### 1. 创建配置目录
```bash
mkdir -p ~/.minizinc/solvers
```

### 2. 创建 Gecode 配置文件
在 `~/.minizinc/solvers/gecode.msc` 中写入：

```json
{
  "id": "org.gecode.gecode",
  "name": "Gecode",
  "description": "Gecode FlatZinc executable",
  "version": "6.2.0",
  "mznlib": "/usr/local/Cellar/minizinc/2.9.3/share/minizinc/gecode_presolver",
  "executable": "/usr/local/bin/fzn-gecode",
  "tags": ["cp", "int", "float", "set", "restart"],
  "stdFlags": ["-a", "-f", "-n", "-p", "-r", "-s", "-t"],
  "supportsMzn": false,
  "supportsFzn": true,
  "needsSolns2Out": true,
  "needsMznExecutable": false,
  "needsStdlibDir": false,
  "isGUIApplication": false
}
```

**重要**: 路径可能需要根据你的实际安装调整。使用 `which fzn-gecode` 确认 executable 路径。

### 3. 验证配置
```bash
minizinc --solvers
```

应该能看到：
```
Gecode 6.2.0 (org.gecode.gecode, default solver, cp, int, float, set, restart)
```

## 求解器对比

安装完成后，你将拥有以下求解器：

### Gecode (约束编程求解器)
- **用途**: 通用约束编程问题
- **优势**: 处理复杂约束高效，支持全局约束
- **标签**: `cp, int, float, set, restart`
- **推荐**: 学习 MiniZinc 的首选

### COIN-BC (混合整数规划求解器)
- **用途**: 线性和混合整数规划问题
- **优势**: 处理大规模线性问题
- **标签**: `mip, float, api`
- **使用**: 特定的 MIP 问题

## 使用方式

### 使用默认求解器（Gecode）
```bash
minizinc model.mzn data.dzn
```

### 指定特定求解器
```bash
minizinc --solver Gecode model.mzn data.dzn
minizinc --solver COIN-BC model.mzn data.dzn
```

### 查看求解统计信息
```bash
minizinc --statistics model.mzn data.dzn
```

## 常见问题

### 问题：显示 "no solver with tag org.gecode.gecode found"
**解决**: 按照上述配置步骤手动添加 Gecode 配置文件

### 问题：Gecode 二进制文件找不到
**解决**: 
1. 确认 Gecode 已安装：`brew list gecode`
2. 检查路径：`which fzn-gecode`
3. 更新配置文件中的路径

### 问题：求解器列表为空或不完整
**解决**: 
1. 检查配置目录：`minizinc --config-dirs`
2. 重新安装：`brew reinstall minizinc`

## 性能对比示例

简单排班问题的求解时间对比：
- **Gecode**: 0.00008 秒（约束编程）
- **COIN-BC**: 0.006 秒（混合整数规划）

对于约束编程问题，Gecode 通常比 MIP 求解器快得多。

## 推荐配置

完整的 MiniZinc 学习环境应包括：
- ✅ MiniZinc 编译器
- ✅ Gecode 约束编程求解器  
- ✅ 至少一个 MIP 求解器（COIN-BC）
- ✅ 正确的求解器配置

这样的配置能够处理各种类型的约束优化问题。