import 'package:shop_mall_afrik/index.dart';

/// In-memory catalog powering the storefront.
///
/// Swap this for remote data later by exposing the same `categories`
/// and `productsFor(categoryId)` contract through an API layer.
class ShopRepository {
  ShopRepository._();

  static final ShopRepository instance = ShopRepository._();

  static String img(String path, {int w = 700, int h = 900}) =>
      'https://images.unsplash.com/$path?auto=format&fit=crop&w=$w&h=$h&q=80';

  static const List<Category> categories = [
    Category(id: 'all', name: 'All', icon: "", image: ""),
    Category(id: 'women', name: 'Women', icon: "", image: ""),
    Category(id: 'men', name: 'Men', icon: "", image: ""),
    Category(id: 'kids', name: 'Kids', icon: "", image: ""),
    Category(id: 'shoes', name: 'Shoes', icon: "", image: ""),
    Category(id: 'bags', name: 'Bags', icon: "", image: ""),
    Category(id: 'beauty', name: 'Beauty', icon: "", image: ""),
    Category(id: 'jewelry', name: 'Jewelry', icon: "", image: ""),
    Category(id: 'electronics', name: 'Electronics', icon: "", image: ""),
    Category(id: 'home', name: 'Home', icon: "", image: ""),
    Category(id: 'sports', name: 'Sports', icon: "", image: ""),
  ];

