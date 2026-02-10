import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/form/app_checkbox.dart';
import 'package:stylecity/core/components/input/app_input.dart';
import 'package:stylecity/core/constants/route_constants.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Email login screen for customer authentication
/// Allows users to sign in using their email and password
class EmailLoginScreen extends StatefulWidget {
  const EmailLoginScreen({super.key});

  @override
  State<EmailLoginScreen> createState() => _EmailLoginScreenState();
}

class _EmailLoginScreenState extends State<EmailLoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),

                // Back button
                InkWell(
                  onTap: () => context.pop(),
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.text900,
                    size: 20,
                  ),
                ),

                const SizedBox(height: 50),

                // Login heading
                Text(
                  'Login',
                  style: AppTextStyles.headingH1Bold.copyWith(
                    color: AppColors.text900,
                  ),
                ),

                const SizedBox(height: 6),

                // Subtitle
                Text(
                  'Log in with your email',
                  style: AppTextStyles.textT1Regular.copyWith(
                    color: AppColors.text300,
                  ),
                ),

                const SizedBox(height: 36),

                // Email input
                AppInput(
                  controller: _emailController,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: AppColors.text900,
                    size: 16,
                  ),
                ),

                const SizedBox(height: 20),

                // Password input
                AppInput(
                  controller: _passwordController,
                  hintText: 'Password',
                  obscureText: _obscurePassword,
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: AppColors.text900,
                    size: 16,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.text300,
                      size: 16,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 28),

                // Remember me checkbox
                Row(
                  children: [
                    AppCheckbox(
                      value: _rememberMe,
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Remember me',
                      style: AppTextStyles.textT3Regular.copyWith(
                        color: AppColors.primary500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Login button
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    variant: AppButtonVariant.primary,
                    size: AppButtonSize.big,
                    label: 'Login',
                    onPressed: () {
                      // TODO: Implement email login
                    },
                  ),
                ),

                const SizedBox(height: 32),

                // Or Continue with
                Center(
                  child: Text(
                    'Or Continue with',
                    style: AppTextStyles.textT3Regular.copyWith(
                      color: AppColors.text500,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Social auth buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialAuthButton(
                      onTap: () {
                        // TODO: Implement Facebook auth
                      },
                      child: _FacebookIcon(),
                    ),
                    const SizedBox(width: 20),
                    _SocialAuthButton(
                      onTap: () {
                        // TODO: Implement Google auth
                      },
                      child: _GoogleIcon(),
                    ),
                    const SizedBox(width: 20),
                    _SocialAuthButton(
                      onTap: () {
                        context.push(RouteConstants.login);
                      },
                      child: const _PhoneIcon(),
                    ),
                  ],
                ),

                const SizedBox(height: 45),

                // Forgot password link
                Center(
                  child: InkWell(
                    onTap: () {
                      context.push(RouteConstants.forgotPassword);
                    },
                    child: Text(
                      'Forgot your password?',
                      style: AppTextStyles.textT3Regular.copyWith(
                        color: AppColors.text300,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 13),

                // Sign up link
                Center(
                  child: InkWell(
                    onTap: () {
                      context.push(RouteConstants.signup);
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Don\'t have an account? ',
                        style: AppTextStyles.textT3Regular.copyWith(
                          color: AppColors.text300,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sign up',
                            style: AppTextStyles.textT3SemiBold.copyWith(
                              color: AppColors.primary700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Social auth button widget with border and icon
class _SocialAuthButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const _SocialAuthButton({
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.text100,
            width: 1,
          ),
        ),
        child: Center(child: child),
      ),
    );
  }
}

/// Facebook icon SVG
class _FacebookIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 18,
      child: CustomPaint(
        painter: _FacebookIconPainter(),
      ),
    );
  }
}

class _FacebookIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Blue background circle
    paint.color = const Color(0xFF1877F2);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width / 2, paint);

    // White 'f' logo (simplified path)
    paint.color = Colors.white;
    final path = Path();
    path.moveTo(size.width * 0.625, size.height * 0.645);
    path.lineTo(size.width * 0.695, size.height * 0.5);
    path.lineTo(size.width * 0.625, size.height * 0.5);
    path.lineTo(size.width * 0.625, size.height * 0.39);
    path.lineTo(size.width * 0.75, size.height * 0.205);
    path.lineTo(size.width * 0.625, size.height * 0.205);
    path.lineTo(size.width * 0.47, size.height * 0.39);
    path.lineTo(size.width * 0.47, size.height * 0.5);
    path.lineTo(size.width * 0.35, size.height * 0.5);
    path.lineTo(size.width * 0.35, size.height * 0.645);
    path.lineTo(size.width * 0.47, size.height * 0.645);
    path.lineTo(size.width * 0.47, size.height);
    path.lineTo(size.width * 0.625, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Google icon SVG
class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.network(
      'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTgiIGhlaWdodD0iMTgiIHZpZXdCb3g9IjAgMCAxOCAxOCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPGcgY2xpcC1wYXRoPSJ1cmwoI2NsaXAwXzI1ODhfMjY1MykiPgo8cGF0aCBkPSJNMTcuODI0NyA5LjIwNzMxQzE3LjgyNDcgOC41OTU1MiAxNy43NzUxIDcuOTgwNDEgMTcuNjY5MyA3LjM3ODU0SDkuMTgwMThWMTAuODQ0M0gxNC4wNDE1QzEzLjgzOTcgMTEuOTYyIDEzLjE5MTYgMTIuOTUwOCAxMi4yNDI1IDEzLjU3OTJWMTUuODI3OUgxNS4xNDI3QzE2Ljg0NTggMTQuMjYwNCAxNy44MjQ3IDExLjk0NTUgMTcuODI0NyA5LjIwNzMxWiIgZmlsbD0iIzQyODVGNCIvPgo8cGF0aCBkPSJNOS4xNzk4MyAxOC4wMDA2QzExLjYwNzIgMTguMDAwNiAxMy42NTQyIDE3LjIwMzYgMTUuMTQ1NyAxNS44Mjc5TDEyLjI0NTQgMTMuNTc5MkMxMS40Mzg1IDE0LjEyODEgMTAuMzk2OCAxNC40MzkgOS4xODMxNCAxNC40MzlDNi44MzUxNyAxNC40MzkgNC44NDQzNSAxMi44NTQ5IDQuMTMwMDQgMTAuNzI1MkgxLjEzNzIxVjEzLjA0MzRDMi42NjUwNCAxNi4wODI2IDUuNzc2OTMgMTguMDAwNiA5LjE3OTgzIDE4LjAwMDZWMTguMDAwNloiIGZpbGw9IiMzNEE4NTMiLz4KPHBhdGggZD0iTTQuMTI3MDggMTAuNzI1MkMzLjc1MDA4IDkuNjA3MzkgMy43NTAwOCA4LjM5NzAzIDQuMTI3MDggNy4yNzkyN1Y0Ljk2MTA2SDEuMTM3NTVDLTATODQ5NSA3LjUwNDE0IC0wLjEzODk1IDEwLjUwMDMgMS4xMzc1NSAxMy4wNDM0TDQuMTI3MDggMTAuNzI1MlYxMC43MjUyWiIgZmlsbD0iI0ZCQkMwNCIvPgo8cGF0aCBkPSJNOS4xNzk4MyAzLjU2MjI1QzEwLjQ2MjkgMy41NDI0IDExLjcwMzEgNC4wMjUyMyAxMi42MzIzIDQuOTExNUwxNS4yMDE5IDIuMzQxOTZDMTMuNTc0OCAwLjgxNDEyOSAxMS40MTU0IC0wLjAyNTg0OTUgOS4xNzk4MyAwLjAwMDYwNjQ5OUM1Ljc3NjkzIDAuMDAwNjA2NDk5IDIuNjY1MDQgMS45MTg2NyAxLjEzNzIxIDQuOTYxMTFMNC4xMjY3MyA3LjI3OTMxQzQuODM3NzQgNS4xNDYzIDYuODMxODYgMy41NjIyNSA5LjE3OTgzIDMuNTYyMjVWMy41NjIyNVoiIGZpbGw9IiNFQTQzMzUiLz4KPC9nPgo8ZGVmcz4KPGNsaXBQYXRoIGlkPSJjbGlwMF8yNTg4XzI2NTMiPgo8cmVjdCB3aWR0aD0iMTgiIGhlaWdodD0iMTgiIGZpbGw9IndoaXRlIi8+CjwvY2xpcFBhdGg+CjwvZGVmcz4KPC9zdmc+',
      width: 18,
      height: 18,
    );
  }
}

/// Phone icon
class _PhoneIcon extends StatelessWidget {
  const _PhoneIcon();

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.phone_outlined,
      color: AppColors.text900,
      size: 18,
    );
  }
}
