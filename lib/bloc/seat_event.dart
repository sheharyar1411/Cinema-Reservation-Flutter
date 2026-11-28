import 'package:equatable/equatable.dart';

abstract class SeatEvent extends Equatable {
  const SeatEvent();

  @override
  List<Object?> get props => [];
}

class ToggleSeatEvent extends SeatEvent {
  final String seatId;

  const ToggleSeatEvent(this.seatId);

  @override
  List<Object?> get props => [seatId];
}

class BookSeatsEvent extends SeatEvent {
  const BookSeatsEvent();
}

class ClearErrorMessageEvent extends SeatEvent {
  const ClearErrorMessageEvent();
}
