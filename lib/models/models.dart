import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;
  const Category(this.name, this.icon, this.color);
}

class Product {
  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final IconData icon;
  final bool featured;
  final int sold;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.icon,
    this.featured = false,
    this.sold = 0,
  });
}

enum OrderStatus { toPay, toShip, toReceive, completed }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.toPay:
        return 'To Pay';
      case OrderStatus.toShip:
        return 'To Ship';
      case OrderStatus.toReceive:
        return 'To Receive';
      case OrderStatus.completed:
        return 'Completed';
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.toPay:
        return Icons.account_balance_wallet_outlined;
      case OrderStatus.toShip:
        return Icons.inventory_2_outlined;
      case OrderStatus.toReceive:
        return Icons.local_shipping_outlined;
      case OrderStatus.completed:
        return Icons.check_circle_outline;
    }
  }

  OrderStatus? get next {
    switch (this) {
      case OrderStatus.toPay:
        return OrderStatus.toShip;
      case OrderStatus.toShip:
        return OrderStatus.toReceive;
      case OrderStatus.toReceive:
        return OrderStatus.completed;
      case OrderStatus.completed:
        return null;
    }
  }

  // No backend, so each step is simulated with a button.
  String? get actionLabel {
    switch (this) {
      case OrderStatus.toPay:
        return 'Pay now';
      case OrderStatus.toShip:
        return 'Mark as shipped';
      case OrderStatus.toReceive:
        return 'Order received';
      case OrderStatus.completed:
        return null;
    }
  }
}

class OrderItem {
  final String productId;
  final String name;
  final double price;
  final int qty;

  const OrderItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.qty,
  });

  Map<String, dynamic> toJson() =>
      {'productId': productId, 'name': name, 'price': price, 'qty': qty};

  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
        productId: j['productId'] as String,
        name: j['name'] as String,
        price: (j['price'] as num).toDouble(),
        qty: j['qty'] as int,
      );
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime date;
  OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.date,
    this.status = OrderStatus.toPay,
  });

  double get total => items.fold<double>(0, (s, i) => s + i.price * i.qty);

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((i) => i.toJson()).toList(),
        'date': date.toIso8601String(),
        'status': status.index,
      };

  factory Order.fromJson(Map<String, dynamic> j) => Order(
        id: j['id'] as String,
        items: (j['items'] as List)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        date: DateTime.parse(j['date'] as String),
        status: OrderStatus.values[j['status'] as int],
      );
}

class Reminder {
  final String id;
  final String title;
  final DateTime date;

  const Reminder({required this.id, required this.title, required this.date});

  Map<String, dynamic> toJson() =>
      {'id': id, 'title': title, 'date': date.toIso8601String()};

  factory Reminder.fromJson(Map<String, dynamic> j) => Reminder(
        id: j['id'] as String,
        title: j['title'] as String,
        date: DateTime.parse(j['date'] as String),
      );
}

/// A community post where a buyer shares their thoughts about a product.
class Post {
  final String id;
  final String author;
  final String productId;
  final String thoughts;
  final int rating; // 1 to 5 stars
  final int likes;
  final int daysAgo;

  const Post({
    required this.id,
    required this.author,
    required this.productId,
    required this.thoughts,
    required this.rating,
    required this.likes,
    required this.daysAgo,
  });
}
