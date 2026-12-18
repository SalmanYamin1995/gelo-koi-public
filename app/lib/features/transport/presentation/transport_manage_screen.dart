import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/icon_catalog.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/domain/account_models.dart';
import 'transport_providers.dart';

class TransportManageScreen extends ConsumerWidget {
  const TransportManageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Transport Setup'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Methods'),
              Tab(text: 'Locations'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _MethodsTab(),
            _LocationsTab(),
          ],
        ),
      ),
    );
  }
}

class _MethodsTab extends ConsumerWidget {
  const _MethodsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final methodsAsync = ref.watch(transportMethodsProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add_method',
        onPressed: () => _showMethodDialog(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Method'),
      ),
      body: methodsAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (methods) {
          if (methods.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.directions_bus_outlined,
              title: 'No transport methods',
              actionLabel: 'Add Method',
              onAction: () => _showMethodDialog(context, ref),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            itemCount: methods.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final m = methods[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        Theme.of(context).colorScheme.secondaryContainer,
                    foregroundColor:
                        Theme.of(context).colorScheme.onSecondaryContainer,
                    child: Icon(IconCatalog.fromKey(m.icon)),
                  ),
                  title: Text(
                    m.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      final repo = ref.read(transportRepositoryProvider);
                      if (action == 'edit') {
                        await _showMethodDialog(
                          context,
                          ref,
                          id: m.id,
                          initialName: m.name,
                          initialIcon: m.icon,
                        );
                      } else if (action == 'delete') {
                        final ok = await showConfirmDeleteDialog(
                          context,
                          title: 'Delete ${m.name}?',
                          message:
                              'If used in past trips, it will be archived safely.',
                        );
                        if (!ok || !context.mounted) return;
                        final res = await repo.safeDeleteMethod(m.id);
                        if (!context.mounted) return;
                        showUndoSnackBar(
                          context,
                          message: res == SafeDeleteResult.archived
                              ? '${m.name} archived'
                              : '${m.name} deleted',
                          onUndo: () => repo.restoreMethod(m.id),
                        );
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showMethodDialog(
    BuildContext context,
    WidgetRef ref, {
    String? id,
    String? initialName,
    String? initialIcon,
  }) async {
    final nameCtrl = TextEditingController(text: initialName ?? '');
    var icon = initialIcon ?? 'directions_bus';
    const methodIcons = [
      'electric_rickshaw',
      'local_taxi',
      'directions_bus',
      'directions_car',
      'two_wheeler',
      'train',
      'directions_boat',
      'directions_walk',
      'pedal_bike',
      'category',
    ];

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(id == null ? 'Add Transport Method' : 'Edit Method'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Method name'),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final k in methodIcons)
                    ChoiceChip(
                      selected: icon == k,
                      label: Icon(IconCatalog.fromKey(k), size: 18),
                      onSelected: (_) => setState(() => icon = k),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                final repo = ref.read(transportRepositoryProvider);
                if (id == null) {
                  await repo.createMethod(name: nameCtrl.text, icon: icon);
                } else {
                  await repo.updateMethod(
                    id: id,
                    name: nameCtrl.text,
                    icon: icon,
                  );
                }
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationsTab extends ConsumerWidget {
  const _LocationsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationsAsync = ref.watch(transportLocationsProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add_location',
        onPressed: () => _showLocationDialog(context, ref),
        icon: const Icon(Icons.add_location_alt_rounded),
        label: const Text('Add Location'),
      ),
      body: locationsAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (locations) {
          if (locations.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.place_outlined,
              title: 'No saved locations',
              actionLabel: 'Add Location',
              onAction: () => _showLocationDialog(context, ref),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            itemCount: locations.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final loc = locations[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        Theme.of(context).colorScheme.secondaryContainer,
                    foregroundColor:
                        Theme.of(context).colorScheme.onSecondaryContainer,
                    child: const Icon(Icons.place_rounded),
                  ),
                  title: Text(
                    loc.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) async {
                      final repo = ref.read(transportRepositoryProvider);
                      if (action == 'edit') {
                        await _showLocationDialog(
                          context,
                          ref,
                          id: loc.id,
                          initialName: loc.name,
                        );
                      } else if (action == 'delete') {
                        final ok = await showConfirmDeleteDialog(
                          context,
                          title: 'Delete ${loc.name}?',
                          message:
                              'If used in past trips, it will be archived safely.',
                        );
                        if (!ok || !context.mounted) return;
                        final res = await repo.safeDeleteLocation(loc.id);
                        if (!context.mounted) return;
                        showUndoSnackBar(
                          context,
                          message: res == SafeDeleteResult.archived
                              ? '${loc.name} archived'
                              : '${loc.name} deleted',
                          onUndo: () => repo.restoreLocation(loc.id),
                        );
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Rename')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showLocationDialog(
    BuildContext context,
    WidgetRef ref, {
    String? id,
    String? initialName,
  }) async {
    final nameCtrl = TextEditingController(text: initialName ?? '');
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(id == null ? 'Add Location' : 'Rename Location'),
        content: TextField(
          controller: nameCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Location name',
            hintText: 'e.g. Dhanmondi, Mirpur, Office',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              final repo = ref.read(transportRepositoryProvider);
              if (id == null) {
                await repo.createLocation(nameCtrl.text);
              } else {
                await repo.updateLocation(id: id, name: nameCtrl.text);
              }
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
