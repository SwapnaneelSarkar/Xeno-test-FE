// Authentication Response Models
class LoginResponse {
  final bool success;
  final String message;
  final String? token;
  final User? user;
  
  LoginResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });
  
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class RegisterResponse {
  final bool success;
  final String message;
  final String? token;
  final User? user;
  
  RegisterResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
  });
  
  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class User {
  final String id;
  final String email;
  final String name;
  final String? shopDomain;
  
  User({
    required this.id,
    required this.email,
    required this.name,
    this.shopDomain,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      shopDomain: json['shopDomain'],
    );
  }
}

// Pagination Models
class PaginationInfo {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final bool hasNextPage;
  final bool hasPreviousPage;
  
  PaginationInfo({
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });
  
  factory PaginationInfo.fromJson(Map<String, dynamic> json) {
    return PaginationInfo(
      currentPage: json['currentPage'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      totalItems: json['totalItems'] ?? 0,
      itemsPerPage: json['itemsPerPage'] ?? 25,
      hasNextPage: json['hasNextPage'] ?? false,
      hasPreviousPage: json['hasPreviousPage'] ?? false,
    );
  }
}

// Shopify Data Models
class OrdersResponse {
  final List<Order> orders;
  final PaginationInfo pagination;
  
  OrdersResponse({
    required this.orders,
    required this.pagination,
  });
  
  factory OrdersResponse.fromJson(Map<String, dynamic> json) {
    return OrdersResponse(
      orders: (json['orders'] as List?)
          ?.map((e) => Order.fromJson(e))
          .toList() ?? [],
      pagination: PaginationInfo.fromJson(json['pagination'] ?? {}),
    );
  }
}

class Order {
  final String id;
  final String shopifyId;
  final String? customerShopifyId;
  final String? orderNumber;
  final String? email;
  final String? totalPrice;
  final String? subtotalPrice;
  final String? taxPrice;
  final String currency;
  final String? financialStatus;
  final String? fulfillmentStatus;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String tenantId;
  
  Order({
    required this.id,
    required this.shopifyId,
    this.customerShopifyId,
    this.orderNumber,
    this.email,
    this.totalPrice,
    this.subtotalPrice,
    this.taxPrice,
    required this.currency,
    this.financialStatus,
    this.fulfillmentStatus,
    required this.createdAt,
    this.updatedAt,
    required this.tenantId,
  });
  
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      shopifyId: json['shopifyId'] ?? '',
      customerShopifyId: json['customerShopifyId'],
      orderNumber: json['orderNumber'],
      email: json['email'],
      totalPrice: json['totalPrice'],
      subtotalPrice: json['subtotalPrice'],
      taxPrice: json['taxPrice'],
      currency: json['currency'] ?? 'USD',
      financialStatus: json['financialStatus'],
      fulfillmentStatus: json['fulfillmentStatus'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : null,
      tenantId: json['tenantId'] ?? '',
    );
  }
}

class ProductsResponse {
  final List<Product> products;
  final PaginationInfo pagination;
  
  ProductsResponse({
    required this.products,
    required this.pagination,
  });
  
  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      products: (json['products'] as List?)
          ?.map((e) => Product.fromJson(e))
          .toList() ?? [],
      pagination: PaginationInfo.fromJson(json['pagination'] ?? {}),
    );
  }
}

class Product {
  final String id;
  final String shopifyId;
  final String? title;
  final String? handle;
  final String? vendor;
  final String? productType;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String tenantId;
  
  Product({
    required this.id,
    required this.shopifyId,
    this.title,
    this.handle,
    this.vendor,
    this.productType,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.tenantId,
  });
  
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      shopifyId: json['shopifyId'] ?? '',
      title: json['title'],
      handle: json['handle'],
      vendor: json['vendor'],
      productType: json['productType'],
      status: json['status'] ?? 'active',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      tenantId: json['tenantId'] ?? '',
    );
  }
}

class CustomersResponse {
  final List<Customer> customers;
  final PaginationInfo pagination;
  
  CustomersResponse({
    required this.customers,
    required this.pagination,
  });
  
  factory CustomersResponse.fromJson(Map<String, dynamic> json) {
    return CustomersResponse(
      customers: (json['customers'] as List?)
          ?.map((e) => Customer.fromJson(e))
          .toList() ?? [],
      pagination: PaginationInfo.fromJson(json['pagination'] ?? {}),
    );
  }
}

class Customer {
  final String id;
  final String shopifyId;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String tenantId;
  
  Customer({
    required this.id,
    required this.shopifyId,
    this.email,
    this.firstName,
    this.lastName,
    this.phone,
    required this.createdAt,
    required this.updatedAt,
    required this.tenantId,
  });
  
  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] ?? '',
      shopifyId: json['shopifyId'] ?? '',
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      phone: json['phone'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      tenantId: json['tenantId'] ?? '',
    );
  }
}

// Dashboard Metrics Models
class DashboardMetrics {
  final int totalCustomers;
  final int totalOrders;
  final int totalProducts;
  final double totalRevenue;
  final double webhookSuccessRate;
  final List<OrdersByDay> ordersByDay;
  final List<TopCustomer> topCustomers;
  final DateRange period;
  
