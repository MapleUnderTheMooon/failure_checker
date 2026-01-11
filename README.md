# 今天我算失败吗？

一个基于Flutter开发的创意APP，用户点击按钮后，AI会生成幽默的"失败理由"和"不重要理由"回复。

## 技术栈

- **框架**：Flutter 3.38.5
- **语言**：Dart 3.10.4
- **UI设计**：Material 3
- **依赖包**：
  - `intl`：用于日期格式化
  - `http`：用于网络请求

## 功能介绍

1. **核心功能**：
   - 点击按钮生成AI回复
   - 随机生成"失败理由"和"不重要理由"
   - 支持历史记录查看
   - 流畅的交互体验

2. **UI设计**：
   - 渐变背景
   - 卡片式布局
   - 响应式设计
   - 现代化的Material 3风格

## 如何运行

### 安装依赖
```bash
flutter pub get
```

### 运行应用

#### Web版本
```bash
flutter run -d chrome
```

#### Windows版本
```bash
flutter run -d windows
```

#### Android版本
```bash
flutter run -d <device_id>
```

## 构建版本

### 构建Web版本
```bash
flutter build web
```

### 构建Android版本
```bash
flutter build apk
```

## 项目结构

```
lib/
├── main.dart          # 主入口文件
└── ...

build/                 # 构建输出目录
pubspec.yaml          # 项目配置和依赖
README.md             # 项目说明文档
```

## 后续扩展

- 集成真实AI API
- 添加分享功能
- 实现数据持久化
- 支持更多回复类型

## 许可证

MIT License
