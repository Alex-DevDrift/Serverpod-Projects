import 'package:flutter/material.dart';
import 'package:shop_stock_manager_client/shop_stock_manager_client.dart';

import '../services/stock_repository.dart';
import '../theme/app_theme.dart';

class StockHomeScreen extends StatefulWidget {
  const StockHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final StockRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<StockHomeScreen> createState() => _StockHomeScreenState();
}

class _StockHomeScreenState extends State<StockHomeScreen> {
  bool _loading = true;
  List<Product> _products = const [];
  List<Product> _lowStock = const [];

  final _skuController = TextEditingController();
  final _nameController = TextEditingController();
  final _qtyController = TextEditingController(text: '10');
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _skuController.dispose();
    _nameController.dispose();
    _qtyController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    await widget.repository.ensureStaff();
    final prods = await widget.repository.listProducts(
      query: _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
    );
    final low = await widget.repository.lowStockAlerts();
    if (!mounted) return;
    setState(() {
      _products = prods;
      _lowStock = low;
      _loading = false;
    });
  }

  Future<void> _addProduct() async {
    final sku = _skuController.text.trim();
    final name = _nameController.text.trim();
    final qty = int.tryParse(_qtyController.text.trim()) ?? 0;
    if (sku.isEmpty || name.isEmpty) return;

    await widget.repository.addProduct(
      sku: sku,
      name: name,
      initialQuantity: qty,
      reorderLevel: 3,
    );
    _skuController.clear();
    _nameController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop Stock Manager'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppTheme.border),
        ),
        actions: [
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
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (_lowStock.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.warning),
                        ),
                        child: Text(
                          'Low stock alert: ${_lowStock.map((p) => p.name).join(', ')}',
                          style: const TextStyle(
                            color: AppTheme.warning,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Add Product',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _skuController,
                                    decoration: const InputDecoration(
                                      labelText: 'SKU',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _qtyController,
                                    decoration: const InputDecoration(
                                      labelText: 'Initial Qty',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Product name',
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _addProduct,
                              child: const Text('Save Product'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        labelText: 'Search SKU or name',
                        prefixIcon: Icon(Icons.search),
                      ),
                      onSubmitted: (_) => _loadAll(),
                    ),
                    const SizedBox(height: 12),
                    ..._products.map(
                      (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${p.name} (${p.sku})'),
                            subtitle: Text('Stock: ${p.quantity}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                OutlinedButton(
                                  onPressed: () async {
                                    await widget.repository.adjustStock(
                                      productId: p.id!,
                                      delta: -1,
                                      reason: 'Sale',
                                    );
                                    await _loadAll();
                                  },
                                  child: const Text('-1'),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton(
                                  onPressed: () async {
                                    await widget.repository.adjustStock(
                                      productId: p.id!,
                                      delta: 1,
                                      reason: 'Restock',
                                    );
                                    await _loadAll();
                                  },
                                  child: const Text('+1'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
