import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/theme_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_text.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CustomAppBar(title: "Profile"),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Container(
                        width: width * .3,
                        height: height * .2,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xffa1c4fd), Color(0xffc2e9fb)],
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * .035,
                        child: CircleAvatar(
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.edit),
                        ),
                      ),
                    ],
                  ),
                ),

                Card(
                  elevation: 3,
                  child: Column(
                    children: [
                      Consumer<ThemeProvider>(
                        builder: (context, val, _) {
                          bool isDark =
                              val.themeMode == ThemeMode.dark;
                          return SwitchListTile(
                            secondary: const Icon(Icons.dark_mode),
                            title: const Text("Dark Theme"),
                            value: isDark,
                            onChanged: (value) {
                              val.togleTheme();
                            },
                          );
                        },
                      ),

                      ListTile(
                        leading: Icon(Icons.notifications),
                        title: CustomText(text: "Notifications"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * .035),

                Card(
                  elevation: 3,
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.subscriptions),
                        title: CustomText(text: "Subscription"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                      ListTile(
                        leading: Icon(FontAwesomeIcons.creditCard),
                        title: CustomText(text: "Manage Subscription"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * .035),

                Card(
                  elevation: 3,
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.local_police_rounded),
                        title: CustomText(text: "Terms of Service"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                      ListTile(
                        leading: Icon(FontAwesomeIcons.paperPlane),
                        title: CustomText(text: "About Us"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                      ListTile(
                        leading: Icon(Icons.help),
                        title: CustomText(text: "Help Center"),
                        trailing: Icon(Icons.arrow_forward_ios),
                      ),
                    ],
                  ),
                ),


                SizedBox(height: height * .035),

                SizedBox(
                  width: width * .4,
                  height: height * .07,
                  child: Card(
                    elevation: 3,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.logout_rounded, size: 25),
                        CustomText(
                          text: 'Logout',
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}