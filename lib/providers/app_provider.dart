import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/listing_model.dart';
import '../services/mock_data_service.dart';

class AppProvider with ChangeNotifier {
  UserModel? _currentUser;
  List<ListingModel> _listings = [];
  bool _isLoading = false;
  String _selectedCategory = 'All';

  // Getters
  UserModel? get currentUser => _currentUser;
  List<ListingModel> get listings => _listings;
  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;

  // Initialize with mock data
  AppProvider() {
    _initializeData();
  }

  void _initializeData() {
    // Set mock current user
    _currentUser = UserModel(
      id: 'current_user',
      name: 'Your Name',
      email: 'you@example.com',
      phone: '+639000000000',
      userType: 'farmer',
      location: 'Your Location',
      joinedDate: DateTime.now(),
      isVerified: true,
      rating: 4.5,
      totalTransactions: 24,
    );

    // Load listings
    _loadListings();
  }

  Future<void> _loadListings() async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    _listings = MockDataService().getListings(category: _selectedCategory);
    _setLoading(false);
  }

  // ADD THIS MISSING METHOD
  Future<void> refreshListings() async {
    await _loadListings();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Category management
  void setSelectedCategory(String category) {
    _selectedCategory = category;
    _loadListings();
  }

  // User management
  void updateUserProfile(UserModel updatedUser) {
    _currentUser = updatedUser;
    notifyListeners();
  }

  // Listing management
  void addNewListing(ListingModel listing) {
    MockDataService().addListing(listing);
    _listings.insert(0, listing);
    notifyListeners();
  }

  // Search functionality
  List<ListingModel> searchListings(String query) {
    if (query.isEmpty) return _listings;
    
    return _listings.where((listing) {
      return listing.title.toLowerCase().contains(query.toLowerCase()) ||
             listing.description.toLowerCase().contains(query.toLowerCase()) ||
             listing.location.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Filter by price range
  List<ListingModel> filterByPriceRange(double minPrice, double maxPrice) {
    return _listings.where((listing) {
      return listing.price >= minPrice && listing.price <= maxPrice;
    }).toList();
  }

  // Filter by location radius (simplified)
  List<ListingModel> filterByLocation(double radiusKm) {
    // In real app, this would use actual distance calculation
    return _listings;
  }
}