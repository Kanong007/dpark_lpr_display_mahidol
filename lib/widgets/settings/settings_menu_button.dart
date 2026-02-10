import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '/widgets/settings/app_setting_page.dart';

class SettingsMenuButton extends StatefulWidget {
  const SettingsMenuButton({super.key});

  @override
  State<SettingsMenuButton> createState() => _SettingsMenuButtonState();
}

class _SettingsMenuButtonState extends State<SettingsMenuButton> {
  double _iconOpacity = 0.1;
  bool _isLoggedIn = false;

  static const String _adminUsername = 'dls';
  static const String _adminPassword = 'dls@1234';

  void _onMenuSelect(int value) {
    switch (value) {
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AppSettingPage()),
        );
        break;
      case 2:
        exit(0); // Restart App
      case 3:
        exit(0); // Exit
    }
  }

  void _submitLogin(
    GlobalKey<FormState> formKey,
    TextEditingController userCtrl,
    TextEditingController passCtrl,
    Timer? autoCloseTimer,
    BuildContext ctx,
  ) {
    if (formKey.currentState?.validate() ?? false) {
      if (userCtrl.text == _adminUsername && passCtrl.text == _adminPassword) {
        autoCloseTimer?.cancel();
        Navigator.of(ctx).pop(true);
      } else {
        ScaffoldMessenger.of(ctx).showSnackBar(
          const SnackBar(content: Text('Invalid username or password')),
        );
      }
    }
  }

  Future<bool> _showLoginDialog(BuildContext context) async {
    final userCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final passFocus = FocusNode();
    int remainingTime = 60;
    Timer? autoCloseTimer;
    ValueNotifier<int> timerNotifier = ValueNotifier(remainingTime);

    autoCloseTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      remainingTime--;
      if (remainingTime <= 0) {
        timer.cancel();
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop(false);
        }
      } else {
        timerNotifier.value = remainingTime;
      }
    });

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Login Required'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ValueListenableBuilder<int>(
                  valueListenable: timerNotifier,
                  builder: (_, value, __) {
                    return Text(
                      'Auto close in $value seconds',
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    );
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: userCtrl,
                  autofocus: true,
                  decoration: const InputDecoration(labelText: 'Username'),
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(ctx).requestFocus(passFocus),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Enter username' : null,
                ),
                TextFormField(
                  controller: passCtrl,
                  focusNode: passFocus,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) {
                    _submitLogin(
                        formKey, userCtrl, passCtrl, autoCloseTimer, ctx);
                  },
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Enter password' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                autoCloseTimer?.cancel();
                Navigator.of(ctx).pop(false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _submitLogin(formKey, userCtrl, passCtrl, autoCloseTimer, ctx);
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    autoCloseTimer.cancel();
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _iconOpacity = 1.0),
      onExit: (_) => setState(() => _iconOpacity = 0.1),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _iconOpacity,
        child: Theme(
          data: Theme.of(context).copyWith(
            popupMenuTheme: PopupMenuThemeData(
              color: Colors.white.withValues(alpha: 0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                color: Colors.black87,
                fontSize: 16,
              ),
            ),
          ),
          child: PopupMenuButton<int>(
            icon: const Icon(Icons.settings, color: Colors.black54, size: 40),
            onSelected: (value) async {
              if (!_isLoggedIn) {
                final ok = await _showLoginDialog(context);
                if (!ok) return;
                _isLoggedIn = true;
              }
              _onMenuSelect(value);
            },
            itemBuilder: (context) => [
              _buildMenuItem(Icons.tune, 'App Setting', 1),
              _buildMenuItem(Icons.refresh, 'Restart App', 2),
              _buildMenuItem(Icons.exit_to_app, 'Exit', 3),
              const PopupMenuDivider(),
              PopupMenuItem<int>(
                enabled: false,
                child: FutureBuilder<PackageInfo>(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const SizedBox();
                    final info = snapshot.data!;
                    return Text(
                      'v${info.version} (${info.buildNumber})',
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    );
                  },
                ),
              ),
            ],
            offset: const Offset(0, 40),
            elevation: 6,
          ),
        ),
      ),
    );
  }

  PopupMenuItem<int> _buildMenuItem(IconData icon, String text, int value) {
    return PopupMenuItem<int>(
      value: value,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueAccent),
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}
