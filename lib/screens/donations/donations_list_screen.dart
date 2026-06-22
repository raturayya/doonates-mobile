import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../models/donation.dart';
import '../../widgets/donation_card.dart';
import 'donation_detail_screen.dart';

class DonationsListScreen extends StatefulWidget {
  const DonationsListScreen({Key? key}) : super(key: key);

  @override
  State<DonationsListScreen> createState() => _DonationsListScreenState();
}

class _DonationsListScreenState extends State<DonationsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Vegetables',
    'Fruits',
    'Prepared Meals',
    'Baked Goods',
    'Dairy',
    'Packaged',
  ];

  // Mock data
  final List<Donation> _donations = [
    Donation(
      id: 1,
      foodName: 'Fresh Vegetables',
      category: 'Vegetables',
      portions: '50 kg',
      expiryDate: '2026-05-25',
      pickupTime: '2026-05-20 14:00',
      description: 'Mixed fresh vegetables from today\'s surplus',
      organizationName: 'Green Valley Restaurant',
      organizationType: 'Restaurant',
      location: 'Springfield, IL',
      status: 'Available',
    ),
    Donation(
      id: 2,
      foodName: 'Prepared Meals',
      category: 'Prepared Meals',
      portions: '30 portions',
      expiryDate: '2026-05-20',
      pickupTime: '2026-05-20 16:00',
      description: 'Freshly prepared lunch meals',
      organizationName: 'Grand Hotel Plaza',
      organizationType: 'Hotel',
      location: 'Chicago, IL',
      status: 'Available',
    ),
    Donation(
      id: 3,
      foodName: 'Baked Goods',
      category: 'Baked Goods',
      portions: '40 items',
      expiryDate: '2026-05-21',
      pickupTime: '2026-05-21 09:00',
      description: 'Assorted bread and pastries',
      organizationName: 'Sunrise Bistro',
      organizationType: 'Restaurant',
      location: 'Boston, MA',
      status: 'Available',
    ),
  ];

  List<Donation> get _filteredDonations {
    return _donations.where((donation) {
      final matchesSearch = donation.foodName
          .toLowerCase()
          .contains(_searchController.text.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' ||
          donation.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Browse Donations'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterSheet(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search donations...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
            ),
          ),
          // Category Filter Chips
          Container(
            height: 50,
            color: Colors.white,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          // Donations List
          Expanded(
            child: _filteredDonations.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: AppColors.textHint,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No donations found',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      // TODO: Implement refresh
                      await Future.delayed(const Duration(seconds: 1));
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredDonations.length,
                      itemBuilder: (context, index) {
                        final donation = _filteredDonations[index];
                        return DonationCard(
                          donation: donation,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => DonationDetailScreen(
                                  donation: donation,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Donations',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Category',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((category) {
                  return ChoiceChip(
                    label: Text(category),
                    selected: category == _selectedCategory,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}
