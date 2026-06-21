/// 01_dart_start.dart
/// Dart 语言基础：变量、函数、类、集合、异步操作
/// 参考 Dart 官方文档：https://dart.dev/language

// ---------------------- 函数 ----------------------

// 基本函数
int add(int a, int b) {
  return a + b;
}

// 箭头函数
int multiply(int a, int b) => a * b;

// 可选参数（命名参数）
String greet(String name, {String title = ''}) {
  if (title.isNotEmpty) {
    return '你好，$title $name！';
  }
  return '你好，$name！';
}

// 可选参数（位置参数）
String repeat(String text, [int times = 1]) {
  return text * times;
}

// ---------------------- 类 ----------------------

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  // 命名构造函数
  Person.guest() : name = '访客', age = 0;

  void introduce() {
    print('我是 $name，今年 $age 岁。');
  }

  // getter
  String get description => '$name ($age岁)';
}

// 继承
class Student extends Person {
  String school;

  Student(String name, int age, this.school) : super(name, age);

  @override
  void introduce() {
    print('我是 $name，今年 $age 岁，就读于 $school。');
  }
}

// ---------------------- 泛型 ----------------------

class Box<T> {
  T value;
  Box(this.value);

  T getValue() => value;
}

// ---------------------- 异步 ----------------------

Future<String> fetchData() async {
  // 模拟网络请求延迟
  await Future.delayed(const Duration(seconds: 1));
  return '数据加载完成';
}

// ---------------------- main ----------------------

void main() async {
  print('========== Dart 语言基础练习 ==========\n');

  // 1. 函数调用
  print('--- 函数 ---');
  print('add(3, 5) = ${add(3, 5)}');
  print('multiply(4, 6) = ${multiply(4, 6)}');
  print(greet('张三', title: '同学'));
  print(greet('李四'));
  print(repeat('Hello ', 3));

  // 2. 类与对象
  print('\n--- 类与对象 ---');
  var person = Person('王五', 25);
  person.introduce();
  print('描述: ${person.description}');

  var guest = Person.guest();
  guest.introduce();

  var student = Student('赵六', 20, '云南大学');
  student.introduce();

  // 3. 泛型
  print('\n--- 泛型 ---');
  var intBox = Box<int>(42);
  var strBox = Box<String>('Dart 泛型');
  print('intBox: ${intBox.getValue()}');
  print('strBox: ${strBox.getValue()}');

  // 4. 集合操作
  print('\n--- 集合 ---');
  var numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  // map
  var squares = numbers.map((n) => n * n);
  print('平方: $squares');

  // where
  var evens = numbers.where((n) => n.isEven);
  print('偶数: $evens');

  // reduce
  var sum = numbers.reduce((a, b) => a + b);
  print('求和: $sum');

  // Map
  var scores = {'语文': 90, '数学': 85, '英语': 92};
  scores.forEach((subject, score) {
    print('$subject: $score 分');
  });

  // 5. 异步操作
  print('\n--- 异步 ---');
  print('开始加载数据...');
  var result = await fetchData();
  print(result);

  print('\n========== 练习结束 ==========');
}
