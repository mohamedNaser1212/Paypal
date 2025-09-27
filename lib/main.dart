import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:paypal/amount/amount.dart';
import 'package:paypal/amount/details.dart';
import 'package:paypal/items_list/item.dart';
import 'package:paypal/items_list/item_list.dart';
import 'package:paypal/items_list/transactions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              var transaction = getTransactionsData();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (BuildContext context) => PaypalCheckoutView(
                    sandboxMode: true,
                    clientId:
                        "AUIxWOomjkBoYb3LW1VvM5daJXpNFaJUhDniuh8fFIh7qwZqitAp-p68ljQHiU6q57LNFXfMhIu8rMZ8",
                    secretKey:
                        "EIB-PF8K8q70qEBY9gjaYMMtyEY5dvtAONIXGblSr5QUjb8WV8xE-luSccxZHBBKfBGlQ-mTDe0KtnSP",
                    transactions: [
                      {
                        "amount": transaction.amount.toJson(),
                        "description": "The payment transaction description.",

                        "item_list": transaction.itemList.toJson(),
                      },
                    ],
                    note: "Contact us for any questions on your order.",
                    onSuccess: (Map params) async {
                      log("onSuccess: $params");
                      Navigator.pop(context);
                    },
                    onError: (error) {
                      log("onError: $error");
                      Navigator.pop(context);
                    },
                    onCancel: () {
                      print('cancelled:');
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
            child: Center(child: Text('PAY')),
          ),
        ],
      ),
    );
  }

  ({Amount amount, OrderItem itemList}) getTransactionsData() {
    var amount = Amount(
      total: "100",
      currency: 'USD',
      details: Details(shipping: "0", shippingDiscount: 0, subtotal: '100'),
    );

    List<Item> orders = [
      Item(currency: 'USD', name: 'Apple', price: '4', quantity: 10),
      Item(currency: 'USD', name: 'name', price: '5', quantity: 12),
    ];
    var itemList = OrderItem(items: orders);

    return (amount: amount, itemList: itemList);
  }
}
