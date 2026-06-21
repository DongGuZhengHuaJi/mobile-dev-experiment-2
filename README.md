# 实验二：Dart 语言基础与服务端程序开发

## 项目描述
Dart 语言系统性学习项目，包含基础语法练习、核心库使用、HTTP 客户端和 shelf Web 服务器。

## 运行方式

### 基础程序
```bash
dart run 00_helloworld.dart          # Dart 基础入门
dart run 01_dart_start.dart          # 函数/类/泛型/异步
dart run 02_dart_library.dart        # math/convert/io 核心库
```

### HTTP 客户端（从互联网获取数据）
```bash
dart run 03_dcat.dart posts          # 获取文章列表
dart run 03_dcat.dart post 1         # 获取第1篇文章
dart run 03_dcat.dart users          # 获取用户列表
dart run 03_dcat.dart --help         # 查看帮助
```

### shelf Web 服务器
```bash
dart pub get                         # 安装依赖
dart run 04_server.dart              # 启动服务器，访问 http://localhost:8080
```

可用端点：`/` `/helloworld` `/time` `/info.json` `/sum/<a>/<b>`

## 依赖
- Dart SDK 3.6.0
- shelf / shelf_router / shelf_static

## 项目结构
```
experiment2_dart/
├── 00_helloworld.dart      # Dart 基础入门
├── 01_dart_start.dart      # 语言核心特性
├── 02_dart_library.dart    # 核心库使用
├── 03_dcat.dart            # HTTP 客户端
├── 04_server.dart          # shelf Web 服务器
├── pubspec.yaml            # 依赖配置
└── public/index.html       # 静态首页
```
