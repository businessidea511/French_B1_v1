import 'package:flutter/material.dart';
import '../services/admin_auth.dart';
import '../services/ui_strings.dart';
import '../theme/app_theme.dart';

/// True when the admin is logged in, after asking for the password if needed.
/// The password is checked by the server and stays valid for a while.
Future<bool> ensureAdmin(BuildContext context) async {
  if (AdminAuth.isLoggedIn) return true;
  final controller = TextEditingController();
  var checking = false;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        Future<void> verify() async {
          setState(() => checking = true);
          final granted = await AdminAuth.login(controller.text);
          if (!ctx.mounted) return;
          setState(() => checking = false);
          if (granted) {
            Navigator.pop(ctx, true);
          } else {
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(content: Text(tr(ctx, 'Incorrect password')), backgroundColor: Colors.red),
            );
          }
        }

        return AlertDialog(
          backgroundColor: AppTheme.surface,
          title: Text('🔒 ${tr(ctx, 'Private page')}', style: TextStyle(color: AppTheme.textPrimary)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tr(ctx, 'Enter the admin password.'), style: TextStyle(color: AppTheme.textSecondary)),
              const SizedBox(height: 16),
              TextField(
                controller: controller,
                obscureText: true,
                autofocus: true,
                onSubmitted: (_) => checking ? null : verify(),
                style: TextStyle(color: AppTheme.textPrimary),
                decoration: InputDecoration(prefixIcon: Icon(Icons.lock, color: AppTheme.primary)),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr(ctx, 'Back'))),
            ElevatedButton(
              onPressed: checking ? null : verify,
              child: checking
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(tr(ctx, 'Open')),
            ),
          ],
        );
      },
    ),
  );
  controller.dispose();
  return ok == true;
}
