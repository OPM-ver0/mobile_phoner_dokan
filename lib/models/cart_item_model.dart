import 'phone_model.dart';

class CartItem {
  final String id;
  final String userId;
  final String phoneId;
  final int quantity;
  final Phone phone; 

  CartItem({
    required this.id,
    required this.userId,
    required this.phoneId,
    required this.quantity,
    required this.phone,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      phoneId: json['phone_id'] as String,
      quantity: json['quantity'] as int,
      phone: Phone.fromJson(json['phones'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'phone_id': phoneId,
      'quantity': quantity,
    };
  }

  
  double get totalPrice => phone.price * quantity;

  
  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      userId: userId,
      phoneId: phoneId,
      quantity: quantity ?? this.quantity,
      phone: phone,
    );
  }
}
