# 有限域契约验证

- 实现提交 `3971c73258822fe47dfea1f81f26a6227b0f9616`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为同步 TCP 建连、读写超时、半关闭和幂等回收。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 9 个，为假的有 27 个。
- 输入边界为端口和超时边界组合，模型只枚举建连前校验，端到端使用本机 TCP。
- 契约文件 SHA-256 为 `a7decbd68990252ad63fc4fe49f81dfe593267f1f6d66c037565c29aefa664bb`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if p.id > 0 || host.len == 0 || contains(host, 0) || port <= 0 || port > 65535 || ms < 1 || ms > 2147483647 { return false; } return true;` 改为 `    if p.id > 0 || host.len == 0 || contains(host, 0) || port <= 0 || port >= 65535 || ms < 1 || ms > 2147483647 { return false; } return true;` 后，第 26 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
