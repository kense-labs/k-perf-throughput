# k-perf-throughput

K1191 · 吞吐率采样 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

吞吐率采样器，校验采样窗口时长不低于最小窗口阈值并汇总总操作数与每秒吞吐率（ops/s）。

## 架构与安装

根门面 [`perf_throughput.k`](perf_throughput.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_throughput;`：

```sh
k add kense-labs/k-perf-throughput --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_throughput.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：采样窗口毫秒数、操作计数与最小窗口校验共 32 组吞吐率采样。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
