import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:shop_mall_afrik/index.dart';

class Home extends StatefulWidget {
  /// Called when the cart icon is tapped. When null the full cart screen is
  /// pushed; the main shell passes a callback to switch to the cart tab.
  final VoidCallback? onOpenCart;

  const Home({super.key, this.onOpenCart});
  static const String id = AppRoutes.home;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _repo = ShopRepository.instance;
  final _searchCtrl = TextEditingController();
  final _bannerCtrl = PageController(viewportFraction: 0.93);
  late final Future<dynamic> _itemsFuture;

  String _selectedCategory = 'all';
  String _query = '';
  int _bannerIndex = 0;

  @override
  void initState() {
    super.initState();
    _itemsFuture = getItems();
    getCategory();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _bannerCtrl.dispose();
    super.dispose();
  }

  List<Product> get _visible {
    final base = _repo.productsFor(_selectedCategory);
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return base;
    return base
        .where((p) => (p.name ?? "").toLowerCase().contains(q))
        .toList(growable: false);
  }


  Category get _category {
    return ShopRepository.categories.firstWhere(
      (c) => c.id == _selectedCategory,
      orElse: () => ShopRepository.categories.first,
    );
  }

  Future<dynamic> getCategory() async {
    return ApiFetcher.instance.getCategories();
  }

  Future<dynamic> getItems() async {
    return ApiFetcher.instance.getItems();
  }

  void _selectCategory(String id) {
    if (id == _selectedCategory) return;
    setState(() => _selectedCategory = id);
  }

  void _openProduct(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(product: product),
      ),
    );
  }

  void _openCart() {
    if (widget.onOpenCart != null) {
      widget.onOpenCart!();
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // soft brand wash at the top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.primarySoft,
                      AppTheme.primarySoft.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _Header(
                  onCart: _openCart,
                  onSearchChanged: (v) => setState(() => _query = v),
                  searchCtrl: _searchCtrl,
                ),
                SizedBox(
                  height: 56,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                    scrollDirection: Axis.horizontal,
                    itemCount: ShopRepository.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = ShopRepository.categories[index];
                      return Center(
                        child: CategoryChip(
                          category: cat,
                          selected: cat.id == _selectedCategory,
                          onTap: () => _selectCategory(cat.id),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 380),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.04),
                          end: Offset.zero,
                        ).animate(anim),
                        child: child,
                      ),
                    ),
                    child: _buildScrollArea(ValueKey(_selectedCategory)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollArea(Key key) {
    final products = _visible;
    final categoryName = _category.name;

    return KeyedSubtree(
      key: key,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _BannerCarousel(
              controller: _bannerCtrl,
              currentIndex: _bannerIndex,
              onChanged: (i) => setState(() => _bannerIndex = i),
              onShopNow: () => _selectCategory('women'),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
              child: SectionHeader(
                title: products.isEmpty ? 'No results' : 'Fresh Picks',
                subtitle: products.isEmpty
                    ? "We couldn't find anything for \"$_query\""
                    : '$categoryName · ${products.length} item${products.length == 1 ? '' : 's'}',
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primarySoft,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    categoryName,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryDeep,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FutureBuilder<dynamic>(
              future: _itemsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (snapshot.hasError) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(
                      child: Text(
                        'Could not load items',
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          color: AppTheme.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }

                if (products.isEmpty) return const _EmptyState();

                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: MasonryGridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final p = products[index];
                      const ratios = [0.7, 0.78, 0.72, 0.68, 0.76, 0.71];
                      return ProductCard(
                        product: p,
                        imageAspectRatio: ratios[index % ratios.length],
                        onTap: () => _openProduct(p),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onCart;
  final ValueChanged<String> onSearchChanged;
  final TextEditingController searchCtrl;

  const _Header({
    required this.onCart,
    required this.onSearchChanged,
    required this.searchCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primary, AppTheme.primaryDeep],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryDark.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.storefront_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ShopMall',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        height: 1,
                        letterSpacing: -0.4,
                      ),
                    ),
                    Text(
                      'AFRIK',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryDark,
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),
              Consumer<CartBloc>(
                builder: (context, cart, _) => AppBadge(
                  icon: Icons.shopping_bag_outlined,
                  count: cart.totalItems,
                  onTap: onCart,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Good morning 👋',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Style that speaks Afrik',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.6,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 16,
                      color: AppTheme.primaryDark,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Accra',
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Search
          TextField(
            controller: searchCtrl,
            onChanged: onSearchChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: "Search 'dresses', 'sneakers'…",
              hintStyle: const TextStyle(
                fontFamily: AppTheme.fontFamily,
                color: AppTheme.textHint,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppTheme.textHint,
                size: 22,
              ),
              filled: true,
              fillColor: AppTheme.cardBg,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
              isDense: true,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: AppTheme.divider),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: AppTheme.primary,
                  width: 1.6,
                ),
              ),
            ),
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 14,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerCarousel extends StatelessWidget {
  final PageController controller;
  final int currentIndex;
  final ValueChanged<int> onChanged;
  final VoidCallback onShopNow;

  const _BannerCarousel({
    required this.controller,
    required this.currentIndex,
    required this.onChanged,
    required this.onShopNow,
  });

  static const _banners = [
    (
      title: 'MEGA SALE',
      message: 'Up to 40% off\nthe Afrik edit',
      cta: 'Shop Now',
      colors: [Color(0xFF31D492), Color(0xFF0A7A4E)],
      icon: Icons.local_fire_department_rounded,
    ),
    (
      title: 'FREE DELIVERY',
      message: 'On all orders\nover GH₵ 300',
      cta: 'Explore',
      colors: [Color(0xFFFFB020), Color(0xFFE8822F)],
      icon: Icons.local_shipping_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 156,
          child: PageView.builder(
            controller: controller,
            itemCount: _banners.length,
            onPageChanged: onChanged,
            itemBuilder: (context, index) {
              final b = _banners[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: _BannerCard(
                  banner: b,
                  onTap: onShopNow,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            final active = i == currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 20 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: active
                    ? AppTheme.primary
                    : AppTheme.primary.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerCard extends StatelessWidget {
  final ({String title, String message, String cta, List<Color> colors, IconData icon}) banner;
  final VoidCallback onTap;

  const _BannerCard({required this.banner, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: banner.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: banner.colors.first.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -18,
            top: -22,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            right: 34,
            bottom: -34,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          Positioned(
            right: 18,
            top: 26,
            child: Icon(banner.icon, color: Colors.white, size: 54),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    banner.title,
                    style: const TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.6,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  banner.message,
                  style: const TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.2,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      banner.cta,
                      style: const TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryDeep,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: AppTheme.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 40,
              color: AppTheme.primaryDark,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Nothing found yet',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different search or category',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontSize: 13.5,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
