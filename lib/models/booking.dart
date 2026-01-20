class Booking {
  final String id;
  final String serviceId;
  final String customerName;
  final String customerPhone;
  final DateTime bookingDate;
  final String address;
  final String status;
  final DateTime createdAt;
  final String? serviceTitle;
  final String? providerName;

  Booking({
    required this.id,
    required this.serviceId,
    required this.customerName,
    required this.customerPhone,
    required this.bookingDate,
    required this.address,
    required this.status,
    required this.createdAt,
    this.serviceTitle,
    this.providerName,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      serviceId: json['service_id'],
      customerName: json['customer_name'],
      customerPhone: json['customer_phone'],
      bookingDate: DateTime.parse(json['booking_date']),
      address: json['address'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      serviceTitle: json['services']?['title'],
      providerName: json['services']?['provider_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'service_id': serviceId,
      'customer_name': customerName,
      'customer_phone': customerPhone,
      'booking_date': bookingDate.toIso8601String().split('T')[0],
      'address': address,
      'status': status,
    };
  }
}