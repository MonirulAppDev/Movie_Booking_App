import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart' as di;
import 'features/movie_booking/presentation/bloc/movie_booking_bloc.dart';
import 'features/movie_booking/presentation/bloc/movie_booking_event.dart';
import 'features/movie_booking/presentation/pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<MovieBookingBloc>()..add(GetMoviesEvent()),
      child: MaterialApp(
        title: 'Movie Ticket Booking',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const SplashPage(),
      ),
    );
  }
}
