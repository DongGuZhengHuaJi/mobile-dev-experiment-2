/// 04_server.dart
/// Dart HTTP 服务器 — 使用 shelf 框架仿写官方示例
/// 参考：https://dart.dev/tutorials/server/httpserver
///
/// 路由：
///   GET /helloworld         返回 Hello, World!
///   GET /time               返回当前 UTC 时间
///   GET /info.json          返回服务器运行信息（JSON）
///   GET /sum/<a>/<b>        返回两数之和（JSON）
///
/// 运行：
///   dart run 04_server.dart
///   浏览器访问 http://localhost:8080

import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart' as shelf_router;
import 'package:shelf_static/shelf_static.dart' as shelf_static;

Future<void> main() async {
  // 支持通过 PORT 环境变量设置端口，默认 8080
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;

  // Cascade：先尝试静态文件，未匹配则交给 Router
  final cascade = Cascade()
      .add(_staticHandler)
      .add(_router.call);

  // 启动服务器
  final server = await shelf_io.serve(
    logRequests().addHandler(cascade.handler),
    InternetAddress.anyIPv4,
    port,
  );

  print('服务器已启动: http://${server.address.host}:${server.port}');
  print('可用端点:');
  print('  GET /helloworld');
  print('  GET /time');
  print('  GET /info.json');
  print('  GET /sum/<a>/<b>');
  print('按 Ctrl+C 停止服务器');

  _watch.start();
}

// ---------- 静态文件服务 ----------

final _staticHandler = shelf_static.createStaticHandler(
  'public',
  defaultDocument: 'index.html',
);

// ---------- 路由定义 ----------

final _router = shelf_router.Router()
  ..get('/helloworld', _helloWorldHandler)
  ..get('/time', (request) => Response.ok(DateTime.now().toUtc().toIso8601String()))
  ..get('/info.json', _infoHandler)
  ..get('/sum/<a|[0-9]+>/<b|[0-9]+>', _sumHandler);

// ---------- 路由处理器 ----------

/// /helloworld — 返回简单文本
Response _helloWorldHandler(Request request) => Response.ok('Hello, World!');

/// /info.json — 返回服务器运行状态
Response _infoHandler(Request request) => Response(
      200,
      headers: {..._jsonHeaders, 'Cache-Control': 'no-store'},
      body: _jsonEncode({
        'Dart 版本': _dartVersion,
        '运行时间': _watch.elapsed.toString(),
        '请求计数': ++_requestCount,
        '请求头': SplayTreeMap.of(request.headers),
      }),
    );

/// /sum/<a>/<b> — 返回两数之和
Response _sumHandler(Request request, String a, String b) {
  final aNum = int.tryParse(a);
  final bNum = int.tryParse(b);
  if (aNum == null || bNum == null) {
    return Response.badRequest(body: '参数必须为整数');
  }
  return Response.ok(
    _jsonEncode({'a': aNum, 'b': bNum, 'sum': aNum + bNum}),
    headers: {
      ..._jsonHeaders,
      'Cache-Control': 'public, max-age=604800, immutable',
    },
  );
}

// ---------- 辅助函数 ----------

String _jsonEncode(Object? data) =>
    const JsonEncoder.withIndent(' ').convert(data);

const _jsonHeaders = {'content-type': 'application/json'};

// ---------- 服务器状态 ----------

final _watch = Stopwatch();
int _requestCount = 0;

final _dartVersion = () {
  final version = Platform.version;
  return version.substring(0, version.indexOf(' '));
}();
