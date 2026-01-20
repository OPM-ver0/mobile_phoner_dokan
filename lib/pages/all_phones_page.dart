import 'package:flutter/material.dart';
import '../models/phone_model.dart';
import '../services/supabase_service.dart';
import '../widgets/phone_card.dart';

class AllPhonesPage extends StatefulWidget {
  const AllPhonesPage({super.key});

  @override
  State<AllPhonesPage> createState() => _AllPhonesPageState();
}

class _AllPhonesPageState extends State<AllPhonesPage> {
  final SupabaseService _supabaseService = SupabaseService();
  List<Phone> _phones = [];
  bool _isLoading = true;
  String _sortBy = 'latest';

  final Map<String, String> _sortOptions = {
    'latest': 'Latest Release',
    'price_low': 'Price: Low to High',
    'price_high': 'Price: High to Low',
    'alphabetical': 'Alphabetical (A-Z)',
  };

  @override
  void initState() {
    super.initState();
    _loadPhones();
  }

  Future<void> _loadPhones() async {
    setState(() => _isLoading = true);
    try {
      final phones = await _supabaseService.getAllPhones(sortBy: _sortBy);
      setState(() {
        _phones = phones;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading phones: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _changeSorting(String? newSortBy) {
    if (newSortBy != null && newSortBy != _sortBy) {
      setState(() {
        _sortBy = newSortBy;
      });
      _loadPhones();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Phones'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                const Text(
                  'Sort by:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF5C6BC0)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _sortBy,
                        isExpanded: true,
                        icon: const Icon(Icons.arrow_drop_down),
                        items: _sortOptions.entries.map((entry) {
                          return DropdownMenuItem<String>(
                            value: entry.key,
                            child: Text(entry.value),
                          );
                        }).toList(),
                        onChanged: _changeSorting,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _phones.isEmpty
              ? const Center(
                  child: Text('No phones available'),
                )
              : RefreshIndicator(
                  onRefresh: _loadPhones,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, // 3 columns
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: _phones.length,
                      itemBuilder: (context, index) {
                        return PhoneCard(phone: _phones[index]);
                      },
                    ),
                  ),
                ),
    );
  }
}