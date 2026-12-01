class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  //shippingLabel() medthod
  String shippingLabel() {
    return price >= 1000 ? 'Free Delivary' : 'Shipping cost 50 ฿';
  }

  //toString() medthod
  @override
  /*String toString() {
    // TODO: implement toString
    return 'Product($id) $name ${price.toStringAsFixed(2)} Baht';
  }*/
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} Baht';

  //getter medthod
  bool get isInStock => stock > 0;
  String get pricrWithVat => (price * 1.07).toStringAsFixed(2);
} //end of class product

class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock = 0, // ปรับให้สอดคล้องกับคลาส Product
    required this.author,
  });

  @override
  String toString() => 'Free shipping no except';
}

void main() {
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);
  final book = Book(
    id: 'b1',
    name: 'Harry Potter',
    price: 450,
    stock: 3,
    author: 'JK Rowling',
  );

  print(mouse.name);
  print(laptop.price);
  print(book.author);

  print(mouse); //print(mouse.toString())
  print(laptop.shippingLabel());

  print(mouse.isInStock);
  print(laptop.pricrWithVat);

  print(book.isInStock);
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} -> ${item.shippingLabel()}');
  }
}
