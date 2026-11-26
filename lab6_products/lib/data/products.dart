import '../models/product.dart';

/// Sample in-memory product data (no API, no database).
const List<Product> sampleProducts = <Product>[
  Product(
    id: 'P-001',
    title: 'Wireless Mouse',
    description: 'Comfortable wireless mouse for daily work.',
    rating: 4.5,
    price: 599,
  ),
  Product(
    id: 'P-002',
    title: 'Notebook Set',
    description: 'A set of ruled notebooks for notes and class lectures.',
    rating: 4.2,
    price: 120,
  ),
  Product(
    id: 'P-003',
    title: 'Desk Lamp',
    description: 'Adjustable LED desk lamp for late-night studying.',
    rating: 4.7,
    price: 850,
  ),
];