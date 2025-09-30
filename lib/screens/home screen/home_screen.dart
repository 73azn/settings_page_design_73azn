import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:settings_page_design_73azn/controller/helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget> options = [
      Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(5),
              child: Icon(Icons.dark_mode),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurpleAccent,
              ),
            ),
          ),
          Expanded(flex: 2, child: Text("Dark Mode").tr()),

          Expanded(
            flex: 1,
            child: ThemeSwitcher.switcher(
              builder: (context, switcher) {
                return Switch(
                  value:
                      ThemeModelInheritedNotifier.of(
                        context,
                      ).theme.brightness ==
                      Brightness.dark,

                  onChanged: (n) {
                    n ? Helper.saveTheme('dark') : Helper.saveTheme('light');
                    switcher.changeTheme(
                      theme:
                          ThemeModelInheritedNotifier.of(
                                context,
                              ).theme.brightness ==
                              Brightness.dark
                          ? ThemeData.light()
                          : ThemeData.dark(),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      Options(
        text: "notifications",
        icon: Icons.notifications,
        color: Colors.deepOrange,
      ),
      Options(text: "Privacy", icon: Icons.lock, color: Colors.yellowAccent),
      Options(text: "Security", icon: Icons.shield, color: Colors.blueAccent),
      Options(text: "Main", icon: Icons.settings, color: Colors.green),
      Options(text: "Apperance", icon: Icons.engineering, color: Colors.purple),
      InkWell(
        onTap: () {
          context.locale.languageCode == 'en'
              ? context.setLocale(Locale('ar'))
              : context.setLocale(Locale('en'));
          setState(() {});
        },
        child: Options(
          text: "Language",
          icon: Icons.language,
          color: Colors.deepOrange,
        ),
      ),
      Options(text: "Ask Questions", icon: Icons.chat, color: Colors.amber),
      Options(text: "FAQ", icon: Icons.book, color: Colors.lightBlueAccent),
    ];
    return ThemeSwitchingArea(
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Settings".tr()), centerTitle: true),
            body: SafeArea(
              child: Column(
                spacing: 20,
                children: [
                  //user container TODO
                  Container(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            width: 80,
                            height: 80,
                            child: CircleAvatar(
                              child: Icon(Icons.person, size: 80),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text("Jim Kein").tr(),
                              Text("+81 53212651"),
                            ],
                          ),
                        ),
                        Icon(Icons.keyboard_arrow_right),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 500,
                    child: ListView.separated(
                      itemBuilder: (BuildContext context, int index) {
                        return options[index];
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: 15);
                      },
                      itemCount: options.length,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class Options extends StatelessWidget {
  String text;
  IconData icon;
  Color color;
  Options({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            child: Icon(icon),
          ),
        ),
        Expanded(flex: 2, child: Text(text).tr()),

        Expanded(flex: 1, child: Icon(Icons.keyboard_arrow_right)),
      ],
    );
  }
}
