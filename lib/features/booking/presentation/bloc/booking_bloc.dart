import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; 
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/court_entity.dart';

abstract class BookingEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadCourts extends BookingEvent {}

class FilterCourts extends BookingEvent {
  final String area;
  FilterCourts(this.area);
  @override
  List<Object> get props => [area];
}

class AddBooking extends BookingEvent {
  final String courtName;
  final String date;
  final String timeSlot;
  AddBooking({required this.courtName, required this.date, required this.timeSlot});
  @override
  List<Object> get props => [courtName, date, timeSlot];
}

class CancelBooking extends BookingEvent {
  final String bookingId;
  CancelBooking(this.bookingId);
  @override
  List<Object> get props => [bookingId];
}

abstract class BookingState extends Equatable {
  @override
  List<Object> get props => [];
}

class BookingLoading extends BookingState {}
class BookingSuccess extends BookingState {
  final List<Court> courts; 
  BookingSuccess(this.courts); 
  @override
  List<Object> get props => [courts];
}
class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
  @override
  List<Object> get props => [message];
}

class BookingLoaded extends BookingState {
  final List<Court> courts;
  BookingLoaded(this.courts);
  @override
  List<Object> get props => [courts];
}

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final List<Court> _allCourts = [
    const Court(id: '1', name: 'Zed FC', location: 'Zed Club, Zayed', price: 300, imageUrl: 'assets/zayed3court.jpg', description: "Experience world-class facilities at one of Egypt's premier football hubs. Featuring professional-grade artificial turf, stadium-quality floodlights, and spacious changing rooms. Perfect for competitive matches and high-intensity training sessions."),
    const Court(id: '2', name: 'Ghool Pitch', location: 'District 11, Zayed', price: 280, imageUrl: 'assets/zayed2court.jpg', description: "Known for its high-energy atmosphere and excellent turf quality. Ghool Pitch offers a compact, fast-paced playing experience ideal for 5-a-side or 7-a-side games. A favorite for local tournaments under the lights."),
    const Court(id: '3', name: 'Club 13', location: 'District 13, Zayed', price: 320, imageUrl: 'assets/zayedcourt.webp', description: "A premium community sports destination in the heart of Zayed. Club 13 provides a family-friendly environment with well-maintained pitches and comfortable spectator seating. The perfect balance between professional play and social fun."),
    const Court(id: '4', name: 'Club 7', location: 'Degla, Maadi', price: 350, imageUrl: 'assets/maadicourt.jpg', description: "Maadi’s iconic multi-sport complex. This court is famous for its lush surroundings and top-tier maintenance. Whether it's a casual game with friends or a corporate league, Club 7 offers an elite footballing experience with great amenities."),
    const Court(id: '5', name: 'Victoria Field', location: 'Victoria, Maadi', price: 350, imageUrl: 'assets/maadi2court.jpg', description: "A hidden gem in Maadi featuring a high-quality surface designed for durability and performance. Victoria Field is known for its privacy and focused environment, making it the go-to spot for teams looking to improve their tactics."),
  ];

  BookingBloc() : super(BookingLoading()) {
    on<LoadCourts>((event, emit) async {
      emit(BookingLoading());
      await Future.delayed(const Duration(milliseconds: 500));
      emit(BookingLoaded(_allCourts));
    });

    on<FilterCourts>((event, emit) {
      if (event.area == "All") {
        emit(BookingLoaded(_allCourts));
      } else {
        final filteredList = _allCourts
            .where((court) => court.location.toLowerCase().contains(event.area.toLowerCase()))
            .toList();
        emit(BookingLoaded(filteredList));
      }
    });

    on<AddBooking>((event, emit) async {
      try {
        final userId = _auth.currentUser?.uid;
        if (userId == null) {
          emit(BookingError("User not logged in"));
          return;
        }

        String dateTimeString = "${event.date} at ${event.timeSlot}";

        await _firestore
            .collection('users')
            .doc(userId)
            .collection('reservations')
            .add({
          'arenaName': event.courtName,
          'dateTime': dateTimeString,
          'timestamp': FieldValue.serverTimestamp(),
        });

emit(BookingSuccess(_allCourts));       
      } catch (e) {
        emit(BookingError(e.toString()));
      }
    });

    on<CancelBooking>((event, emit) async {
      try {
        final userId = _auth.currentUser?.uid;
        if (userId == null) return;

        await _firestore
            .collection('users')
            .doc(userId)
            .collection('reservations')
            .doc(event.bookingId)
            .delete();
            
      } catch (e) {
        print("Error deleting booking: $e");
      }
    });
  }
}