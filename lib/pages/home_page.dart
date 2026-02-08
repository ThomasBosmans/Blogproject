import 'package:flutter/material.dart';
import 'package:frontend/dtos/blog_dto.dart';
import 'package:frontend/pages/login_page.dart';
import 'package:frontend/theme/app_theme.dart';
import 'package:frontend/viewmodels/blog_viewmodel.dart';
import 'package:frontend/widgets/blog_card.dart';
import 'package:provider/provider.dart';

Future<void> handleLogout(BuildContext context, BlogViewModel viewmodel) async {
  final success = await viewmodel.logout();

  if (success && context.mounted) {
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(builder: (context) => const LoginPage())
        );
      }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<BlogDto>> _blogsFuture;

  @override
  void initState() {
    super.initState();
    final viewModel = Provider.of<BlogViewModel>(context, listen: false);
    _blogsFuture = viewModel.fetchBlogs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('BlogZ'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: AppColors.surface),
            onSelected: (value) {
              if (value == 'logout') {
                 final viewModel = Provider.of<BlogViewModel>(context, listen: false);
                 handleLogout(context, viewModel);
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem<String>(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout),
                      SizedBox(width: 8),
                      Text('Logout'),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: FutureBuilder<List<BlogDto>>(
        future: _blogsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No blogs found.'));
          }

          final blogs = snapshot.data!;
          return ListView.builder(
            itemCount: blogs.length,
            itemBuilder: (context, index) {
              return BlogCard(blog: blogs[index]);
            },
          );
        },
      ),
    );
  }
}