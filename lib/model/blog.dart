class Blog {
  final String id;
  final String title;
  final String category;
  final String description;

  Blog({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
  });
}

class BlogRepository {
  static final List<Blog> _blogs = [
    Blog(
      id: '1',
      title: 'Flutter Basics',
      category: 'Technology',
      description: 'Learn Flutter widgets and layouts.',
    ),
    Blog(
      id: '2',
      title: 'Travel in Kerala',
      category: 'Travel',
      description: 'Best places to visit in Kerala.',
    ),
    Blog(
      id: '3',
      title: 'Healthy Food Tips',
      category: 'Food',
      description: 'Simple tips for a healthy lifestyle.',
    ),
    Blog(
      id: '4',
      title: 'Dart Programming',
      category: 'Technology',
      description: 'Learn Dart programming basics.',
    ),
  ];

  static List<Blog> get blogs => _blogs;

  static void add(Blog blog) {
    _blogs.add(blog);
  }

  static void update(String id, String title, String category, String description) {
    final index = _blogs.indexWhere((b) => b.id == id);
    if (index != -1) {
      _blogs[index] = Blog(
        id: id,
        title: title,
        category: category,
        description: description,
      );
    }
  }

  static void delete(String id) {
    _blogs.removeWhere((b) => b.id == id);
  }
}
