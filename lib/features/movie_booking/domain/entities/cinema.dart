import 'package:equatable/equatable.dart';

class Cinema extends Equatable {
  final String id;
  final String name;
  final String location;
  final List<String> showTimes;

  const Cinema({
    required this.id,
    required this.name,
    required this.location,
    required this.showTimes,
  });

  @override
  List<Object?> get props => [id, name, location];
}
