import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/core/services/navigations.dart';
import 'package:skyreon/features/logout/logout_view_model.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<LogoutViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Logout'),        backgroundColor: Colors.blueAccent,

      ),
      body: Center(
        child: authVM.loading
            ? const CircularProgressIndicator()
            : IconButton(
                icon: const Icon(Icons.logout),
                iconSize: 40,
                onPressed: () async {
                  try {
                    await authVM.logout();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Logged out successfully.")),
                    );
                   Navigator.pushNamedAndRemoveUntil(
  context,
  AppRoutes.login,      // the route you want to go to
  (Route<dynamic> route) => false, // remove all previous routes
);

                  } on NetworkException catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.message)),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Logout failed: $e")),
                    );
                  }
                },
              ),
      ),
    );
  }
}
