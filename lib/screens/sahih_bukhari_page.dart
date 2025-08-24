import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SahihBukhariPage extends StatefulWidget {
  const SahihBukhariPage({super.key});

  @override
  State<SahihBukhariPage> createState() => _SahihBukhariPageState();
}

class _SahihBukhariPageState extends State<SahihBukhariPage> {
  List<dynamic> hadiths = [];
  List<dynamic> filteredHadiths = [];
  int _currentPage = 1; // API page
  final int _perPage = 10; // number of hadiths to fetch per API call (less to reduce load)
  bool isLoading = true;
  bool isFetchingMore = false;
  bool hasMore = true;
  String? errorMessage;

  int _currentHadithIndex = 0; // Index in the loaded hadiths list

  final String _apiKey =
      '\$2y\$10\$nLlbOVdmR5aHv2hHM6BBwOGBl0TR0Iw2mr8JkyxF6wfUyD2DG3iO';

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _jumpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchHadiths();
    _searchController.addListener(_filterHadiths);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _jumpController.dispose();
    super.dispose();
  }

  Future<void> fetchHadiths() async {
    final url = Uri.parse(
        'https://hadithapi.com/api/hadiths?apiKey=$_apiKey&book=sahih-bukhari&paginate=$_perPage&page=$_currentPage');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final newHadiths = data['hadiths']['data'];

        setState(() {
          hadiths.addAll(newHadiths);
          filteredHadiths = List.from(hadiths);
          isLoading = false;
          isFetchingMore = false;
          hasMore = newHadiths.length == _perPage;
          _currentPage++;
        });
      } else {
        throw Exception('Failed to load hadiths');
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to fetch hadiths: $e';
        isLoading = false;
        isFetchingMore = false;
      });
    }
  }

  void _filterHadiths() {
    final query = _searchController.text.toLowerCase();

    setState(() {
      if (query.isEmpty) {
        filteredHadiths = List.from(hadiths);
        _currentHadithIndex = 0;
      } else {
        filteredHadiths = hadiths.where((hadith) {
          final text = (hadith['hadithEnglish'] ?? '').toLowerCase();
          return text.contains(query);
        }).toList();

        // Reset current hadith index for filtered list
        _currentHadithIndex = 0;
      }
    });
  }

  void _goToNextHadith() {
    if (_currentHadithIndex + 1 < filteredHadiths.length) {
      setState(() {
        _currentHadithIndex++;
      });
    } else if (hasMore && !isFetchingMore) {
      // Need to fetch next page
      setState(() {
        isFetchingMore = true;
      });
      fetchHadiths().then((_) {
        setState(() {
          filteredHadiths = _searchController.text.isEmpty
              ? List.from(hadiths)
              : hadiths.where((hadith) {
            final text = (hadith['hadithEnglish'] ?? '').toLowerCase();
            return text.contains(_searchController.text.toLowerCase());
          }).toList();

          if (_currentHadithIndex + 1 < filteredHadiths.length) {
            _currentHadithIndex++;
          }
          isFetchingMore = false;
        });
      });
    }
  }

  void _goToPreviousHadith() {
    if (_currentHadithIndex > 0) {
      setState(() {
        _currentHadithIndex--;
      });
    }
  }

  Future<void> _jumpToHadith() async {
    final input = _jumpController.text.trim();
    if (input.isEmpty) return;

    final number = int.tryParse(input);
    if (number == null) {
      _showSnackBar('Please enter a valid hadith number');
      return;
    }

    // Try to find the hadith locally first
    final localIndex = hadiths.indexWhere(
          (h) => h['hadithNumber'] == number,
    );

    if (localIndex != -1) {
      // Found locally
      setState(() {
        filteredHadiths = List.from(hadiths);
        _currentHadithIndex = localIndex;
        _searchController.clear();
      });
      return;
    }

    // If not found locally, fetch specific hadith from API
    final url = Uri.parse(
        'https://hadithapi.com/api/hadiths?apiKey=$_apiKey&book=sahih-bukhari&hadithNumber=$number');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final hadithData = data['hadiths']['data'];

        if (hadithData != null && hadithData.isNotEmpty) {
          setState(() {
            // Insert the hadith into our lists
            hadiths.add(hadithData[0]);
            filteredHadiths = List.from(hadiths);
            _currentHadithIndex = hadiths.length - 1;
            _searchController.clear();
          });
        } else {
          _showSnackBar('Hadith not found');
        }
      } else {
        _showSnackBar('Failed to fetch hadith');
      }
    } catch (e) {
      _showSnackBar('Error fetching hadith: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Sahih Bukhari'),
          backgroundColor: Colors.pinkAccent,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Sahih Bukhari'),
          backgroundColor: Colors.pinkAccent,
        ),
        body: Center(child: Text(errorMessage!)),
      );
    }

    if (filteredHadiths.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Sahih Bukhari'),
          backgroundColor: Colors.pinkAccent,
        ),
        body: const Center(child: Text('No Hadiths available')),
      );
    }

    final hadith = filteredHadiths[_currentHadithIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Hadith #${hadith['hadithNumber']}'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Input
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Search in English translation',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
                    : null,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Jump to Hadith Input
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _jumpController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Jump to Hadith number',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _jumpToHadith(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _jumpToHadith,
                  child: const Text('Go'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),

            // Hadith Display
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      hadith['hadithArabic'] ?? '',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontFamily: 'Scheherazade',
                      ),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      hadith['hadithEnglish'] ?? '',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: _currentHadithIndex > 0 ? _goToPreviousHadith : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: (_currentHadithIndex < filteredHadiths.length - 1 || hasMore)
                      ? _goToNextHadith
                      : null,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
