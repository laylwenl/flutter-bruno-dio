import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('提示', '请输入用户名和密码');
      return;
    }

    try {
      isLoading.value = true;

      // 模拟延迟
      await Future.delayed(const Duration(seconds: 1));

      // 写死的用户名和密码验证
      // 用户名: admin  密码: admin123
      if (usernameController.text == 'admin' && 
          passwordController.text == 'admin123') {
        
        // 保存 token（模拟）
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', 'demo_token_123456');

        Get.snackbar(
          '成功',
          '登录成功！',
          snackPosition: SnackPosition.BOTTOM,
        );

        // 跳转到首页
        Get.offAllNamed('/home');
      } else {
        Get.snackbar(
          '登录失败',
          '用户名或密码错误\n提示: admin / admin123',
          snackPosition: SnackPosition.BOTTOM,
        );
      }

      // 如果需要真实 API，取消注释下面的代码
      /*
      final data = await DioClient.instance.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'username': usernameController.text,
          'password': passwordController.text,
        },
        parser: (data) => data as Map<String, dynamic>,
      );

      // 保存 token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', data['token'] as String);

      Get.snackbar('成功', '登录成功');
      Get.offAllNamed('/home');
      */
    } catch (e) {
      Get.snackbar('错误', '登录失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
