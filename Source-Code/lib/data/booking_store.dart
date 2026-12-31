import 'package:material_ui/material_ui.dart';

import '../models/trial_booking.dart';

class BookingStore {
  static final ValueNotifier<List<TrialBooking>> bookings =
      ValueNotifier<List<TrialBooking>>([]);

  static void addBooking(TrialBooking booking) {
    bookings.value = [booking, ...bookings.value];
  }
}
