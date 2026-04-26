import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/state/app_scope.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLogin = true;
  bool _rememberMe = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isSubmitting = false;
  String? _feedbackMessage;
  bool _feedbackIsError = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          const Positioned(
            top: -10,
            left: -36,
            child: _DecorBlob(
              width: 128,
              height: 196,
              color: Color(0xFFDDE6EA),
              radius: BorderRadius.only(bottomRight: Radius.circular(58)),
            ),
          ),
          const Positioned(
            right: -56,
            bottom: 56,
            child: _DecorBlob(
              width: 188,
              height: 188,
              color: Color(0xFFF3F6FF),
              radius: BorderRadius.all(Radius.circular(94)),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      const _BrandHeader(),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(36),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x120C2031),
                              blurRadius: 36,
                              offset: Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              _AuthModeToggle(
                                isLogin: _isLogin,
                                onChanged: _switchMode,
                              ),
                              const SizedBox(height: 26),
                              if (_feedbackMessage != null) ...[
                                _FeedbackBanner(
                                  message: _feedbackMessage!,
                                  isError: _feedbackIsError,
                                ),
                                const SizedBox(height: 18),
                              ],
                              if (!_isLogin) ...[
                                const _Label(text: 'Nom complet'),
                                const SizedBox(height: 10),
                                _AuthTextField(
                                  controller: _fullNameController,
                                  hintText: 'Votre nom complet',
                                  prefixIcon: Icons.person_outline_rounded,
                                  validator: (value) {
                                    if (_isLogin) return null;
                                    if (value == null || value.trim().length < 2) {
                                      return 'Entrez votre nom complet.';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 18),
                              ],
                              const _Label(text: 'Email'),
                              const SizedBox(height: 10),
                              _AuthTextField(
                                controller: _emailController,
                                hintText: 'nom@exemple.com',
                                prefixIcon: Icons.mail_rounded,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Entrez votre email.';
                                  }
                                  if (!value.contains('@')) {
                                    return 'Email invalide.';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 18),
                              const _Label(text: 'Mot de passe'),
                              const SizedBox(height: 10),
                              _AuthTextField(
                                controller: _passwordController,
                                hintText: '********',
                                prefixIcon: Icons.lock_rounded,
                                obscureText: _obscurePassword,
                                validator: (value) {
                                  if (value == null || value.length < 6) {
                                    return 'Minimum 6 caracteres.';
                                  }
                                  return null;
                                },
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: const Color(0xFF7A847F),
                                  ),
                                ),
                              ),
                              if (!_isLogin) ...[
                                const SizedBox(height: 18),
                                const _Label(text: 'Confirmer le mot de passe'),
                                const SizedBox(height: 10),
                                _AuthTextField(
                                  controller: _confirmPasswordController,
                                  hintText: '********',
                                  prefixIcon: Icons.lock_outline_rounded,
                                  obscureText: _obscureConfirmPassword,
                                  validator: (value) {
                                    if (_isLogin) return null;
                                    if (value != _passwordController.text) {
                                      return 'Les mots de passe ne correspondent pas.';
                                    }
                                    return null;
                                  },
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _obscureConfirmPassword =
                                            !_obscureConfirmPassword;
                                      });
                                    },
                                    icon: Icon(
                                      _obscureConfirmPassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: const Color(0xFF7A847F),
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  Transform.scale(
                                    scale: 1.05,
                                    child: Checkbox(
                                      value: _rememberMe,
                                      activeColor: AppColors.primary,
                                      side: const BorderSide(color: AppColors.border),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      onChanged: (value) {
                                        setState(() {
                                          _rememberMe = value ?? false;
                                        });
                                      },
                                    ),
                                  ),
                                  const Text(
                                    'Se souvenir de moi',
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      _isLogin
                                          ? 'Mot de passe oublie ?'
                                          : 'Conditions d\'utilisation',
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _isSubmitting ? null : _submit,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF145A3A),
                                    minimumSize: const Size.fromHeight(72),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    elevation: 0,
                                    textStyle: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  child: Text(
                                    _isSubmitting
                                        ? 'Patientez...'
                                        : _isLogin
                                            ? 'Se connecter'
                                            : 'Creer un compte',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30),
                              const _OrDivider(),
                              const SizedBox(height: 30),
                              _SocialButton(
                                label: 'Continuer avec Google',
                                icon: const _GoogleMark(),
                                onPressed: () {},
                              ),
                              const SizedBox(height: 16),
                              _SocialButton(
                                label: 'Continuer avec Apple',
                                backgroundColor: const Color(0xFF132139),
                                foregroundColor: Colors.white,
                                borderColor: const Color(0xFF132139),
                                icon: const Icon(
                                  Icons.apple_rounded,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        children: [
                          Text(
                            _isLogin
                                ? 'Pas encore de compte ?'
                                : 'Vous avez deja un compte ?',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextButton(
                            onPressed: () => _switchMode(!_isLogin),
                            child: Text(
                              _isLogin ? 'Creer un compte' : 'Se connecter',
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const _PrivacyBadge(),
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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final scope = AppScope.of(context);
    final authRepository = scope.authRepository;
    final authController = scope.authController;

    setState(() {
      _isSubmitting = true;
      _feedbackMessage = null;
      _feedbackIsError = false;
    });

    try {
      if (_isLogin) {
        final user = await authRepository.login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        await authController.signIn(
          user,
          persistSession: _rememberMe,
        );
        if (!mounted) return;
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.home,
          (route) => false,
        );
      } else {
        final user = await authRepository.register(
          fullName: _fullNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        if (!mounted) return;
        setState(() {
          _isLogin = true;
          _feedbackMessage = user.message;
          _feedbackIsError = false;
          _passwordController.clear();
          _confirmPasswordController.clear();
        });
      }
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _feedbackMessage = error.toString();
        _feedbackIsError = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _switchMode(bool loginMode) {
    setState(() {
      _isLogin = loginMode;
      _feedbackMessage = null;
      _feedbackIsError = false;
      _passwordController.clear();
      _confirmPasswordController.clear();
    });
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 102,
          height: 102,
          decoration: BoxDecoration(
            color: const Color(0xFF2B7A57),
            borderRadius: BorderRadius.circular(34),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A145A3A),
                blurRadius: 26,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: const Icon(
            Icons.eco_rounded,
            color: Color(0xFFB8F2C5),
            size: 48,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'EcoRecycle',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontSize: 38,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.2,
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text(
            'Connectez-vous pour scanner, classifier et mieux trier vos dechets',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              height: 1.45,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
    required this.message,
    required this.isError,
  });

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final background = isError ? const Color(0xFFFFE2E0) : const Color(0xFFE7F5EA);
    final foreground = isError ? const Color(0xFFBA1A1A) : AppColors.primaryDark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: foreground,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _AuthModeToggle extends StatelessWidget {
  const _AuthModeToggle({
    required this.isLogin,
    required this.onChanged,
  });

  final bool isLogin;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EDFE),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ModePill(
              label: 'Connexion',
              selected: isLogin,
              onTap: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _ModePill(
              label: 'Creer un compte',
              selected: !isLogin,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModePill extends StatelessWidget {
  const _ModePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x120E2240),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? AppColors.primaryDark : AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Color(0xFFB5BCB7),
          fontSize: 16,
        ),
        prefixIcon: Icon(prefixIcon, color: const Color(0xFF7A847F)),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFC8D4CB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFBA1A1A)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFBA1A1A), width: 1.5),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFDCE5DD))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'ou',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFDCE5DD))),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.backgroundColor = Colors.white,
    this.foregroundColor = AppColors.textPrimary,
    this.borderColor = const Color(0xFFC8D4CB),
  });

  final String label;
  final Widget icon;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(74),
          side: BorderSide(color: borderColor),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                color: foregroundColor,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const Text(
        'G',
        style: TextStyle(
          color: Color(0xFFDB4437),
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PrivacyBadge extends StatelessWidget {
  const _PrivacyBadge();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.verified_user_rounded,
              color: Color(0xFF9097A3),
              size: 18,
            ),
            SizedBox(width: 8),
            Text(
              'ECORECYCLE PRIVACY GUARD',
              style: TextStyle(
                color: Color(0xFFB4B8BE),
                fontSize: 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Text(
            'Vos donnees sont chiffrees et ne seront jamais partagees avec des tiers sans votre consentement.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFB4B8BE),
              fontSize: 14,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}

class _DecorBlob extends StatelessWidget {
  const _DecorBlob({
    required this.width,
    required this.height,
    required this.color,
    required this.radius,
  });

  final double width;
  final double height;
  final Color color;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: radius,
      ),
    );
  }
}
