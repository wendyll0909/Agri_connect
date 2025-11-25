import '../models/user_model.dart';
import '../models/listing_model.dart';
import '../models/chat_model.dart';

class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  // Mock Users
  final List<UserModel> mockUsers = [
    UserModel(
      id: '1',
      name: 'Juan Dela Cruz',
      email: 'juan@farmer.com',
      phone: '+639123456789',
      userType: 'farmer',
      location: 'Davao City, Philippines',
      joinedDate: DateTime(2023, 1, 15),
      isVerified: true,
      rating: 4.8,
      totalTransactions: 45,
    ),
    UserModel(
      id: '2',
      name: 'Maria Santos',
      email: 'maria@supplier.com',
      phone: '+639987654321',
      userType: 'supplier',
      location: 'Cebu City, Philippines',
      joinedDate: DateTime(2023, 3, 20),
      isVerified: true,
      rating: 4.9,
      totalTransactions: 120,
    ),
    UserModel(
      id: '3',
      name: 'Farmers Cooperative',
      email: 'coop@farmers.com',
      phone: '+639555123456',
      userType: 'cooperative',
      location: 'Bukidnon, Philippines',
      joinedDate: DateTime(2022, 11, 5),
      isVerified: true,
      rating: 4.7,
      totalTransactions: 300,
    ),
  ];

  // Mock Listings
  final List<ListingModel> mockListings = [
    ListingModel(
      id: '1',
      title: 'Fresh Palay Rice',
      description: 'High-quality palay rice freshly harvested from our farm in Davao. Organic farming methods used.',
      price: 1200.00,
      unit: 'sack',
      quantity: 50,
      category: 'Grains',
      images: [],
      sellerId: '1',
      sellerName: 'Juan Dela Cruz',
      location: 'Davao City',
      latitude: 7.1907,
      longitude: 125.4553,
      harvestDate: DateTime.now().subtract(const Duration(days: 3)),
      postedDate: DateTime.now().subtract(const Duration(hours: 2)),
      isOrganic: true,
      isNegotiable: true,
      views: 24,
      saves: 5,
    ),
    ListingModel(
      id: '2',
      title: 'Organic Tomatoes',
      description: 'Fresh organic tomatoes, perfect for markets and restaurants. Grown without pesticides.',
      price: 85.00,
      unit: 'kg',
      quantity: 200,
      category: 'Vegetables',
      images: [],
      sellerId: '2',
      sellerName: 'Maria Santos',
      location: 'Cebu City',
      latitude: 10.3157,
      longitude: 123.8854,
      harvestDate: DateTime.now().subtract(const Duration(days: 1)),
      postedDate: DateTime.now().subtract(const Duration(hours: 5)),
      isOrganic: true,
      isNegotiable: false,
      views: 45,
      saves: 12,
    ),
    ListingModel(
      id: '3',
      title: 'Premium Fertilizers',
      description: 'Organic fertilizers for all types of crops. Bulk discounts available.',
      price: 950.00,
      unit: 'bag',
      quantity: 100,
      category: 'Inputs',
      images: [],
      sellerId: '3',
      sellerName: 'Farmers Cooperative',
      location: 'Bukidnon',
      latitude: 8.5125,
      longitude: 124.9567,
      harvestDate: DateTime.now().add(const Duration(days: 30)),
      postedDate: DateTime.now().subtract(const Duration(days: 1)),
      isOrganic: true,
      isNegotiable: true,
      views: 67,
      saves: 8,
    ),
    ListingModel(
      id: '4',
      title: 'Tractor Rental Service',
      description: 'Professional tractor services for land preparation. Available for large areas.',
      price: 1500.00,
      unit: 'day',
      quantity: 1,
      category: 'Services',
      images: [],
      sellerId: '1',
      sellerName: 'Juan Dela Cruz',
      location: 'Davao City',
      latitude: 7.1907,
      longitude: 125.4553,
      harvestDate: DateTime.now().add(const Duration(days: 1)),
      postedDate: DateTime.now().subtract(const Duration(hours: 8)),
      isOrganic: false,
      isNegotiable: true,
      views: 33,
      saves: 3,
    ),
  ];

  // Mock Chat Rooms
  final List<ChatRoom> mockChatRooms = [
    ChatRoom(
      id: '1',
      participants: ['current_user', '1'],
      lastMessage: 'Hello, interested in your palay...',
      lastMessageTime: DateTime.now().subtract(const Duration(minutes: 2)),
      unreadCount: 1,
      listingId: '1',
    ),
    ChatRoom(
      id: '2',
      participants: ['current_user', '2'],
      lastMessage: 'Available for delivery?',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
      unreadCount: 0,
      listingId: '2',
    ),
    ChatRoom(
      id: '3',
      participants: ['current_user', '3'],
      lastMessage: 'Bulk order discount available?',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
      unreadCount: 2,
      listingId: '3',
    ),
  ];

  // Mock Chat Messages
  final Map<String, List<ChatMessage>> mockChatMessages = {
    '1': [
      ChatMessage(
        id: '1',
        chatRoomId: '1',
        senderId: '1',
        message: 'Hello, I\'m interested in your palay. Is it still available?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        isRead: true,
      ),
      ChatMessage(
        id: '2',
        chatRoomId: '1',
        senderId: 'current_user',
        message: 'Yes, we have 50 sacks available. Harvested last week.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 9)),
        isRead: true,
      ),
      ChatMessage(
        id: '3',
        chatRoomId: '1',
        senderId: '1',
        message: 'Can you deliver to Davao City?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
        isRead: true,
      ),
      ChatMessage(
        id: '4',
        chatRoomId: '1',
        senderId: 'current_user',
        message: 'Yes, we can deliver for an additional ₱500 fee.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 7)),
        isRead: true,
      ),
      ChatMessage(
        id: '5',
        chatRoomId: '1',
        senderId: '1',
        message: 'Great! I\'ll take 10 sacks. When can you deliver?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
        isRead: false,
      ),
    ],
  };

  // Methods to get data
  List<ListingModel> getListings({String? category}) {
    if (category == null || category == 'All') {
      return mockListings;
    }
    return mockListings.where((listing) => listing.category == category).toList();
  }

  List<ChatRoom> getChatRooms() {
    return mockChatRooms;
  }

  List<ChatMessage> getChatMessages(String chatRoomId) {
    return mockChatMessages[chatRoomId] ?? [];
  }

  UserModel? getUserById(String userId) {
    try {
      return mockUsers.firstWhere((user) => user.id == userId);
    } catch (e) {
      return null;
    }
  }

  ListingModel? getListingById(String listingId) {
    try {
      return mockListings.firstWhere((listing) => listing.id == listingId);
    } catch (e) {
      return null;
    }
  }

  // Simulate adding a new listing
  void addListing(ListingModel listing) {
    // In real app, this would be saved to database
    mockListings.add(listing);
  }

  // Simulate sending a message
  void sendMessage(String chatRoomId, ChatMessage message) {
    if (!mockChatMessages.containsKey(chatRoomId)) {
      mockChatMessages[chatRoomId] = [];
    }
    mockChatMessages[chatRoomId]!.insert(0, message);
    
    // Update last message in chat room
    final chatRoomIndex = mockChatRooms.indexWhere((room) => room.id == chatRoomId);
    if (chatRoomIndex != -1) {
      mockChatRooms[chatRoomIndex] = ChatRoom(
        id: mockChatRooms[chatRoomIndex].id,
        participants: mockChatRooms[chatRoomIndex].participants,
        lastMessage: message.message,
        lastMessageTime: message.timestamp,
        unreadCount: mockChatRooms[chatRoomIndex].unreadCount + 1,
        listingId: mockChatRooms[chatRoomIndex].listingId,
      );
    }
  }
}