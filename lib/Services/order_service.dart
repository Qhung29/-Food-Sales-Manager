import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:manager_food/model/OrderModel.dart';


class OrderService {
  final _ordersRef = FirebaseFirestore.instance.collection('orders');

  Future<void> addOrder(OrderModel order) async {
    await _ordersRef.doc(order.id).set(order.toJson());
  }

  Future<OrderModel?> getOrder(String id) async {
    final doc = await _ordersRef.doc(id).get();
    if (!doc.exists) return null;
    return OrderModel.fromJson(doc.data()!);
  }

  Future<void> updateOrderStatus(String id, String newStatus) async {
    await _ordersRef.doc(id).update({'status': newStatus});
  }

  Future<List<OrderModel>> fetchAllOrders() async {
    final query = await _ordersRef.orderBy('createdAt', descending: true).get();
    return query.docs.map((doc) => OrderModel.fromJson(doc.data()!)).toList();
  }

  Future<void> deleteOrder(String id) async {
    await _ordersRef.doc(id).delete();
  }
}
