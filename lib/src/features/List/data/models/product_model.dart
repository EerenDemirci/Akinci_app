import 'package:cached_network_image/cached_network_image.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final List<String> availableUnits;
  final String? imageUrl;
  final String? icon;
  final Input_ListItemAttachmentInput? attachment;

  Product({
    required this.id,
    required this.name,
    this.availableUnits = const ['adet'],
    this.imageUrl,
    this.icon,
    this.attachment,
  });

  Product copyWith({
    String? id,
    String? name,
    List<String>? availableUnits,
    String? imageUrl,
    String? icon,
    Input_ListItemAttachmentInput? attachment,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      availableUnits: availableUnits ?? this.availableUnits,
      imageUrl: imageUrl ?? this.imageUrl,
      icon: icon ?? this.icon,
      attachment: attachment ?? this.attachment,
    );
  }
}

class SelectedProduct {
  final String id;
  final String title;
  final String quantity;
  final String unit;
  final String? icon;
  final bool isCompleted;
  final double? price;
  final String? imageUrl;
  final Input_ListItemAttachmentInput? attachment;

  SelectedProduct({
    required this.id,
    required this.title,
    required this.quantity,
    required this.unit,
    this.icon,
    this.isCompleted = false,
    this.price,
    this.imageUrl,
    this.attachment,
  });

  SelectedProduct copyWith({
    String? id,
    String? title,
    String? quantity,
    String? unit,
    String? icon,
    bool? isCompleted,
    double? price,
    String? imageUrl,
    Input_ListItemAttachmentInput? attachment,
  }) {
    return SelectedProduct(
      id: id ?? this.id,
      title: title ?? this.title,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      icon: icon ?? this.icon,
      isCompleted: isCompleted ?? this.isCompleted,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      attachment: attachment ?? this.attachment,
    );
  }
}
