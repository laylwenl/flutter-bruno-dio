import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bruno/bruno.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BrnAppBar(
        title: '登录',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 60),

            // Logo
            const FlutterLogo(size: 100),
            const SizedBox(height: 20),
            
            // 项目标题
            const Text(
              'Flutter GetX Template',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),

            // 提示信息
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '演示账号\n用户名: admin\n密码: admin123',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue.shade700,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 用户名输入框
            BrnTextInputFormItem(
              title: '用户名',
              hint: '请输入用户名',
              controller: controller.usernameController,
            ),
            const SizedBox(height: 16),

            // 密码输入框
            Obx(() => BrnTextInputFormItem(
                  title: '密码',
                  hint: '请输入密码',
                  controller: controller.passwordController,
                  obscureText: !controller.isPasswordVisible.value,
                )),
            const SizedBox(height: 30),

            // 登录按钮
            Obx(() => BrnBigMainButton(
                  title: controller.isLoading.value ? '登录中...' : '登录',
                  isEnable: !controller.isLoading.value,
                  onTap: controller.login,
                )),
          ],
        ),
      ),
    );
  }
}
