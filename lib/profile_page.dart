import 'package:flutter/material.dart';
import 'booking_service.dart';

class MentalProfilePage extends StatefulWidget {
  final bool flag1;
  MentalProfilePage(this.flag1);

  @override
  State<MentalProfilePage> createState() => _MentalProfilePageState();
}

class _MentalProfilePageState extends State<MentalProfilePage> {
  final BookingService _bookingService = BookingService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.flag1 ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: widget.flag1 ? Colors.black : Colors.lightGreen,
        title: Text("My Profile", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(Icons.person,
                size: 80,
                color: widget.flag1 ? Colors.white : Colors.black),
            SizedBox(height: 20),
            Text("My Bookings",
                style: TextStyle(
                    fontSize: 18,
                    color: widget.flag1 ? Colors.white : Colors.black
                )),
            SizedBox(height: 10),
            Expanded(
              child: StreamBuilder(
                stream: _bookingService.getBookings(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                        child: Text('Error loading bookings',
                            style: TextStyle(color: widget.flag1 ? Colors.white : Colors.black))
                    );
                  }

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                        child: Text('No bookings yet.',
                            style: TextStyle(color: widget.flag1 ? Colors.white : Colors.black))
                    );
                  }

                  final bookings = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      final booking = bookings[index].data() as Map<String, dynamic>;
                      return Container(
                        padding: EdgeInsets.all(12),
                        margin: EdgeInsets.only(bottom: 8),
                        color: widget.flag1 ? Colors.grey[800] : Colors.grey[100],
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking['title'] ?? 'No Title',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: widget.flag1 ? Colors.white : Colors.black
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              booking['notes'] ?? 'No Notes',
                              style: TextStyle(color: widget.flag1 ? Colors.grey[300] : Colors.grey[700]),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Doctor: ${booking['doctorName']}',
                              style: TextStyle(color: widget.flag1 ? Colors.grey[400] : Colors.grey[600]),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}