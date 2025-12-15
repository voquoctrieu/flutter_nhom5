import 'package:flutter/material.dart';
import 'user_model.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final User user;

  const ProfileScreen({super.key, required this.user});

  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 10),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130, 
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          Expanded(
            child: Text(value.isEmpty ? "N/A" : value, style: const TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Full User Profile"), backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Center(child: CircleAvatar(radius: 50, backgroundImage: NetworkImage(user.image))),
            const SizedBox(height: 10),
            Center(child: Text("${user.firstName} ${user.lastName}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
            Center(child: Text(user.email, style: const TextStyle(color: Colors.grey))),
            
            // 1. BASIC INFO
            _buildSectionHeader("Personal Info"),
            _buildInfoRow("Username", user.username),
            _buildInfoRow("Age / Gender", "${user.age} / ${user.gender}"),
            _buildInfoRow("Birth Date", user.birthDate),
            _buildInfoRow("Phone", user.phone),
            _buildInfoRow("Blood Group", user.bloodGroup),
            _buildInfoRow("Height", "${user.height}"),
            _buildInfoRow("Weight", "${user.weight}"),
            _buildInfoRow("Eye Color", user.eyeColor),
            _buildInfoRow("Hair", user.hair),

            // 2. WORK & EDUCATION
            _buildSectionHeader("Work & Education"),
            _buildInfoRow("University", user.university),
            _buildInfoRow("Company", user.company),
            
            // 3. ADDRESS
            _buildSectionHeader("Location"),
            _buildInfoRow("Address", user.address),
            _buildInfoRow("IP Address", user.ip),
            _buildInfoRow("Mac Address", user.macAddress),

            // 4. FINANCE
            _buildSectionHeader("Finance"),
            _buildInfoRow("Bank Card", user.bank),
            _buildInfoRow("Crypto", user.crypto),
            _buildInfoRow("EIN", user.ein),
            _buildInfoRow("SSN", user.ssn),

            // 5. SYSTEM
            _buildSectionHeader("System Info"),
            _buildInfoRow("User Agent", user.userAgent),
            _buildInfoRow("Role", user.role),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _logout(context),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text("LOGOUT", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}