  DashboardMetrics({
    required this.totalCustomers,
    required this.totalOrders,
    required this.totalProducts,
    required this.totalRevenue,
    required this.webhookSuccessRate,
    required this.ordersByDay,
    required this.topCustomers,
    required this.period,
  });
  
  factory DashboardMetrics.fromJson(Map<String, dynamic> json) {
    return DashboardMetrics(
      totalCustomers: json['totalCustomers'] ?? 0,
      totalOrders: json['totalOrders'] ?? 0,
      totalProducts: json['totalProducts'] ?? 0,
      totalRevenue: (json['totalRevenue'] ?? 0).toDouble(),
      webhookSuccessRate: (json['webhookSuccessRate'] ?? 0).toDouble(),
      ordersByDay: (json['ordersByDay'] as List?)
          ?.map((e) => OrdersByDay.fromJson(e))
          .toList() ?? [],
      topCustomers: (json['topCustomers'] as List?)
          ?.map((e) => TopCustomer.fromJson(e))
          .toList() ?? [],
      period: DateRange.fromJson(json['period'] ?? {}),
    );
  }
}

class OrdersByDay {
  final String day;
  final int orders;
  final double revenue;
  
  OrdersByDay({
    required this.day,
    required this.orders,
    required this.revenue,
  });
  
  factory OrdersByDay.fromJson(Map<String, dynamic> json) {
    return OrdersByDay(
      day: json['day'] ?? '',
      orders: json['orders'] ?? 0,
      revenue: (json['revenue'] ?? 0).toDouble(),
    );
  }
}

class TopCustomer {
  final String email;
  final String firstName;
  final String lastName;
  final double totalSpend;
  
  TopCustomer({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.totalSpend,
  });
  
  factory TopCustomer.fromJson(Map<String, dynamic> json) {
    return TopCustomer(
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      totalSpend: (json['totalSpend'] ?? 0).toDouble(),
    );
  }
}

class DateRange {
  final String from;
  final String to;
  
  DateRange({
    required this.from,
    required this.to,
  });
  
  factory DateRange.fromJson(Map<String, dynamic> json) {
    return DateRange(
      from: json['from'] ?? '',
      to: json['to'] ?? '',
    );
  }
}

// Webhook Management Models
class WebhookEventsResponse {
  final List<WebhookEvent> events;
  final PaginationInfo pagination;
  
  WebhookEventsResponse({
    required this.events,
    required this.pagination,
  });
  
  factory WebhookEventsResponse.fromJson(Map<String, dynamic> json) {
    return WebhookEventsResponse(
      events: (json['events'] as List?)
          ?.map((e) => WebhookEvent.fromJson(e))
          .toList() ?? [],
      pagination: PaginationInfo.fromJson(json['pagination'] ?? {}),
    );
  }
}

class WebhookEvent {
  final String id;
  final String? tenantId;
  final String shopifyId;
  final String topic;
  final Map<String, dynamic> payload;
  final bool processed;
  final DateTime? processedAt;
  final String? errorMessage;
  final DateTime createdAt;
  
  WebhookEvent({
    required this.id,
    this.tenantId,
    required this.shopifyId,
    required this.topic,
    required this.payload,
    required this.processed,
    this.processedAt,
    this.errorMessage,
    required this.createdAt,
  });
  
  factory WebhookEvent.fromJson(Map<String, dynamic> json) {
    return WebhookEvent(
      id: json['id'] ?? '',
      tenantId: json['tenantId'],
      shopifyId: json['shopifyId'] ?? '',
      topic: json['topic'] ?? '',
      payload: json['payload'] ?? {},
      processed: json['processed'] ?? false,
      processedAt: json['processedAt'] != null 
          ? DateTime.parse(json['processedAt']) 
          : null,
      errorMessage: json['errorMessage'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

class RetryResponse {
  final bool success;
  final String message;
  final WebhookEvent? event;
  
  RetryResponse({
    required this.success,
    required this.message,
    this.event,
  });
  
  factory RetryResponse.fromJson(Map<String, dynamic> json) {
    return RetryResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      event: json['event'] != null 
          ? WebhookEvent.fromJson(json['event']) 
          : null,
    );
  }
}

class WebhookStats {
  final int totalEvents;
  final int processedEvents;
  final int failedEvents;
  final int pendingEvents;
  final double successRate;
  final Map<String, int> eventsByTopic;
  final Map<String, int> eventsByStatus;
  
  WebhookStats({
    required this.totalEvents,
    required this.processedEvents,
    required this.failedEvents,
    required this.pendingEvents,
    required this.successRate,
    required this.eventsByTopic,
    required this.eventsByStatus,
  });
  
  factory WebhookStats.fromJson(Map<String, dynamic> json) {
    return WebhookStats(
      totalEvents: json['totalEvents'] ?? 0,
      processedEvents: json['processedEvents'] ?? 0,
      failedEvents: json['failedEvents'] ?? 0,
      pendingEvents: json['pendingEvents'] ?? 0,
      successRate: (json['successRate'] ?? 0).toDouble(),
      eventsByTopic: Map<String, int>.from(json['eventsByTopic'] ?? {}),
      eventsByStatus: Map<String, int>.from(json['eventsByStatus'] ?? {}),
    );
  }
}
