import 'package:material_ui/material_ui.dart';

import '../models/hairwise_models.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class ProductsDiscoveryScreen extends StatefulWidget {
  const ProductsDiscoveryScreen({super.key});

  @override
  State<ProductsDiscoveryScreen> createState() =>
      _ProductsDiscoveryScreenState();
}

class _ProductsDiscoveryScreenState extends State<ProductsDiscoveryScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _favoritesOnly = false;
  int _selectedProductId = 1;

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
      if (_favoritesOnly && !p.isFavorite) return false;
      if (_selectedCategory != 'All' && p.category != _selectedCategory) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.toLowerCase();
        return p.name.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    final HairProduct selectedProduct = state.products.firstWhere(
      (p) => p.id == _selectedProductId,
      orElse: () => state.products.first,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterLg,
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hair Care Products',
                      style: HairWiseTypography.headlineLgMobile),
                  Text(
                    'Supportive care • Not medical treatments',
                    style: HairWiseTypography.bodySm,
                  ),
                ],
              ),
              InkWell(
                onTap: () => setState(() => _favoritesOnly = !_favoritesOnly),
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _favoritesOnly
                        ? HairWiseColors.primaryContainer
                        : HairWiseColors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: HairWiseColors.outlineVariant),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    _favoritesOnly ? Icons.favorite : Icons.favorite_border,
                    size: 20,
                    color: HairWiseColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),

          // SEARCH BAR
          TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Search oils, shampoos, serums...',
              prefixIcon: const Icon(Icons.search, size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
                borderSide:
                    const BorderSide(color: HairWiseColors.outlineVariant),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
                borderSide:
                    const BorderSide(color: HairWiseColors.outlineVariant),
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),

          // CATEGORIES
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: HairWiseSpacing.gutterXs),
              itemBuilder: (context, idx) {
                final cat = _categories[idx];
                final active = cat == _selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HairWiseSpacing.gutterMd,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active
                          ? HairWiseColors.primary
                          : HairWiseColors.surface,
                      borderRadius: BorderRadius.circular(HairWiseRadii.full),
                      border: active
                          ? null
                          : Border.all(color: HairWiseColors.outlineVariant),
                    ),
                    child: Text(
                      cat,
                      style: HairWiseTypography.labelSm.copyWith(
                        color: active
                            ? HairWiseColors.onPrimary
                            : HairWiseColors.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),

          Text(
            'Recommended for ${state.profile.fullName}',
            style: HairWiseTypography.titleMd,
          ),
          const SizedBox(height: HairWiseSpacing.gutterSm),

          if (filtered.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
                child: Center(
                  child: Text(
                    'No matching products found.',
                    style: HairWiseTypography.bodyMd,
                  ),
                ),
              ),
            )
          else
            GridView.builder(
              itemCount: filtered.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: HairWiseSpacing.gutterSm,
                crossAxisSpacing: HairWiseSpacing.gutterSm,
                childAspectRatio: 0.68,
              ),
              itemBuilder: (context, idx) {
                final product = filtered[idx];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(HairWiseSpacing.gutterSm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        HairWiseNetworkImage(
                          url: product.imageUrl,
                          height: 112,
                          width: double.infinity,
                          borderRadius: HairWiseRadii.md,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.category,
                              style: HairWiseTypography.labelSm.copyWith(
                                color: HairWiseColors.primary,
                              ),
                            ),
                            Text(
                              product.name,
                              style: HairWiseTypography.titleSm,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '₹${product.priceInr}',
                              style: HairWiseTypography.monoSm.copyWith(
                                color: HairWiseColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () =>
                                setState(() => _selectedProductId = product.id),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: HairWiseColors.primaryContainer,
                              foregroundColor:
                                  HairWiseColors.onPrimaryContainer,
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              textStyle: HairWiseTypography.labelSm,
                            ),
                            child: const Text('View Details'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          const SizedBox(height: HairWiseSpacing.gutterMd),

          // INLINE PRODUCT DETAIL PANEL
          Container(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            decoration: BoxDecoration(
              color: HairWiseColors.surface,
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
              border: Border.all(color: HairWiseColors.primary, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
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
                            selectedProduct.brand,
                            style: HairWiseTypography.labelSm.copyWith(
                              color: HairWiseColors.primary,
                            ),
                          ),
                          Text(
                            selectedProduct.name,
                            style: HairWiseTypography.titleMd,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹${selectedProduct.priceInr}',
                      style: HairWiseTypography.monoMd.copyWith(
                        color: HairWiseColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                Text(
                  selectedProduct.description,
                  style: HairWiseTypography.bodySm,
                ),
                const SizedBox(height: HairWiseSpacing.gutterSm),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () {
                            state.addToBag();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${selectedProduct.name} added to bag (${state.bagCount}).',
                                ),
                              ),
                            );
                          },
                          child: const Text('Add to Bag'),
                        ),
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterXs),
                    InkWell(
                      onTap: () => state.toggleFavorite(selectedProduct.id),
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(HairWiseRadii.md),
                          border: Border.all(color: HairWiseColors.outline),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          selectedProduct.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color: HairWiseColors.primary,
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
    );
  }
}