  static final List<Product> _products = [
    // ---------------- Women ----------------
    Product(
      id: 'w1',
      name: 'Aurelia Floral Midi Dress',
      category: 'women',
      price: 189,
      oldPrice: 260,
      rating: 4.8,
      ratingCount: 328,
      sold: 4210,
      imageUrl: img('photo-1509631179647-0177331693ae'),
      gallery: [
        img('photo-1509631179647-0177331693ae'),
        img('photo-1515372039744-b8f02a3ae446'),
        img('photo-1496747611176-843222e1e57c'),
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['#F2C6B6', '#0D1F16', '#7A4B32'],
      badge: 'Hot',
      deliveryDays: 2,
      description:
          'A breezy floral midi that moves with you. Cut from lightweight viscose '
          'with a flattering tie waist, soft flutter sleeves and a full, feminine '
          'skirt — the effortless warm-weather dress your wardrobe has been waiting for.',
    ),
    Product(
      id: 'w2',
      name: 'Linen Wrap Blouse',
      category: 'women',
      price: 129,
      oldPrice: 180,
      rating: 4.6,
      ratingCount: 214,
      sold: 1870,
      imageUrl: img('photo-1515372039744-b8f02a3ae446'),
      gallery: [
        img('photo-1515372039744-b8f02a3ae446'),
        img('photo-1509631179647-0177331693ae'),
        img('photo-1496747611176-843222e1e57c'),
      ],
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['#F7F3EA', '#0D1F16', '#C9A37E'],
      badge: 'New',
      deliveryDays: 3,
      description:
          'Breathable stonewashed linen in a relaxed wrap silhouette. Double-layered '
          'front panels give you coverage without bulk, while the self-tie belt lets '
          'you cinch the fit just the way you like it.',
    ),
    Product(
      id: 'w3',
      name: 'Pleated A-Line Skirt',
      category: 'women',
      price: 149,
      oldPrice: 210,
      rating: 4.7,
      ratingCount: 189,
      sold: 2540,
      imageUrl: img('photo-1496747611176-843222e1e57c'),
      gallery: [
        img('photo-1496747611176-843222e1e57c'),
        img('photo-1509631179647-0177331693ae'),
        img('photo-1515372039744-b8f02a3ae446'),
      ],
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['#0D1F16', '#B8B0A3', '#8C4A3E'],
      deliveryDays: 3,
      description:
          'Crisp knife pleats in a fluid A-line that flatters every body. The high '
          'rise and hidden back zip keep the line clean, from desk to dinner with a '
          'simple change of top.',
    ),
    Product(
      id: 'w4',
      name: 'Ribbed Bodycon Dress',
      category: 'women',
      price: 175,
      oldPrice: 250,
      rating: 4.5,
      ratingCount: 96,
      sold: 1480,
      imageUrl: img('photo-1543087903-1ac2ec7aa8c5'),
      gallery: [
        img('photo-1543087903-1ac2ec7aa8c5'),
        img('photo-1515372039744-b8f02a3ae446'),
        img('photo-1509631179647-0177331693ae'),
      ],
      sizes: ['XS', 'S', 'M', 'L'],
      colors: ['#0D1F16', '#5C3A2E', '#1F3A5F'],
      badge: 'New',
      deliveryDays: 2,
      description:
          'Sculpting ribbed knit that hugs in all the right places. Soft, stretchy '
          'and supportive, with a square neckline and subtle ruching at the waist '
          'for a polished evening look.',
    ),

    // ---------------- Men ----------------
    Product(
      id: 'm1',
      name: 'Oversized Cotton Tee',
      category: 'men',
      price: 79,
      oldPrice: 110,
      rating: 4.4,
      ratingCount: 512,
      sold: 6120,
      imageUrl: img('photo-1521572163474-6864f9cf17ab'),
      gallery: [
        img('photo-1521572163474-6864f9cf17ab'),
        img('photo-1602293589930-45aad59ba3ab'),
        img('photo-1624378439575-d8705ad7ae80'),
      ],
      sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      colors: ['#FFFFFF', '#0D1F16', '#7A7F84'],
      badge: 'Bestseller',
      deliveryDays: 2,
      description:
          '240gsm combed cotton with a relaxed, dropped-shoulder fit. Pre-shrunk, '
          'heavyweight and soft against the skin — the everyday tee upgraded.',
    ),
    Product(
      id: 'm2',
      name: 'Classic Oxford Shirt',
      category: 'men',
      price: 139,
      oldPrice: 190,
      rating: 4.7,
      ratingCount: 178,
      sold: 2210,
      imageUrl: img('photo-1602293589930-45aad59ba3ab'),
      gallery: [
        img('photo-1602293589930-45aad59ba3ab'),
        img('photo-1521572163474-6864f9cf17ab'),
        img('photo-1551028719-00167b16eac5'),
      ],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['#FFFFFF', '#B8C4C9', '#0D1F16'],
      deliveryDays: 3,
      description:
          'A wardrobe staple in breathable cotton oxford. Tailored through the body '
          'with a button-down collar, it dresses up under a blazer or down with '
          'rolled sleeves and chinos.',
    ),
    Product(
      id: 'm3',
      name: 'Slim-Fit Chino Pants',
      category: 'men',
      price: 159,
      oldPrice: 220,
      rating: 4.6,
      ratingCount: 145,
      sold: 1980,
      imageUrl: img('photo-1624378439575-d8705ad7ae80'),
      gallery: [
        img('photo-1624378439575-d8705ad7ae80'),
        img('photo-1602293589930-45aad59ba3ab'),
        img('photo-1551028719-00167b16eac5'),
      ],
      sizes: ['28', '30', '32', '34', '36'],
      colors: ['#A8A29A', '#0D1F16', '#5C6B76'],
      deliveryDays: 3,
      description:
          'Four-way stretch twill chinos with a slim, tapered cut. Wrinkle-resistant '
          'fabric keeps you sharp from morning meetings to evening plans.',
    ),
    Product(
      id: 'm4',
      name: 'Quilted Bomber Jacket',
      category: 'men',
      price: 320,
      oldPrice: 450,
      rating: 4.8,
      ratingCount: 88,
      sold: 970,
      imageUrl: img('photo-1551028719-00167b16eac5'),
      gallery: [
        img('photo-1551028719-00167b16eac5'),
        img('photo-1602293589930-45aad59ba3ab'),
        img('photo-1521572163474-6864f9cf17ab'),
      ],
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['#2A3440', '#5C3A2E', '#0D1F16'],
      badge: 'Trending',
      deliveryDays: 4,
      description:
          'Lightweight quilted shell with a soft matte finish and ribbed trims. '
          'Insulated without the bulk — the perfect layer for transitional '
          'weather in the city.',
    ),

    // ---------------- Kids ----------------
    Product(
      id: 'k1',
      name: 'Gradient Kids Hoodie',
      category: 'kids',
      price: 89,
      oldPrice: 120,
      rating: 4.5,
      ratingCount: 203,
      sold: 3110,
      imageUrl: img('photo-1503342217505-b0a15ec3261c'),
      gallery: [
        img('photo-1503342217505-b0a15ec3261c'),
        img('photo-1562157873-818bc0726f68'),
        img('photo-1441986300917-64674bd600d8'),
      ],
      sizes: ['2-3Y', '4-5Y', '6-7Y', '8-9Y', '10-11Y'],
      colors: ['#31D492', '#FF7A59', '#4A6CF7'],
      deliveryDays: 3,
      description:
          'Super-soft brushed fleece hoodie with a bold colour gradient kids will '
          'love. Machine washable, durable and roomy enough for all-day play.',
    ),
    Product(
      id: 'k2',
      name: 'Everyday Kids Tee (2-Pack)',
      category: 'kids',
      price: 59,
      oldPrice: 80,
      rating: 4.4,
      ratingCount: 267,
      sold: 4020,
      imageUrl: img('photo-1562157873-818bc0726f68'),
      gallery: [
        img('photo-1562157873-818bc0726f68'),
        img('photo-1441986300917-64674bd600d8'),
        img('photo-1503342217505-b0a15ec3261c'),
      ],
      sizes: ['2-3Y', '4-5Y', '6-7Y', '8-9Y'],
      colors: ['#FFFFFF', '#31D492', '#FF7A59'],
      deliveryDays: 2,
      description:
          'A two-pack of everyday tees in breathable combed cotton. Reinforced '
          'seams survive the playground, and the colours stay vibrant wash after wash.',
    ),

    // ---------------- Shoes ----------------
    Product(
      id: 's1',
      name: 'Racer Air Sneakers',
      category: 'shoes',
      price: 320,
      oldPrice: 430,
      rating: 4.8,
      ratingCount: 214,
      sold: 3350,
      imageUrl: img('photo-1542291026-7eec264c27ff'),
      gallery: [
        img('photo-1542291026-7eec264c27ff'),
        img('photo-1560769629-975ec94e6a86'),
        img('photo-1600185365483-26d7a4cc7519'),
      ],
      sizes: ['38', '39', '40', '41', '42', '43'],
      colors: ['#D93B2F', '#FFFFFF', '#0D1F16'],
      badge: 'Bestseller',
      deliveryDays: 2,
      description:
          'Featherlight knit uppers with a responsive cushioned sole. Engineered '
          'breathability and all-day comfort — built for pace, styled for everywhere.',
    ),
    Product(
      id: 's2',
      name: 'Cloudknit Sneakers',
      category: 'shoes',
      price: 280,
      oldPrice: 370,
      rating: 4.7,
      ratingCount: 176,
      sold: 2890,
      imageUrl: img('photo-1560769629-975ec94e6a86'),
      gallery: [
        img('photo-1560769629-975ec94e6a86'),
        img('photo-1542291026-7eec264c27ff'),
        img('photo-1549298916-b41d501d3772'),
      ],
      sizes: ['38', '39', '40', '41', '42'],
      colors: ['#FFFFFF', '#31D492', '#0D1F16'],
      deliveryDays: 3,
      description:
          'Cloud-soft sock-like fit with zero break-in. The flexible knit hugs your '
          'foot while the grippy outsole keeps you steady on any surface.',
    ),
    Product(
      id: 's3',
      name: 'Streetcourt Low-Tops',
      category: 'shoes',
      price: 260,
      oldPrice: 350,
      rating: 4.6,
      ratingCount: 148,
      sold: 2270,
      imageUrl: img('photo-1600185365483-26d7a4cc7519'),
      gallery: [
        img('photo-1600185365483-26d7a4cc7519'),
        img('photo-1542291026-7eec264c27ff'),
        img('photo-1560769629-975ec94e6a86'),
      ],
      sizes: ['39', '40', '41', '42', '43'],
      colors: ['#3D4450', '#FFFFFF', '#C9A37E'],
      deliveryDays: 3,
      description:
          'Clean suede and canvas construction with a cupsole that grips pavement. '
          'A timeless low-top profile that goes with literally everything.',
    ),
    Product(
      id: 's4',
      name: 'Trench Chelsea Boots',
      category: 'shoes',
      price: 390,
      oldPrice: 520,
      rating: 4.7,
      ratingCount: 89,
      sold: 1340,
      imageUrl: img('photo-1525966222134-fcfa99b8ae77'),
      gallery: [
        img('photo-1525966222134-fcfa99b8ae77'),
        img('photo-1542291026-7eec264c27ff'),
        img('photo-1549298916-b41d501d3772'),
      ],
      sizes: ['39', '40', '41', '42', '43', '44'],
      colors: ['#5C3A2E', '#0D1F16'],
      badge: 'Premium',
      deliveryDays: 4,
      description:
          'Full-grain leather Chelsea boots with elastic side panels and a stacked '
          'heel. Dressy enough for the office, rugged enough for the weekend.',
    ),

    // ---------------- Bags ----------------
    Product(
      id: 'b1',
      name: 'Tan Leather Tote',
      category: 'bags',
      price: 340,
      oldPrice: 480,
      rating: 4.9,
      ratingCount: 121,
      sold: 1560,
      imageUrl: img('photo-1548036328-c9fa89d128fa'),
      gallery: [
        img('photo-1548036328-c9fa89d128fa'),
        img('photo-1584917865442-de89df76afd3'),
        img('photo-1591561954557-26941169b49e'),
      ],
      sizes: [],
      colors: ['#8A6B4A', '#0D1F16'],
      badge: 'Premium',
      deliveryDays: 4,
      description:
          'Genuine vegetable-tanned leather that ages beautifully. Roomy enough for '
          'a laptop and everything else, with a magnetic closure and interior zip pocket.',
    ),
    Product(
      id: 'b2',
      name: 'Mini Quilted Handbag',
      category: 'bags',
      price: 290,
      oldPrice: 400,
      rating: 4.6,
      ratingCount: 167,
      sold: 2310,
      imageUrl: img('photo-1584917865442-de89df76afd3'),
      gallery: [
        img('photo-1584917865442-de89df76afd3'),
        img('photo-1548036328-c9fa89d128fa'),
        img('photo-1591561954557-26941169b49e'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#5C3A2E', '#8A6B4A'],
      deliveryDays: 3,
      description:
          'Quilted vegan leather with a polished gold-tone chain. Compact but '
          'surprisingly roomy — fits the essentials plus your lipstick.',
    ),
    Product(
      id: 'b3',
      name: 'Structured Shoulder Bag',
      category: 'bags',
      price: 310,
      oldPrice: 430,
      rating: 4.7,
      ratingCount: 98,
      sold: 1290,
      imageUrl: img('photo-1591561954557-26941169b49e'),
      gallery: [
        img('photo-1591561954557-26941169b49e'),
        img('photo-1584917865442-de89df76afd3'),
        img('photo-1548036328-c9fa89d128fa'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#B8B0A3', '#8A6B4A'],
      deliveryDays: 3,
      description:
          'A structured silhouette that holds its shape and your essentials. The '
          'detachable strap lets you carry it by hand or across the body.',
    ),

    // ---------------- Beauty ----------------
    Product(
      id: 'be1',
      name: 'Velvet Matte Lip Kit',
      category: 'beauty',
      price: 89,
      oldPrice: 120,
      rating: 4.8,
      ratingCount: 431,
      sold: 6930,
      imageUrl: img('photo-1596462502278-27bfdc403348'),
      gallery: [
        img('photo-1596462502278-27bfdc403348'),
        img('photo-1487412720507-e7ab37603c6f'),
        img('photo-1541643600914-78b084683601'),
      ],
      sizes: [],
      colors: ['#B0403C', '#8C1F26', '#6B2533'],
      badge: 'Bestseller',
      deliveryDays: 2,
      description:
          'Velvety matte lipstick with one-swipe, long-wearing colour that never '
          'dries the lips. Enriched with shea butter and vitamin E for a smooth, '
          'comfortable finish.',
    ),
    Product(
      id: 'be2',
      name: 'Glow Dewy Palette',
      category: 'beauty',
      price: 129,
      oldPrice: 170,
      rating: 4.7,
      ratingCount: 289,
      sold: 4120,
      imageUrl: img('photo-1487412720507-e7ab37603c6f'),
      gallery: [
        img('photo-1487412720507-e7ab37603c6f'),
        img('photo-1596462502278-27bfdc403348'),
        img('photo-1541643600914-78b084683601'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#7A4B32'],
      deliveryDays: 3,
      description:
          'Eight silky shades that blend like a dream for a lit-from-within glow. '
          'Pigmented enough for a full beat, buildable enough for a no-makeup look.',
    ),
    Product(
      id: 'be3',
      name: 'Noir Eau de Parfum',
      category: 'beauty',
      price: 240,
      oldPrice: 320,
      rating: 4.9,
      ratingCount: 156,
      sold: 2040,
      imageUrl: img('photo-1541643600914-78b084683601'),
      gallery: [
        img('photo-1541643600914-78b084683601'),
        img('photo-1596462502278-27bfdc403348'),
        img('photo-1487412720507-e7ab37603c6f'),
      ],
      sizes: [],
      colors: [],
      badge: 'Luxury',
      deliveryDays: 3,
      description:
          'An intoxicating blend of amber, black pepper and warm oud. Long-lasting '
          'and unmistakable — a signature scent that lingers on the skin all night.',
    ),

    // ---------------- Jewelry ----------------
    Product(
      id: 'j1',
      name: 'Solitaire Rose Ring',
      category: 'jewelry',
      price: 189,
      oldPrice: 260,
      rating: 4.8,
      ratingCount: 132,
      sold: 1720,
      imageUrl: img('photo-1515562141207-7a88fb7ce338'),
      gallery: [
        img('photo-1515562141207-7a88fb7ce338'),
        img('photo-1535632066927-ab7c9ab60908'),
        img('photo-1523275335684-37898b6baf30'),
      ],
      sizes: ['5', '6', '7', '8'],
      colors: ['#C0B9A8', '#0D1F16'],
      deliveryDays: 4,
      description:
          'A brilliant-cut cubic zirconia on a rose gold band that catches the '
          'light from every angle. Hypoallergenic and tarnish-resistant for '
          'everyday sparkle.',
    ),
    Product(
      id: 'j2',
      name: 'Layered Gold Necklace',
      category: 'jewelry',
      price: 149,
      oldPrice: 210,
      rating: 4.6,
      ratingCount: 178,
      sold: 2390,
      imageUrl: img('photo-1535632066927-ab7c9ab60908'),
      gallery: [
        img('photo-1535632066927-ab7c9ab60908'),
        img('photo-1515562141207-7a88fb7ce338'),
        img('photo-1523275335684-37898b6baf30'),
      ],
      sizes: [],
      colors: ['#C9A37E', '#B8B0A3'],
      deliveryDays: 4,
      description:
          'Two delicate 18k gold-plated chains designed to layer effortlessly. '
          'Lightweight, waterproof and the fastest way to make any outfit look '
          'intentional.',
    ),
    Product(
      id: 'j3',
      name: 'Minimal Chrono Watch',
      category: 'jewelry',
      price: 420,
      oldPrice: 560,
      rating: 4.8,
      ratingCount: 143,
      sold: 1980,
      imageUrl: img('photo-1523275335684-37898b6baf30'),
      gallery: [
        img('photo-1523275335684-37898b6baf30'),
        img('photo-1524592094714-0f0654e20314'),
        img('photo-1512207736895-272e0e1b2b78'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#B8B0A3'],
      badge: 'Trending',
      deliveryDays: 4,
      description:
          'A clean, architectural dial in a brushed stainless case. Japanese quartz '
          'movement keeps it accurate, while the minimalist face keeps it timeless.',
    ),

    // ---------------- Electronics ----------------
    Product(
      id: 'e1',
      name: 'Studio Wireless Headphones',
      category: 'electronics',
      price: 480,
      oldPrice: 620,
      rating: 4.9,
      ratingCount: 276,
      sold: 4210,
      imageUrl: img('photo-1505740420928-5e560c06d30e'),
      gallery: [
        img('photo-1505740420928-5e560c06d30e'),
        img('photo-1523275335684-37898b6baf30'),
        img('photo-1524592094714-0f0654e20314'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#F7F3EA'],
      badge: 'Bestseller',
      deliveryDays: 2,
      description:
          'Active noise cancelling, 40-hour battery and plush memory-foam cups. '
          'Deep bass, clear mids and a transparency mode for when the world calls.',
    ),
    Product(
      id: 'e2',
      name: 'UltraBook 14" Laptop',
      category: 'electronics',
      price: 1450,
      oldPrice: 1700,
      rating: 4.8,
      ratingCount: 96,
      sold: 980,
      imageUrl: img('photo-1593642632823-8f785ba67e45'),
      gallery: [
        img('photo-1593642632823-8f785ba67e45'),
        img('photo-1505740420928-5e560c06d30e'),
        img('photo-1523275335684-37898b6baf30'),
      ],
      sizes: [],
      colors: ['#3D4450', '#B8B0A3'],
      deliveryDays: 3,
      description:
          'A feather-light 14" UltraBook with all-day battery, a vivid edge-to-edge '
          'display and whisper-quiet performance for work and play on the move.',
    ),
    Product(
      id: 'e3',
      name: 'Slim Smart Watch',
      category: 'electronics',
      price: 390,
      oldPrice: 500,
      rating: 4.6,
      ratingCount: 312,
      sold: 4860,
      imageUrl: img('photo-1524592094714-0f0654e20314'),
      gallery: [
        img('photo-1524592094714-0f0654e20314'),
        img('photo-1523275335684-37898b6baf30'),
        img('photo-1505740420928-5e560c06d30e'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#3D4450', '#8A6B4A'],
      deliveryDays: 2,
      description:
          'Heart-rate, sleep and workout tracking in a slim 9.9mm case. Bright '
          'AMOLED display, 10-day battery and notifications that keep up with you.',
    ),

    // ---------------- Home ----------------
    Product(
      id: 'h1',
      name: 'Cloud Comfort Throw Pillow',
      category: 'home',
      price: 69,
      oldPrice: 95,
      rating: 4.5,
      ratingCount: 187,
      sold: 2650,
      imageUrl: img('photo-1584100936595-c0654b55a2e2'),
      gallery: [
        img('photo-1584100936595-c0654b55a2e2'),
        img('photo-1505691938895-1758d7feb511'),
        img('photo-1567016432779-094069958ea5'),
      ],
      sizes: [],
      colors: ['#F2C6B6', '#E8E2D5', '#7A4B32'],
      deliveryDays: 3,
      description:
          'Plush, overstuffed cushions in a soft woven cover that lifts any sofa. '
          'Zipper cover is removable and washable — cozy that works as hard as you do.',
    ),
    Product(
      id: 'h2',
      name: 'Sculpted Ceramic Vase',
      category: 'home',
      price: 119,
      oldPrice: 160,
      rating: 4.6,
      ratingCount: 98,
      sold: 1430,
      imageUrl: img('photo-1578500494198-246f612d3b3d'),
      gallery: [
        img('photo-1578500494198-246f612d3b3d'),
        img('photo-1584100936595-c0654b55a2e2'),
        img('photo-1567016432779-094069958ea5'),
      ],
      sizes: [],
      colors: ['#B8B0A3', '#8A6B4A', '#0D1F16'],
      deliveryDays: 4,
      description:
          'A hand-finished ceramic vase with organic sculptural lines. Statement '
          'enough on its own, stunning with a few stems of greenery.',
    ),

    // ---------------- Sports ----------------
    Product(
      id: 'sp1',
      name: 'Pro-Grip Yoga Mat',
      category: 'sports',
      price: 149,
      oldPrice: 200,
      rating: 4.7,
      ratingCount: 223,
      sold: 3310,
      imageUrl: img('photo-1571019613454-1cb2f99b2d8b'),
      gallery: [
        img('photo-1571019613454-1cb2f99b2d8b'),
        img('photo-1517836357463-d25dfeac3438'),
        img('photo-1571902943202-507ec2618e8f'),
      ],
      sizes: [],
      colors: ['#31D492', '#4A6CF7', '#7A4B32'],
      deliveryDays: 3,
      description:
          '6mm of dual-layer cushioning with a non-slip textured top. The ideal '
          'balance of grip and comfort for sweaty flows and long holds.',
    ),
    Product(
      id: 'sp2',
      name: 'Adjustable Kettlebell',
      category: 'sports',
      price: 260,
      oldPrice: 340,
      rating: 4.6,
      ratingCount: 154,
      sold: 2210,
      imageUrl: img('photo-1517836357463-d25dfeac3438'),
      gallery: [
        img('photo-1517836357463-d25dfeac3438'),
        img('photo-1571019613454-1cb2f99b2d8b'),
        img('photo-1571902943202-507ec2618e8f'),
      ],
      sizes: [],
      colors: ['#0D1F16', '#5C3A2E'],
      deliveryDays: 4,
      description:
          'One kettlebell, six weights. Dial from 4kg to 24kg in seconds with a '
          'locking pin — a full home gym that takes up less space than a dumbbell.',
    ),
  ];

  List<Product> get products => List.unmodifiable(itemBloc.items);

  /// Products matching a category id (`all` returns everything).
  List<Product> productsFor(String categoryId) {
    if (categoryId == 'all') return products;
    return _products
        .where((p) => p.category == categoryId)
        .toList(growable: false);
  }

  Product? productById(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }
}
