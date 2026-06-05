import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/category.dart';

class MockData {
  static const double totalMonthlySpend = 4287.50;
  static const double lastMonthSpend = 3812.00;
  static const double percentChange = 12.5;
  static const double monthlyBudget = 5000.00;
  static const String currentMonth = 'June 2025';

  static final List<SpendCategory> categories = [
    SpendCategory(
      id: 'food',
      name: 'Food',
      emoji: '🍔',
      amount: 842.30,
      budget: 900.0,
      color: const Color(0xFFFF6B35),
      lightColor: const Color(0xFFFFEDE5),
    ),
    SpendCategory(
      id: 'travel',
      name: 'Travel',
      emoji: '✈️',
      amount: 1240.00,
      budget: 1000.0,
      color: const Color(0xFF6C5CE7),
      lightColor: const Color(0xFFEEEBFF),
    ),
    SpendCategory(
      id: 'shopping',
      name: 'Shopping',
      emoji: '🛍️',
      amount: 634.80,
      budget: 700.0,
      color: const Color(0xFFE84393),
      lightColor: const Color(0xFFFFE8F3),
    ),
    SpendCategory(
      id: 'health',
      name: 'Health',
      emoji: '💊',
      amount: 315.40,
      budget: 400.0,
      color: const Color(0xFF00B894),
      lightColor: const Color(0xFFDEFFF8),
    ),
    SpendCategory(
      id: 'entertainment',
      name: 'Fun',
      emoji: '🎮',
      amount: 289.00,
      budget: 300.0,
      color: const Color(0xFFFDCB6E),
      lightColor: const Color(0xFFFFF8E1),
    ),
    SpendCategory(
      id: 'bills',
      name: 'Bills',
      emoji: '📱',
      amount: 512.00,
      budget: 600.0,
      color: const Color(0xFF0984E3),
      lightColor: const Color(0xFFE3F2FF),
    ),
    SpendCategory(
      id: 'groceries',
      name: 'Groceries',
      emoji: '🛒',
      amount: 454.00,
      budget: 500.0,
      color: const Color(0xFF55EFC4),
      lightColor: const Color(0xFFE0FFF7),
    ),
  ];

