import 'package:flutter/material.dart';
import '../models/models.dart';

const categories = [
  Category('Food', Icons.restaurant, Color(0xFFE53935)),
  Category('Toys', Icons.toys, Color(0xFF8E24AA)),
  Category('Supplements', Icons.medication, Color(0xFF00897B)),
  Category('Items', Icons.shopping_bag, Color(0xFFF57C00)),
];

const allProducts = <Product>[
  Product(id: 'f1', name: 'Premium Dog Food 5kg', category: 'Food', description: 'Chicken and rice, all breeds', price: 1250, sold: 1840, icon: Icons.pets, featured: true),
  Product(id: 'f2', name: 'Cat Dry Food 3kg', category: 'Food', description: 'Tuna and salmon adult formula', price: 890, sold: 1320, icon: Icons.set_meal, featured: true),
  Product(id: 'f3', name: 'Puppy Wet Food Pack', category: 'Food', description: '12 pouches, beef in gravy', price: 540, sold: 410, icon: Icons.restaurant),
  Product(id: 'f4', name: 'Kitten Milk Replacer', category: 'Food', description: '250g powder, easy to mix', price: 460, sold: 260, icon: Icons.local_drink),
  Product(id: 't1', name: 'Rubber Chew Bone', category: 'Toys', description: 'Durable chew toy for dogs', price: 180, sold: 980, icon: Icons.sports_baseball, featured: true),
  Product(id: 't2', name: 'Feather Wand', category: 'Toys', description: 'Interactive teaser for cats', price: 120, sold: 540, icon: Icons.toys),
  Product(id: 't3', name: 'Squeaky Ball Set', category: 'Toys', description: 'Set of 3 balls', price: 220, sold: 380, icon: Icons.sports_tennis),
  Product(id: 't4', name: 'Rope Tug Toy', category: 'Toys', description: 'Cotton rope for tug-of-war', price: 150, sold: 220, icon: Icons.sports_handball),
  Product(id: 's1', name: 'Multivitamins (60 tabs)', category: 'Supplements', description: 'Daily vitamins for dogs and cats', price: 650, sold: 1510, icon: Icons.medication, featured: true),
  Product(id: 's2', name: 'Joint Care Chews', category: 'Supplements', description: 'Glucosamine for senior pets', price: 780, sold: 690, icon: Icons.healing),
  Product(id: 's3', name: 'Omega-3 Fish Oil', category: 'Supplements', description: 'Healthy skin and shiny coat', price: 520, sold: 450, icon: Icons.water_drop),
  Product(id: 's4', name: 'Probiotic Powder', category: 'Supplements', description: 'Supports digestion', price: 430, sold: 310, icon: Icons.science),
  Product(id: 'i1', name: 'Cat Litter 10L', category: 'Items', description: 'Clumping, low dust', price: 380, sold: 1150, icon: Icons.cleaning_services, featured: true),
  Product(id: 'i2', name: 'Pet Shampoo 500ml', category: 'Items', description: 'Gentle, oatmeal formula', price: 295, sold: 720, icon: Icons.bathtub),
  Product(id: 'i3', name: 'Adjustable Leash', category: 'Items', description: 'Reflective, 1.5m', price: 340, sold: 360, icon: Icons.link),
  Product(id: 'i4', name: 'Cozy Pet Bed', category: 'Items', description: 'Washable, medium size', price: 980, sold: 240, icon: Icons.bed),
];

Product? productById(String id) {
  for (final p in allProducts) {
    if (p.id == id) return p;
  }
  return null;
}

/// The 4 products shown on the Home screen (one per category).
final List<Product> homeProducts = [
  for (final id in ['f1', 't1', 's1', 'i1']) productById(id)!,
];
