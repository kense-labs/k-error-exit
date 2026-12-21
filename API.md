# 退出码约定接口草案

建议导入名为 `error_exit`。以下为讨论用伪签名，未承诺 K ABI。

```text
map_exit(frames, at, rules, out) -> i64
map_exit_default(frames, at, rules, fallback, out) -> i64
exit_diagnostic(rc) -> const u8[:]
is_user_exit_status(status) -> bool
signal_exit_status(sig) -> i64
exit_signal(status) -> i64
sysexit_name(status) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 结构化错误，首个夹具使用「为退出码约定构造最小有效结构化错误，调用 map_exit。对照组覆盖单层和三层嵌套失败」 |
| 成功 | 返回可追溯诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少位置时仍能读取原始原因 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
