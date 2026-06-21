/// 02_dart_library.dart
/// Dart 核心库使用：dart:math, dart:convert, dart:io
/// 参考 Dart 官方文档：https://dart.dev/libraries

import 'dart:math';
import 'dart:convert';
import 'dart:io';

// ---------------------- dart:math 示例 ----------------------

void mathExamples() {
  print('--- dart:math 示例 ---');

  var random = Random();
  print('随机整数 (1-100): ${random.nextInt(100) + 1}');
  print('随机小数: ${random.nextDouble()}');

  print('PI = ${pi}');
  print('e = ${e}');
  print('sqrt(16) = ${sqrt(16)}');
  print('2^10 = ${pow(2, 10)}');
  print('max(10, 20) = ${max(10, 20)}');
  print('min(10, 20) = ${min(10, 20)}');

  // 三角函数
  print('sin(30°) = ${sin(30 * pi / 180)}');
  print('cos(60°) = ${cos(60 * pi / 180)}');
}

// ---------------------- dart:convert 示例 ----------------------

void convertExamples() {
  print('\n--- dart:convert 示例 ---');

  // JSON 编码
  var user = {
    'name': '张三',
    'age': 25,
    'skills': ['Dart', 'Flutter', 'Java'],
  };
  String jsonStr = jsonEncode(user);
  print('JSON 编码:');
  print(jsonStr);

  // JSON 解码
  var decoded = jsonDecode(jsonStr);
  print('JSON 解码:');
  print('姓名: ${decoded['name']}');
  print('年龄: ${decoded['age']}');
  print('技能: ${(decoded['skills'] as List).join(', ')}');

  // Base64 编码解码
  String original = 'Hello, Dart!';
  String encoded = base64Encode(utf8.encode(original));
  String decoded2 = utf8.decode(base64Decode(encoded));
  print('Base64 编码: $encoded');
  print('Base64 解码: $decoded2');

  // UTF-8
  var bytes = utf8.encode('你好，世界！');
  print('UTF-8 字节: $bytes');
  print('UTF-8 解码: ${utf8.decode(bytes)}');
}

// ---------------------- dart:io 示例 ----------------------

void ioExamples() {
  print('\n--- dart:io 示例 ---');

  // 获取系统信息
  print('操作系统: ${Platform.operatingSystem}');
  print('处理器数: ${Platform.numberOfProcessors}');
  print('路径分隔符: ${Platform.pathSeparator}');
  print('环境变量 PATH: ${Platform.environment['PATH']?.substring(0, 50)}...');

  // 检查目录
  var dir = Directory.current;
  print('当前目录: ${dir.path}');

  // 列出文件
  print('当前目录内容:');
  var files = dir.listSync().take(5);
  for (var entity in files) {
    var type = entity is File ? '文件' : entity is Directory ? '目录' : '其他';
    print('  [$type] ${entity.path.split('/').last}');
  }
}

// ---------------------- main ----------------------

void main() {
  print('========== Dart 核心库练习 ==========\n');

  mathExamples();
  convertExamples();
  ioExamples();

  print('\n========== 练习结束 ==========');
}
