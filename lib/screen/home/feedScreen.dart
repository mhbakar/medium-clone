import 'package:flutter/material.dart';
import 'package:hostel/widgets/%20post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'Medium',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.white),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'For you'),
            Tab(text: 'Featured'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // For You tab
          ListView(
            padding: const EdgeInsets.all(12),
            children: const [
              PostCard(
                authorName: 'Abhinav',
                title: 'Docker Is Dead—And It’s About Time',
                subtitle:
                    'Docker changed the game when it launched in 2013, making container...',
                imageUrl: 'AssetImag',
                date: 'Jun 9',
                views: '7K',
                comments: '197',
              ),
              PostCard(
                authorName: 'Lee Vaughan',
                title: 'Build a Sleek Sci-Fi Dashboard with Python and Dash',
                subtitle: 'From movie Inspiration to ISS Tracker',
                imageUrl: 'AssetImag',
                date: '1d ago',
                views: '274',
                comments: '2',
              ),
            ],
          ),

          // Featured tab
          const Center(
            child: Text('Featured posts coming soon...',
                style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00C853),
        onPressed: () {},
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border), label: 'Saved'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle_outlined), label: 'Account'),
        ],
      ),
    );
  }
}
