# Adding a New Feature

This guide explains how to add a new feature to the `flutter-template` project while keeping the repo template-first and domain-agnostic by default.

> [!TIP]
> Use the scaffold script `scripts/new_feature.sh` to generate the boilerplate for a new feature automatically.
> The script follows the same standard described below: extension-based DTO mappers, use cases with `call()`, and a derived `AsyncViewState` provider for screens.
>
> ```bash
> ./scripts/new_feature.sh products
> ```

We will use a hypothetical `Product` feature as an example only if you later decide to add a real domain module. For template work, keep the same structure but collapse or skip the domain layer when it is not actually needed.

## Step 1: Create the Domain Entity

Only create this layer if the feature really owns domain logic. For template-only surfaces, jump straight to presentation widgets and reusable services.

Create a new file `lib/features/products/domain/entities/product.dart`. Define the entity using `freezed` for immutability and JSON compatibility if needed.

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
sealed class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required double price,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}
```

## Step 2: Define the Repository Interface

Create `lib/features/products/domain/repositories/products_repository.dart`.

```dart
import '../../../../core/result/result.dart';
import '../entities/product.dart';

abstract interface class ProductsRepository {
  Future<Result<List<Product>>> getProducts();
}
```

## Step 3: Implement the Data Layer

Create the DTO, data sources, and the **extension-based mapper**.

### DTO: `lib/features/products/data/models/product_dto.dart`

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
sealed class ProductDto with _$ProductDto {
  const factory ProductDto({
    required String id,
    required String name,
    required double price,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) => _$ProductDtoFromJson(json);
}
```

### Mapper: `lib/features/products/data/mappers/product_mapper.dart`

```dart
import '../../domain/entities/product.dart';
import '../models/product_dto.dart';

extension ProductDtoMapper on ProductDto {
  Product toEntity() {
    return Product(id: id, name: name, price: price);
  }
}
```

## Step 4: Implement the Repository

Create `lib/features/products/data/repositories/products_repository_impl.dart`. Use `Result` and `mapErrorToFailure`.

```dart
class ProductsRepositoryImpl implements ProductsRepository {
  ProductsRepositoryImpl({required this.remoteDataSource});
  final ProductsRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<Product>>> getProducts() async {
    try {
      final dtos = await remoteDataSource.fetchProducts();
      return Result.success(dtos.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Result.failure(mapErrorToFailure(e));
    }
  }
}
```

## Step 5: Write Use Cases

Create `lib/features/products/domain/use_cases/get_products.dart`. Use the `call()` method pattern.

```dart
class GetProductsUseCase {
  GetProductsUseCase(this.repository);
  final ProductsRepository repository;

  Future<Result<List<Product>>> call() => repository.getProducts();
}
```

## Step 6: Create Riverpod Providers

Create `lib/features/products/presentation/providers/products_providers.dart`. Use standard naming conventions (e.g. `featureNameRepositoryProvider`).

```dart
final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepositoryImpl(
    remoteDataSource: ref.watch(productsRemoteDataSourceProvider),
  );
});

final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
  return GetProductsUseCase(ref.watch(productsRepositoryProvider));
});
```

## Step 7: Create the AsyncNotifier Controller

Create `lib/features/products/presentation/notifiers/products_controller.dart`.

```dart
@riverpod
class ProductsController extends _$ProductsController {
  @override
  Future<List<Product>> build() async {
    final result = await ref.read(getProductsUseCaseProvider).call();
    return switch (result) {
      ResultSuccess(:final data) => data,
      ResultFailure(:final failure) => throw FailureException(failure),
    };
  }
}
```

## Step 8: Create Derived View State

Define the view state in `lib/features/products/presentation/providers/products_view_state.dart`. Use `.toViewState()` which handles error and empty list mapping automatically.

```dart
final productsViewStateProvider = Provider<AsyncViewState<List<Product>>>((ref) {
  return ref.watch(productsControllerProvider).toViewState();
});
```

## Step 9: Build the Screen

Use `AsyncViewStateBuilder` in `lib/features/products/presentation/screens/products_screen.dart`.

```dart
class ProductsScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productsViewStateProvider);
    return Scaffold(
      body: AsyncViewStateBuilder(
        state: state,
        dataBuilder: (products) => ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) => ProductCard(product: products[index]),
        ),
      ),
    );
  }
}
```

## Step 10: Register Route

Update `lib/app/router/app_route_data.dart` using typed routes.

## Step 11: Run Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```
