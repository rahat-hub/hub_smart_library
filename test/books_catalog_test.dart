import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hub_smart_library/constants/app_strings.dart';
import 'package:hub_smart_library/controllers/dashboard_controller.dart';
import 'package:hub_smart_library/models/book_model.dart';
import 'package:hub_smart_library/routes/app_routes.dart';
import 'package:hub_smart_library/views/dashboard/widgets/book_cover_widget.dart';
import 'package:hub_smart_library/views/popular_books/popular_books_screen.dart';

void main() {
  setUp(() {
    Get.reset();
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  test('DashboardController has 15 catalog books across 3 categories (5 each)',
      () {
    final controller = DashboardController();
    controller.onInit();

    expect(
      controller.categories,
      [
        AppStrings.catAllBooks,
        AppStrings.catComputerScience,
        AppStrings.catElectrical,
        AppStrings.catBbaFinance,
      ],
    );

    expect(controller.catalogBooks.length, 15);
    expect(controller.filteredCatalogBooks.length, 15);

    controller.selectCategory(AppStrings.catComputerScience);
    expect(controller.filteredCatalogBooks.length, 5);

    controller.selectCategory(AppStrings.catElectrical);
    expect(controller.filteredCatalogBooks.length, 5);

    controller.selectCategory(AppStrings.catBbaFinance);
    expect(controller.filteredCatalogBooks.length, 5);

    controller.selectCategory(AppStrings.catAllBooks);
    expect(controller.filteredCatalogBooks.length, 15);

    // Search check across categories
    controller.onSearchChanged('circuits');
    expect(controller.filteredCatalogBooks.length, 2);

    controller.onClose();
  });

  testWidgets('All BookCoverStyle variants render without overflow',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: BookCoverStyle.values.map((style) {
                return Row(
                  children: [
                    BookCoverWidget(
                      style: style,
                      width: 140,
                      height: 180,
                    ),
                    const SizedBox(width: 8),
                    BookCoverWidget(
                      style: style,
                      width: 48,
                      height: 66,
                      isThumbnail: true,
                      isCompact: true,
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byType(BookCoverWidget),
      findsNWidgets(BookCoverStyle.values.length * 2),
    );
  });

  testWidgets('PopularBooksScreen renders all popular books and filters cleanly',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      GetMaterialApp(
        locale: const Locale('en', 'US'),
        getPages: AppRoutes.routes,
        home: const PopularBooksScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Popular & Most Read Books'), findsOneWidget);
    expect(find.text('5 Books'), findsOneWidget);
    expect(find.text('Designing Data-Intensive Applications'), findsOneWidget);
    expect(find.text('Fundamentals of Electric Circuits'), findsOneWidget);
    expect(find.text('Principles of Corporate Finance'), findsOneWidget);

    await tester.tap(find.text(AppStrings.catElectrical));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('1 Book'), findsOneWidget);
    expect(find.text('Fundamentals of Electric Circuits'), findsOneWidget);
  });
}
