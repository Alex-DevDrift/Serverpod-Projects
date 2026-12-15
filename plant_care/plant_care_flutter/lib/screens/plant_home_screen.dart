import 'package:flutter/material.dart';
import 'package:plant_care_client/plant_care_client.dart';

import '../services/plant_repository.dart';
import '../theme/app_theme.dart';

class PlantHomeScreen extends StatefulWidget {
  const PlantHomeScreen({
    super.key,
    required this.repository,
    this.onSignOut,
  });

  final PlantRepository repository;
  final VoidCallback? onSignOut;

  @override
  State<PlantHomeScreen> createState() => _PlantHomeScreenState();
}

class _PlantHomeScreenState extends State<PlantHomeScreen> {
  bool _loading = true;
  List<Plant> _plants = const [];

  final _nameController = TextEditingController();
  final _speciesController = TextEditingController();
  final _intervalController = TextEditingController(text: '3');

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    _intervalController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final list = await widget.repository.listPlants();
    if (!mounted) return;
    setState(() {
      _plants = list;
      _loading = false;
    });
  }

  Future<void> _addPlant() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    final days = int.tryParse(_intervalController.text.trim()) ?? 3;
    await widget.repository.addPlant(
      name: name,
      species: _speciesController.text.trim(),
      wateringIntervalDays: days > 0 ? days : 3,
    );
    _nameController.clear();
    _speciesController.clear();
    await _loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Care Tracker'),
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
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'Add Plant',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Plant name',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _speciesController,
                                    decoration: const InputDecoration(
                                      labelText: 'Species',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _intervalController,
                                    decoration: const InputDecoration(
                                      labelText: 'Water every (days)',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: _addPlant,
                              child: const Text('Save Plant'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._plants.map(
                      (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            title: Text('${p.name} (${p.species})'),
                            subtitle: Text(
                              p.reminderDue
                                  ? 'Watering due now'
                                  : 'Every ${p.wateringIntervalDays} day(s)',
                              style: TextStyle(
                                color: p.reminderDue
                                    ? AppTheme.warning
                                    : AppTheme.textSecondary,
                              ),
                            ),
                            trailing: OutlinedButton(
                              onPressed: () async {
                                await widget.repository.waterPlant(
                                  plantId: p.id!,
                                );
                                await _loadAll();
                              },
                              child: const Text('Water'),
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
