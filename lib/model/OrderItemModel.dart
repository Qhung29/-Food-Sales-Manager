import 'Dishmodel.dart';
import 'BowlSize.dart';

class OrderItemModel {
  final String dishId;
  final String dishName;
  final int quantity;
  final int basePrice;
  final UnitType unit;
  final BowlSize bowlSize;

  OrderItemModel({
    required this.dishId,
    required this.dishName,
    required this.quantity,
    required this.basePrice,
    required this.unit,
    required this.bowlSize,
  });

  int get totalPrice => (basePrice + bowlSize.extraPrice) * quantity;

  Map<String, dynamic> toJson() => {
    'dishId': dishId,
    'dishName': dishName,
    'quantity': quantity,
    'basePrice': basePrice,
    'unit': unit.name,
    'bowlSize': bowlSize.name,
  };

  factory OrderItemModel.fromJson(Map<String, dynamic> json) => OrderItemModel(
    dishId: json['dishId'],
    dishName: json['dishName'],
    quantity: json['quantity'],
    basePrice: json['basePrice'],
    unit: UnitType.values.firstWhere((e) => e.name == json['unit']),
    bowlSize: BowlSize.values.firstWhere((e) => e.name == json['bowlSize']),
  );
}

