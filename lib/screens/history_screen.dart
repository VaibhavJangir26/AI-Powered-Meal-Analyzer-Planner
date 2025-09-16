import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food/model/history_model.dart';
import 'package:food/providers/history_provider.dart';
import 'package:food/widgets/custom_app_bar.dart';
import 'package:food/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../others/flutter_toast.dart';
import '../providers/generative_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final Map<int, bool> expandText = {};

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<HistoryProvider>(context, listen: false).getHistory(),
    );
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
                  title: const Text("delete all history"),
                  content: const Text("are you sure to delete all history"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(
                        "Clear All",
                        style: TextStyle(color: Colors.red.shade300),
                      ),
                    ),
                  ],
                ),
              );

              if (shouldClear == true) {
                await Provider.of<HistoryProvider>(
                  context,
                  listen: false,
                ).deleteAllHistory();
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<HistoryProvider>(
          builder: (context, historyProvider, child) {
            final historyData = historyProvider.his;

            if (historyData.isEmpty) {
              return const Center(child: Text("No history found"));
            }

            return ListView.builder(
              itemCount: historyData.length,
              itemBuilder: (context, index) {
                final HistoryModel msg = historyData[index];
                List<String> imageList = [];
                if (msg.images != null && msg.images!.isNotEmpty) {
                  imageList = msg.images!
                      .split(",")
                      .map((e) => e.trim())
                      .toSet()
                      .toList();
                }
                final bool isExpanded = expandText[index] ?? false;
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Card(
                    elevation: 2,
                    child: ListTile(
                      title: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              msg.prompt,
                              textAlign: TextAlign.start,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Spacer(),
                          Expanded(
                            flex: 1,
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    final textToShare = context
                                        .read<GenerativeProvider>()
                                        .responseText;

                                    if (textToShare != null &&
                                        textToShare.isNotEmpty) {
                                      await Share.share(
                                        textToShare,
                                        subject: "AI Generated Meal Plan",
                                      );
                                    } else {
                                      FlutterToast.showToast(
                                        "no response to share",
                                      );
                                    }
                                  },
                                  child: const Icon(Icons.share),
                                ),

                                SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () async {
                                    await historyProvider.deleteHistory(msg.id);
                                  },
                                  child: Icon(
                                    Icons.delete,
                                    color: Colors.red.shade300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
                                      expandText[index] = !isExpanded;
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
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(width: 6),
                                  itemBuilder: (context, i) {
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(
                                        File(imageList[i]),
                                        width: 70,
                                        height: 70,
                                        fit: BoxFit.cover,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                          if (msg.createdAt != null)
                            CustomText(
                              text: msg.createdAt != null
                                  ? DateFormat(
                                      "yyyy-MM-dd, HH:mm a",
                                    ).format(msg.createdAt!)
                                  : "",
                              fontSize: 14,
                              color: Colors.blue.shade800,
                            ),
                        ],
                      ),
                    ),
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
