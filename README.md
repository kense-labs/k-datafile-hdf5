# k-datafile-hdf5

K1923 · 分层科学数据 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HDF5 分层科学数据超级块头解析，校验 8 字节标准签名 (\x89HDF\r\n\x1a\n)、超级块版本 (0..3) 与偏移字节宽 (4/8)。

## 架构与安装

根门面 [`datafile_hdf5.k`](datafile_hdf5.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_hdf5;`：

```sh
k add kense-labs/k-datafile-hdf5 --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_hdf5.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：HDF5 签名、超级块版本与偏移字宽共 16 组 HDF5 读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
