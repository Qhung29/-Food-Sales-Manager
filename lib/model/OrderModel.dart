import 'OrderItemModel.dart';

class OrderModel {
  final String id;
  final String createdBy; // uid nhân viên
  final DateTime createdAt;
  final List<OrderItemModel> items;
  final bool isPaid;

  OrderModel({
    required this.id,
    required this.createdBy,
    required this.createdAt,
    required this.items,
    this.isPaid = false,
  });

  int get totalAmount => items.fold(0, (sum, item) => sum + item.totalPrice);

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
    'items': items.map((e) => e.toJson()).toList(),
    'isPaid': isPaid,
  };

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json['id'],
    createdBy: json['createdBy'],
    createdAt: DateTime.parse(json['createdAt']),
    items: (json['items'] as List).map((e) => OrderItemModel.fromJson(e)).toList(),
    isPaid: json['isPaid'] ?? false,
  );
}

