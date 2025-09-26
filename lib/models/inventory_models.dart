// تمام inventory اور stock management کے لیے models

class Product {
  final String id;
  final String name;
  final String category;
  final String barcode;
  final double sellingPrice;
  final double buyingPrice;
  final int currentStock;
  final int minStockLevel;
  final String unit; // pieces, kg, liters etc
  final String? description;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.barcode,
    required this.sellingPrice,
    required this.buyingPrice,
    required this.currentStock,
    required this.minStockLevel,
    required this.unit,
    this.description,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
  });

  double get profitMargin => ((sellingPrice - buyingPrice) / sellingPrice * 100);
  
  bool get isLowStock => currentStock <= minStockLevel;
  
  double get stockValue => currentStock * buyingPrice;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'barcode': barcode,
      'sellingPrice': sellingPrice,
      'buyingPrice': buyingPrice,
      'currentStock': currentStock,
      'minStockLevel': minStockLevel,
      'unit': unit,
      'description': description,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      barcode: json['barcode'],
      sellingPrice: json['sellingPrice'].toDouble(),
      buyingPrice: json['buyingPrice'].toDouble(),
      currentStock: json['currentStock'],
      minStockLevel: json['minStockLevel'],
      unit: json['unit'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      isActive: json['isActive'] ?? true,
    );
  }
}

class StockMovement {
  final String id;
  final String productId;
  final String type; // 'in', 'out', 'adjustment'
  final int quantity;
  final double? unitPrice;
  final String reason;
  final String? referenceId; // invoice id, purchase id etc
  final String userId;
  final DateTime timestamp;

  StockMovement({
    required this.id,
    required this.productId,
    required this.type,
    required this.quantity,
    this.unitPrice,
    required this.reason,
    this.referenceId,
    required this.userId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'type': type,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'reason': reason,
      'referenceId': referenceId,
      'userId': userId,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory StockMovement.fromJson(Map<String, dynamic> json) {
    return StockMovement(
      id: json['id'],
      productId: json['productId'],
      type: json['type'],
      quantity: json['quantity'],
      unitPrice: json['unitPrice']?.toDouble(),
      reason: json['reason'],
      referenceId: json['referenceId'],
      userId: json['userId'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class LowStockAlert {
  final String id;
  final String productId;
  final String productName;
  final int currentStock;
  final int minStockLevel;
  final DateTime alertDate;
  final bool isRead;
  final bool isResolved;

  LowStockAlert({
    required this.id,
    required this.productId,
    required this.productName,
    required this.currentStock,
    required this.minStockLevel,
    required this.alertDate,
    this.isRead = false,
    this.isResolved = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'currentStock': currentStock,
      'minStockLevel': minStockLevel,
      'alertDate': alertDate.toIso8601String(),
      'isRead': isRead,
      'isResolved': isResolved,
    };
  }

  factory LowStockAlert.fromJson(Map<String, dynamic> json) {
    return LowStockAlert(
      id: json['id'],
      productId: json['productId'],
      productName: json['productName'],
      currentStock: json['currentStock'],
      minStockLevel: json['minStockLevel'],
      alertDate: DateTime.parse(json['alertDate']),
      isRead: json['isRead'] ?? false,
      isResolved: json['isResolved'] ?? false,
    );
  }
}
