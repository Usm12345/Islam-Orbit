import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SurahDetailPage extends StatefulWidget {
  final int id;
  final String arabic;
  final String english;

  const SurahDetailPage({
    Key? key,
    required this.id,
    required this.arabic,
    required this.english,
  }) : super(key: key);

  @override
  _SurahDetailPageState createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  List<Map<String, dynamic>> verses = [];
  List<Map<String, dynamic>> filteredVerses = [];
  bool isLoading = true;
  String? errorMessage;
  String? bismillah;

  String searchQuery = '';
  bool ascending = true;

  @override
  void initState() {
    super.initState();
    fetchSurahVerses();
  }

  Future<void> fetchSurahVerses() async {
    try {
      final url = Uri.parse(
        'http://api.alquran.cloud/v1/surah/${widget.id}/editions/quran-uthmani,en.asad',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final arabicAyahs = data['data'][0]['ayahs'];
        final englishAyahs = data['data'][1]['ayahs'];

        List<Map<String, dynamic>> temp = [];

        for (int i = 0; i < arabicAyahs.length; i++) {
          String arabicText = arabicAyahs[i]['text'];
          String englishText = englishAyahs[i]['text'];
          int ayahNumber = arabicAyahs[i]['numberInSurah'];

          if (ayahNumber == 1 &&
              arabicText.startsWith('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ')) {
            bismillah = 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ';
            arabicText = arabicText.replaceFirst(bismillah!, '').trim();
          }

          temp.add({
            'ayahNumber': ayahNumber,
            'arabic': arabicText,
            'english': englishText,
          });
        }

        setState(() {
          verses = temp;
          filteredVerses = List.from(temp);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to fetch verses');
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error loading verses: $e';
        isLoading = false;
      });
    }
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query;
      filteredVerses = verses.where((verse) {
        final ayahNumber = verse['ayahNumber'].toString();
        return verse['arabic'].toLowerCase().contains(query.toLowerCase()) ||
            verse['english'].toLowerCase().contains(query.toLowerCase()) ||
            ayahNumber.contains(query);  // ← this line enables Ayah number search
      }).toList();
    });
  }

  void toggleSort() {
    setState(() {
      ascending = !ascending;
      filteredVerses.sort((a, b) => ascending
          ? a['ayahNumber'].compareTo(b['ayahNumber'])
          : b['ayahNumber'].compareTo(a['ayahNumber']));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Surah ${widget.english}'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
        child: Text(errorMessage!,
            style: const TextStyle(color: Colors.red)),
      )
          : Column(
        children: [
          // 🔍 Search + Sort Row
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: updateSearch,
                    decoration: InputDecoration(
                      hintText: 'Search Ayah...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: toggleSort,
                  icon: Icon(
                    ascending
                        ? Icons.sort_by_alpha
                        : Icons.sort,
                    color: Colors.pinkAccent,
                  ),
                )
              ],
            ),
          ),

          // 📜 Bismillah (if any)
          if (bismillah != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: Text(
                  bismillah!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Amiri',
                    color: Colors.black87,
                  ),
                ),
              ),
            ),

          // 📜 Verse List
          Expanded(
            child: ListView.builder(
              itemCount: filteredVerses.length,
              itemBuilder: (context, index) {
                final verse = filteredVerses[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.pinkAccent,
                                child: Text(
                                  '${verse['ayahNumber']}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  verse['arabic'],
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontFamily: 'Amiri',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            verse['english'],
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
