
import 'package:flutter/material.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  static const Color olive = Color(0xFF526400);

  static const List<Map<String, String>> tickets = [
    {
      'destination': 'Singapore',
      'airportCode': 'SIN',
      'date': '25 Nov 2026',
      'passenger': '1 Adult',
      'class': 'Economy',
      'bookingId': 'FT2026001',
    },
    {
      'destination': 'Tokyo',
      'airportCode': 'NRT',
      'date': '20 Dec 2026',
      'passenger': '1 Adult',
      'class': 'Business',
      'bookingId': 'FT2026002',
    },
    {
      'destination': 'Bangkok',
      'airportCode': 'BKK',
      'date': '15 Jan 2027',
      'passenger': '2 Adults',
      'class': 'Economy',
      'bookingId': 'FT2026003',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFF5),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: olive,
            foregroundColor: Colors.white,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('My Tickets'),
              background: Center(
                child: Icon(
                  Icons.flight_takeoff,
                  size: 70,
                  color: Colors.white70,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Your upcoming flights',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final ticket = tickets[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'FLIGHT TICKET',
                              style: TextStyle(
                                color: olive,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            const Text(
                              'Upcoming',
                              style: TextStyle(
                                color: olive,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'KUL',
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text('Kuala Lumpur'),
                              ],
                            ),

                            const Icon(
                              Icons.flight,
                              size: 30,
                              color: olive,
                            ),

                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.end,
                              children: [
                                Text(
                                  ticket['airportCode']!,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(ticket['destination']!),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),
                        const Divider(),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _TicketDetail(
                              title: 'DATE',
                              value: ticket['date']!,
                            ),
                            _TicketDetail(
                              title: 'PASSENGERS',
                              value: ticket['passenger']!,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _TicketDetail(
                              title: 'CLASS',
                              value: ticket['class']!,
                            ),
                            _TicketDetail(
                              title: 'BOOKING ID',
                              value: ticket['bookingId']!,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: tickets.length,
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }
}

class _TicketDetail extends StatelessWidget {
  final String title;
  final String value;

  const _TicketDetail({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

