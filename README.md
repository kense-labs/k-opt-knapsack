# k-opt-knapsack

K1672 · 容量选择 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

0/1 背包精确动态规划求解器，输出最大总价值、占用重量与选中物品位掩码。

## 架构与安装

根门面 [`opt_knapsack.k`](opt_knapsack.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_knapsack;`：

```sh
k add kense-labs/k-opt-knapsack --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_knapsack.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：背包容量、物品重量与价值组合共 24 组状态，对照暴力子集枚举最优值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
