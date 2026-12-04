import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:qr_toolkit/models/app_state.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  List<String> _history = [];
  List<String> _filteredHistory = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _history = prefs.getStringList('scan_history') ?? [];
      _filteredHistory = _history;
      _isLoading = false;
    });
  }

  Future<void> _deleteItem(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final String itemToDelete = _filteredHistory[index];

    setState(() {
      _history.remove(itemToDelete);
      _filteredHistory.removeAt(index);
    });
    await prefs.setStringList('scan_history', _history);
  }

  void _filterSearch(String query) {
    setState(() {
      _filteredHistory = _history
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _useInGenerator(String text) {
    // Send the text to the Create page
    sendToCreateNotifier.value = text;
    // Switch to the first tab (Create tab)
    DefaultTabController.of(context).animateTo(0);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        // 1. Search Bar
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _searchController,
            onChanged: _filterSearch,
            decoration: InputDecoration(
              hintText: 'Search history...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        // 2. The List
        Expanded(
          child: _filteredHistory.isEmpty
              ? const Center(child: Text('No history found.'))
              : ListView.builder(
                  itemCount: _filteredHistory.length,
                  itemBuilder: (context, index) {
                    final String item = _filteredHistory[index];
                    return Dismissible(
                      key: Key(item + index.toString()),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) => _deleteItem(index),
                      child: Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.qr_code),
                          title: Text(
                            item,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: const Text(
                            'Tap to copy • Long press to generate',
                          ),
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: item));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Copied to clipboard!'),
                              ),
                            );
                          },
                          onLongPress: () => _useInGenerator(item),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
