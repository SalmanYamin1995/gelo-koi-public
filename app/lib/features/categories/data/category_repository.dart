import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/id_generator.dart';
import '../../accounts/domain/account_models.dart';

class CategoryRepository {
  CategoryRepository(this._db);

  final AppDatabase _db;

  Stream<List<Category>> watchCategories({
    String? type,
    bool includeArchived = false,
  }) {
    final q = _db.select(_db.categories)
      ..where((t) {
        Expression<bool> cond = t.deletedAt.isNull();
        if (type != null) cond = cond & t.type.equals(type);
        if (!includeArchived) cond = cond & t.isArchived.equals(false);
        return cond;
      })
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.name),
      ]);
    return q.watch();
  }

  Future<Category?> getBySystemKey(String systemKey) {
    return (_db.select(_db.categories)
          ..where(
            (t) => t.systemKey.equals(systemKey) & t.deletedAt.isNull(),
          ))
        .getSingleOrNull();
  }

  Future<String> createCategory({
    required String name,
    required String type,
    required String icon,
    required int colorHex,
  }) async {
    final now = DateTime.now().toUtc();
    final id = generateId();
    final existing = await (_db.select(_db.categories)
          ..where((t) => t.type.equals(type) & t.deletedAt.isNull()))
        .get();
    await _db.into(_db.categories).insert(
          CategoriesCompanion.insert(
            id: id,
            name: name.trim(),
            type: type,
            icon: Value(icon),
            colorHex: Value(colorHex),
            sortOrder: Value(existing.length),
            createdAt: now,
            updatedAt: now,
          ),
        );
    return id;
  }

  Future<void> updateCategory({
    required String id,
    String? name,
    String? icon,
    int? colorHex,
    bool? isArchived,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(
        name: name != null ? Value(name.trim()) : const Value.absent(),
        icon: icon != null ? Value(icon) : const Value.absent(),
        colorHex: colorHex != null ? Value(colorHex) : const Value.absent(),
        isArchived:
            isArchived != null ? Value(isArchived) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> reorderCategories(List<String> orderedIds) async {
    await _db.transaction(() async {
      final now = DateTime.now().toUtc();
      for (var i = 0; i < orderedIds.length; i++) {
        await (_db.update(_db.categories)
              ..where((t) => t.id.equals(orderedIds[i])))
            .write(
          CategoriesCompanion(
            sortOrder: Value(i),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  /// System categories (Transport, Subscriptions) cannot be deleted.
  /// In-use categories are archived; unused non-system categories are soft-deleted.
  Future<SafeDeleteResult> safeDeleteCategory(String id) async {
    return _db.transaction(() async {
      final cat = await (_db.select(_db.categories)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (cat == null) return SafeDeleteResult.blocked;
      if (cat.isSystem) return SafeDeleteResult.blocked;

      final txCount = await (_db.selectOnly(_db.transactions)
            ..addColumns([_db.transactions.id.count()])
            ..where(
              _db.transactions.deletedAt.isNull() &
                  _db.transactions.categoryId.equals(id),
            ))
          .map((row) => row.read(_db.transactions.id.count()) ?? 0)
          .getSingle();

      final now = DateTime.now().toUtc();
      if (txCount > 0) {
        await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
          CategoriesCompanion(
            isArchived: const Value(true),
            updatedAt: Value(now),
          ),
        );
        return SafeDeleteResult.archived;
      }

      await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
        CategoriesCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return SafeDeleteResult.deleted;
    });
  }

  Future<void> restoreCategory(String id) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(
        deletedAt: const Value(null),
        isArchived: const Value(false),
        updatedAt: Value(now),
      ),
    );
  }
}
