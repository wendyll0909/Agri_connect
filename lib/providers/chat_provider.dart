import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../services/mock_data_service.dart';

class ChatProvider with ChangeNotifier {
  final MockDataService _dataService = MockDataService();
  List<ChatRoom> _chatRooms = [];
  Map<String, List<ChatMessage>> _chatMessages = {};
  bool _isLoading = false;

  // Getters
  List<ChatRoom> get chatRooms => _chatRooms;
  bool get isLoading => _isLoading;

  // Initialize
  ChatProvider() {
    _loadChatRooms();
  }

  Future<void> _loadChatRooms() async {
    _setLoading(true);
    await Future.delayed(const Duration(milliseconds: 300));
    _chatRooms = _dataService.getChatRooms();
    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Get messages for a chat room
  List<ChatMessage> getMessages(String chatRoomId) {
    if (!_chatMessages.containsKey(chatRoomId)) {
      _chatMessages[chatRoomId] = _dataService.getChatMessages(chatRoomId);
    }
    return _chatMessages[chatRoomId] ?? [];
  }

  // Send a message
  Future<void> sendMessage({
    required String chatRoomId,
    required String message,
    required String senderId,
    MessageType type = MessageType.text,
    String? imageUrl,
    String? documentUrl,
  }) async {
    final newMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      chatRoomId: chatRoomId,
      senderId: senderId,
      message: message,
      type: type,
      timestamp: DateTime.now(),
      imageUrl: imageUrl,
      documentUrl: documentUrl,
    );

    // Add to local state
    if (!_chatMessages.containsKey(chatRoomId)) {
      _chatMessages[chatRoomId] = [];
    }
    _chatMessages[chatRoomId]!.insert(0, newMessage);

    // Update in data service
    _dataService.sendMessage(chatRoomId, newMessage);

    // Update chat rooms list with new last message
    final roomIndex = _chatRooms.indexWhere((room) => room.id == chatRoomId);
    if (roomIndex != -1) {
      _chatRooms[roomIndex] = ChatRoom(
        id: _chatRooms[roomIndex].id,
        participants: _chatRooms[roomIndex].participants,
        lastMessage: message,
        lastMessageTime: DateTime.now(),
        unreadCount: _chatRooms[roomIndex].unreadCount,
        listingId: _chatRooms[roomIndex].listingId,
      );
    }

    notifyListeners();
  }

  // Mark messages as read
  void markMessagesAsRead(String chatRoomId) {
    if (_chatMessages.containsKey(chatRoomId)) {
      for (var message in _chatMessages[chatRoomId]!) {
        if (message.senderId != 'current_user') {
          // In real implementation, you'd update this in the message object
        }
      }
    }

    // Update unread count in chat room
    final roomIndex = _chatRooms.indexWhere((room) => room.id == chatRoomId);
    if (roomIndex != -1) {
      _chatRooms[roomIndex] = ChatRoom(
        id: _chatRooms[roomIndex].id,
        participants: _chatRooms[roomIndex].participants,
        lastMessage: _chatRooms[roomIndex].lastMessage,
        lastMessageTime: _chatRooms[roomIndex].lastMessageTime,
        unreadCount: 0,
        listingId: _chatRooms[roomIndex].listingId,
      );
    }

    notifyListeners();
  }

  // Create new chat room
  ChatRoom createChatRoom({
    required List<String> participants,
    required String listingId,
    String initialMessage = '',
  }) {
    final newChatRoom = ChatRoom(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      participants: participants,
      lastMessage: initialMessage,
      lastMessageTime: DateTime.now(),
      listingId: listingId,
    );

    _chatRooms.insert(0, newChatRoom);
    notifyListeners();

    return newChatRoom;
  }

  // Get unread messages count
  int getTotalUnreadCount() {
    return _chatRooms.fold(0, (sum, room) => sum + room.unreadCount);
  }
}