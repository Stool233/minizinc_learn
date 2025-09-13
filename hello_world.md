# MiniZinc HelloWorld：排班规则示例

这是一个简单而实用的 MiniZinc 入门示例，通过员工排班问题介绍约束编程的核心概念。

## 问题描述

为3个员工安排一周7天的值班表，需要满足以下规则：
- 每天必须有且仅有1个人值班
- 每个员工最多工作3天
- 每个员工最少工作1天  
- 连续工作不能超过2天

## 文件结构

### 模型文件：`schedule_basic.mzn`

```minizinc
% 简单排班问题 - MiniZinc Hello World
% 问题：为3个员工安排一周7天的值班表

% ========== 参数声明 ==========
% 员工数量和天数
int: num_employees = 3;
int: num_days = 7;

% 员工ID范围：1到3
set of int: EMPLOYEES = 1..num_employees;
% 天数范围：1到7（周一到周日）
set of int: DAYS = 1..num_days;

% ========== 决策变量 ==========
% schedule[i,j] = 1 表示员工i在第j天工作，0表示不工作
array[EMPLOYEES, DAYS] of var 0..1: schedule;

% ========== 约束条件 ==========

% 约束1：每天必须有且仅有1个人值班
constraint forall(day in DAYS) (
    sum(emp in EMPLOYEES) (schedule[emp, day]) = 1
);

% 约束2：每个员工最多工作3天
constraint forall(emp in EMPLOYEES) (
    sum(day in DAYS) (schedule[emp, day]) <= 3
);

% 约束3：每个员工最少工作1天
constraint forall(emp in EMPLOYEES) (
    sum(day in DAYS) (schedule[emp, day]) >= 1
);

% 约束4：连续工作不能超过2天
constraint forall(emp in EMPLOYEES, day in 1..num_days-2) (
    schedule[emp, day] + schedule[emp, day+1] + schedule[emp, day+2] <= 2
);

% ========== 求解指令 ==========
% 寻找满足所有约束的解
solve satisfy;

% ========== 输出格式 ==========
output [
    "员工排班表（1=工作，0=休息）:\n",
    "      "] ++
    ["  天" ++ show(d) | d in DAYS] ++
    ["\n"] ++
    [if d = 1 then "员工" ++ show(e) ++ ": " else "" endif ++
     show(schedule[e,d]) ++ if d = num_days then "\n" else "  " endif
     | e in EMPLOYEES, d in DAYS];
```

### 数据文件：`schedule_basic.dzn`

```minizinc
% 排班问题的数据文件
% 在这个简单例子中，所有参数都在.mzn文件中定义了
% 这个文件展示了数据分离的概念，复杂模型中会在这里定义具体数值

% 如果需要外部数据，格式如下：
% num_employees = 3;
% num_days = 7;
```

## 运行示例

### 使用 Gecode 求解器（推荐）
```bash
minizinc --solver Gecode schedule_basic.mzn schedule_basic.dzn
```

**输出示例**：
```
员工排班表（1=工作，0=休息）:
        天1  天2  天3  天4  天5  天6  天7
员工1: 0  0  0  1  1  0  1
员工2: 0  1  1  0  0  1  0
员工3: 1  0  0  0  0  0  0
----------
```

### 使用 COIN-BC 求解器（对比）
```bash
minizinc --solver COIN-BC schedule_basic.mzn schedule_basic.dzn
```

**输出示例**：
```
员工排班表（1=工作，0=休息）:
        天1  天2  天3  天4  天5  天6  天7
员工1: 0  0  1  0  0  0  1
员工2: 1  0  0  1  0  0  0
员工3: 0  1  0  0  1  1  0
----------
```

### 查看求解统计信息
```bash
minizinc --solver Gecode --statistics schedule_basic.mzn schedule_basic.dzn
```

## 求解器性能对比

| 求解器 | 类型 | 编译时间 | 求解时间 | 搜索节点 |
|--------|------|----------|----------|----------|
| Gecode | 约束编程 | 0.118s | 0.00008s | 10个节点 |
| COIN-BC | 混合整数规划 | 0.125s | 0.006s | 0个节点 |

**结论**: Gecode 在这类约束编程问题上快约70倍！

## MiniZinc 核心概念解析

### 1. 变量声明
```minizinc
array[EMPLOYEES, DAYS] of var 0..1: schedule;
```
- `array[维度]` - 定义多维数组
- `var 0..1` - 决策变量，取值范围0到1
- **核心思想**: 声明什么需要求解

### 2. 约束建模
```minizinc
constraint forall(day in DAYS) (
    sum(emp in EMPLOYEES) (schedule[emp, day]) = 1
);
```
- `constraint` - 约束关键字
- `forall` - 全称量词，"对所有..."
- `sum` - 求和函数
- **核心思想**: 描述正确答案的特征

### 3. 集合和范围
```minizinc
set of int: EMPLOYEES = 1..num_employees;
```
- `1..3` 表示整数范围
- 集合让代码更清晰易读

### 4. 求解模式
- `solve satisfy` - 找满足约束的解
- 其他选项：`solve maximize/minimize` 用于优化

## 解的验证

以 Gecode 的解为例验证约束满足情况：

**员工工作天数**：
- 员工1：第4天、第5天、第7天工作，共3天 ✓
- 员工2：第2天、第3天、第6天工作，共3天 ✓  
- 员工3：第1天工作，共1天 ✓

**每天人数检查**：
- 天1: 员工3 (1人) ✓
- 天2: 员工2 (1人) ✓
- 天3: 员工2 (1人) ✓
- 天4: 员工1 (1人) ✓
- 天5: 员工1 (1人) ✓
- 天6: 员工2 (1人) ✓
- 天7: 员工1 (1人) ✓

**连续工作检查**：
- 员工1在第4、5天连续工作2天，未超过限制 ✓
- 员工2在第2、3天连续工作2天，未超过限制 ✓

## 关键思维转换

**传统编程思维**：
```
for (每个可能的排班方案) {
    if (检查所有约束) {
        return 方案;
    }
}
```

**约束编程思维**：
```
声明变量: schedule[员工][天]
声明约束: 每天一人、工作天数限制、连续工作限制...
求解器: 自动找到满足所有约束的解
```

## 扩展练习

1. **修改约束**：
   - 改变最大连续工作天数为1天
   - 增加员工数量到5人
   - 添加休息日要求

2. **添加优化目标**：
   ```minizinc
   % 最小化工作天数的方差
   solve minimize variance([sum(day in DAYS)(schedule[emp,day]) | emp in EMPLOYEES]);
   ```

3. **添加偏好约束**：
   ```minizinc
   % 员工1偏好不在周末工作
   constraint schedule[1,6] + schedule[1,7] <= 1;
   ```

## 总结

这个 HelloWorld 示例展示了 MiniZinc 的核心优势：
- **声明式建模**：描述问题而非算法
- **自动求解**：求解器处理复杂的搜索
- **灵活约束**：easily表达复杂的业务规则
- **求解器比较**：不同类型求解器的性能差异

从这个基础开始，你可以逐步学习更复杂的约束编程概念和应用场景。