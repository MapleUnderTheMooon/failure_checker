import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '今天我算失败吗？',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18),
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      home: const FailureCheckerPage(),
    );
  }
}

class FailureCheckerPage extends StatefulWidget {
  const FailureCheckerPage({super.key});

  @override
  State<FailureCheckerPage> createState() => _FailureCheckerPageState();
}

class _FailureCheckerPageState extends State<FailureCheckerPage> {
  String _result = '';
  bool _isLoading = false;
  bool _showHistory = false;
  final List<ResultItem> _history = [];

  Future<void> _checkFailure() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    try {
      // 模拟AI API调用
      await Future.delayed(const Duration(seconds: 1));
      
      // 这里可以替换为真实的AI API调用
      String failureReason = _getRandomFailureReason();
      String notImportantReason = _getRandomNotImportantReason();
      
      final resultText = "是的。\n因为$failureReason。\n\n但别担心。\n$notImportantReason。";
      setState(() {
        _result = resultText;
        _history.add(ResultItem(
          text: resultText,
          timestamp: DateTime.now(),
        ));
      });
    } catch (e) {
      setState(() {
        _result = '出错了，请稍后重试。';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _getRandomFailureReason() {
    final List<String> reasons = [
      '你没有完成计划',
      '你今天迟到了',
      '你忘记了重要的约会',
      '你没有达到目标',
      '你浪费了很多时间',
      '你吃了太多不健康的食物',
      '你没有运动',
      '你没有学习新东西',
      '你和朋友吵架了',
      '你工作没有完成',
      '你没有按时吃饭',
      '你熬夜了',
      '你没有整理房间',
      '你忘记了回复消息',
      '你没有喝水'
    ];
    return reasons[DateTime.now().millisecond % reasons.length];
  }

  String _getRandomNotImportantReason() {
    final List<String> reasons = [
      '你昨天也没有',
      '其他人也一样',
      '这只是小问题',
      '明天会更好',
      '没有人会在意',
      '这不会影响你的未来',
      '你已经做得很好了',
      '失败是成功之母',
      '重要的是你尝试了',
      '这只是人生的小插曲',
      '至少你还活着',
      '明天又是新的一天',
      '没有人是完美的',
      '你已经比很多人强了',
      '这只是成长的一部分'
    ];
    return reasons[DateTime.now().millisecond % reasons.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('今天我算失败吗？'),
        actions: [
          IconButton(
            icon: Icon(
              _showHistory ? Icons.close : Icons.history,
            ),
            onPressed: () {
              setState(() {
                _showHistory = !_showHistory;
              });
            },
            tooltip: _showHistory ? '关闭历史' : '查看历史',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Expanded(
                child: _showHistory
                    ? _buildHistoryView()
                    : Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: _isLoading
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircularProgressIndicator(),
                                      SizedBox(height: 20),
                                      Text('正在思考...'),
                                    ],
                                  ),
                                )
                              : _result.isEmpty
                                  ? const Center(
                                      child: Text(
                                        '点击下方按钮，看看今天你算不算失败',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                  : SingleChildScrollView(
                                      child: Text(
                                        _result,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          height: 1.8,
                                        ),
                                      ),
                                    ),
                        ),
                      ),
              ),
              const SizedBox(height: 20),
              if (!_showHistory)
                ElevatedButton(
                  onPressed: _isLoading ? null : _checkFailure,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('今天我算失败吗？'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryView() {
    if (_history.isEmpty) {
      return const Center(
        child: Text(
          '暂无历史记录',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: _history.length,
      itemBuilder: (context, index) {
        final item = _history[_history.length - 1 - index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('yyyy-MM-dd HH:mm').format(item.timestamp),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.text,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ResultItem {
  final String text;
  final DateTime timestamp;

  ResultItem({
    required this.text,
    required this.timestamp,
  });
}
