import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Intern Dashboard',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const LoginPage(),
    );
  }
}


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Login"),),
        body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center ,
            children: [
              Text("Login",
              style : TextStyle(color: Colors.teal,
              fontSize: 35,
              fontWeight: FontWeight.bold),
              ),

            SizedBox(height: 15,),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Form(child: Column(
                children: [
                  TextFormField(keyboardType: TextInputType.emailAddress,
                   decoration:  InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "Enter Your Email",
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (String value){
              
                  },
                  validator: (value) {
                    return value!.isEmpty ? 'Please Enter Email Address' : null ;                },
                  ),
              
                SizedBox(height: 15,),
                
              
              
                TextFormField(keyboardType: TextInputType.visiblePassword,
                   decoration:  InputDecoration(
                    prefixIcon: Icon(Icons.password),
                    hintText: "Enter Your Password",
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (String value){
              
                  },
                  validator: (value) {
                    return value!.isEmpty ? 'Please Enter Password' : null ;                },
                  ),
              
              
                SizedBox(height: 35,),
                
                MaterialButton(
                  minWidth: double.infinity,
                onPressed: (){
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context)=> const DashboardScreen(),)
                  );
                },
                child: const Text("Login"),
                color: Colors.teal,
                textColor: Colors.white,
                )
              
                ],
              )),
            )

            ],
          ),
    );
  }
}


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  final String internName = "Raviteja Kolanu";
  final String referralCode = "raviteja2025";
  final int totalDonations = 5000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.teal,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text("Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              title: const Text("Leaderboard"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const LeaderboardPage()));
              },
            ),
            ListTile(
              title: const Text("Announcements"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const AnnouncementPage()));
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome, $internName",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Referral Code: $referralCode"),
            Text("Total Donations Raised: ₹$totalDonations"),
            const SizedBox(height: 25),
            const Text("Rewards Unlocked:", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Row(
              children: const [
                RewardCard(icon: Icons.star, label: "Bronze Badge"),
                SizedBox(width: 10),
                RewardCard(icon: Icons.emoji_events, label: "Top 5"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RewardCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const RewardCard({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.teal),
            const SizedBox(height: 5),
            Text(label),
          ],
        ),
      ),
    );
  }
}



class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  final List<Map<String, dynamic>> leaderboard = const [
    {"name": "Anjali", "score": 8000},
    {"name": "Ravi", "score": 7000},
    {"name": "Sneha", "score": 6500},
    {"name": "Nikhil", "score": 6000},
    {"name": "Aman", "score": 5500},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🏆 Leaderboard"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: leaderboard.length,
          itemBuilder: (context, index) {
            final user = leaderboard[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.teal.shade300,
                  child: Text(
                    "${index + 1}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  user["name"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text(
                  "₹${user["score"]}",
                  style: const TextStyle(
                      color: Colors.green, fontWeight: FontWeight.w600),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}



class AnnouncementPage extends StatelessWidget {
  const AnnouncementPage({super.key});

  final List<String> announcements = const [
  "🎉 New task: Share referral link with 3 friends!",
  "💡 Tip: Customize your profile for more visibility!",
  "📢 Top interns this week: Anjali & Raviteja!",
];


  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Announcements"),
      centerTitle: true,
      backgroundColor: Colors.teal,
    ),
    body: Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView.builder(
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const Icon(Icons.campaign, color: Colors.teal),
              title: Text(
                announcements[index],
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            ),
          );
        },
      ),
    ),
  );
}

}

