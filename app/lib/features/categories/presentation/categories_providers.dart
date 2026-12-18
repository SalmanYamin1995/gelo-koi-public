import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../data/category_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository(ref.watch(appDatabaseProvider));
});

final expenseCategoriesProvider = StreamProvider<List<Category>>((ref) {
  return ref
      .watch(categoryRepositoryProvider)
      .watchCategories(type: AppConstants.catExpense);
});

final incomeCategoriesProvider = StreamProvider<List<Category>>((ref) {
  return ref
      .watch(categoryRepositoryProvider)
      .watchCategories(type: AppConstants.catIncome);
});

final allCategoriesProvider = StreamProvider<List<Category>>((ref) {
  return ref
      .watch(categoryRepositoryProvider)
      .watchCategories(includeArchived: true);
});
