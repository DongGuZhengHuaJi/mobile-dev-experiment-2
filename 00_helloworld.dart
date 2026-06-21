/// 00_helloworld.dart
/// Dart 基础入门：Hello World 程序
/// 参考 Dart 官方文档：https://dart.dev/language

void main() {
  // 基本输出
  print('Hello, Dart World!');

  // 变量声明
  var name = 'Dart 开发者';
  final year = 2026;
  const language = 'Dart';

  print('欢迎 $name 来到 $year 年！');
  print('当前学习语言：$language');

  // 字符串插值
  var version = '3.x';
  print('$language 版本：$version');

  // 数据类型示例
  int count = 10;
  double price = 19.99;
  bool isAwesome = true;

  print('计数: $count');
  print('价格: ¥$price');
  print('Dart 很棒: $isAwesome');

  // 列表与循环
  var fruits = ['苹果', '香蕉', '橙子'];
  for (var fruit in fruits) {
    print('水果: $fruit');
  }

  print('--- 程序执行完毕 ---');
}
