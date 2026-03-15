import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_theater_booking/core/constants/app_colors.dart';
import '../bloc/movie_booking_bloc.dart';
import '../bloc/movie_booking_state.dart';
import 'seat_selection_page.dart';

class MovieDetailsPage extends StatelessWidget {
  const MovieDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MovieBookingBloc, MovieBookingState>(
        builder: (context, state) {
          if (state is MovieBookingInProgress && state.selectedMovie != null) {
            final movie = state.selectedMovie!;
            return Stack(
              children: [
                // Backdrop
                Positioned.fill(
                  child: Image.network(
                    movie.backdropPath,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.background.withValues(alpha: 0.5),
                          AppColors.background,
                        ],
                        stops: const [0, 0.4, 0.6],
                      ),
                    ),
                  ),
                ),

                // Content
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      leadingWidth: 70,
                      leading: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: CircleAvatar(
                          backgroundColor: Colors.black.withValues(alpha: 0.5),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      actions: [
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: CircleAvatar(
                            backgroundColor: Colors.black.withValues(alpha: 0.5),
                            child: IconButton(
                              icon: const Icon(Icons.favorite_border, color: Colors.white),
                              onPressed: () {},
                            ),
                          ),
                        ),
                      ],
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 200),
                            Text(
                              movie.title,
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.star, color: AppColors.primary, size: 20),
                                const SizedBox(width: 4),
                                Text(
                                  '${movie.rating} (1.2k Reviews)',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 16),
                                const Icon(Icons.access_time, color: AppColors.textSecondary, size: 20),
                                const SizedBox(width: 4),
                                Text(movie.duration),
                              ],
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 35,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: movie.genres.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: const EdgeInsets.only(right: 12),
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.grey),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(
                                      child: Text(
                                        movie.genres[index],
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              'Synopsis',
                              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 20),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              movie.synopsis,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              'Cast',
                              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 20),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 100,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: movie.cast.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: 80,
                                    margin: const EdgeInsets.only(right: 16),
                                    child: Column(
                                      children: [
                                        CircleAvatar(
                                          radius: 30,
                                          backgroundColor: AppColors.grey,
                                          child: Text(movie.cast[index][0]),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          movie.cast[index],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(fontSize: 10),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 100), // Space for button
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Bottom Button
                Positioned(
                  bottom: 24,
                  left: 24,
                  right: 24,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SeatSelectionPage(),
                        ),
                      );
                    },
                    child: const Text('Buy Ticket'),
                  ),
                ),
              ],
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
