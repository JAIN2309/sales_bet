import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/models/challenge_model.dart';
import '../../../shared/widgets/custom_text_field.dart';

class ChallengesScreen extends ConsumerStatefulWidget {
  const ChallengesScreen({super.key});

  @override
  ConsumerState<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends ConsumerState<ChallengesScreen> with TickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = ['All', 'Live', 'Upcoming', 'Completed', 'Sales', 'Marketing', 'Tech'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
        title: const Text('Challenges'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Live'),
            Tab(text: 'Upcoming'),
            Tab(text: 'My Bets'),
            Tab(text: 'Completed'),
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
                  hint: 'Search challenges...',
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
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final isSelected = category == _selectedCategory;
                      
                      return Container(
                        margin: EdgeInsets.only(right: index < _categories.length - 1 ? 8 : 0),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategory = category;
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
                _buildLiveChallengesTab(),
                _buildUpcomingChallengesTab(),
                _buildMyBetsTab(),
                _buildCompletedChallengesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveChallengesTab() {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        itemBuilder: (context, index) {
          return _buildChallengeCard(index, ChallengeStatus.live)
              .animate(delay: (index * 100).ms)
              .fadeIn()
              .slideX(begin: 0.3);
        },
      ),
    );
  }

  Widget _buildUpcomingChallengesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (context, index) {
        return _buildChallengeCard(index, ChallengeStatus.upcoming)
            .animate(delay: (index * 100).ms)
            .fadeIn()
            .slideX(begin: 0.3);
      },
    );
  }

  Widget _buildMyBetsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return _buildMyBetCard(index)
            .animate(delay: (index * 100).ms)
            .fadeIn()
            .slideY(begin: 0.3);
      },
    );
  }

  Widget _buildCompletedChallengesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 12,
      itemBuilder: (context, index) {
        return _buildChallengeCard(index, ChallengeStatus.completed)
            .animate(delay: (index * 100).ms)
            .fadeIn()
            .slideX(begin: 0.3);
      },
    );
  }

  Widget _buildChallengeCard(int index, ChallengeStatus status) {
    final challenges = [
      {
        'id': 'challenge_$index',
        'title': 'Tech Startup Pitch Battle',
        'description': 'Teams compete to present the most innovative startup idea',
        'category': 'Business',
        'participants': ['Alpha Squad', 'Beta Force'],
        'totalPool': 5000,
        'totalBets': 156,
        'viewers': 1200,
        'startTime': DateTime.now().add(const Duration(hours: 2)),
        'endTime': DateTime.now().add(const Duration(hours: 6)),
        'image': 'https://via.placeholder.com/300x150',
        'isLive': status == ChallengeStatus.live,
        'winnerName': status == ChallengeStatus.completed ? 'Alpha Squad' : null,
      },
      {
        'id': 'challenge_$index',
        'title': 'Q4 Sales Sprint Championship',
        'description': 'Ultimate sales challenge to determine the best sales team',
        'category': 'Sales',
        'participants': ['Gamma Elite', 'Delta Force'],
        'totalPool': 7500,
        'totalBets': 203,
        'viewers': 1850,
        'startTime': DateTime.now().add(const Duration(hours: 1)),
        'endTime': DateTime.now().add(const Duration(hours: 4)),
        'image': 'https://via.placeholder.com/300x150',
        'isLive': status == ChallengeStatus.live,
        'winnerName': status == ChallengeStatus.completed ? 'Gamma Elite' : null,
      },
      {
        'id': 'challenge_$index',
        'title': 'Marketing Innovation Challenge',
        'description': 'Creative marketing campaigns battle for supremacy',
        'category': 'Marketing',
        'participants': ['Creative Minds', 'Brand Masters'],
        'totalPool': 3200,
        'totalBets': 89,
        'viewers': 650,
        'startTime': DateTime.now().add(const Duration(days: 1)),
        'endTime': DateTime.now().add(const Duration(days: 1, hours: 3)),
        'image': 'https://via.placeholder.com/300x150',
        'isLive': status == ChallengeStatus.live,
        'winnerName': status == ChallengeStatus.completed ? 'Creative Minds' : null,
      },
    ];

    final challenge = challenges[index % challenges.length];
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => context.push('/challenges/${challenge['id']}'),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Challenge Image and Status
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: CachedNetworkImage(
                    imageUrl: challenge['image'] as String,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 150,
                      color: Colors.grey.shade200,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 150,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).primaryColor.withOpacity(0.8),
                            Theme.of(context).primaryColor.withOpacity(0.6),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.emoji_events, size: 50, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                
                // Status indicator
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (status == ChallengeStatus.live) ...[
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          _getStatusText(status),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Category tag
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      challenge['category'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                // Winner badge (for completed challenges)
                if (status == ChallengeStatus.completed && challenge['winnerName'] != null)
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.emoji_events, size: 12, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            'Winner: ${challenge['winnerName']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            // Challenge Info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    challenge['title'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    challenge['description'] as String,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),

                  // Participants
                  Row(
                    children: [
                      const Icon(Icons.groups, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          (challenge['participants'] as List<String>).join(' vs '),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Stats Row
                  Row(
                    children: [
                      _buildStatChip(
                        Icons.monetization_on,
                        '\$${challenge['totalPool']}',
                        Colors.green,
                      ),
                      const SizedBox(width: 8),
                      _buildStatChip(
                        Icons.sports_esports,
                        '${challenge['totalBets']} bets',
                        Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      if (status == ChallengeStatus.live)
                        _buildStatChip(
                          Icons.visibility,
                          '${challenge['viewers']}',
                          Colors.red,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Time info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getTimeText(status, challenge['startTime'] as DateTime, challenge['endTime'] as DateTime),
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      if (status != ChallengeStatus.completed)
                        TextButton(
                          onPressed: () => context.push('/betting/${challenge['id']}'),
                          child: const Text('Place Bet'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyBetCard(int index) {
    final bets = [
      {
        'challengeTitle': 'Tech Startup Pitch Battle',
        'betAmount': 100,
        'prediction': 'Alpha Squad',
        'odds': 2.5,
        'potentialWin': 250,
        'status': 'Active',
        'timeLeft': '2h 30m',
      },
      {
        'challengeTitle': 'Q4 Sales Sprint',
        'betAmount': 50,
        'prediction': 'Gamma Elite',
        'odds': 1.8,
        'potentialWin': 90,
        'status': 'Won',
        'actualWin': 90,
      },
      {
        'challengeTitle': 'Marketing Innovation',
        'betAmount': 75,
        'prediction': 'Creative Minds',
        'odds': 3.2,
        'potentialWin': 240,
        'status': 'Upcoming',
        'timeLeft': '1d 5h',
      },
    ];

    final bet = bets[index % bets.length];
    final status = bet['status'] as String;
    
    Color statusColor = Colors.grey;
    if (status == 'Active') statusColor = Colors.orange;
    if (status == 'Won') statusColor = Colors.green;
    if (status == 'Lost') statusColor = Colors.red;
    if (status == 'Upcoming') statusColor = Colors.blue;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    bet['challengeTitle'] as String,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bet Amount',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${bet['betAmount']} credits',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Prediction',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        bet['prediction'] as String,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        status == 'Won' ? 'Won' : 'Potential Win',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        status == 'Won' 
                            ? '+${bet['actualWin']} credits'
                            : '${bet['potentialWin']} credits',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: status == 'Won' ? Colors.green : Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            if (bet['timeLeft'] != null) ...[
              const SizedBox(height: 8),
              Text(
                status == 'Active' ? 'Time left: ${bet['timeLeft']}' : 'Starts in: ${bet['timeLeft']}',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ChallengeStatus status) {
    switch (status) {
      case ChallengeStatus.live:
        return Colors.red;
      case ChallengeStatus.upcoming:
        return Colors.blue;
      case ChallengeStatus.completed:
        return Colors.green;
      case ChallengeStatus.cancelled:
        return Colors.grey;
    }
  }

  String _getStatusText(ChallengeStatus status) {
    switch (status) {
      case ChallengeStatus.live:
        return 'LIVE';
      case ChallengeStatus.upcoming:
        return 'UPCOMING';
      case ChallengeStatus.completed:
        return 'COMPLETED';
      case ChallengeStatus.cancelled:
        return 'CANCELLED';
    }
  }

  String _getTimeText(ChallengeStatus status, DateTime startTime, DateTime endTime) {
    final now = DateTime.now();
    
    switch (status) {
      case ChallengeStatus.live:
        final remaining = endTime.difference(now);
        return 'Ends in ${_formatDuration(remaining)}';
      case ChallengeStatus.upcoming:
        final until = startTime.difference(now);
        return 'Starts in ${_formatDuration(until)}';
      case ChallengeStatus.completed:
        return 'Completed ${_formatTimeAgo(endTime)}';
      case ChallengeStatus.cancelled:
        return 'Cancelled';
    }
  }

  String _formatDuration(Duration duration) {
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inMinutes}m ago';
    }
  }
}
