import 'package:flutter/material.dart';

import '../data/mock_data.dart';

class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  ThemeMode themeMode = ThemeMode.light;
  bool balanceHidden = false;
  bool notifications = true;
  int feesBalance = initialFeesBalance;
  final Map<String, int> cart = {};

  void setDark(bool dark) {
    themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setNotifications(bool value) {
    notifications = value;
    notifyListeners();
  }

  void toggleBalance() {
    balanceHidden = !balanceHidden;
    notifyListeners();
  }

  void payFees(int amount) {
    final left = feesBalance - amount;
    feesBalance = left < 0 ? 0 : left;
    notifyListeners();
  }

  int qty(String id) => cart[id] ?? 0;

  void addMeal(String id) {
    cart[id] = qty(id) + 1;
    notifyListeners();
  }

  void removeMeal(String id) {
    final q = qty(id);
    if (q <= 1) {
      cart.remove(id);
    } else {
      cart[id] = q - 1;
    }
    notifyListeners();
  }

  int get cartCount => cart.values.fold(0, (a, b) => a + b);

  int get cartTotal {
    var total = 0;
    for (final entry in cart.entries) {
      final meal = meals.firstWhere((m) => m.id == entry.key);
      total += meal.price * entry.value;
    }
    return total;
  }

  void checkout() {
    cart.clear();
    notifyListeners();
  }
}
