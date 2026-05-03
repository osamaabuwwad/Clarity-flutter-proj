import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'booking_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> doctorNames = [
    "Dr. Sara Al-Omari",
    "Dr. Ahmad Khoury",
    "Dr. Leen Haddad",
    "Dr. Fares Qasem",
    "Dr. Rania Suleiman",
  ];

  List<String> doctorSpecialties = [
    "Psychiatrist",
    "Clinical Psychologist",
    "Child Psychologist",
    "Counselor",
    "Therapist",
  ];

  List<String> doctorBios = [
    "CBT + medication management. Focus on anxiety, panic attacks, and sleep issues.",
    "Trauma-informed therapy (EMDR). Works with teens & young adults.",
    "Behavioral assessments, autism spectrum support, parent guidance.",
    "Short-term counseling for stress, relationships, and work burnout.",
    "Specialized in family therapy and couples counseling.",
  ];

  List<String> doctorRatings = [
    "4.8",
    "4.6",
    "4.9",
    "4.4",
    "4.7",
  ];

  bool flag1 = false;
  Color homeColor1 = Colors.lightGreen;
  Color homeColor2 = Colors.white;

  List<bool> showForm = [];
  List<bool> booked = [];
  List<TextEditingController> bookingTitleCtrls = [];
  List<TextEditingController> bookingNotesCtrls = [];

  List<String> savedTitle = [];
  List<String> savedNotes = [];

  @override
  void initState() {
    super.initState();
    int n = doctorNames.length;
    showForm = List<bool>.filled(n, false);
    booked = List<bool>.filled(n, false);
    bookingTitleCtrls = List.generate(n, (_) => TextEditingController());
    bookingNotesCtrls = List.generate(n, (_) => TextEditingController());
    savedTitle = List<String>.filled(n, "");
    savedNotes = List<String>.filled(n, "");
  }

  @override
  void dispose() {
    for (var c in bookingTitleCtrls) c.dispose();
    for (var c in bookingNotesCtrls) c.dispose();
    super.dispose();
  }
  final BookingService bookingService = BookingService();
  @override
  Widget build(BuildContext context) {
    if (flag1) {
      homeColor1 = Colors.black;
      homeColor2 = Colors.grey;
    } else {
      homeColor1 = Colors.lightGreen;
      homeColor2 = Colors.white;
    }
    return Scaffold(
      backgroundColor: homeColor2,
      appBar: AppBar(
        title: Text("Clarity", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 30)),
        centerTitle: true,
        backgroundColor: homeColor1,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Row(
                children: [Text("Quick Access "), Icon(Icons.settings)],
              ),
            ),
            ListTile(
              leading: Icon(Icons.edit),
              title: Text("Profile Page"),
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MentalProfilePage(flag1),
                    ),
                  );
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.power_settings_new),
              title: Text("Quit"),
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Switch(
                value: flag1,
                onChanged: (h) {
                  setState(() {
                    flag1 = h;
                  });
                },
              ),
              title: Text("Dark Mode"),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              for (int i = 0; i < doctorNames.length; i++)
                Container(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  width: 370,
                  decoration: BoxDecoration(
                    color: flag1 ? Colors.black : Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doctorNames[i], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        SizedBox(height: 4),
                        Text(doctorSpecialties[i], style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                        SizedBox(height: 4),
                        Text(doctorBios[i], style: TextStyle(fontSize: 14)),
                        SizedBox(height: 14),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow),
                            Text(doctorRatings[i] + "/5"),
                            Spacer(),
                            SizedBox(
                              width: 160,
                              height: 45,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    showForm[i] = !showForm[i];
                                  });
                                },
                                style: ElevatedButton.styleFrom(backgroundColor: homeColor1),
                                child: Text(
                                  showForm[i] ? "Hide Form" : "Confirm Booking",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ].toList(),
                        ),
                        if (showForm[i]) ...[
                          SizedBox(height: 12),
                          TextField(
                            controller: bookingTitleCtrls[i],
                            decoration: InputDecoration(
                              labelText: "Booking Title",
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.title),
                            ),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            controller: bookingNotesCtrls[i],
                            maxLines: 2,
                            decoration: InputDecoration(
                              labelText: "Notes",
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.note_alt_outlined),
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    String title = bookingTitleCtrls[i].text.trim();
                                    String notes = bookingNotesCtrls[i].text.trim();

                                    if (title.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Please enter a booking title.")),
                                      );
                                      return;
                                    }

                                    // Save to Firestore
                                    await bookingService.saveBooking(doctorNames[i], title, notes);

                                    // Update local UI state
                                    setState(() {
                                      booked[i] = true;
                                      savedTitle[i] = title;
                                      savedNotes[i] = notes;
                                      showForm[i] = false;
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text("Booked ${doctorNames[i]} successfully!")),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: homeColor1),
                                  child: Text("Save Booking", style: TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> confirmBooking(String doctorName) async {}
}