  static final List<Transaction> transactions = [
    // Food
    Transaction(id: 't1', title: 'Swiggy Order', subtitle: 'Biryani & Drinks', amount: 542.00, date: DateTime(2025, 6, 1), categoryId: 'food', emoji: '🍔', isDebit: true),
    Transaction(id: 't2', title: 'Zomato', subtitle: 'Pizza Night', amount: 389.00, date: DateTime(2025, 6, 2), categoryId: 'food', emoji: '🍕', isDebit: true),
    Transaction(id: 't3', title: 'Café Coffee Day', subtitle: 'Morning Coffee', amount: 180.00, date: DateTime(2025, 6, 3), categoryId: 'food', emoji: '☕', isDebit: true),
    Transaction(id: 't4', title: 'Dominos Pizza', subtitle: 'Weekend Treat', amount: 349.00, date: DateTime(2025, 6, 4), categoryId: 'food', emoji: '🍕', isDebit: true),
    Transaction(id: 't5', title: 'McDonald\'s', subtitle: 'Lunch', amount: 245.00, date: DateTime(2025, 6, 5), categoryId: 'food', emoji: '🍟', isDebit: true),
    Transaction(id: 't6', title: 'Starbucks', subtitle: 'Frappuccino', amount: 320.00, date: DateTime(2025, 6, 6), categoryId: 'food', emoji: '☕', isDebit: true),
    Transaction(id: 't7', title: 'Barbeque Nation', subtitle: 'Dinner with friends', amount: 1200.00, date: DateTime(2025, 6, 7), categoryId: 'food', emoji: '🍖', isDebit: true),
    Transaction(id: 't8', title: 'Subway', subtitle: 'Quick Bite', amount: 199.00, date: DateTime(2025, 6, 8), categoryId: 'food', emoji: '🥪', isDebit: true),

    // Travel
    Transaction(id: 't9', title: 'IndiGo Airlines', subtitle: 'Mumbai → Delhi', amount: 4200.00, date: DateTime(2025, 6, 2), categoryId: 'travel', emoji: '✈️', isDebit: true),
    Transaction(id: 't10', title: 'Uber Ride', subtitle: 'Airport Drop', amount: 485.00, date: DateTime(2025, 6, 2), categoryId: 'travel', emoji: '🚗', isDebit: true),
    Transaction(id: 't11', title: 'Ola Cab', subtitle: 'Office Commute', amount: 142.00, date: DateTime(2025, 6, 3), categoryId: 'travel', emoji: '🚕', isDebit: true),
    Transaction(id: 't12', title: 'IRCTC', subtitle: 'Train Booking', amount: 780.00, date: DateTime(2025, 6, 5), categoryId: 'travel', emoji: '🚆', isDebit: true),
    Transaction(id: 't13', title: 'Rapido', subtitle: 'Quick Ride', amount: 65.00, date: DateTime(2025, 6, 7), categoryId: 'travel', emoji: '🛵', isDebit: true),
    Transaction(id: 't14', title: 'MakeMyTrip', subtitle: 'Hotel Booking', amount: 2800.00, date: DateTime(2025, 6, 9), categoryId: 'travel', emoji: '🏨', isDebit: true),
    Transaction(id: 't15', title: 'Uber Pool', subtitle: 'Evening commute', amount: 98.00, date: DateTime(2025, 6, 10), categoryId: 'travel', emoji: '🚗', isDebit: true),
    Transaction(id: 't16', title: 'Flight Refund', subtitle: 'SpiceJet cancellation', amount: 1850.00, date: DateTime(2025, 6, 11), categoryId: 'travel', emoji: '✈️', isDebit: false),

    // Shopping
    Transaction(id: 't17', title: 'Amazon', subtitle: 'Wireless Earbuds', amount: 1299.00, date: DateTime(2025, 6, 1), categoryId: 'shopping', emoji: '📦', isDebit: true),
    Transaction(id: 't18', title: 'Myntra', subtitle: 'Summer Collection', amount: 2189.00, date: DateTime(2025, 6, 4), categoryId: 'shopping', emoji: '👗', isDebit: true),
    Transaction(id: 't19', title: 'Flipkart', subtitle: 'Phone Case + Charger', amount: 649.00, date: DateTime(2025, 6, 6), categoryId: 'shopping', emoji: '📱', isDebit: true),
    Transaction(id: 't20', title: 'Nykaa', subtitle: 'Skincare Routine', amount: 1450.00, date: DateTime(2025, 6, 8), categoryId: 'shopping', emoji: '💄', isDebit: true),
    Transaction(id: 't21', title: 'IKEA', subtitle: 'Desk Organizer', amount: 799.00, date: DateTime(2025, 6, 10), categoryId: 'shopping', emoji: '🪑', isDebit: true),
    Transaction(id: 't22', title: 'Croma', subtitle: 'Smart Watch', amount: 4999.00, date: DateTime(2025, 6, 12), categoryId: 'shopping', emoji: '⌚', isDebit: true),
    Transaction(id: 't23', title: 'Amazon Return', subtitle: 'Defective item', amount: 649.00, date: DateTime(2025, 6, 13), categoryId: 'shopping', emoji: '📦', isDebit: false),

    // Health
    Transaction(id: 't24', title: 'Apollo Pharmacy', subtitle: 'Monthly Meds', amount: 540.00, date: DateTime(2025, 6, 1), categoryId: 'health', emoji: '💊', isDebit: true),
    Transaction(id: 't25', title: 'Cult.fit', subtitle: 'Monthly Plan', amount: 999.00, date: DateTime(2025, 6, 1), categoryId: 'health', emoji: '🏋️', isDebit: true),
    Transaction(id: 't26', title: 'Dr. Mehta Clinic', subtitle: 'Consultation', amount: 500.00, date: DateTime(2025, 6, 5), categoryId: 'health', emoji: '🩺', isDebit: true),
    Transaction(id: 't27', title: 'HealthifyMe', subtitle: 'Nutrition Plan', amount: 799.00, date: DateTime(2025, 6, 8), categoryId: 'health', emoji: '🥗', isDebit: true),
    Transaction(id: 't28', title: 'Pharmeasy', subtitle: 'Vitamins', amount: 345.00, date: DateTime(2025, 6, 11), categoryId: 'health', emoji: '💉', isDebit: true),
    Transaction(id: 't29', title: 'Insurance Claim', subtitle: 'Reimbursement', amount: 2100.00, date: DateTime(2025, 6, 14), categoryId: 'health', emoji: '🏥', isDebit: false),

    // Entertainment
    Transaction(id: 't30', title: 'Netflix', subtitle: 'Premium Plan', amount: 649.00, date: DateTime(2025, 6, 1), categoryId: 'entertainment', emoji: '🎬', isDebit: true),
    Transaction(id: 't31', title: 'Spotify', subtitle: 'Family Plan', amount: 179.00, date: DateTime(2025, 6, 1), categoryId: 'entertainment', emoji: '🎵', isDebit: true),
    Transaction(id: 't32', title: 'BookMyShow', subtitle: 'KGF Chapter 3', amount: 480.00, date: DateTime(2025, 6, 3), categoryId: 'entertainment', emoji: '🎟️', isDebit: true),
    Transaction(id: 't33', title: 'Steam', subtitle: 'Game Purchase', amount: 999.00, date: DateTime(2025, 6, 6), categoryId: 'entertainment', emoji: '🎮', isDebit: true),
    Transaction(id: 't34', title: 'Disney+ Hotstar', subtitle: 'Annual Plan', amount: 299.00, date: DateTime(2025, 6, 9), categoryId: 'entertainment', emoji: '🎥', isDebit: true),
    Transaction(id: 't35', title: 'YouTube Premium', subtitle: 'Monthly', amount: 129.00, date: DateTime(2025, 6, 12), categoryId: 'entertainment', emoji: '▶️', isDebit: true),

    // Bills
    Transaction(id: 't36', title: 'Airtel', subtitle: 'Postpaid Bill', amount: 699.00, date: DateTime(2025, 6, 1), categoryId: 'bills', emoji: '📶', isDebit: true),
    Transaction(id: 't37', title: 'MSEB Electricity', subtitle: 'June Bill', amount: 1240.00, date: DateTime(2025, 6, 3), categoryId: 'bills', emoji: '⚡', isDebit: true),
    Transaction(id: 't38', title: 'Hathway WiFi', subtitle: 'Broadband', amount: 599.00, date: DateTime(2025, 6, 5), categoryId: 'bills', emoji: '📡', isDebit: true),
    Transaction(id: 't39', title: 'LPG Cylinder', subtitle: 'HP Gas', amount: 900.00, date: DateTime(2025, 6, 7), categoryId: 'bills', emoji: '🔥', isDebit: true),
    Transaction(id: 't40', title: 'Society Maintenance', subtitle: 'Monthly', amount: 2500.00, date: DateTime(2025, 6, 10), categoryId: 'bills', emoji: '🏢', isDebit: true),
    Transaction(id: 't41', title: 'Google One', subtitle: 'Storage Plan', amount: 130.00, date: DateTime(2025, 6, 12), categoryId: 'bills', emoji: '☁️', isDebit: true),

    // Groceries
    Transaction(id: 't42', title: 'BigBasket', subtitle: 'Weekly Groceries', amount: 1820.00, date: DateTime(2025, 6, 1), categoryId: 'groceries', emoji: '🥦', isDebit: true),
    Transaction(id: 't43', title: 'DMart', subtitle: 'Monthly Shopping', amount: 3240.00, date: DateTime(2025, 6, 5), categoryId: 'groceries', emoji: '🛒', isDebit: true),
    Transaction(id: 't44', title: 'Blinkit', subtitle: 'Quick Essentials', amount: 445.00, date: DateTime(2025, 6, 8), categoryId: 'groceries', emoji: '⚡', isDebit: true),
    Transaction(id: 't45', title: 'Zepto', subtitle: 'Fruits & Veggies', amount: 380.00, date: DateTime(2025, 6, 11), categoryId: 'groceries', emoji: '🍎', isDebit: true),
    Transaction(id: 't46', title: 'Swiggy Instamart', subtitle: 'Dairy & Eggs', amount: 320.00, date: DateTime(2025, 6, 13), categoryId: 'groceries', emoji: '🥚', isDebit: true),

    // Mixed extras to reach 57
    Transaction(id: 't47', title: 'Paytm Recharge', subtitle: 'Prepaid Top-up', amount: 199.00, date: DateTime(2025, 6, 2), categoryId: 'bills', emoji: '📲', isDebit: true),
    Transaction(id: 't48', title: 'Dunzo', subtitle: 'Home Delivery', amount: 149.00, date: DateTime(2025, 6, 4), categoryId: 'groceries', emoji: '📦', isDebit: true),
    Transaction(id: 't49', title: 'Lenskart', subtitle: 'Blue Light Glasses', amount: 1499.00, date: DateTime(2025, 6, 5), categoryId: 'shopping', emoji: '👓', isDebit: true),
    Transaction(id: 't50', title: 'Scaler', subtitle: 'Course Payment', amount: 5000.00, date: DateTime(2025, 6, 6), categoryId: 'bills', emoji: '📚', isDebit: true),
    Transaction(id: 't51', title: 'Salary Credit', subtitle: 'June Salary', amount: 65000.00, date: DateTime(2025, 6, 1), categoryId: 'bills', emoji: '💰', isDebit: false),
    Transaction(id: 't52', title: 'Freelance Payment', subtitle: 'UI Project', amount: 8500.00, date: DateTime(2025, 6, 10), categoryId: 'bills', emoji: '💻', isDebit: false),
    Transaction(id: 't53', title: 'Mom\'s Birthday Gift', subtitle: 'Jewellery', amount: 3500.00, date: DateTime(2025, 6, 8), categoryId: 'shopping', emoji: '💍', isDebit: true),
    Transaction(id: 't54', title: 'CarDekho', subtitle: 'Car Service', amount: 4200.00, date: DateTime(2025, 6, 9), categoryId: 'travel', emoji: '🔧', isDebit: true),
    Transaction(id: 't55', title: 'FitPass', subtitle: 'Gym Membership', amount: 1200.00, date: DateTime(2025, 6, 3), categoryId: 'health', emoji: '🏃', isDebit: true),
    Transaction(id: 't56', title: 'PVR Cinemas', subtitle: 'Family Outing', amount: 1260.00, date: DateTime(2025, 6, 7), categoryId: 'entertainment', emoji: '🍿', isDebit: true),
    Transaction(id: 't57', title: 'Truemeds', subtitle: 'Generic Meds', amount: 220.00, date: DateTime(2025, 6, 14), categoryId: 'health', emoji: '💊', isDebit: true),
  ];
}
