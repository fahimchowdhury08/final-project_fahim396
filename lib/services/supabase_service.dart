import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/service.dart';
import '../models/booking.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  //SERVICES CRUD

  // READ - Get all services
  Future<List<Service>> getServices() async {
    final response = await _client
        .from('services')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((json) => Service.fromJson(json)).toList();
  }

  //BOOKINGS CRUD

  // CREATE - Add new booking
  Future<void> createBooking(Booking booking) async {
    await _client.from('bookings').insert(booking.toJson());
  }

  // READ - Get all bookings with service details
  Future<List<Booking>> getBookings() async {
    final response = await _client
        .from('bookings')
        .select('*, services(title, provider_name)')
        .order('created_at', ascending: false);

    return (response as List).map((json) => Booking.fromJson(json)).toList();
  }

  // UPDATE - Update booking status
  Future<void> updateBookingStatus(String id, String status) async {
    await _client.from('bookings').update({'status': status}).eq('id', id);
  }

  // DELETE - Delete booking
  Future<void> deleteBooking(String id) async {
    await _client.from('bookings').delete().eq('id', id);
  }
}
