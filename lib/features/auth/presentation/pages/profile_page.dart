import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for Clipboard
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;
    // We keep the full UID for copying, but show 8 chars for the UI
    final String fullUid = user?.uid ?? "";
    final String shortId = fullUid.length > 8 ? fullUid.substring(0, 8).toUpperCase() : fullUid;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Account Details", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
  icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
  onPressed: () async {
    // 1. Log out the user from Firebase
    await FirebaseAuth.instance.signOut();

    // 2. Navigate to Login Page and clear the entire navigation stack
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()), // Ensure LoginPage is imported
        (route) => false, // This condition removes all previous routes
      );
    }
  },
)
        ],
      ),
      body: user == null
          ? const Center(child: Text("No user logged in"))
          : SingleChildScrollView(
              child: Column(
                children: [
                  // --- Header Section ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.blueAccent.withOpacity(0.1),
                          child: const Icon(Icons.person, size: 60, color: Colors.blueAccent),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          user.email ?? "Guest User",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          "Verified Member",
                          style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500, fontSize: 12),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // --- Interactive ID Card ---
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: fullUid));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Full User ID copied to clipboard!"),
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          child: _buildInfoTile(
                            icon: Icons.fingerprint,
                            label: "UNIQUE USER ID (Tap to copy)",
                            value: shortId,
                            isId: true,
                          ),
                        ),
                        
                        const SizedBox(height: 15),
                        
                        _buildInfoTile(
                          icon: Icons.email_outlined,
                          label: "EMAIL ADDRESS",
                          value: user.email ?? "N/A",
                          isId: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoTile({required IconData icon, required String label, required String value, required bool isId}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.blueAccent, size: 24),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.1),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: isId ? 'monospace' : null,
                  letterSpacing: isId ? 2.0 : null,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (isId) const Icon(Icons.copy_all_rounded, size: 20, color: Colors.blueAccent),
        ],
      ),
    );
  }
}