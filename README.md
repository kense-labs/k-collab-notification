# k-collab-notification

K1912 · 通知偏好 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作通知偏好路由判定引擎，综合频道静音、免打扰时段与 @提及强制穿透策略决定是否投递通知。

## 架构与安装

根门面 [`collab_notification.k`](collab_notification.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_notification;`：

```sh
k add kense-labs/k-collab-notification --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_notification.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：静音标志、免打扰时段、是否提及与非法小时数共 16 组通知策略验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
