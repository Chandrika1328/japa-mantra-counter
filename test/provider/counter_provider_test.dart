import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mantracounterapp/provider/counter_provider.dart';

void main() {

  group('CounterProvider', () {
    late CounterProvider provider;

    setUp(() async {
        TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      provider = CounterProvider();
      await provider.loadData();
    });

    test(
      'given counter when app starts then count should be 0',
      () {
        // Arrange
        // provider already created in setUp

        // Act
        final count = provider.count;

        // Assert
        expect(count, 0);
      },
    );

    test(
      'given counter when app starts then target should be 108',
      () {
        // Arrange
        // provider already created in setUp

        // Act
        final target = provider.target;

        // Assert
        expect(target, 108);
      },
    );

    test(
      'given counter when increment is called then count should be 1',
      () {
        // Arrange
        // count starts at 0

        // Act
        provider.increment();

        // Assert
        expect(provider.count, 1);
      },
    );

    test(
      'given counter when reset is called then count should be 0',
      () {
        // Arrange
        provider.increment();
        provider.increment();

        // Act
        provider.reset();

        // Assert
        expect(provider.count, 0);
      },
    );

    test(
      'given counter when reset is called then mala should be 0',
      () {
        // Arrange
        provider.setTarget(1);
        provider.increment(); // mala = 1

        // Act
        provider.reset();

        // Assert
        expect(provider.malacount, 0);
      },
    );

    test(
      'given counter when target is hit then mala should increment',
      () {
        // Arrange
        provider.setTarget(2);
        provider.increment(); // count = 1

        // Act
        provider.increment(); // count = 2 = target → mala++

        // Assert
        expect(provider.malacount, 1);
      },
    );

    test(
      'given counter when target is hit then count should reset to 0',
      () {
        // Arrange
        provider.setTarget(2);
        provider.increment(); // count = 1
        provider.increment(); // count = 2 = target

        // Act
        provider.increment(); // should reset!

        // Assert
        expect(provider.count, 0);
      },
    );

    test(
      'given counter when setTarget is called then target should update',
      () {
        // Arrange
        // target starts at 108

        // Act
        provider.setTarget(54);

        // Assert
        expect(provider.target, 54);
      },
    );

  });
}