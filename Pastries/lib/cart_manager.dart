class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  void addToCart(Map<String, dynamic> product) {
    final index = _items.indexWhere((item) => item["name"] == product["name"]);
    if (index != -1) {
      _items[index]["qty"] += product["qty"];
    } else {
      _items.add(product);
    }
  }

  void removeFromCart(String name) {
    _items.removeWhere((item) => item["name"] == name);
  }

  void updateQty(String name, int qty) {
    final index = _items.indexWhere((item) => item["name"] == name);
    if (index != -1) {
      _items[index]["qty"] = qty;
    }
  }

  double get total {
    return _items.fold(
        0, (sum, item) => sum + (item["price"] * item["qty"]));
  }
}
