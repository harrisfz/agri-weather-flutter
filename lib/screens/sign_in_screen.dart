// ---------------------------------------------------------------------------
// sign_in_screen.dart  -  WHO ARE YOU?
//
// The first screen when Firebase is set up. You can make a new account
// or sign in to an existing one with an email and a password.
// (Any email works for practice - Firebase does not send anything to it.)
// ---------------------------------------------------------------------------

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../logic/auth_messages.dart';
import '../services/auth_service.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _auth = AuthService();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _isNewAccount = false; // false = "Sign in", true = "Create account"
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });

    final email = _email.text.trim();
    final password = _password.text;
    try {
      if (_isNewAccount) {
        await _auth.register(email, password);
      } else {
        await _auth.signIn(email, password);
      }
      // Nothing else to do: main.dart notices the sign-in and shows
      // the home screen by itself.
    } on FirebaseAuthException catch (error) {
      // Firebase gives a short code, e.g. "weak-password". We turn it into
      // a clear sentence and keep the code at the end to help the lecturer.
      setState(() => _error =
          '${friendlyAuthMessage(error.code)}\n(code: ${error.code})');
    } catch (error) {
      setState(() => _error = '${friendlyAuthMessage('unknown')}\n($error)');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Weather'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                _isNewAccount ? 'Create an account' : 'Sign in',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _password,
                obscureText: true, // shows dots instead of letters
                decoration: const InputDecoration(
                  labelText: 'Password (at least 6 characters)',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _submit(),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _busy ? null : _submit,
                child: Text(_isNewAccount ? 'Create account' : 'Sign in'),
              ),
              TextButton(
                onPressed: _busy
                    ? null
                    : () => setState(() {
                          _isNewAccount = !_isNewAccount;
                          _error = null;
                        }),
                child: Text(
                  _isNewAccount
                      ? 'I already have an account'
                      : 'New here? Create an account',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
