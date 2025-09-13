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