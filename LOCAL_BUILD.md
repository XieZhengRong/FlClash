# 应用流量定制版

上游版本来自 concord-net/FlClash。应用流量统计位于 `lib/manager/app_traffic_tracker.dart`、`lib/database/app_traffic.dart` 和 `lib/views/traffic/app_traffic.dart`。

当前 macOS 构建使用 Flutter 3.50.1、Go 1.27.1 和 Rust 1.99.0。

```bash
APP_UPDATE_REPOSITORY=<GitHub用户名>/FlClash ./tool/build_local_macos.sh
```

安装包在 `dist/`。构建脚本通过 `APP_UPDATE_REPOSITORY` 指定定制版的更新仓库，版本比较包括构建号。

`.github/workflows/custom-release.yaml` 每 6 小时检查上游正式版本。没有新版本时只运行版本检查。发现新版本时按该标签锁定的提交检出子模块，合并、生成代码并验证，通过后发布 Apple Silicon DMG 和 `SHA256SUMS`。手动执行时可勾选 `force` 重建当前上游版本。代码冲突或验证失败时，应用继续使用已有版本。

macOS 应用内更新会校验 SHA-256、包签名和 Bundle ID，在旧进程退出后替换应用并重新启动。替换失败时尝试恢复旧应用。应用配置和统计数据库位于应用包外，覆盖安装继续使用原数据。

数据库版本号继续跟随上游，统计表在打开数据库时按实际形状补齐，避免占用上游下一次迁移的版本号。缺少 `profiles.match_target` 的历史定制版 schema 3 也会补齐该列，统计历史表保持原结构。
