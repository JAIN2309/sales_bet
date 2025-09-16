import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../shared/widgets/custom_text_field.dart';

class AthletesScreen extends ConsumerStatefulWidget {
  const AthletesScreen({super.key});

  @override
  ConsumerState<AthletesScreen> createState() => _AthletesScreenState();
}

class _AthletesScreenState extends ConsumerState<AthletesScreen> with TickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;
  String _searchQuery = '';
  String _selectedSport = 'All';

  final List<String> _sports = ['All', 'Sales', 'Marketing', 'Tech', 'Design', 'Business', 'Finance'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Athletes'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All Athletes'),
            Tab(text: 'Following'),
            Tab(text: 'Top Performers'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Column(
              children: [
                CustomTextField(
                  controller: _searchController,
                  label: '',
                  hint: 'Search athletes...',
                  prefixIcon: Icons.search,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _sports.length,
                    itemBuilder: (context, index) {
                      final sport = _sports[index];
                      final isSelected = sport == _selectedSport;
                      
                      return Container(
                        margin: EdgeInsets.only(right: index < _sports.length - 1 ? 8 : 0),
                        child: FilterChip(
                          label: Text(sport),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedSport = sport;
                            });
                          },
                          backgroundColor: Colors.grey.shade100,
                          selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
                          checkmarkColor: Theme.of(context).primaryColor,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllAthletesTab(),
                _buildFollowingTab(),
                _buildTopPerformersTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllAthletesTab() {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return _buildAthleteCard(index).animate(delay: (index * 50).ms).fadeIn().scale(begin: const Offset(0.8, 0.8));
        },
      ),
    );
  }

  Widget _buildFollowingTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: 8,
      itemBuilder: (context, index) {
        return _buildAthleteCard(index, isFollowing: true).animate(delay: (index * 50).ms).fadeIn().scale(begin: const Offset(0.8, 0.8));
      },
    );
  }

  Widget _buildTopPerformersTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 15,
      itemBuilder: (context, index) {
        return _buildTopPerformerCard(index).animate(delay: (index * 100).ms).fadeIn().slideX(begin: 0.3);
      },
    );
  }

  Widget _buildAthleteCard(int index, {bool isFollowing = false}) {
    final athletes = [
      {
        'id': 'athlete_$index',
        'name': 'John Smith',
        'sport': 'Sales',
        'position': 'Account Executive',
        'rating': 4.8,
        'followers': 1250,
        'winRate': 85.5,
        'totalEarnings': 25000,
        'isVerified': true,
        'isLive': index % 4 == 0,
        'avatar': 'https://via.placeholder.com/120',
        'teamName': 'Alpha Squad',
      },
      {
        'id': 'athlete_$index',
        'name': 'Sarah Johnson',
        'sport': 'Marketing',
        'position': 'Digital Strategist',
        'rating': 4.6,
        'followers': 890,
        'winRate': 78.2,
        'totalEarnings': 18500,
        'isVerified': false,
        'isLive': index % 5 == 0,
        'avatar': 'https://via.placeholder.com/120',
        'teamName': 'Beta Force',
      },
      {
        'id': 'athlete_$index',
        'name': 'Mike Davis',
        'sport': 'Tech',
        'position': 'Lead Developer',
        'rating': 4.9,
        'followers': 2100,
        'winRate': 92.1,
        'totalEarnings': 35000,
        'isVerified': true,
        'isLive': index % 3 == 0,
        'avatar': 'https://via.placeholder.com/120',
        'teamName': 'Gamma Elite',
      },
    ];

    final athlete = athletes[index % athletes.length];

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => context.push('/athletes/${athlete['id']}'),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar and Live Indicator
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).primaryColor.withOpacity(0.8),
                        Theme.of(context).primaryColor.withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: Center(
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: CachedNetworkImageProvider(athlete['avatar'] as String),
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),
                
                if (athlete['isLive'] as bool)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      athlete['sport'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Athlete Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            athlete['name'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (athlete['isVerified'] as bool)
                          Icon(
                            Icons.verified,
                            size: 14,
                            color: Theme.of(context).primaryColor,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      athlete['position'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      athlete['teamName'] as String,
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    
                    // Stats
                    Row(
                      children: [
                        Icon(Icons.star, size: 12, color: Colors.amber),
                        const SizedBox(width: 2),
                        Text(
                          '${athlete['rating']}',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                        ),
                        const Spacer(),
                        Text(
                          '${athlete['winRate']}%',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.favorite, size: 12, color: Colors.red),
                        const SizedBox(width: 2),
                        Text(
                          '${athlete['followers']}',
                          style: const TextStyle(fontSize: 10),
                        ),
                        const Spacer(),
                        Text(
                          '\$${athlete['totalEarnings']}',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPerformerCard(int index) {
    final performers = [
      {
        'name': 'Mike Davis',
        'sport': 'Tech',
        'earnings': 35000,
        'winRate': 92.1,
        'rank': index + 1,
        'avatar': 'https://via.placeholder.com/50',
        'change': '+5.2%',
      },
      {
        'name': 'John Smith',
        'sport': 'Sales',
        'earnings': 25000,
        'winRate': 85.5,
        'rank': index + 1,
        'avatar': 'https://via.placeholder.com/50',
        'change': '+3.1%',
      },
      {
        'name': 'Sarah Johnson',
        'sport': 'Marketing',
        'earnings': 18500,
        'winRate': 78.2,
        'rank': index + 1,
        'avatar': 'https://via.placeholder.com/50',
        'change': '+1.8%',
      },
    ];

    final performer = performers[index % performers.length];
    final rank = performer['rank'] as int;
    
    Color rankColor = Colors.grey;
    IconData rankIcon = Icons.emoji_events;
    
    if (rank == 1) {
      rankColor = Colors.amber;
    } else if (rank == 2) {
      rankColor = Colors.grey.shade400;
    } else if (rank == 3) {
      rankColor = Colors.brown;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: rank <= 3 ? 4 : 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: CachedNetworkImageProvider(performer['avatar'] as String),
              backgroundColor: Colors.grey.shade200,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: rankColor,
                child: rank <= 3
                    ? Icon(rankIcon, color: Colors.white, size: 12)
                    : Text(
                        '$rank',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
        title: Text(
          performer['name'] as String,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(performer['sport'] as String),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  'Win Rate: ${performer['winRate']}%',
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 8),
                Text(
                  performer['change'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${performer['earnings']}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.green,
              ),
            ),
            const Text(
              'Total Earnings',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        onTap: () => context.push('/athletes/athlete_$index'),
      ),
    );
  }
}
