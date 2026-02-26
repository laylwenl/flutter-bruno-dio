import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;

  // 项目特性列表
  final features = [
    {
      'icon': '🎯',
      'title': 'GetX 状态管理',
      'desc': '轻量级、高性能的状态管理方案',
    },
    {
      'icon': '🌐',
      'title': 'Dio 网络封装',
      'desc': '自动解析 API 响应，直接获取 data',
    },
    {
      'icon': '🎨',
      'title': 'Bruno UI 组件',
      'desc': '企业级 UI 组件库，开箱即用',
    },
    {
      'icon': '📱',
      'title': '屏幕适配',
      'desc': 'ScreenUtil 适配各种屏幕尺寸',
    },
    {
      'icon': '🔐',
      'title': 'Token 管理',
      'desc': '自动添加 Token 到请求头',
    },
    {
      'icon': '🎭',
      'title': '主题切换',
      'desc': '支持亮色/暗色主题',
    },
  ];

  // 快速链接
  final quickLinks = [
    {
      'title': 'GitHub',
      'url': 'https://github.com',
      'icon': '💻',
    },
    {
      'title': 'Flutter 文档',
      'url': 'https://flutter.dev',
      'icon': '📚',
    },
    {
      'title': 'GetX 文档',
      'url': 'https://pub.dev/packages/get',
      'icon': '📖',
    },
    {
      'title': 'Bruno UI',
      'url': 'https://bruno.ke.com',
      'icon': '🎨',
    },
  ];

  void changeTab(int index) {
    currentIndex.value = index;
  }

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar('错误', '无法打开链接');
    }
  }

  void logout() {
    Get.defaultDialog(
      title: '退出登录',
      middleText: '确定要退出登录吗？',
      textConfirm: '确定',
      textCancel: '取消',
      onConfirm: () {
        Get.back();
        Get.offAllNamed('/login');
      },
    );
  }
}
