import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food/model/history_model.dart';
import 'package:food/providers/history_provider.dart';
import 'package:food/widgets/custom_app_bar.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  // Track expanded state for "Read More/Less"
  final Map<int, bool> _expandedMap = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<HistoryProvider>(context, listen: false).loadMessages());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "History",
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever, color: Colors.red),
            tooltip: "Clear All",
            onPressed: () async {
              final shouldClear = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Clear All History?"),
                  content: const Text(
                      "This will permanently delete all saved history."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(
                        "Clear All",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );

              if (shouldClear == true) {
                await Provider.of<HistoryProvider>(context, listen: false)
                    .clearAllMessages();
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<HistoryProvider>(
          builder: (context, historyProvider, child) {
            final messages = historyProvider.messages;

            if (messages.isEmpty) {
              return const Center(
                child: Text("No history found"),
              );
            }

            return ListView.separated(
              itemCount: messages.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final HistoryModel msg = messages[index];

                // Remove duplicate images
                List<String> imageList = [];
                if (msg.images != null && msg.images!.isNotEmpty) {
                  imageList = msg.images!
                      .split(",")
                      .map((e) => e.trim())
                      .toSet()
                      .toList();
                }

                final bool isExpanded = _expandedMap[index] ?? false;

                return ListTile(
                  title: Text(
                    msg.prompt,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (msg.response != null && msg.response!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              msg.response!,
                              maxLines: isExpanded ? null : 5,
                              overflow: isExpanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _expandedMap[index] = !isExpanded;
                                });
                              },
                              child: Text(
                                isExpanded ? "Read Less" : "Read More",
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),

                      if (imageList.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: SizedBox(
                            height: 60,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: imageList.length,
                              separatorBuilder: (_, __) =>
                              const SizedBox(width: 6),
                              itemBuilder: (context, i) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(imageList[i]),
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                      if (msg.createdAt != null)
                        Text(
                          msg.createdAt.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await historyProvider.deleteMessage(msg.id);
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
