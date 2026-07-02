import 'package:flutter/material.dart';
import 'package:task/model/blog.dart';
import 'package:task/screen/blogdetail.dart';
import 'package:task/screen/create_blog.dart';
import 'package:task/screen/login.dart';
import 'package:task/screen/profile.dart';
import 'package:task/screen/search.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final blogs = BlogRepository.blogs;

    return Scaffold(
  backgroundColor: const Color(0xffF8F9FD),

  appBar: AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: false,
    title: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hello, Adeeb 👋",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
        Text(
          "My Blogs",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    ),
    actions: [
      Container(
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const SearchScreen(),
              ),
            );
            setState(() {});
          },
        ),
      ),
    ],
  ),

  drawer: Drawer(
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(
            top: 60,
            bottom: 30,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff1F1C2C),
                Color(0xff928DAB),
              ],
            ),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 45,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Adeeb Ashraf',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'adeeb@gmail.com',
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),

        ListTile(
          leading: const Icon(Icons.person_outline),
          title: const Text('Profile'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfileScreen(),
              ),
            );
          },
        ),

        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Logout'),
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginPage(),
              ),
              (route) => false,
            );
          },
        ),
      ],
    ),
  ),

  body: blogs.isEmpty
      ? const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.edit_note_rounded,
                size: 90,
                color: Colors.grey,
              ),
              SizedBox(height: 20),
              Text(
                "No Blogs Available",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Tap + to create your first blog",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        )
      : ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: blogs.length,
          itemBuilder: (context, index) {
            final blog = blogs[index];

            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: InkWell(
                borderRadius: BorderRadius.circular(25),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlogDetailsScreen(
                        blogId: blog.id,
                      ),
                    ),
                  );
                  setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(.15),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor:
                                Colors.black12,
                            child: Text(
                              blog.title[0]
                                  .toUpperCase(),
                            ),
                          ),
                          const Spacer(),
                          Chip(
                            label:
                                Text(blog.category),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Text(
                        blog.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        blog.description,
                        maxLines: 2,
                        overflow:
                            TextOverflow.ellipsis,
                        style: TextStyle(
                          color:
                              Colors.grey.shade700,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Row(
                        mainAxisAlignment:
                            MainAxisAlignment.end,
                        children: [
                          Text(
                            'Read More',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

  floatingActionButton:
      FloatingActionButton.extended(
    backgroundColor: const Color(0xff1F1C2C),
    foregroundColor: Colors.white,
    icon: const Icon(Icons.add),
    label: const Text(
      "Create Blog",
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    onPressed: () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const CreateBlogScreen(),
        ),
      );
      setState(() {});
    },
  ),
);
  }
}