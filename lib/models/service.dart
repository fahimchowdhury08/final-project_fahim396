class Service {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String providerName;
  final String? providerPhone;
  final DateTime createdAt;

  Service({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.providerName,
    this.providerPhone,
    required this.createdAt,
  });

  // Convert JSON from Supabase to Service object
  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      providerName: json['provider_name'],
      providerPhone: json['provider_phone'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  // Convert Service object to JSON for Supabase
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'provider_name': providerName,
      'provider_phone': providerPhone,
    };
  }
}
