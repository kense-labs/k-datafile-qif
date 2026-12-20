# k-datafile-qif

K1939 · 账簿交换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Quicken Interchange Format (QIF) 账簿交换解析器，校验 !Type: 账簿头、汇总 T 金额行并检查 ^ 记录终止符，截断时报告最后完成偏移。

## 架构与安装

根门面 [`datafile_qif.k`](datafile_qif.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_qif;`：

```sh
k add kense-labs/k-datafile-qif --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_qif.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法多笔账簿、缺失 !Type: 头与未终止截断记录共 16 组 QIF 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
