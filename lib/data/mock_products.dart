import '../models/product.dart';

/// Hand-picked electronics catalog. Image seeds chosen to look decent
/// as product shots (dark/techy vibe from picsum).
final List<Product> mockProducts = [
  const Product(
    id: 'iphone-15-pro',
    name: 'iPhone 15 Pro Max',
    description:
        'Titanium design. A17 Pro chip with a 6-core GPU. '
        '48MP main camera with 5x optical zoom. Action button. '
        'The most powerful iPhone ever built.',
    price: 1199.99,
    imageUrl: 'https://picsum.photos/seed/phone15/600/600',
    category: 'Phones',
    rating: 4.8,
    reviewCount: 2847,
  ),
  const Product(
    id: 'galaxy-s24-ultra',
    name: 'Galaxy S24 Ultra',
    description:
        'Built with titanium and powered by Snapdragon 8 Gen 3. '
        '200MP camera, embedded S Pen, and Galaxy AI features '
        'that redefine what a phone can do.',
    price: 1299.99,
    imageUrl: 'https://picsum.photos/seed/galaxy24/600/600',
    category: 'Phones',
    rating: 4.7,
    reviewCount: 1923,
  ),
  const Product(
    id: 'pixel-8-pro',
    name: 'Google Pixel 8 Pro',
    description:
        'The best of Google — Tensor G3 chip, Pro-level camera '
        'with Magic Eraser, and seven years of OS updates. '
        'Pure Android at its finest.',
    price: 899,
    imageUrl: 'https://picsum.photos/seed/pixel8p/600/600',
    category: 'Phones',
    rating: 4.6,
    reviewCount: 1204,
  ),

  // -- Laptops --
  const Product(
    id: 'macbook-pro-16',
    name: 'MacBook Pro 16" M3 Max',
    description:
        'Up to 128GB unified memory. Liquid Retina XDR display '
        'with ProMotion. 22-hour battery. The laptop that replaced '
        'desktops for creative professionals.',
    price: 3499,
    imageUrl: 'https://picsum.photos/seed/macbkpro/600/600',
    category: 'Laptops',
    rating: 4.9,
    reviewCount: 3421,
  ),
  const Product(
    id: 'dell-xps-15',
    name: 'Dell XPS 15 (2024)',
    description:
        'Intel Core Ultra 9, OLED 3.5K display, and a chassis '
        'carved from a single block of aluminum. Thin, quiet, '
        'and absurdly powerful.',
    price: 2199,
    imageUrl: 'https://picsum.photos/seed/dellxps/600/600',
    category: 'Laptops',
    rating: 4.5,
    reviewCount: 876,
  ),
  const Product(
    id: 'thinkpad-x1',
    name: 'ThinkPad X1 Carbon Gen 12',
    description:
        'The legendary business ultrabook. 2.48 lbs, Intel vPro, '
        'a keyboard that puts everyone else to shame, and MIL-STD '
        'durability. Work anywhere.',
    price: 1849,
    imageUrl: 'https://picsum.photos/seed/thinkx1/600/600',
    category: 'Laptops',
    rating: 4.6,
    reviewCount: 1532,
  ),

  // -- Audio --
  const Product(
    id: 'airpods-max',
    name: 'AirPods Max',
    description:
        'Computational audio meets high-fidelity sound. Active Noise '
        'Cancellation, Spatial Audio with head tracking, and a '
        'stainless steel headband built to last decades.',
    price: 549,
    imageUrl: 'https://picsum.photos/seed/airmax2/600/600',
    category: 'Audio',
    rating: 4.4,
    reviewCount: 4210,
  ),
  const Product(
    id: 'sony-wh1000xm5',
    name: 'Sony WH-1000XM5',
    description:
        'Industry-leading noise cancellation with dual processors. '
        '30-hour battery, multipoint Bluetooth, and feather-light '
        'comfort at just 250g.',
    price: 348,
    imageUrl: 'https://picsum.photos/seed/sonywh5/600/600',
    category: 'Audio',
    rating: 4.7,
    reviewCount: 5698,
  ),
  const Product(
    id: 'bose-qc-ultra',
    name: 'Bose QuietComfort Ultra Earbuds',
    description:
        'Immersive Audio with spatial sound. CustomTune adjusts ANC '
        'to your ear shape in real time. Six hours per charge — '
        'twenty-four with the case.',
    price: 299,
    imageUrl: 'https://picsum.photos/seed/boseqc/600/600',
    category: 'Audio',
    rating: 4.5,
    reviewCount: 2087,
  ),

  // -- Accessories --
  const Product(
    id: 'apple-watch-ultra',
    name: 'Apple Watch Ultra 2',
    description:
        '49mm titanium case, 3000-nit display, precision dual-frequency '
        'GPS. Depth gauge, siren, and 36-hour battery make this the '
        'watch for explorers.',
    price: 799,
    imageUrl: 'https://picsum.photos/seed/awultra/600/600',
    category: 'Accessories',
    rating: 4.8,
    reviewCount: 1876,
  ),
  const Product(
    id: 'logitech-mx-master',
    name: 'Logitech MX Master 3S',
    description:
        'Quiet clicks, 8K DPI tracking on any surface (even glass), '
        'and MagSpeed scroll that goes from ratchet to frictionless. '
        'The endgame productivity mouse.',
    price: 99.99,
    imageUrl: 'https://picsum.photos/seed/mxmstr/600/600',
    category: 'Accessories',
    rating: 4.7,
    reviewCount: 8923,
  ),
  const Product(
    id: 'samsung-t7-shield',
    name: 'Samsung T7 Shield 2TB',
    description:
        'Portable SSD with IP65 dust and water resistance. '
        'Reads at 1,050 MB/s over USB 3.2. Rubberized shell '
        'survives 3-meter drops.',
    price: 159.99,
    imageUrl: 'https://picsum.photos/seed/samssd/600/600',
    category: 'Accessories',
    rating: 4.6,
    reviewCount: 3344,
  ),
];
