import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/seat_service.dart';
import '../utils/constants.dart';
import 'seat_event.dart';
import 'seat_state.dart';

class SeatBloc extends Bloc<SeatEvent, SeatState> {
  final SeatService seatService;

  SeatBloc({SeatService? seatService})
      : seatService = seatService ?? SeatService(),
        super(
          SeatState(
            bookedSeats: (seatService ?? SeatService()).getInitialBookedSeats(),
            selectedSeats: const [],
          ),
        ) {
    on<ToggleSeatEvent>(_onToggleSeat);
    on<BookSeatsEvent>(_onBookSeats);
    on<ClearErrorMessageEvent>(_onClearErrorMessage);
  }

  void _onToggleSeat(ToggleSeatEvent event, Emitter<SeatState> emit) {
    final seatId = event.seatId;

    if (state.bookedSeats.contains(seatId)) {
      return;
    }

    if (state.selectedSeats.contains(seatId)) {
      final updatedList = List<String>.from(state.selectedSeats)
        ..remove(seatId);
      emit(
        state.copyWith(
          selectedSeats: updatedList,
          clearError: true,
        ),
      );
    } else {
      if (state.selectedSeats.length >= AppConstants.maxSelectableSeats) {
        emit(
          state.copyWith(
            errorMessage:
                'You can only select up to ${AppConstants.maxSelectableSeats} seats.',
          ),
        );
      } else {
        final updatedList = List<String>.from(state.selectedSeats)
          ..add(seatId)
          ..sort();
        emit(
          state.copyWith(
            selectedSeats: updatedList,
            clearError: true,
          ),
        );
      }
    }
  }

  void _onBookSeats(BookSeatsEvent event, Emitter<SeatState> emit) {
    if (state.selectedSeats.isEmpty) return;

    final updatedBooked = List<String>.from(state.bookedSeats)
      ..addAll(state.selectedSeats);
    emit(
      state.copyWith(
        bookedSeats: updatedBooked,
        selectedSeats: [],
        clearError: true,
        bookingSuccess: true,
      ),
    );
  }

  void _onClearErrorMessage(
    ClearErrorMessageEvent event,
    Emitter<SeatState> emit,
  ) {
    emit(state.copyWith(clearError: true));
  }
}
