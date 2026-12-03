import 'package:equatable/equatable.dart';

class Court extends Equatable {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double price;
  final String description;

  const Court({
    required this.id, 
    required this.name, 
    required this.location, 
    required this.imageUrl, 
    required this.price, 
    required this.description,
  });

  @override
  List<Object?> get props => [id, name, location, imageUrl, price, description];
}