import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  bool showPass = false;
  bool showConfirmPass = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ===== HEADER XANH =====
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: const BoxDecoration(
              color: Color(0xff3A2DA5),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
            child: const Center(
              child: Text(
                "Form Đăng ký tài khoản",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ===== FORM TRẮNG =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _inputField(
                        label: "Họ tên",
                        icon: Icons.person_outline,
                        controller: nameController,
                        validator: (value) => value == null || value.isEmpty
                            ? "Vui lòng nhập họ tên"
                            : null,
                      ),
                      const SizedBox(height: 20),

                      _inputField(
                        label: "Email",
                        icon: Icons.email_outlined,
                        controller: emailController,
                        validator: (value) {
                          if (value!.isEmpty) return "Vui lòng nhập email";
                          if (!value.contains("@")) return "Email không hợp lệ";
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _inputField(
                        label: "Mật khẩu",
                        icon: Icons.lock_outline,
                        controller: passController,
                        obscure: !showPass,
                        suffix: IconButton(
                          icon: Icon(
                            showPass ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () => setState(() => showPass = !showPass),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) return "Vui lòng nhập mật khẩu";
                          if (value.length < 6) {
                            return "Mật khẩu phải ≥ 6 ký tự";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _inputField(
                        label: "Xác nhận mật khẩu",
                        icon: Icons.lock,
                        controller: confirmController,
                        obscure: !showConfirmPass,
                        suffix: IconButton(
                          icon: Icon(
                            showConfirmPass
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () => setState(
                            () => showConfirmPass = !showConfirmPass,
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Vui lòng nhập lại mật khẩu";
                          }
                          if (value != passController.text) {
                            return "Mật khẩu không khớp";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 25),

                      // ===== BUTTON =====
                      SizedBox(
                        width: 180,
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff3A2DA5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Đăng ký thành công!"),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            "Đăng ký",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // ===== FOOTER =====
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "Bạn đã có tài khoản? ",
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            "Đăng nhập tại đây!",
                            style: TextStyle(
                              color: Color(0xff3A2DA5),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== REUSABLE INPUT FIELD =====
  Widget _inputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    bool obscure = false,
    Widget? suffix,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          validator: validator,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            suffixIcon: suffix,
            hintText: "Nhập $label".toLowerCase(),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 14,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red, width: 1.2),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }
}
