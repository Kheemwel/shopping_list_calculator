import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/core/utils/emoji_data.dart';

class EmojiSelector extends StatefulWidget {
  const EmojiSelector({super.key});

  @override
  State<EmojiSelector> createState() => _EmojiSelectorState();
}

class _EmojiSelectorState extends State<EmojiSelector> {
  late List<EmojiItem> _filteredEmojis;

  @override
  void initState() {
    super.initState();
    _filteredEmojis = kEmojiList;
  }

  void _filterEmojis(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredEmojis = kEmojiList;
      } else {
        _filteredEmojis = kEmojiList.where((e) => e.matches(query)).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick an Emoji'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(66),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(kSpaceMD, 0, kSpaceMD, kSpaceMD),
            child: TextField(
              onChanged: _filterEmojis,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search emoji by name...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
        ),
      ),
      body: _filteredEmojis.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No emojis found', style: TextStyle(fontSize: 18)),
                  const SizedBox(height: kSpaceSM),
                  TextButton(
                    onPressed: () => _filterEmojis(''),
                    child: const Text('Show all'),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(kSpaceMD),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 80,
                mainAxisSpacing: kSpaceMD,
                crossAxisSpacing: kSpaceMD,
                childAspectRatio: 1,
              ),
              itemCount: _filteredEmojis.length,
              itemBuilder: (context, index) {
                final emoji = _filteredEmojis[index];
                return InkWell(
                  onTap: () => Navigator.pop(context, emoji.char),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest.withAlpha(50),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        emoji.char,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
