import 'package:discussion_forum_client/discussion_forum_client.dart';
import 'package:flutter/material.dart';

import '../services/forum_repository.dart';
import '../theme/app_theme.dart';

class ForumHomeScreen extends StatefulWidget {
  const ForumHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final ForumRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<ForumHomeScreen> createState() => _ForumHomeScreenState();
}

class _ForumHomeScreenState extends State<ForumHomeScreen> {
  int _tabIndex = 0;
  bool _loading = true;
  String? _error;

  ForumMember? _member;
  List<Category> _categories = const [];
  List<Post> _posts = const [];
  List<Report> _reports = const [];
  int? _selectedCategoryId;

  Post? _selectedPost;
  List<Answer> _answers = const [];

  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _answerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _bodyController.dispose();
    _answerController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final member = await widget.repository.ensureMember();
      final categories = await widget.repository.listCategories();
      final posts = await widget.repository.listPosts(
        categoryId: _selectedCategoryId,
        query: _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim(),
      );
      final reports = member.role == 'moderator'
          ? await widget.repository.listOpenReports()
          : const <Report>[];
      if (!mounted) return;
      setState(() {
        _member = member;
        _categories = categories;
        _posts = posts;
        _reports = reports;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _openPost(Post post) async {
    final answers = await widget.repository.listAnswers(post.id!);
    if (!mounted) return;
    setState(() {
      _selectedPost = post;
      _answers = answers;
    });
  }

  Future<void> _createPost() async {
    final catId = _selectedCategoryId ??
        (_categories.isNotEmpty ? _categories.first.id : null);
    if (catId == null) return;
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (title.isEmpty || body.isEmpty) {
      _showSnack('Title and question body are required.', isError: true);
      return;
    }
    try {
      await widget.repository.createPost(
        categoryId: catId,
        title: title,
        body: body,
      );
      _titleController.clear();
      _bodyController.clear();
      setState(() => _tabIndex = 0);
      await _loadAll();
    } catch (e) {
      _showSnack(e.toString(), isError: true);
    }
  }

  Future<void> _submitAnswer() async {
    final post = _selectedPost;
    final body = _answerController.text.trim();
    if (post?.id == null || body.isEmpty) return;
    try {
      await widget.repository.addAnswer(postId: post!.id!, body: body);
      _answerController.clear();
      await _openPost(post);
    } catch (e) {
      _showSnack(e.toString(), isError: true);
    }
  }

  Future<void> _votePost(Post post) async {
    try {
      await widget.repository.vote(targetType: 'post', targetId: post.id!);
      await _loadAll();
    } catch (e) {
      _showSnack(e.toString(), isError: true);
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppTheme.danger : AppTheme.accent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discussion Forum'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          if (_selectedPost != null)
            TextButton(
              onPressed: () => setState(() => _selectedPost = null),
              child: const Text('Back to Threads'),
            ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadAll,
            icon: const Icon(Icons.refresh),
          ),
          if (widget.onSignOut != null)
            IconButton(
              tooltip: 'Sign out',
              onPressed: widget.onSignOut,
              icon: const Icon(Icons.logout),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 880),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: _selectedPost != null
                          ? _buildPostDetail()
                          : IndexedStack(
                              index: _tabIndex,
                              children: [
                                _buildFeedTab(),
                                _buildAskTab(),
                                _buildModerationTab(),
                              ],
                            ),
                    ),
                  ),
                ),
      bottomNavigationBar: _selectedPost != null
          ? null
          : Container(
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.border)),
              ),
              child: NavigationBar(
                backgroundColor: AppTheme.background,
                indicatorColor: AppTheme.surfaceMuted,
                selectedIndex: _tabIndex,
                onDestinationSelected: (i) => setState(() => _tabIndex = i),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.forum_outlined),
                    label: 'Threads',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.add_comment_outlined),
                    label: 'Ask',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.shield_outlined),
                    label: 'Moderation',
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildFeedTab() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  labelText: 'Search questions',
                  prefixIcon: Icon(Icons.search),
                ),
                onSubmitted: (_) => _loadAll(),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _loadAll, child: const Text('Filter')),
          ],
        ),
        const SizedBox(height: 12),
        if (_posts.isEmpty)
          const Expanded(
            child: Center(
              child: Text(
                'No questions yet. Start a thread in the Ask tab.',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: _posts.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final post = _posts[index];
                return Card(
                  child: ListTile(
                    onTap: () => _openPost(post),
                    title: Text(
                      post.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      post.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    trailing: TextButton.icon(
                      onPressed: () => _votePost(post),
                      icon: const Icon(Icons.arrow_upward, size: 16),
                      label: Text('${post.upvoteCount}'),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildAskTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Ask a Question',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _bodyController,
                  minLines: 4,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    labelText: 'Details',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _createPost,
                  child: const Text('Post Question'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPostDetail() {
    final post = _selectedPost!;
    final isAuthor = _member != null && post.authorId == _member!.authUserId;
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(post.body),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._answers.map(
          (a) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                title: Text(a.body),
                subtitle: a.isAccepted
                    ? const Text(
                        'Accepted Answer',
                        style: TextStyle(
                          color: AppTheme.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : null,
                trailing: isAuthor && !a.isAccepted
                    ? TextButton(
                        onPressed: () async {
                          await widget.repository.acceptBestAnswer(
                            postId: post.id!,
                            answerId: a.id!,
                          );
                          await _openPost(post);
                        },
                        child: const Text('Accept'),
                      )
                    : null,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _answerController,
          minLines: 2,
          maxLines: 5,
          decoration: const InputDecoration(labelText: 'Write an answer'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _submitAnswer,
          child: const Text('Post Answer'),
        ),
      ],
    );
  }

  Widget _buildModerationTab() {
    if (_member?.role != 'moderator') {
      return const Center(
        child: Text(
          'Moderator access only.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    if (_reports.isEmpty) {
      return const Center(
        child: Text(
          'No open moderation reports.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return ListView.separated(
      itemCount: _reports.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final r = _reports[index];
        return Card(
          child: ListTile(
            title: Text('${r.targetType.toUpperCase()} #${r.targetId}'),
            subtitle: Text(r.reason),
            trailing: r.targetType == 'post'
                ? OutlinedButton(
                    onPressed: () async {
                      await widget.repository.removePost(r.targetId);
                      await _loadAll();
                    },
                    child: const Text('Remove Post'),
                  )
                : null,
          ),
        );
      },
    );
  }
}
