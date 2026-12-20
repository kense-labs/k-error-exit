# k-error-exit

K0071 · 退出码约定 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

沿链按根因码匹配调用方退出码表，未知原因回退 1，保留根因索引和匹配标记。仅分配 1–125，拒绝重复映射和保留值。库只作映射，不终止进程或解释信号。

## 架构与安装

公开接口与实现位于 [`error_exit.k`](error_exit.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import error_exit;`：

```sh
k add kense-labs/k-error-exit --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](error_exit.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：1–4 层链、3 个根因码、7 个状态边界和重复选项，以预列映射表核对状态、未知回退和失败保留。端到端另启动纯 K 子程序读取真实退出状态，检查位置缺失和重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
