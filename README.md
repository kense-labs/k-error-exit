# k-error-exit

K0071 · 退出码约定 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

沿链按根因码匹配调用方退出码表，未知原因回退 1，保留根因索引和匹配标记。仅分配 1–125，拒绝重复映射和保留值。库只作映射，不终止进程或解释信号。

## 使用与验证

在消费项目运行 `k add kense-labs/k-error-exit` 和 `k lock`，然后在源码中使用 `import error_exit;`。

[实现](error_exit.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

1–4 层链、3 个根因码、7 个状态边界和重复选项，以预列映射表核对状态、未知回退和失败保留。端到端另启动纯 K 子程序读取真实退出状态，检查位置缺失和重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
