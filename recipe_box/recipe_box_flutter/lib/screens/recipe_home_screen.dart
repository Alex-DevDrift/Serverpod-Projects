import 'package:flutter/material.dart';
import 'package:recipe_box_client/recipe_box_client.dart';

import '../services/recipe_repository.dart';
import '../theme/app_theme.dart';

class RecipeHomeScreen extends StatefulWidget {
  const RecipeHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final RecipeRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<RecipeHomeScreen> createState() => _RecipeHomeScreenState();
}

class _RecipeHomeScreenState extends State<RecipeHomeScreen> {
  int _tabIndex = 0;
  bool _loading = true;
  bool _favouritesOnly = false;
  List<Recipe> _recipes = const [];
  List<ShoppingListItem> _shoppingList = const [];

  final _searchController = TextEditingController();
  final _titleController = TextEditingController();
  final _categoryController = TextEditingController(text: 'Dinner');
  final _stepsController = TextEditingController();
  final _ingNameController = TextEditingController();
  final _ingQtyController = TextEditingController(text: '1');
  final _ingUnitController = TextEditingController(text: 'pcs');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _categoryController.dispose();
    _stepsController.dispose();
    _ingNameController.dispose();
    _ingQtyController.dispose();
    _ingUnitController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final recipes = await widget.repository.listRecipes(
      query: _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
      favouritesOnly: _favouritesOnly,
    );
    final shopping = await widget.repository.generateShoppingList();
    if (!mounted) return;
    setState(() {
      _recipes = recipes;
      _shoppingList = shopping;
      _loading = false;
    });
  }

  Future<void> _createRecipe() async {
    final title = _titleController.text.trim();
    final steps = _stepsController.text.trim();
    if (title.isEmpty || steps.isEmpty) return;

    final ingName = _ingNameController.text.trim();
    final qty = double.tryParse(_ingQtyController.text.trim()) ?? 1;
    final ingredients = ingName.isEmpty
        ? const <Ingredient>[]
        : [
            Ingredient(
              recipeId: 0,
              ownerId: UuidValue.fromString(
                '00000000-0000-4000-8000-000000000000',
              ),
              name: ingName,
              quantity: qty > 0 ? qty : 1,
              unit: _ingUnitController.text.trim(),
            ),
          ];

    await widget.repository.createRecipe(
      title: title,
      category: _categoryController.text.trim(),
      steps: steps,
      ingredients: ingredients,
    );
    _titleController.clear();
    _stepsController.clear();
    _ingNameController.clear();
    setState(() => _tabIndex = 0);
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Box'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
          IconButton(
            tooltip: 'Favourites only',
            onPressed: () {
              setState(() => _favouritesOnly = !_favouritesOnly);
              _loadAll();
            },
            icon: Icon(
              _favouritesOnly ? Icons.favorite : Icons.favorite_border,
              color: _favouritesOnly ? AppTheme.accent : AppTheme.ink,
            ),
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
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: IndexedStack(
                    index: _tabIndex,
                    children: [
                      _buildRecipesTab(),
                      _buildAddRecipeTab(),
                      _buildShoppingTab(),
                    ],
                  ),
                ),
              ),
            ),
      bottomNavigationBar: Container(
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
              icon: Icon(Icons.menu_book_outlined),
              label: 'Recipes',
            ),
            NavigationDestination(
              icon: Icon(Icons.add),
              label: 'Add Recipe',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'Shopping List',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipesTab() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  labelText: 'Search recipes',
                  prefixIcon: Icon(Icons.search),
                ),
                onSubmitted: (_) => _loadAll(),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _loadAll, child: const Text('Search')),
          ],
        ),
        const SizedBox(height: 12),
        if (_recipes.isEmpty)
          const Expanded(
            child: Center(
              child: Text(
                'No recipes yet.',
                style: TextStyle(color: AppTheme.textSecondary),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              itemCount: _recipes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final r = _recipes[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      r.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      r.category,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        OutlinedButton(
                          onPressed: () async {
                            await widget.repository.addMealPlanEntry(
                              recipeId: r.id!,
                              dayOfWeek: 1,
                              mealSlot: 'Dinner',
                            );
                            await _loadAll();
                          },
                          child: const Text('Add to Plan'),
                        ),
                        IconButton(
                          tooltip: 'Toggle favourite',
                          onPressed: () async {
                            await widget.repository.toggleFavourite(r.id!);
                            await _loadAll();
                          },
                          icon: Icon(
                            r.isFavourite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: r.isFavourite
                                ? AppTheme.accent
                                : AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildAddRecipeTab() {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'New Recipe',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Recipe title'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _categoryController,
                  decoration: const InputDecoration(labelText: 'Category'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _ingNameController,
                  decoration: const InputDecoration(
                    labelText: 'Main ingredient',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _ingQtyController,
                        decoration: const InputDecoration(labelText: 'Qty'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _ingUnitController,
                        decoration: const InputDecoration(labelText: 'Unit'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _stepsController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Steps',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _createRecipe,
                  child: const Text('Save Recipe'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShoppingTab() {
    if (_shoppingList.isEmpty) {
      return const Center(
        child: Text(
          'Add recipes to your meal plan to generate a shopping list.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      );
    }
    return ListView.separated(
      itemCount: _shoppingList.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = _shoppingList[index];
        return Card(
          child: ListTile(
            title: Text(item.name),
            trailing: Text(
              '${item.totalQuantity} ${item.unit}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}
