import 'amount.dart';
import 'item_list.dart';

class Transactions {
 final  Amount amount;
 final  String description;
final   OrderItem itemList;

  Transactions({required this.amount, required this.description, required this.itemList});

  factory Transactions.fromJson(Map<String, dynamic> json) => Transactions(
    amount:  Amount.fromJson(json['amount'] as Map<String, dynamic>),
    description: json['description'] ,
    itemList:  OrderItem.fromJson(json['item_list'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'amount': amount.toJson(),
    'description': description,
    'item_list': itemList.toJson(),
  };
}
