import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:movie_theater_booking/core/constants/app_colors.dart';
import '../bloc/movie_booking_bloc.dart';
import '../bloc/movie_booking_event.dart';
import '../bloc/movie_booking_state.dart';
import 'ticket_page.dart';

class SeatSelectionPage extends StatefulWidget {
  const SeatSelectionPage({super.key});

  @override
  State<SeatSelectionPage> createState() => _SeatSelectionPageState();
}

class _SeatSelectionPageState extends State<SeatSelectionPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Select Seat'),
        centerTitle: true,
      ),
      body: BlocBuilder<MovieBookingBloc, MovieBookingState>(
        builder: (context, state) {
          if (state is MovieBookingInProgress) {
            return Column(
              children: [
                const SizedBox(height: 20),
                // Curved Screen
                Center(
                  child: Column(
                    children: [
                      CustomPaint(
                        size: Size(MediaQuery.of(context).size.width * 0.8, 40),
                        painter: ScreenPainter(),
                      ),
                      const Text('Cinema Screen', 
                        style: TextStyle(
                          color: AppColors.textSecondary, 
                          fontSize: 12,
                          letterSpacing: 2,
                        )
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Seating Layout
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Seats divided into sections
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left Section (4 columns)
                              _buildSeatSection(context, state, 1, 4, 8),
                              const SizedBox(width: 40), // Path/Walkway
                              // Right Section (4 columns)
                              _buildSeatSection(context, state, 5, 8, 8),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        // Legend
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildLegendItem('Available', AppColors.seatAvailable),
                            const SizedBox(width: 20),
                            _buildLegendItem('Selected', AppColors.seatSelected),
                            const SizedBox(width: 20),
                            _buildLegendItem('Reserved', AppColors.seatReserved),
                          ],
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),

                // Date & Time selection (Bottom Panel)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 20,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Date Picker
                      SizedBox(
                        height: 70,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 7,
                          itemBuilder: (context, index) {
                            final date = DateTime.now().add(Duration(days: index));
                            final isSelected = DateFormat('dd').format(date) == DateFormat('dd').format(selectedDate);
                            return GestureDetector(
                              onTap: () => setState(() => selectedDate = date),
                              child: Container(
                                width: 55,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primary : Colors.transparent,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: isSelected ? AppColors.primary : AppColors.grey.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat('EEE').format(date),
                                      style: TextStyle(
                                        color: isSelected ? Colors.black : AppColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      DateFormat('dd').format(date),
                                      style: TextStyle(
                                        color: isSelected ? Colors.black : Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Time Picker
                      if (state.cinemas != null && state.cinemas!.isNotEmpty)
                        SizedBox(
                          height: 45,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.cinemas![0].showTimes.length,
                            itemBuilder: (context, index) {
                              final time = state.cinemas![0].showTimes[index];
                              final isSelected = state.selectedShowTime == time;
                              return GestureDetector(
                                onTap: () => context.read<MovieBookingBloc>().add(SelectShowTimeEvent(time)),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primary : Colors.transparent,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected ? AppColors.primary : AppColors.grey.withValues(alpha: 0.3),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      time,
                                      style: TextStyle(
                                        color: isSelected ? Colors.black : Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 32),

                      // Bottom Summary
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Total Price', style: TextStyle(color: AppColors.textSecondary)),
                              Text(
                                '\$${(state.selectedSeats.length * 12.50).toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 26, 
                                  fontWeight: FontWeight.bold, 
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 180,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: state.selectedSeats.isNotEmpty && state.selectedShowTime != null
                                  ? () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const TicketPage(),
                                        ),
                                      );
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('Buy Ticket', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
                    ],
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

  Widget _buildSeatSection(BuildContext context, MovieBookingInProgress state, int startCol, int endCol, int rows) {
    return Column(
      children: List.generate(rows, (rowIdx) {
        return Row(
          children: List.generate(endCol - startCol + 1, (colIdx) {
            final col = startCol + colIdx;
            final seatId = '${String.fromCharCode(65 + rowIdx)}$col'; // A1, A2, etc.
            final isSelected = state.selectedSeats.contains(seatId);
            final isReserved = (rowIdx + col) % 7 == 0;

            return GestureDetector(
              onTap: isReserved
                  ? null
                  : () => context.read<MovieBookingBloc>().add(ToggleSeatEvent(seatId)),
              child: Container(
                width: 30,
                height: 30,
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isReserved
                      ? AppColors.seatReserved
                      : isSelected
                          ? AppColors.seatSelected
                          : AppColors.seatAvailable,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      spreadRadius: 1,
                    )
                  ] : null,
                ),
                child: Center(
                  child: Text(
                    seatId,
                    style: TextStyle(
                      fontSize: 8,
                      color: isSelected ? Colors.black : Colors.white24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      }),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
      ],
    );
  }
}

class ScreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, -10, size.width, size.height);

    // Glow effect
    final shadowPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
