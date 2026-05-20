import '../models/product_model.dart';

class DummyData {
  static final List<String> categories = [
    'Fruits', 'Vegetables', 'Dairy', 'Snacks', 'Beverages', 'Bakery', 'Staples'
  ];

  static final List<ProductModel> popularProducts = [
    ProductModel(
      id: '1',
      name: 'Fresh Apples',
      price: 4.99,
      discount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6fac6?auto=format&fit=crop&w=300&q=80',
      category: 'Fruits',
    ),
    ProductModel(
      id: '2',
      name: 'Organic Bananas',
      price: 2.99,
      discount: 5,
      imageUrl: 'https://images.unsplash.com/photo-1603833665858-e61d17a86224?auto=format&fit=crop&w=300&q=80',
      category: 'Fruits',
    ),
    ProductModel(
      id: '3',
      name: 'Whole Milk',
      price: 3.49,
      discount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1550583724-b2692b85b150?auto=format&fit=crop&w=300&q=80',
      category: 'Dairy',
    ),
    ProductModel(
      id: '4',
      name: 'Carrots',
      price: 1.99,
      discount: 15,
      imageUrl: 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?auto=format&fit=crop&w=300&q=80',
      category: 'Vegetables',
    ),
    ProductModel(
      id: '5',
      name: 'Aashirvaad Whole Wheat Atta 5kg',
      price: 5.50,
      discount: 5,
      imageUrl: 'https://images.unsplash.com/photo-1627485937980-221c88ce04ea?auto=format&fit=crop&w=300&q=80',
      category: 'Staples',
    ),
    ProductModel(
      id: '6',
      name: 'Amul Butter 500g',
      price: 3.20,
      discount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?auto=format&fit=crop&w=300&q=80',
      category: 'Dairy',
    ),
    ProductModel(
      id: '7',
      name: 'Maggi 2-Minute Noodles',
      price: 1.50,
      discount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1612929633738-8fe01f37e965?auto=format&fit=crop&w=300&q=80',
      category: 'Snacks',
    ),
    ProductModel(
      id: '8',
      name: 'Tata Salt 1kg',
      price: 0.50,
      discount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1626245367634-118c728ec68e?auto=format&fit=crop&w=300&q=80',
      category: 'Snacks',
    ),
    ProductModel(
      id: '9',
      name: 'Taj Mahal Tea 250g',
      price: 2.80,
      discount: 15,
      imageUrl: 'https://images.unsplash.com/photo-1597481499750-3e6b22637e12?auto=format&fit=crop&w=300&q=80',
      category: 'Beverages',
    ),
    ProductModel(
      id: '10',
      name: 'Saffola Gold Edible Oil 1L',
      price: 4.50,
      discount: 5,
      imageUrl: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=300&q=80',
      category: 'Staples',
    ),
    ProductModel(
      id: '11',
      name: 'Patanjali Pure Honey 500g',
      price: 3.00,
      discount: 0,
      imageUrl: 'https://images.unsplash.com/photo-1587049352847-4d4b122045ab?auto=format&fit=crop&w=300&q=80',
      category: 'Staples',
    ),
    ProductModel(
      id: '12',
      name: 'Haldiram\'s Bhujia 400g',
      price: 2.00,
      discount: 10,
      imageUrl: 'https://images.unsplash.com/photo-1604152135912-04a022e23696?auto=format&fit=crop&w=300&q=80',
      category: 'Snacks',
    ),
    ProductModel(
      id: '13',
      name: 'Daawat Basmati Rice 1kg',
      price: 6.00,
      discount: 20,
      imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e8ac?auto=format&fit=crop&w=300&q=80',
      category: 'Staples',
    ),
  ];
}
