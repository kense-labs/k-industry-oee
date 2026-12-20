# 有限域契约验证

- 实现提交 `ed3200b158a61fd134a4649d8fdcd0130fc61e63`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为设备综合效率 (OEE = 可用率 x 性能率 x 良率，万分比 0..10000) 精确整数计算，拒绝运行时间超计划或良品超总数。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 4 个，为假的有 12 个。
- 输入边界为计划时间、运行时间、总产量与良品数共 16 组 OEE 统计验证。
- 契约文件 SHA-256 为 `0baa134dc22b83841c583b96c3117162ef41cd435374b233f6305fb68981351e`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let oee_bps = (((avail_bps * perf_bps) / 10000) * qual_bps) / 10000;` 改为 `    let oee_bps = (avail_bps + perf_bps + qual_bps) / 3;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
