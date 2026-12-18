import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/icon_catalog.dart';
import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/confirm_delete_dialog.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../accounts/domain/account_models.dart';
import 'categories_providers.dart';

class CategoriesManageScreen extends ConsumerWidget {
  const CategoriesManageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Categories'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Expense'),
              Tab(text: 'Income'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _CategoryTab(type: AppConstants.catExpense),
            _CategoryTab(type: AppConstants.catIncome),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends ConsumerWidget {
  const _CategoryTab({required this.type});

  final String type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAsync = ref.watch(allCategoriesProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add_cat_$type',
        onPressed: () => _showCategoryForm(context, ref, type: type),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Category'),
      ),
      body: allAsync.when(
        loading: () => const AsyncLoadingView(),
        error: (e, _) => AsyncErrorView(error: e),
        data: (all) {
          final items = all.where((c) => c.type == type).toList();
          if (items.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.category_outlined,
              title: 'No categories yet',
              actionLabel: 'Add Category',
              onAction: () => _showCategoryForm(context, ref, type: type),
            );
          }

          return ReorderableListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            itemCount: items.length,
            onReorderItem: (oldIndex, newIndex) async {
              final reordered = [...items];
              final moved = reordered.removeAt(oldIndex);
              reordered.insert(newIndex, moved);
              await ref
                  .read(categoryRepositoryProvider)
                  .reorderCategories(reordered.map((c) => c.id).toList());
            },
            itemBuilder: (context, index) {
              final cat = items[index];
              return Card(
                key: ValueKey(cat.id),
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.adaptiveAccent(
                      Color(cat.colorHex),
                      Theme.of(context).brightness,
                    ).withValues(alpha: 0.16),
                    child: Icon(
                      IconCatalog.fromKey(cat.icon),
                      color: AppTheme.adaptiveAccent(
                        Color(cat.colorHex),
                        Theme.of(context).brightness,
                      ),
                    ),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          cat.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (cat.isSystem)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Chip(
                            label: Text('System'),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      if (cat.isArchived)
                        const Chip(
                          label: Text('Archived'),
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PopupMenuButton<String>(
                        onSelected: (action) async {
                          final repo = ref.read(categoryRepositoryProvider);
                          if (action == 'edit') {
                            await _showCategoryForm(
                              context,
                              ref,
                              type: type,
                              existing: cat,
                            );
                          } else if (action == 'restore') {
                            await repo.restoreCategory(cat.id);
                          } else if (action == 'delete') {
                            final ok = await showConfirmDeleteDialog(
                              context,
                              title: 'Delete ${cat.name}?',
                              message:
                                  'Categories used by existing transactions will be archived safely.',
                            );
                            if (!ok || !context.mounted) return;
                            final res = await repo.safeDeleteCategory(cat.id);
                            if (!context.mounted) return;
                            if (res == SafeDeleteResult.blocked) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'System categories cannot be deleted.',
                                  ),
                                ),
                              );
                            } else {
                              showUndoSnackBar(
                                context,
                                message: res == SafeDeleteResult.archived
                                    ? '${cat.name} archived (in use)'
                                    : '${cat.name} deleted',
                                onUndo: () => repo.restoreCategory(cat.id),
                              );
                            }
                          }
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'),
                          ),
                          if (cat.isArchived)
                            const PopupMenuItem(
                              value: 'restore',
                              child: Text('Restore'),
                            )
                          else if (!cat.isSystem)
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete / Archive'),
                            ),
                        ],
                      ),
                      const Icon(Icons.drag_handle_rounded),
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

  Future<void> _showCategoryForm(
    BuildContext context,
    WidgetRef ref, {
    required String type,
    Category? existing,
  }) async {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    var icon = existing?.icon ?? 'category';
    var colorHex = existing?.colorHex ?? IconCatalog.palette.first;

    final iconKeys = IconCatalog.icons.keys.toList();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 4,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'New Category' : 'Edit Category',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nameCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Category name'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Enter category name'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  Text('Color', style: Theme.of(ctx).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in IconCatalog.palette)
                        GestureDetector(
                          onTap: () => setState(() => colorHex = c),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(c),
                            child: colorHex == c
                                ? const Icon(Icons.check,
                                    size: 16, color: Colors.white)
                                : null,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Icon', style: Theme.of(ctx).textTheme.labelLarge),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 150,
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 6,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                      ),
                      itemCount: iconKeys.length,
                      itemBuilder: (_, i) {
                        final k = iconKeys[i];
                        final selected = icon == k;
                        return InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => setState(() => icon = k),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selected
                                  ? Color(colorHex).withValues(alpha: 0.2)
                                  : null,
                              borderRadius: BorderRadius.circular(10),
                              border: selected
                                  ? Border.all(color: Color(colorHex), width: 1.5)
                                  : null,
                            ),
                            child: Icon(
                              IconCatalog.fromKey(k),
                              color: selected ? Color(colorHex) : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 50,
                    child: FilledButton(
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) return;
                        final repo = ref.read(categoryRepositoryProvider);
                        if (existing == null) {
                          await repo.createCategory(
                            name: nameCtrl.text,
                            type: type,
                            icon: icon,
                            colorHex: colorHex,
                          );
                        } else {
                          await repo.updateCategory(
                            id: existing.id,
                            name: nameCtrl.text,
                            icon: icon,
                            colorHex: colorHex,
                          );
                        }
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
