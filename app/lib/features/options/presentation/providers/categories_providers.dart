import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/providers/app_providers.dart';
import '../../data/categories_local_datasource.dart';

final categoriesLocalDatasourceProvider = Provider<CategoriesLocalDatasource>((
  ref,
) {
  return CategoriesLocalDatasource(ref.watch(appDatabaseProvider));
});

final categoriesProvider = StreamProvider.autoDispose<List<CategoriaRow>>((
  ref,
) {
  return ref.watch(categoriesLocalDatasourceProvider).watchCategories();
});

final allCategoriesIncludingInactiveProvider =
    StreamProvider.autoDispose<List<CategoriaRow>>((ref) {
      return ref
          .watch(categoriesLocalDatasourceProvider)
          .watchCategories(includeInactive: true);
    });
