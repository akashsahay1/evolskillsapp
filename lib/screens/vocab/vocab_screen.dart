import 'package:evolskillsapp/models/vocab.dart';
import 'package:evolskillsapp/services/api_service.dart';
import 'package:flutter/material.dart';
import '../../themes/app_colors.dart';
import '../../themes/text_styles.dart';

class VocabScreen extends StatefulWidget {
  const VocabScreen({super.key});

  @override
  State<VocabScreen> createState() => _VocabScreenState();
}

class _VocabScreenState extends State<VocabScreen> {
  //------------------------------------------
  /// CONTROLLERS
  //------------------------------------------

  final TextEditingController searchController = TextEditingController();

  String selectedLetter = "All";

  //------------------------------------------
  /// DUMMY DATA (Replace with API later)
  //------------------------------------------

  List<Vocab> vocabList = [];

  void loadVocabs() async {
    vocabList = await ApiService.getvocabs();
  }

  @override
  void initState() {
    super.initState();
    loadVocabs();
  }

  //------------------------------------------
  /// FILTER LOGIC
  //------------------------------------------

  List<Vocab> get filteredWords {
    List<Vocab> list = vocabList;

    /// Alphabet filter
    if (selectedLetter != "All") {
      list = list
          .where((w) => w.word.toUpperCase().startsWith(selectedLetter))
          .toList();
    }

    /// Search filter
    if (searchController.text.isNotEmpty) {
      list = list.where((w) {
        final query = searchController.text.toLowerCase();

        return w.word.toLowerCase().contains(query) ||
            w.definition.toLowerCase().contains(query);
      }).toList();
    }

    return list;
  }

  //------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            //------------------------------------------
            /// HEADER + SEARCH CARD
            //------------------------------------------
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text("Vocabulary", style: AppTextStyles.greetingName),

                  const SizedBox(height: 4),

                  const Text(
                    "Dashboard • Vocabulary",
                    style: AppTextStyles.cardSubtitle,
                  ),

                  const SizedBox(height: 20),

                  _searchCard(),

                  const SizedBox(height: 20),

                  _wordsTable(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _searchCard() {
    return Container(
      padding: const EdgeInsets.all(14), // ✅ reduced from 18
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Search Word", style: AppTextStyles.cardTitle),

          const SizedBox(height: 8),

          TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(color: AppColors.white),
            decoration: InputDecoration(
              hintText: "Type to search words...",
              hintStyle: const TextStyle(color: AppColors.grey),
              filled: true,
              fillColor: AppColors.darkGrey,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10, // ✅ reduces height
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Text("Filter by Letter", style: AppTextStyles.cardTitle),

          const SizedBox(height: 8),

          /// ⭐ KEY CHANGE — FIXED HEIGHT GRID
          SizedBox(
            height: 110, // ✅ Controls card size!
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _alphabet().length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 9, // ✅ more letters per row
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 1.2, // ✅ makes buttons smaller
              ),
              itemBuilder: (_, index) {
                final letter = _alphabet()[index];
                return _letterButton(letter);
              },
            ),
          ),
        ],
      ),
    );
  }

  //------------------------------------------
  /// ALPHABET
  //------------------------------------------

  List<String> _alphabet() {
    return ["All", ...List.generate(26, (i) => String.fromCharCode(65 + i))];
  }

  Widget _letterButton(String letter) {
    final isSelected = selectedLetter == letter;

    return GestureDetector(
      onTap: () {
        setState(() => selectedLetter = letter);
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.darkGrey,
          borderRadius: BorderRadius.circular(6), // smaller radius
        ),
        child: Text(
          letter,
          style: TextStyle(
            fontSize: 12, // ✅ smaller text
            color: isSelected ? Colors.black : AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  //------------------------------------------
  /// WORD TABLE
  //------------------------------------------

  Widget _wordsTable() {
    final list = filteredWords;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          //------------------------------------------
          /// HEADER
          //------------------------------------------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Text(
              "Words (${list.length})",
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          //------------------------------------------
          /// TABLE HEADER
          //------------------------------------------
          Container(
            padding: const EdgeInsets.all(12),
            color: AppColors.darkGrey,
            child: const Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text("WORD", style: TextStyle(color: AppColors.grey)),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    "DEFINITION",
                    style: TextStyle(color: AppColors.grey),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    "EXAMPLE",
                    style: TextStyle(color: AppColors.grey),
                  ),
                ),
              ],
            ),
          ),

          //------------------------------------------
          /// WORD LIST
          ///
          ///
          //------------------------------------------
          ...list.map((w) => _wordRow(w)),
        ],
      ),
    );
  }

  //------------------------------------------

  Widget _wordRow(w) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110, // ⭐ Fixed width prevents layout jumping
            // Expanded(
            //   flex: 2,
            child: Text(
              w.word!,
              maxLines: 1, // ⭐ CRITICAL
              overflow: TextOverflow.ellipsis, // ⭐ shows ...
              softWrap: false, // ⭐ NEVER wrap
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: Text(
              w.definition!,
              softWrap: true,
              style: AppTextStyles.cardSubtitle,
            ),
          ),

          const SizedBox(width: 12),
          Expanded(
            flex: 4,
            child: Text(
              w.exampleSentence!,
              softWrap: true,
              style: AppTextStyles.cardSubtitle,
            ),
          ),
        ],
      ),
    );
  }
}
