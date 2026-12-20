# k-transfer-ftp

K0506 · 历史文件协议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

FTP RETR/REST 被动模式文件下载校验：校验 PASV 端口、断点续传强制二进制 TYPE I 模式及 226 完成码。

## 架构与安装

根门面 [`transfer_ftp.k`](transfer_ftp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_ftp;`：

```sh
k add kense-labs/k-transfer-ftp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_ftp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：二进制/ASCII 模式、REST 偏移、PASV 端口边界、服务端回复码与字节完整性组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
