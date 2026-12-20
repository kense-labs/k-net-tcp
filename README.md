# k-net-tcp

K0405 · 连接生命周期 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

同步 TCP 建连、读写超时、半关闭和幂等回收。

## 架构与安装

公开接口与实现位于 [`net_tcp.k`](net_tcp.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import net_tcp;`：

```sh
k add kense-labs/k-net-tcp --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](net_tcp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：端口和超时边界组合，模型只枚举建连前校验，端到端使用本机 TCP。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
