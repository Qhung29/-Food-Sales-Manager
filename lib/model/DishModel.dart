enum UnitType { vat, da, chen, ly, cai }

extension UnitTypeLabel on UnitType {
  String get label {
    switch (this) {
      case UnitType.vat: return 'Vắt';
      case UnitType.da: return 'Da';
      case UnitType.chen: return 'Chén';
      case UnitType.ly: return 'Ly';
      case UnitType.cai: return 'Cái';
    }
  }
}

class DishModel {
  final String id;
  final String name;
  final int price; // Giá cho mỗi đơn vị
  final UnitType unit;
  final bool isAvailable;

  DishModel({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    this.isAvailable = true,
  });

  factory DishModel.fromJson(Map<String, dynamic> json) => DishModel(
    id: json['id'],
    name: json['name'],
    price: json['price'],
    unit: UnitType.values.firstWhere((e) => e.name == json['unit']),
    isAvailable: json['isAvailable'] ?? true,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'unit': unit.name,
    'isAvailable': isAvailable,
  };
}
