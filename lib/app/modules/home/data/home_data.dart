
import '../models/product.dart';

class HomeData {
  // Data buku terlaris
  static const List<Product> products = [
    Product(
      title: 'Atomic Habits',
      author: 'James Clear',
      image: 'https://images-na.ssl-images-amazon.com/images/I/81wgcld4wxL.jpg',
      price: 99000,
      originalPrice: 150000,
      discount: 34,
    ),
    Product(
      title: 'The Psychology of Money',
      author: 'Morgan Housel',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71g2ednj0JL.jpg',
      price: 85000,
      originalPrice: 120000,
      discount: 29,
    ),
    Product(
      title: 'Rich Dad Poor Dad',
      author: 'Robert T. Kiyosaki',
      image: 'https://images-na.ssl-images-amazon.com/images/I/81bsw6fnUiL.jpg',
      price: 75000,
    ),
    Product(
      title: 'Filosofi Teras',
      author: 'Henry Manampiring',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71w0b2v4vXL.jpg',
      price: 89000,
      originalPrice: 110000,
      discount: 19,
    ),
    Product(
      title: 'The 5 AM Club',
      author: 'Robin Sharma',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71zytzrg6lL.jpg',
      price: 95000,
      originalPrice: 135000,
      discount: 30,
    ),
    Product(
      title: 'Think and Grow Rich',
      author: 'Napoleon Hill',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71UypkUjStL.jpg',
      price: 82000,
      originalPrice: 115000,
      discount: 29,
    ),
  ];

  // Data buku Year End Sale
  static const List<Product> saleProducts = [
    Product(
      title: 'The Psychology of Money',
      author: 'Morgan Housel',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71g2ednj0JL.jpg',
      price: 65000,
      originalPrice: 120000,
      discount: 46,
    ),
    Product(
      title: 'Atomic Habits',
      author: 'James Clear',
      image: 'https://images-na.ssl-images-amazon.com/images/I/81wgcld4wxL.jpg',
      price: 79000,
      originalPrice: 150000,
      discount: 47,
    ),
    Product(
      title: 'Filosofi Teras',
      author: 'Henry Manampiring',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71w0b2v4vXL.jpg',
      price: 59000,
      originalPrice: 110000,
      discount: 46,
    ),
    Product(
      title: 'Rich Dad Poor Dad',
      author: 'Robert T. Kiyosaki',
      image: 'https://images-na.ssl-images-amazon.com/images/I/81bsw6fnUiL.jpg',
      price: 55000,
      originalPrice: 100000,
      discount: 45,
    ),
    Product(
      title: 'The 5 AM Club',
      author: 'Robin Sharma',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71zytzrg6lL.jpg',
      price: 69000,
      originalPrice: 120000,
      discount: 43,
    ),
    Product(
      title: 'Think and Grow Rich',
      author: 'Napoleon Hill',
      image: 'https://images-na.ssl-images-amazon.com/images/I/71UypkUjStL.jpg',
      price: 59000,
      originalPrice: 99000,
      discount: 40,
    ),
  ];


  // Data gambar pre-order
static const List<Map<String, String>> preorderProducts = [
  {
    'image': 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=700',
  },
  {
    'image': 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=700',
  },
  {
    'image': 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=700',
  },
  {
    'image': 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=700',
  },
  {
    'image': 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=700',
  },
  {
    'image': 'https://images.unsplash.com/photo-1513001900722-370f803f498d?w=700',
  },
];


  // Data kategori terlaris
  static const List<Map<String, String>> trendingCategories = [
    {
      'title': 'Komik Aksi & Petualangan',
      'image': 'https://images.unsplash.com/photo-1612036782180-6f0b6cd846fe?w=600',
    },
    {
      'title': 'Fiksi Romantis',
      'image': 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=600',
    },
    {
      'title': 'Fiksi Fantasi',
      'image': 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=600',
    },
    {
      'title': 'Fiksi Sejarah',
      'image': 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600',
    },
    {
      'title': 'Fiksi Misteri & Detektif',
      'image': 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=600',
    },
  ];
}
