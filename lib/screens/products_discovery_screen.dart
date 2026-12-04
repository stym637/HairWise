import 'package:material_ui/material_ui.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';

class ProductsDiscoveryScreen extends StatefulWidget {
  const ProductsDiscoveryScreen({super.key});

  @override
  State<ProductsDiscoveryScreen> createState() =>
      _ProductsDiscoveryScreenState();
}

class _ProductsDiscoveryScreenState extends State<ProductsDiscoveryScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _onlyFavourites = false;
  String _selectedProductId = 'follicare_serum';

  static const _categories = [
    'All',
    'Hair Serums',
    'Shampoos',
    'Hair Oils',
    'Supplements',
  ];

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);

    final filtered = state.products.where((p) {
      if (_onlyFavourites && !state.favouriteProductIds.contains(p.id)) {
        return false;
      }
      if (_selectedCategory != 'All' && p.category != _selectedCategory) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        return p.title.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    final detailProduct = state.products.firstWhere(
      (p) => p.id == _selectedProductId,
      orElse: () => state.products.first,
    );
    final isFav = state.favouriteProductIds.contains(detailProduct.id);
    final isInBag = state.bagProductIds.contains(detailProduct.id);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.gutterLg,
          AppSpacing.pageMargin,
          AppSpacing.gutterXl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hair Care Products',
                        style: AppTypography.headlineLgMobile(),
                      ),
                      Text(
                        'Supportive care • Not medical treatments',
                        style: AppTypography.bodySm(),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () =>
                      setState(() => _onlyFavourites = !_onlyFavourites),
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _onlyFavourites
                          ? AppColors.primaryContainer
                          : AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _onlyFavourites
                            ? AppColors.primary
                            : AppColors.outlineVariant,
                      ),
                    ),
                    child: Icon(
                      _onlyFavourites
                          ? Icons.favorite
                          : Icons.favorite_border_rounded,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),

            // Search Bar
            TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              style: AppTypography.bodyMd(),
              decoration: InputDecoration(
                hintText: 'Search oils, shampoos, serums...',
                prefixIcon: const Icon(
                  Icons.search,
                  size: 20,
                  color: AppColors.onSurfaceVariant,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterMd,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  borderSide: const BorderSide(color: AppColors.outlineVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  borderSide: const BorderSide(color: AppColors.outlineVariant),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterMd),

            // Categories
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppSpacing.gutterXs),
                itemBuilder: (context, i) {
                  final cat = _categories[i];
                  final selected = cat == _selectedCategory;
                  return InkWell(
                    onTap: () => setState(() => _selectedCategory = cat),
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterMd,
                        vertical: AppSpacing.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.outlineVariant,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        cat,
                        style: AppTypography.labelSm(
                          color: selected
                              ? AppColors.onPrimary
                              : AppColors.onSurface,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.gutterMd),

            // Recommended Section
            Text(
              'Recommended for ${state.fullName}',
              style: AppTypography.titleMd(),
            ),
            const SizedBox(height: AppSpacing.gutterSm),
            if (filtered.isEmpty)
              Container(
                padding: const EdgeInsets.all(AppSpacing.gutterXl),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.search_off_rounded,
                      color: AppColors.onSurfaceVariant,
                      size: 32,
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(
                      'No matching products found.',
                      style: AppTypography.bodyMd(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              GridView.builder(
                itemCount: filtered.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.gutterSm,
                  crossAxisSpacing: AppSpacing.gutterSm,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, i) {
                  final p = filtered[i];
                  return Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterSm),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(
                        color: p.id == _selectedProductId
                            ? AppColors.primary
                            : AppColors.outlineVariant,
                        width: p.id == _selectedProductId ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        HairWiseImage(
                          imageUrl: p.imageUrl,
                          height: 112,
                          width: double.infinity,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(AppRadii.md),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.category.replaceAll('Hair ', ''),
                              style: AppTypography.labelSm(
                                color: AppColors.primary,
                              ),
                            ),
                            Text(
                              p.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.titleSm(),
                            ),
                            Text(
                              p.price,
                              style: AppTypography.monoSm(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () =>
                              setState(() => _selectedProductId = p.id),
                          borderRadius: BorderRadius.circular(AppRadii.md),
                          child: Container(
                            width: double.infinity,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.primaryContainer,
                              borderRadius: BorderRadius.circular(AppRadii.md),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'View Details',
                              style: AppTypography.labelSm(
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            const SizedBox(height: AppSpacing.gutterMd),

            // Product Detail Panel (Inline Toggle)
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detailProduct.brand,
                              style: AppTypography.labelSm(
                                color: AppColors.primary,
                              ),
                            ),
                            Text(
                              detailProduct.title,
                              style: AppTypography.titleMd(),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        detailProduct.price,
                        style: AppTypography.monoMd(color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Text(
                    detailProduct.description,
                    style: AppTypography.bodySm(),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            state.toggleBag(detailProduct.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isInBag
                                      ? 'Removed ${detailProduct.title} from bag'
                                      : 'Added ${detailProduct.title} to bag',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 44),
                            backgroundColor: isInBag
                                ? AppColors.primaryContainer
                                : AppColors.primary,
                            foregroundColor: isInBag
                                ? AppColors.onPrimaryContainer
                                : AppColors.onPrimary,
                          ),
                          child: Text(isInBag ? 'Added to Bag' : 'Add to Bag'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterXs),
                      InkWell(
                        onTap: () => state.toggleFavourite(detailProduct.id),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isFav
                                ? AppColors.primaryContainer
                                : AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadii.md),
                            border: Border.all(color: AppColors.outline),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            size: 20,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
