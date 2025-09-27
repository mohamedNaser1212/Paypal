import 'item.dart';

class OrderItem {
  List<Item>? items;

  OrderItem({this.items});

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    items: (json['items'] as List<dynamic>?)
        ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'items': items?.map((e) => e.toJson()).toList(),
  };
}
