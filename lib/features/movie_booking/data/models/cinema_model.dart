import '../../domain/entities/cinema.dart';

class CinemaModel extends Cinema {
  const CinemaModel({
    required super.id,
    required super.name,
    required super.location,
    required super.showTimes,
  });

  factory CinemaModel.fromJson(Map<String, dynamic> json) {
    return CinemaModel(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      showTimes: List<String>.from(json['showTimes']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'showTimes': showTimes,
    };
  }
}
