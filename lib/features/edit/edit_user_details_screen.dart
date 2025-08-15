import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';
import 'package:skyreon/data/models/user_model.dart';
import 'package:skyreon/repository/user_repository.dart';
import 'package:skyreon/features/edit/edit_user_details_view_model.dart';
import 'package:skyreon/features/edit/widgets/build_editable_field.dart';

class UserDetailsPage extends StatelessWidget {
  final AppUser user;

  const UserDetailsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = UserDetailsViewModel(GetIt.I<UserRepository>());
        viewModel.initializeWithUser(user);
        return viewModel;
      },
      child: const UserDetailsPageContent(),
    );
  }
}

class UserDetailsPageContent extends StatefulWidget {
  const UserDetailsPageContent({super.key});

  @override
  State<UserDetailsPageContent> createState() => _UserDetailsPageContentState();
}

class _UserDetailsPageContentState extends State<UserDetailsPageContent> {
  late TextEditingController fullNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    final userVM = Provider.of<UserDetailsViewModel>(context, listen: false);

    fullNameController =
        TextEditingController(text: userVM.user?.fullName ?? '');
    emailController = TextEditingController(text: userVM.user?.email ?? '');
    phoneController =
        TextEditingController(text: userVM.user?.phoneNumber ?? '');
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<UserDetailsViewModel>(context);

    if (userVM.user == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            'No user data available',
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("User Details"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // Editable Fields in Card
                  Card(
                    color: Colors.white12,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          buildEditableField(
                              label: "Full Name",
                              controller: fullNameController),
                          const SizedBox(height: 12),
                          buildEditableField(
                              label: "Email", controller: emailController),
                          const SizedBox(height: 12),
                          buildEditableField(
                              label: "Phone Number",
                              controller: phoneController),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Created Date
                  Text(
                    "Created: ${userVM.user!.createdDate != null ? "${userVM.user!.createdDate!.day}/${userVM.user!.createdDate!.month}/${userVM.user!.createdDate!.year}" : "Loading..."}",
                    style: const TextStyle(
                        fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Delete Button
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: "Delete",
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Delete User"),
                        content: const Text(
                            "Are you sure you want to delete this user?"),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.of(ctx).pop(false),
                              child: const Text("Cancel")),
                          TextButton(
                              onPressed: () => Navigator.of(ctx).pop(true),
                              child: const Text(
                                "Delete",
                                style: TextStyle(color: Colors.red),
                              )),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      try {
                        await userVM.deleteUser();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("User deleted successfully.")));
                          Navigator.pop(context);
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                      Text("Failed to delete user: $e")));
                        }
                      }
                    }
                  },
                ),
                // Save Button
                ElevatedButton(
                  onPressed: () async {
                    userVM.updateFullName(fullNameController.text);
                    userVM.updateEmail(emailController.text);
                    userVM.updatePhoneNumber(phoneController.text);

                    try {
                      await userVM.saveUserChanges();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("User updated successfully")));
                        Navigator.pop(context);
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Failed to update user: $e")));
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: userVM.loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : const Text(
                          "Save All",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
