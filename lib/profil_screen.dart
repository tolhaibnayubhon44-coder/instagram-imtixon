import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const ProfilScreen({super.key, required this.onToggleTheme});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  String username = 'User';

  final List<String> postImages = const [
    'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=500',
    'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=500',
    'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500',
    'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=500',
    'https://images.unsplash.com/photo-1587620962725-abab7fe55159?w=500',
    'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?w=500',
  ];
Future<void> logout(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.remove('isLoggedIn');
  await prefs.remove('username');

  Navigator.pushNamedAndRemoveUntil(
    context,
    '/login',
    (route) => false,
  );
}

  @override
  void initState() {
    super.initState();
    loadUsername();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('username') ?? 'User';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final borderColor = isDark ? Colors.grey[800]! : Colors.grey;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Row(
          children: [
            Text(
              username, // 🔥 LOGIN'DAGI USERNAME
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: textColor),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add_box_outlined, color: textColor),
            onPressed: widget.onToggleTheme,
          ),
          IconButton(
            icon: Icon(Icons.menu, color: textColor),
            onPressed: () => logout(context),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.pink, Colors.orange],
                      ),
                    ),
                    padding: const EdgeInsets.all(3),
                    child: CircleAvatar(
                      backgroundColor: bgColor,
                      backgroundImage: const NetworkImage(
                        "https://t3.ftcdn.net/jpg/02/22/85/16/360_F_222851624_jfoMGbJxwRi5AWGdPgXKSABMnzCQo9RN.jpg",
                      ),
                    ),
                  ),
                  const Spacer(),
                  _stat("7", "Posts", textColor),
                  _stat("6", "Followers", textColor),
                  _stat("1", "Following", textColor),
                ],
              ),
            ),

            /// 🔥 KATTA NICK
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    username,
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "Coding, composing and cherishing family moments.",
                    style: TextStyle(color: textColor),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: borderColor),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Edit profile",
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: borderColor),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Share profile",
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Text(
                    "Story Highlights",
                    style: TextStyle(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: postImages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemBuilder: (_, i) =>
                  Image.network(postImages[i], fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String c, String t, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Text(
            c,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(t, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}
