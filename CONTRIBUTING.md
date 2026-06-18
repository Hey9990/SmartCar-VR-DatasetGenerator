# 贡献指南 (Contributing Guide)

感谢你考虑为 SmartCar VR Dataset Generator 做出贡献！

---

## 🤝 如何贡献

### 报告 Bug

如果你发现了 Bug，请：

1. 检查 [Issues](../../issues) 是否已有相同问题
2. 如果没有，创建新 Issue，包含：
   - Bug 描述
   - 复现步骤
   - 预期行为
   - 实际行为
   - 系统环境（Windows 版本）
   - 错误截图或日志

### 提出新功能

如果你有好点子，请：

1. 创建 Feature Request Issue
2. 描述功能需求和使用场景
3. 说明为什么这个功能有用

### 提交代码

1. **Fork 仓库**
2. **创建分支**：`git checkout -b feature/你的功能名`
3. **修改代码**
4. **提交修改**：`git commit -m "feat: 添加某功能"`
5. **推送分支**：`git push origin feature/你的功能名`
6. **创建 Pull Request**

---

## 🛠️ 开发环境搭建

### 前置要求

- Windows 10/11
- [Godot 4.5.1](https://godotengine.org/download/archive/4.5.1-stable/)
- [GDRE Tools](https://github.com/bruvzg/gdsdecomp)（用于反编译 .pck）
- Python 3.x（可选，用于脚本工具）

### 反编译工程

原版 SmartCar_VR_V1.6.exe 将资源打包在 exe 内部（PCK 嵌入）。修改需要先反编译：

1. 使用 GDRE Tools 反编译 exe
2. 提取 `main.gd` 等脚本文件
3. 修改代码
4. 用 Godot 4.5.1 重新导出

### 项目结构

```
vr_project_work/           # Godot 工程目录（未包含在仓库）
├── main.gd                # 主脚本（核心修改）
├── project.godot          # Godot 工程配置
├── resource_file/         # 3D 模型、UI 资源
└── image_class/           # 箱子类别图片
```

---

## 📝 代码规范

### GDScript 风格

- 使用 **tab 缩进**（Godot 默认）
- 函数命名：`snake_case`
- 常量命名：`UPPER_SNAKE_CASE`
- 私有函数前缀：`_`（如 `_rnd_place_car`）

### 注释规范

```gdscript
# 单行注释：简短说明
func do_something():
    # 解释复杂逻辑
    pass

# 多行注释：详细说明函数用途
# 参数：x - 横坐标，z - 纵坐标
# 返回：是否成功
func process_position(x: int, z: int) -> bool:
    pass
```

### Commit Message 规范

遵循 [Conventional Commits](https://www.conventionalcommits.org/zh-hans/)：

- `feat:` 新功能
- `fix:` 修复 Bug
- `docs:` 文档修改
- `style:` 代码格式（不影响功能）
- `refactor:` 重构
- `perf:` 性能优化
- `test:` 测试相关
- `chore:` 构建/配置相关

示例：
```
feat: 添加批量截图功能
fix: 修复图片加载失败导致崩溃
docs: 更新 README 配置说明
```

---

## 🧪 测试

### 功能测试

修改代码后，请测试以下场景：

- [ ] 启动程序（< 5 秒）
- [ ] 按空格键生成场景（< 5 秒）
- [ ] 修改 `random_config.txt`，验证配置生效
- [ ] 箱子显示随机图片
- [ ] 目的地显示随机数字
- [ ] 键盘控制小车移动
- [ ] 多次生成场景，验证随机性

### 性能测试

- [ ] 内存占用 < 500MB
- [ ] 生成场景时无明显卡顿
- [ ] 支持 1000+ 张图片不崩溃

---

## 📋 Pull Request 检查清单

提交 PR 前，请确认：

- [ ] 代码通过 Godot 语法检查
- [ ] 修改不影响原有功能
- [ ] 新增功能有文档说明
- [ ] Commit Message 符合规范
- [ ] PR 描述清晰（包含修改内容、测试结果）

---

## 🎯 优先开发功能

以下是社区需求较高的功能，欢迎认领：

### 高优先级

- [ ] **批量截图功能**：自动生成训练集
- [ ] **导出场景配置**：保存/加载场景布局
- [ ] **GUI 配置界面**：替代文本配置文件

### 中优先级

- [ ] **更多地图尺寸**：支持 20×15、24×18 等
- [ ] **自定义元素数量**：UI 滑块调整箱子/目的地数量
- [ ] **场景标注工具**：标注目标位置、类别

### 低优先级

- [ ] **多语言支持**：英文界面
- [ ] **日志记录**：导出场景生成日志
- [ ] **性能监控**：显示 FPS、内存占用

---

## 💬 交流讨论

- **GitHub Discussions**：[参与讨论](../../discussions)
- **Issues**：[提交问题](../../issues)

---

## 📄 许可证

贡献的代码将遵循项目的 MIT 许可证。

---

**再次感谢你的贡献！🎉**
