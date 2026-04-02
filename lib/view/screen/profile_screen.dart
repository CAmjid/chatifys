import 'package:chatifys/view/widgets/app_text.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final String receiveName;
  final String receiveEmail;
  const ProfileScreen({
    super.key,
    required this.receiveEmail,
    required this.receiveName,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String formatName(String name) {
    if (name.isEmpty) return name;
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Center(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.6,
          width: MediaQuery.sizeOf(context).width * 0.9,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 80,
                  child: Icon(Icons.person, size: 150, color: Colors.grey),
                ),
                SizedBox(height: 15),
                customContainer(Icons.person, formatName(widget.receiveName)),
                SizedBox(height: 10),
                customContainer(Icons.email, widget.receiveEmail),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget customContainer(IconData icon, String text) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(child: AppText(name: text, fontsize: 16)),
        ],
      ),
    );
  }
}
