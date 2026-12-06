import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_styles.dart';
import '../../controllers/dashboard_controller.dart';
import '../../models/book_model.dart';
import '../../widgets/responsive_layout.dart';
import '../dashboard/widgets/popular_book_card.dart';

class PopularBooksScreen extends StatefulWidget {
  const PopularBooksScreen({super.key});

  @override
  State<PopularBooksScreen> createState() => _PopularBooksScreenState();
}

class _PopularBooksScreenState extends State<PopularBooksScreen> {
  late final DashboardController _controller;
  late String _selectedCategory;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _controller = Get.isRegistered<DashboardController>()
        ? Get.find<DashboardController>()
        : Get.put(DashboardController());
    _selectedCategory = AppStrings.catAllBooks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BookModel> get _filteredBooks {
    final query = _searchQuery.trim().toLowerCase();
    return _controller.popularBooks.where((book) {
      final matchesCategory =
          _selectedCategory == AppStrings.catAllBooks ||
          book.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dashboardBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final isTablet = width >= 650;
                  final maxWidth = width >= 1024 ? 1040.0 : 820.0;
                  final crossAxisCount = width >= 960
                      ? 3
                      : width >= 560
                          ? 2
                          : 1;

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: MaxWidthContainer(
                      maxWidth: isTablet ? maxWidth : width,
                      padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 24.0 : 16.0,
                        vertical: 12.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSearchBar(isTablet),
                          const SizedBox(height: 14),
                          _buildCategoryFilter(isTablet),
                          const SizedBox(height: 18),
                          Obx(() {
                            // Touch popularBooks rx so bookmark/borrow updates rebuild
                            _controller.popularBooks.length;
                            final books = _filteredBooks;

                            if (books.isEmpty) {
                              return Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 48,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  AppStrings.noBooksFound,
                                  style: const TextStyle(
                                    color: AppColors.slateSubtitle,
                                    fontSize: 14,
                                  ),
                                ),
                              );
                            }

                            return _buildResponsiveBookGrid(
                              books,
                              crossAxisCount,
                              isTablet,
                            );
                          }),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          InkWell(
            onTap: () => Get.back(),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.slateHeading,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppStrings.popularBooksSectionTitle,
              style: AppStyles.detailsScreenTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Obx(() {
            // Observe popularBooks updates
            _controller.popularBooks.length;
            final count = _filteredBooks.length;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.tealLightBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.tealChipBorder),
              ),
              child: Text(
                AppStrings.formatBooksCount(count),
                style: GoogleFonts.hindSiliguri(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.tealBrand,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val),
        style: AppStyles.searchInput,
        decoration: InputDecoration(
          hintText: AppStrings.searchBooksHint,
          hintStyle: AppStyles.searchHint,
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.slateMuted,
            size: 20,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.slateMuted,
                    size: 18,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: isTablet ? 14 : 12,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter(bool isTablet) {
    final categories = _controller.categories;
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 18 : 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.navyPrimary : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isSelected
                      ? AppColors.navyPrimary
                      : const Color(0xFFE2E8F0),
                  width: 1.2,
                ),
              ),
              child: Center(
                child: Text(
                  category,
                  style: GoogleFonts.hindSiliguri(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF334155),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResponsiveBookGrid(
    List<BookModel> books,
    int crossAxisCount,
    bool isTablet,
  ) {
    if (crossAxisCount == 1) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: books.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          return PopularBookCard(
            book: books[index],
            controller: _controller,
            width: double.infinity,
            isTablet: false,
          );
        },
      );
    }

    final int rowCount = (books.length / crossAxisCount).ceil();
    return Column(
      children: List.generate(rowCount, (rowIndex) {
        final start = rowIndex * crossAxisCount;
        return Padding(
          padding: EdgeInsets.only(bottom: rowIndex < rowCount - 1 ? 14.0 : 0.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(crossAxisCount, (colIndex) {
              final itemIndex = start + colIndex;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: colIndex < crossAxisCount - 1 ? 14.0 : 0.0,
                  ),
                  child: itemIndex < books.length
                      ? PopularBookCard(
                          book: books[itemIndex],
                          controller: _controller,
                          isTablet: isTablet,
                        )
                      : const SizedBox.shrink(),
                ),
              );
            }),
          ),
        );
      }),
    );
  }
}
