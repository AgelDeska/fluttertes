# 🧪 Food Scan App - Testing Guide

## Testing Structure

```
test/
├── helpers/
│   └── test_helper.dart              # Mocks, fixtures, helpers
├── data/
│   └── repositories/
│       └── auth_repository_impl_test.dart
├── domain/
│   └── usecases/
│       └── auth/
│           └── login_usecase_test.dart
├── presentation/
│   └── bloc/
│       └── auth/
│           └── auth_cubit_test.dart
└── integration_test/
    └── auth_flow_test.dart
```

## Test Coverage Roadmap

### ✅ Unit Tests (Layer-by-Layer)

#### 1. Data Layer Tests
- **Remote DataSources**
  - Auth API calls (login, register, logout)
  - Food search & retrieval API
  - History CRUD operations
  - User profile API

- **Repository Implementation**
  - Successful API calls mapping to entities
  - Error handling (NetworkFailure, MLFailure)
  - Either<Failure, Entity> pattern validation

#### 2. Domain Layer Tests
- **Use Cases**
  - LoginUseCase with valid/invalid credentials
  - ClassifyFoodUseCase image processing
  - SaveConsumptionUseCase data persistence
  - GetStatisticsUseCase aggregation logic

#### 3. Presentation Layer Tests
- **BLoC/Cubit States**
  - AuthCubit: Loading → Success/Failure transitions
  - ClassifyBloc: Image processing states
  - HistoryCubit: List loading and filtering

### 🔄 Integration Tests

**Auth Flow**
```
Login Page → AuthCubit.login() → Success → HomePage
```

**Classification Flow**
```
CameraPage → ImagePicker → ClassifyBloc → TFLite → ResultPage
```

**Nutrition Flow**
```
ResultPage → NutritionCubit → API CalcCalories → RecommendationPage
```

## Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/data/repositories/auth_repository_impl_test.dart

# Run with coverage
flutter test --coverage
coverage:format_coverage --lcov_trace_file coverage/lcov.info --out coverage/lcov-formatted.info
genhtml coverage/lcov-formatted.info -o coverage/html
```

## Mockito Setup

Generate mocks after adding @GenerateMocks annotations:

```bash
# Add to pubspec.yaml
dev_dependencies:
  mockito: ^5.4.3
  build_runner: ^2.4.7

# Generate mocks
dart run build_runner build
```

## Test Examples

### Unit Test (Repository)
```dart
test('login returns User when successful', () async {
  // Arrange
  when(mockRemoteDataSource.login('test@email.com', 'pass'))
      .thenAnswer((_) async => tUserModel);

  // Act
  final result = await repository.login('test@email.com', 'pass');

  // Assert
  expect(result, Right(tUser));
});
```

### BLoC Test
```dart
blocTest<AuthCubit, AuthState>(
  'emits [Loading, Success] on login',
  build: () => authCubit,
  act: (cubit) => cubit.login('test@email.com', 'pass'),
  expect: () => [
    const AuthLoading(),
    const AuthSuccess('token123'),
  ],
);
```

### Integration Test
```dart
testWidgets('User can login and navigate', (WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  
  // Find and fill email field
  await tester.enterText(find.byType(TextField).first, 'test@email.com');
  
  // Find and tap login button
  await tester.tap(find.byType(ElevatedButton));
  await tester.pumpAndSettle();
  
  // Verify navigation to home
  expect(find.byType(HomePage), findsOneWidget);
});
```

## Key Testing Principles

1. **Arrange → Act → Assert** pattern
2. **Mock external dependencies** (APIs, DB)
3. **Test behavior, not implementation**
4. **Use meaningful test names** that describe the scenario
5. **Test both happy path and error cases**
6. **Keep tests fast** by using unit tests over integration tests
7. **Use fixtures** for consistent test data

## Coverage Targets

| Layer | Target |
|-------|--------|
| Data (Repositories) | 80%+ |
| Domain (Use Cases) | 90%+ |
| Presentation (BLoC) | 80%+ |
| Overall | 75%+ |

## TODO for Full Implementation

- [ ] Add @GenerateMocks annotations to all datasources
- [ ] Run `dart run build_runner build` to generate mocks
- [ ] Implement repository tests with mocked datasources
- [ ] Implement use case tests with mocked repositories
- [ ] Implement BLoC tests with bloc_test package
- [ ] Add fixture data for consistent testing
- [ ] Setup CI/CD to run tests automatically
- [ ] Generate coverage reports
- [ ] Add widget tests for UI components
- [ ] Add integration tests for full flows

## CI/CD Integration

Add to `.github/workflows/test.yml`:

```yaml
name: Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test --coverage
      - uses: codecov/codecov-action@v3
        with:
          files: ./coverage/lcov.info
```

