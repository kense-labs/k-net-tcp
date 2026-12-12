# k-net-tcp

K 语言的连接生命周期库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

同步 TCP 建连、读写超时、半关闭和幂等回收。

## 使用

```k
import net_tcp from "kense-labs/k-net-tcp@main";
```

[实际接口](net_tcp.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为端口和超时边界组合，模型只枚举建连前校验，端到端使用本机 TCP。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
