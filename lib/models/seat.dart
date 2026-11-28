class Seat {
  final String id;
  final String row;
  final int number;
  final bool isBooked;

  const Seat({
    required this.id,
    required this.row,
    required this.number,
    this.isBooked = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'row': row,
      'number': number,
      'isBooked': isBooked,
    };
  }

  factory Seat.fromJson(Map<String, dynamic> json) {
    return Seat(
      id: json['id'] as String,
      row: json['row'] as String,
      number: json['number'] as int,
      isBooked: json['isBooked'] as bool? ?? false,
    );
  }
}
