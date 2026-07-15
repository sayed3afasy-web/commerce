import '../../features/categories/data/category_service_impl.dart';
import '../../features/categories/domain/repos/category_repo.dart';
import '../../features/categories/presentation/category_cubit/category_cubit.dart';
import '../../features/cities/data/city_service_imp.dart';
import '../../features/cities/domain/repos/city_repo.dart';
import '../../features/cities/prsrentation/cubits/cities_cubit/cities_cubit.dart';
import '../../features/merchants_types/data/restaurant_category_service_impl.dart';
import '../../features/merchants_types/presentation/cubits/restaurant_categories_cubit/restaurant_categories_cubit.dart';
import '../../features/merchants_types/domain/repos/restorant_category_repo.dart';
import '../../features/merchents/data/merchent_servise_impl.dart';
import '../../features/merchents/domain/repos/restaurant_repo.dart';
import '../../features/merchents/presentation/merchent_cubit/merchentnt_cubit.dart';
import '../../features/products/data/product_service_imp.dart';
import '../../features/products/domain/repos/product_repo.dart';
import '../../features/products/presentaton/cubits/cart_cubit/cart_cubit.dart';
import '../../features/products/presentaton/cubits/products_cubit/products_cubit.dart';
import 'database_services/categories_services.dart';
import 'database_services/cities_service.dart';
import 'database_services/product_service.dart';
import 'database_services/product_size_service.dart';
import 'database_services/restaurant_categories_services.dart';
import 'database_services/restaurant_services.dart';
import 'storage_services/storage_services.dart';
import 'storage_services/supabase_storage_services.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void initGitIt() {
  ///cities
  getIt.registerSingleton<CitiesService>(CityServiceImp());
  getIt.registerSingleton<CityRepo>(CityRepo(service: getIt<CitiesService>()));
  getIt.registerFactory<CitiesCubit>(() => CitiesCubit(getIt<CityRepo>()));
  ///////////////////////////
  ///merchent
  getIt.registerSingleton<RestaurantsCategoriesService>(
    RestaurantCategoryServiceImpl(),
  );
  getIt.registerSingleton<RestorantCategoryRepo>(
    RestorantCategoryRepo(service: getIt<RestaurantsCategoriesService>()),
  );
  getIt.registerFactory<RestorantCategoryCubit>(
    () => RestorantCategoryCubit(service: getIt<RestorantCategoryRepo>()),
  );
  /////////////////////
  getIt.registerSingleton<StorageServices>(SupabaseStorageServices());
  getIt.registerSingleton<RestaurantsServices>(
    MerchentServiseImpl(storageService: getIt<StorageServices>()),
  );
  getIt.registerSingleton<RestaurantRepo>(
    RestaurantRepo(restaurantsServices: getIt<RestaurantsServices>()),
  );
  getIt.registerFactory<RestaurantsCubit>(
    () => RestaurantsCubit(restaurantRepo: getIt<RestaurantRepo>()),
  );
  ///////////////////////////
  //categories
  getIt.registerSingleton<CategoriesServices>(
    CategoryServiceImpl(storageServices: getIt<StorageServices>()),
  );
  getIt.registerSingleton<CategoryRepo>(
    CategoryRepo(categoryService: getIt<CategoriesServices>()),
  );
  getIt.registerFactory<CategoryCubit>(
    () => CategoryCubit(getIt<CategoryRepo>()),
  );

  getIt.registerSingleton<ProductSizeService>(ProductSizeService());

  getIt.registerSingleton<ProductService>(
    ProductServiceImpl(
      storageServices: getIt<StorageServices>(),
      sizeService: getIt<ProductSizeService>(),
    ),
  );

  getIt.registerSingleton<ProductRepo>(
    ProductRepo(
      service: getIt<ProductService>(),
      sizeService: getIt<ProductSizeService>(),
    ),
  );

  getIt.registerFactory<ProductCubit>(
    () => ProductCubit(repo: getIt<ProductRepo>()),
  );
  getIt.registerFactory<CartCubit>(() => CartCubit());
}
