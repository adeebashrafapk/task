import 'package:flutter/material.dart';
import 'package:task/model/blog.dart';
import 'package:task/screen/blogdetail.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Blog> filteredBlogs = [];

  @override
  void initState() {
    super.initState();
    filteredBlogs = BlogRepository.blogs;
  }

  void searchBlog(String value) {
    setState(() {
      filteredBlogs = BlogRepository.blogs.where((blog) {
        return blog.title.toLowerCase().contains(value.toLowerCase()) ||
            blog.category.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xffF5F7FA),
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: const Text(
        'Search Blogs',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(.15),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              onChanged: searchBlog,
              decoration: const InputDecoration(
                hintText: 'Search by title or category',
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(
                  vertical: 18,
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: filteredBlogs.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 20),
                        Text(
                          'No Blogs Found',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Try another keyword',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount:
                        filteredBlogs.length,
                    itemBuilder:
                        (context, index) {
                      final blog =
                          filteredBlogs[index];

                      return Container(
                        margin:
                            const EdgeInsets.only(
                          bottom: 15,
                        ),
                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(
                                  25),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    BlogDetailsScreen(
                                  blogId:
                                      blog.id,
                                ),
                              ),
                            );

                            searchBlog(
                              searchController
                                  .text,
                            );
                          },
                          child: Container(
                            padding:
                                const EdgeInsets
                                    .all(20),
                            decoration:
                                BoxDecoration(
                              color:
                                  Colors.white,
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors
                                      .grey
                                      .withOpacity(
                                          .15),
                                  blurRadius: 12,
                                  offset:
                                      const Offset(
                                          0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor:
                                      Colors
                                          .black12,
                                  child: Text(
                                    blog.title[0]
                                        .toUpperCase(),
                                    style:
                                        const TextStyle(
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                      fontSize:
                                          18,
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                    width: 15),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                    children: [
                                      Text(
                                        blog.title,
                                        style:
                                            const TextStyle(
                                          fontSize:
                                              18,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),

                                      const SizedBox(
                                          height:
                                              8),

                                      Chip(
                                        label:
                                            Text(
                                          blog
                                              .category,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons
                                      .arrow_forward_ios,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    ),
  );
}
}
