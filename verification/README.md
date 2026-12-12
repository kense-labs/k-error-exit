# 有限域契约验证

- 实现提交 `7cb2455a937d6250c12ec24636097c11531e97ce`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为沿链按根因码匹配调用方退出码表，未知原因回退 1，保留根因索引和匹配标记。仅分配 1–125，拒绝重复映射和保留值。库只作映射，不终止进程或解释信号。
- [独立判据及枚举](model.k) 生成 168 个观察值，期望为真的有 36 个，为假的有 132 个。
- 输入边界为1–4 层链、3 个根因码、7 个状态边界和重复选项，以预列映射表核对状态、未知回退和失败保留。端到端另启动纯 K 子程序读取真实退出状态，检查位置缺失和重放。
- 契约文件 SHA-256 为 `f96b6dd6facacad9bfd2da76fa6a4786af0ee43135d037274524db52439a34bd`。

## 结果

```text
states: 335 generated, 168 distinct, 0 left on queue, depth 2
actions (times enabled): Done=167 Evaluate=167
VERDICT: PASS
states: 337 generated, 169 distinct, 0 left on queue, depth 2
actions (times enabled): Done=168 Evaluate=168
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `rule.status > 125` 改为 `rule.status >= 125` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
