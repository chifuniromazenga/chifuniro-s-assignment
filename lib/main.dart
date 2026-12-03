
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Main application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AgentProfilePage(),
    );
  }
}

// Agent profile page
class AgentProfilePage extends StatelessWidget {
  const AgentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F0F0),

      appBar: AppBar(
        title: const Text('Agent Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF3F0F0),
        leading: const Icon(Icons.arrow_back),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: const [
              AgentInfo(),
              SizedBox(height: 20),
              AgentStats(),
              SizedBox(height: 20),
              ContactSection(),
              SizedBox(height: 25),
              PropertySection(),
              SizedBox(height: 25),
              ReviewSection(),
            ],
          ),
        ),
      ),
    );
  }
}

// Agent information
class AgentInfo extends StatelessWidget {
  const AgentInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CircleAvatar(
          radius: 35,
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=200',
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Niro Smith',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(Icons.verified, size: 16),
          ],
        ),

        const Text(
          'Furax Real Estate',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

// Agent statistics
class AgentStats extends StatelessWidget {
  const AgentStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        Column(
          children: [
            Text('200', style: TextStyle(fontSize: 20)),
            Text('Properties'),
          ],
        ),

        Column(
          children: [
            Text('90', style: TextStyle(fontSize: 20)),
            Text('Deals'),
          ],
        ),

        Column(
          children: [
            Text('10', style: TextStyle(fontSize: 20)),
            Text('Years'),
          ],
        ),
      ],
    );
  }
}

// Call and message buttons
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.phone),
            label: const Text('Call'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Message'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

// Property listings
class PropertySection extends StatelessWidget {
  const PropertySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Active Listings',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=400',
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'sigelege villa',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Downtown District',
                            style: TextStyle(fontSize: 11),
                          ),
                          Text('Mk2,400,000'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=400',
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Le home villa',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Beverly Hills',
                            style: TextStyle(fontSize: 11),
                          ),
                          Text('Mk3,800,000'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Customer reviews
class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reviews',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
                    ),
                  ),

                  const SizedBox(width: 10),

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jayla Wilson',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Feb 12, 2025',
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.star,
                    color: Colors.orange,
                  ),

                  const Text('4.9'),
                ],
              ),

              const SizedBox(height: 10),

              const Text(
                'chifuniro was extremely transparent throughout '
                'the entire process. she explained every step '
                'clearly and never rushed decisions. Made buying '
                'a home a wonderful experience.',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
