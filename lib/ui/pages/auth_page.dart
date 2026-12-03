import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:eventpass_poc/app/router/app_router.dart';
import 'package:eventpass_poc/core/theme/app_theme.dart';
import 'package:eventpass_poc/core/theme/app_tokens.dart';
import 'package:eventpass_poc/core/widgets/ep_buttons.dart';
import 'package:eventpass_poc/core/widgets/ep_chrome.dart';
import 'package:eventpass_poc/core/widgets/ep_layout.dart';
import 'package:eventpass_poc/ui/widgets/sub_page_header.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum AuthMode { signIn, getStarted }

@RoutePage()
class AuthPage extends StatefulWidget {
  const AuthPage({this.mode = AuthMode.signIn, super.key});

  final AuthMode mode;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;

  bool get _signUp => widget.mode == AuthMode.getStarted;

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Accounts are not available in this demo.')));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: const SubPageHeader(),
      body: ListView(
        padding: const EdgeInsets.all(EpSpacing.page),
        children: [
          EpSurfaceCard(
            padding: const EdgeInsets.all(EpSpacing.xxl),
            radius: EpRadius.xlAll,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: EventPassLogo()),
                  const SizedBox(height: EpSpacing.xl),
                  Text(
                    _signUp ? 'Create your account' : 'Welcome back',
                    style: context.text.headline,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: EpSpacing.xs),
                  Text(
                    _signUp
                        ? 'Buy tickets faster and share your event photos.'
                        : 'Sign in to see your tickets.',
                    style: context.text.body,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: EpSpacing.xxl),
                  if (_signUp) ...[
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Full name',
                        prefixIcon: Icon(LucideIcons.user),
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter your name' : null,
                    ),
                    const SizedBox(height: EpSpacing.md),
                  ],
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(LucideIcons.mail)),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (v) => _email.hasMatch(v?.trim() ?? '') ? null : 'Enter a valid email',
                  ),
                  const SizedBox(height: EpSpacing.md),
                  TextFormField(
                    obscureText: _obscure,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(LucideIcons.lock),
                      suffixIcon: IconButton(
                        tooltip: _obscure ? 'Show password' : 'Hide password',
                        icon: Icon(_obscure ? LucideIcons.eye : LucideIcons.eyeOff),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    validator: (v) => (v ?? '').length < 8 ? 'At least 8 characters' : null,
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: EpSpacing.xl),
                  EpPrimaryButton(
                    label: _signUp ? 'Get Started' : 'Sign In',
                    expanded: true,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: EpSpacing.lg),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        _signUp ? 'Already have an account?' : 'New to EventPass?',
                        style: context.text.body,
                      ),
                      TextButton(
                        onPressed: () => unawaited(
                          context.router.replace(
                            AuthRoute(mode: _signUp ? AuthMode.signIn : AuthMode.getStarted),
                          ),
                        ),
                        child: Text(
                          _signUp ? 'Sign In' : 'Get Started',
                          style: context.text.label.copyWith(color: c.primary),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
