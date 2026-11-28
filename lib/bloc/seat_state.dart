import 'package:equatable/equatable.dart';
import '../utils/constants.dart';

class SeatState extends Equatable {
  final List<String> bookedSeats;
  final List<String> selectedSeats;
  final String? errorMessage;
  final bool bookingSuccess;

  const SeatState({
    required this.bookedSeats,
    required this.selectedSeats,
    this.errorMessage,
    this.bookingSuccess = false,
  });

  int get totalPrice => selectedSeats.length * AppConstants.seatPrice;

  bool get canBook => selectedSeats.isNotEmpty;

  SeatState copyWith({
    List<String>? bookedSeats,
    List<String>? selectedSeats,
    String? errorMessage,
    bool clearError = false,
    bool? bookingSuccess,
  }) {
    return SeatState(
      bookedSeats: bookedSeats ?? this.bookedSeats,
      selectedSeats: selectedSeats ?? this.selectedSeats,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      bookingSuccess: bookingSuccess ?? false,
    );
  }

  @override
  List<Object?> get props => [
        bookedSeats,
        selectedSeats,
        errorMessage,
        bookingSuccess,
      ];
}
