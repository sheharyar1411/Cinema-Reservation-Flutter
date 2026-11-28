# Cinema Seat Selection Application

A cinema seat booking application developed using Flutter and `flutter_bloc` state management. This project implements an interactive 6 × 8 cinema seat layout with real-time seat selection, reservation limits, dynamic pricing calculation, and clean separation between UI and business logic.

---

## Features

- **6 × 8 Cinema Seat Grid**: Realistic theatre layout featuring 6 rows (A through F) and 8 columns (1 through 8) with a center aisle and cinema screen indicator.
- **Booked Seats (Disabled)**: Pre-booked seats are displayed in a disabled state and cannot be selected.
- **Tap to Select / Deselect**: Easy single-tap toggling to pick or unpick any available seat.
- **5-Seat Selection Limit**: Enforces a maximum selection of 5 seats. Attempting to select a 6th seat displays a SnackBar alert warning the user.
- **Dynamic Color Updates**: Distinct visual styling for Available (subtle outline), Selected (vibrant amber glow), and Booked (muted dark grey).
- **Live Seat Numbers Display**: Real-time display showing currently selected seats (e.g., `A1, A2, B4`) or `None`.
- **Dynamic Price Calculation**: Automatically calculates the total cost at Rs. 800 per seat. Deselecting any seat immediately updates the total price.
- **Conditional Action Button**: The "Book Now" button remains disabled until at least one seat is selected.
- **State Preservation**: Uses the BLoC pattern so selected seats and totals remain intact during widget rebuilds.
- **Booking Confirmation**: Interactive confirmation dialog summarizing selected seats, price per seat, and total amount before finalizing the booking.

---

## Folder Structure

The project follows a clean architectural structure separating models, data services, state management, and user interface:

```text
lib/
├── bloc/
│   ├── seat_bloc.dart          # Manages business logic and state transitions
│   ├── seat_event.dart         # Defines user events (ToggleSeat, BookSeats, ClearError)
│   └── seat_state.dart         # Holds immutable state (bookedSeats, selectedSeats, totalPrice)
├── models/
│   └── seat.dart               # Seat data model with toJson and fromJson
├── screens/
│   └── seat_selection_screen.dart # Main screen with grid, summary bar, and dialog
├── services/
│   └── seat_service.dart       # Mock service providing initial booked seat data
├── utils/
│   └── constants.dart          # Constants for seat pricing (Rs. 800) and limits (5)
├── widgets/
│   ├── cinema_screen_view.dart # Visual curved screen indicator
│   ├── seat_item.dart          # Individual interactive seat widget
│   └── seat_legend.dart        # Legend explaining seat status colors
└── main.dart                   # Application entry point with theme and BlocProvider
```

---

## Getting Started

### Prerequisites
- Flutter SDK (version 3.13.0 or higher)
- Dart SDK (version 3.0.0 or higher)

### Setup & Run Instructions

1. Clone or open the repository in your terminal:
   ```bash
   cd flutter_application_2
   ```

2. Fetch the required dependencies:
   ```bash
   flutter pub get
   ```

3. Run code analysis to ensure 0 errors and 0 warnings:
   ```bash
   flutter analyze
   ```

4. Launch the application on your connected device, emulator, or Chrome:
   ```bash
   flutter run
   ```

---

## Viva & Interview Q&A Preparation Notes

### Q1: Why did you choose BLoC (`flutter_bloc`) over `setState`?
**Answer**:
While `setState` is suitable for trivial local widgets, `flutter_bloc` provides a clear separation of concerns by isolating business logic (validation of seat limits, dynamic price calculation, and reservation management) from the UI widget tree. This makes the code testable, maintainable, and prevents unnecessary widget rebuilds.

### Q2: What is the difference between `BlocBuilder`, `BlocListener`, and `BlocConsumer`?
**Answer**:
- `BlocBuilder`: Exclusively handles rebuilding widgets in response to new states. It should be a pure function without side-effects.
- `BlocListener`: Listens for state changes to perform one-off side-effects such as showing a `SnackBar`, displaying an `AlertDialog`, or navigating to another screen.
- `BlocConsumer`: Combines both `BlocBuilder` and `BlocListener` in a single widget. In this project, `BlocConsumer` is used in `SeatSelectionScreen` to both render the seat grid/price summary (`builder`) and show the 6th seat warning `SnackBar` (`listener`).

### Q3: Why is `Equatable` used in `SeatEvent` and `SeatState`?
**Answer**:
In Dart, two instances of a class are compared by memory reference by default (`identical`), not by property values. `Equatable` overrides the `==` operator and `hashCode` based on the getters provided in `props`. This prevents BLoC from emitting redundant state transitions when the underlying data has not changed.

### Q4: How is the maximum 5-seat limit enforced and how does the 6th seat show a SnackBar?
**Answer**:
Inside `SeatBloc._onToggleSeat`:
1. When a seat is tapped that is not already selected, the bloc checks `if (state.selectedSeats.length >= 5)`.
2. If true, the bloc emits a `SeatState` containing `errorMessage: 'You can only select up to 5 seats.'`.
3. The `BlocListener` in the screen detects `state.errorMessage != null`, triggers `ScaffoldMessenger.of(context).showSnackBar()`, and dispatches `ClearErrorMessageEvent()` so subsequent attempts continue to trigger the warning correctly.

### Q5: Why do selected seats remain selected when the widget rebuilds?
**Answer**:
State is stored in the `SeatBloc`, which is provided above the `MaterialApp` or screen using `BlocProvider`. Because the BLoC instance resides outside the screen's temporary widget rebuild lifecycle, any rebuild (e.g., caused by animations, keyboard opening, or screen rotation) queries the persistent state from the BLoC and renders the exact same selected seats.

### Q6: How is the dynamic price calculated?
**Answer**:
`SeatState` provides a getter `int get totalPrice => selectedSeats.length * AppConstants.seatPrice;` where `seatPrice` is Rs. 800. Whenever an available seat is selected or an existing seat is deselected, `selectedSeats` is updated and a new immutable state is emitted. Flutter's reactive binding immediately re-renders the text displaying `Rs. ${state.totalPrice}`.

### Q7: How is the "Book Now" button disabled when no seat is selected?
**Answer**:
In Flutter, passing `null` to the `onPressed` callback of an `ElevatedButton` automatically puts it into a disabled visual and functional state. The condition is expressed as:
```dart
onPressed: state.canBook ? () => _showBookingConfirmationDialog(context, state) : null
```
where `bool get canBook => selectedSeats.isNotEmpty;`.
