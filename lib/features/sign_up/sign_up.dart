import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constant/assets/assets.dart';
import '../../core/constant/colors/app_colors.dart';
import '../../core/utils/dialog_utils.dart';
import '../../core/utils/validators.dart';
import '../home/presentation/cubit/theme/theme_cubit.dart';
import '../login/log_in.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String? selectedBranch;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watch<ThemeCubit>().state.isDarkMode;

    return Scaffold(
      body: Row(
        children: [
          // -------- Left Side --------
          Expanded(
            flex: 1,
            child: Container(
              color: AppColors.orange,
              child: Stack(
                children: [
                  Positioned.fill(
                    bottom: 250,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Image.asset(
                        height: 390,
                        width: double.infinity,
                        AppAssets.login,
                        fit: BoxFit.cover,
                        color: Colors.white.withOpacity(0.9),
                        colorBlendMode: BlendMode.modulate,
                      ),
                    ),
                  ),
                  const SizedBox(height: 200),
                  Positioned.fill(
                    bottom: 200,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(AppAssets.logo2),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: AppColors.darkOrange,
                      padding: const EdgeInsets.all(50.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Welcome to Capital Heart Clinic",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Registration, appointments, medical records, and\n"
                                "cardiac tests — all in one secure, easy-to-use platform.",
                            style: TextStyle(
                              fontSize: 16,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // -------- Right Side (Form) --------
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Image.asset(AppAssets.loginLogo),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Enter your credentials to Create your account",
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 20),

                      // First Name & Last Name
                      Row(
                        children: [
                          Expanded(
                            child: _InputField(
                              hint: "First Name",
                              controller: firstNameController,
                              validator: Validators.validateName,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _InputField(
                              hint: "Last Name",
                              controller: lastNameController,
                              validator: Validators.validateName,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // Email (full width)
                      _InputField(
                        hint: "Email",
                        controller: emailController,
                        validator: Validators.validateEmail,
                      ),
                      const SizedBox(height: 15),

                      // Branch Dropdown (full width)
                      BranchDropdown(
                        value: selectedBranch,
                        onChanged: (value) {
                          setState(() {
                            selectedBranch = value;
                          });
                        },
                      ),
                      const SizedBox(height: 15),

                      // Password & Confirm Password
                      Row(
                        children: [
                          Expanded(
                            child: _InputField(
                              hint: "Password",
                              controller: passwordController,
                              isPassword: true,
                              validator: Validators.validatePassword,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child:_InputField(
                              hint: "Confirm Password",
                              controller: confirmPasswordController,
                              isPassword: true,
                              validator: (value) =>
                                  Validators.validateConfirmPassword(value, passwordController.text),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () async {
                            if (!_formKey.currentState!.validate()) return;

                            try {
                              DialogUtils.showLoading(
                                  context: context, message: "Creating account...");

                              final credential = await FirebaseAuth.instance
                                  .createUserWithEmailAndPassword(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              );

                              await FirebaseFirestore.instance
                                  .collection("users")
                                  .doc(credential.user!.uid)
                                  .set({
                                "firstName": firstNameController.text.trim(),
                                "lastName": lastNameController.text.trim(),
                                "username": usernameController.text.trim(),
                                "email": emailController.text.trim(),
                                "branch": selectedBranch,
                                "createdAt": FieldValue.serverTimestamp(),
                              });

                              DialogUtils.hideLoading(context);

                              DialogUtils.showMessage(
                                context: context,
                                title: "Success",
                                message: "Email registered successfully!",
                                posActionName: "OK",
                                posAction: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => LoginPage()),
                                  );
                                },
                              );
                            } on FirebaseAuthException catch (e) {
                              DialogUtils.hideLoading(context);
                              DialogUtils.showMessage(
                                context: context,
                                title: "Error",
                                message: e.message ?? "Something went wrong",
                                posActionName: "OK",
                              );
                            }
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Sign Up with Google
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {},
                          icon: Image.asset(
                            AppAssets.iconG,
                            width: 28,
                            height: 28,
                          ),
                          label: const Text("Sign Up With Google"),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Already have account
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Already have an account? ",
                            style: TextStyle(color: Colors.white70),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => LoginPage()),
                              );
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.orange,
                                fontFamily: 'Roboto',
                              ),
                            ),
                          )
                        ],
                      )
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
}

class _InputField extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;

  const _InputField({
    required this.hint,
    required this.controller,
    this.validator,
    this.isPassword = false,
    super.key,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    if (!widget.isPassword) _obscure = false;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscure,
      validator: widget.validator,
      style: const TextStyle(color: Colors.white, fontFamily: 'Roboto'),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.grey[900],
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
          icon: Icon(
            _obscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.white54,
          ),
          onPressed: () {
            setState(() {
              _obscure = !_obscure;
            });
          },
        )
            : null,
      ),
    );
  }
}


class BranchDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  const BranchDropdown({super.key, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final branches = ["Cairo", "Dubai"];

    return DropdownButtonFormField<String>(
      value: value,
      items: branches.map((branch) {
        return DropdownMenuItem(
          value: branch,
          child: Text(branch),
        );
      }).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: "Hospital Branch",
        fillColor: AppColors.liteBlack,
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      ),
      validator: (value) => value == null ? "Please select a branch" : null,
    );
  }
}










