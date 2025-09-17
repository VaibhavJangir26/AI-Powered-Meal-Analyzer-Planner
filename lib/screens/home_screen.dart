import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food/others/flutter_toast.dart';
import 'package:food/providers/home_generative_provider.dart';
import 'package:food/providers/img_selector_provider.dart';
import 'package:food/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/generative_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final promtController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeGenerativeProvider>();
    final imgProvider = context.watch<ImgSelectorProvider>();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const CustomAppBar(title: "AI Food Planner"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              SizedBox(height: height * .02),

              CustomText(
                text: "Welcome",
                fontWeight: FontWeight.w700,
                fontSize: 30,
              ),
              Text(
                "Take photo your meal to start analyzing",
                style: GoogleFonts.abel(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),

              imgProvider.images.isNotEmpty
                  ? SizedBox(
                      height: height * 0.3,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: imgProvider.images.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(imgProvider.images[index].path),
                              fit: BoxFit.cover,
                              width: width * 0.6,
                              height: height * 0.3,
                            ),
                          );
                        },
                      ),
                    )
                  : Container(
                      alignment: Alignment.center,
                      width: width * .6,
                      height: height * .3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[300],
                        gradient: LinearGradient(
                          colors: [Color(0xffcfd9df), Color(0xffe2ebf0)],
                        ),
                        image: DecorationImage(
                          image: AssetImage("assets/images/food.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.topLeft,
                child: CustomText(
                  text: "Select Images",
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),

              Container(
                width: width,
                padding: EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).secondaryHeaderColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () =>
                          imgProvider.selectImages(source: ImageSource.gallery),
                      child: const CustomText(
                        text: "Gallery",
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () =>
                          imgProvider.selectImages(source: ImageSource.camera),
                      child: const CustomText(
                        text: "Camera",
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        imgProvider.removeAllImages();
                      },
                      child:
                          imgProvider.images.length == 1 ||
                              imgProvider.images.isEmpty
                          ? const CustomText(
                              text: "Remove",
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            )
                          : const CustomText(
                              text: "Remove All",
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              if (provider.isLoading)
                SizedBox(
                  width: 30,
                  height: 30,
                  child: const CircularProgressIndicator(),
                ),

              if (provider.responseText != null && !provider.isLoading)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: CustomText(text: "AI Response"),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(16),
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(context).secondaryHeaderColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CustomText(
                        text: provider.responseText!,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 20),

              if (provider.responseText != null && !provider.isLoading)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).secondaryHeaderColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    promtController.clear();
                    imgProvider.removeAllImages();
                    provider.resetResponse();
                  },
                  child: const CustomText(
                    text: "Clear",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        width: width,
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Theme.of(context).secondaryHeaderColor,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: promtController,
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLines: null,
                autofocus: true,
                enableIMEPersonalizedLearning: true,
                enableSuggestions: true,
                decoration: const InputDecoration.collapsed(
                  hintText: "Message",
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      enableDrag: true,
                      showDragHandle: true,
                      builder: (context) {
                        return FractionallySizedBox(
                          heightFactor: .3,
                          child: Column(
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.photo_library_rounded,
                                ),
                                title: const Text("Gallery"),
                                onTap: () {
                                  imgProvider.selectImages(
                                    source: ImageSource.gallery,
                                  );
                                },
                              ),
                              ListTile(
                                leading: const Icon(Icons.camera_alt),
                                title: const Text("Camera"),
                                onTap: () {
                                  imgProvider.selectImages(
                                    source: ImageSource.camera,
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  icon: const Icon(Icons.add),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        FlutterToast.showToast("Coming Soon");
                      },
                      icon: const Icon(Icons.mic),
                    ),
                    const SizedBox(width: 10),

                    IconButton(
                      onPressed: () async {
                        if (promtController.text.isEmpty &&
                            imgProvider.images.isEmpty) {
                          FlutterToast.showToast(
                            "plz enter a prompt or select images",
                          );
                          return;
                        }

                        final historyProvider = context.read<HistoryProvider>();
                        final homeGenProvider = context
                            .read<HomeGenerativeProvider>();

                        final response = await homeGenProvider.generatePlanFood(
                          prompt: promtController.text,
                          images: imgProvider.images
                              .map((x) => x.path)
                              .toList(),
                          historyProvider: historyProvider,
                        );

                        if (response != null && response.isNotEmpty) {
                          promtController.clear();
                          imgProvider.removeAllImages();
                          FlutterToast.showToast("response saved");
                        }
                      },
                      icon: const Icon(Icons.send),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
