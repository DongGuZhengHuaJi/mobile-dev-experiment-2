/// 03_dcat.dart
/// Dart HTTP 客户端：从互联网获取数据
/// 参考 Dart 官方教程：https://dart.dev/tutorials/server/httpserver
///
/// 功能：
/// - 从 JSONPlaceholder API 获取在线数据
/// - 支持获取文章列表、单篇文章、用户列表
/// - 使用 dart:io HttpClient（无需额外依赖）
/// - 命令行参数选择不同端点
///
/// 用法：
///   dart run 03_dcat.dart posts         获取文章列表
///   dart run 03_dcat.dart post 1        获取第1篇文章
///   dart run 03_dcat.dart users         获取用户列表

import 'dart:io';
import 'dart:convert';

const baseUrl = 'jsonplaceholder.typicode.com';

/// HTTP 请求异常
class HttpRequestException implements Exception {
  final int? statusCode;
  final String message;

  HttpRequestException(this.message, {this.statusCode});

  @override
  String toString() => '请求失败: $message (状态码: ${statusCode ?? "未知"})';
}

/// 文章数据模型
class Post {
  final int id;
  final int userId;
  final String title;
  final String body;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}

/// 用户数据模型
class User {
  final int id;
  final String name;
  final String email;
  final String phone;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );
  }
}

/// 发送 HTTP GET 请求并返回响应体字符串
Future<String> httpGet(String path) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(Uri.https(baseUrl, path));
    final response = await request.close();

    if (response.statusCode != 200) {
      throw HttpRequestException(
        '服务器返回错误',
        statusCode: response.statusCode,
      );
    }

    return await response.transform(utf8.decoder).join();
  } finally {
    client.close();
  }
}

/// 获取并显示文章列表
Future<void> fetchPosts() async {
  print('正在从 $baseUrl/posts 获取文章列表...\n');
  final body = await httpGet('/posts');
  final list = (jsonDecode(body) as List).take(5);

  print('========== 前5篇文章 ==========\n');
  for (final item in list) {
    final post = Post.fromJson(item as Map<String, dynamic>);
    print('【文章 #${post.id}】${post.title}');
    print('  作者ID: ${post.userId}');
    print('  正文: ${post.body.substring(0, post.body.length > 60 ? 60 : post.body.length)}...');
    print('');
  }
}

/// 获取并显示单篇文章
Future<void> fetchPost(int id) async {
  print('正在获取文章 #$id ...\n');
  final body = await httpGet('/posts/$id');
  final post = Post.fromJson(jsonDecode(body) as Map<String, dynamic>);

  print('========== 文章 #$id ==========');
  print('标题: ${post.title}');
  print('作者ID: ${post.userId}');
  print('正文:');
  print(post.body);
}

/// 获取并显示用户列表
Future<void> fetchUsers() async {
  print('正在从 $baseUrl/users 获取用户列表...\n');
  final body = await httpGet('/users');
  final list = jsonDecode(body) as List;

  print('========== 用户列表 ==========\n');
  for (final item in list) {
    final user = User.fromJson(item as Map<String, dynamic>);
    print('${user.name}');
    print('  邮箱: ${user.email}');
    print('  电话: ${user.phone}');
    print('');
  }
  print('共 ${list.length} 位用户');
}

/// 显示帮助信息
void showHelp() {
  print('''
Dart HTTP 客户端 - 从互联网获取数据
=====================================

用法:
  dart run 03_dcat.dart <命令> [参数]

命令:
  posts           获取文章列表（前5篇）
  post <id>       获取指定ID的文章
  users           获取用户列表

示例:
  dart run 03_dcat.dart posts
  dart run 03_dcat.dart post 1
  dart run 03_dcat.dart users
''');
}

void main(List<String> args) async {
  if (args.isEmpty || args.contains('-h') || args.contains('--help')) {
    showHelp();
    return;
  }

  try {
    switch (args[0]) {
      case 'posts':
        await fetchPosts();
        break;
      case 'post':
        if (args.length < 2) {
          print('用法: dart run 03_dcat.dart post <id>');
          return;
        }
        await fetchPost(int.parse(args[1]));
        break;
      case 'users':
        await fetchUsers();
        break;
      default:
        print('未知命令: ${args[0]}');
        showHelp();
    }
  } on HttpRequestException catch (e) {
    stderr.writeln('错误: $e');
    exit(1);
  } catch (e) {
    stderr.writeln('网络错误: $e');
    stderr.writeln('请检查网络连接是否正常');
    exit(1);
  }
}
