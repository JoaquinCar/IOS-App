import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'NBA Calendar',
      theme: CupertinoThemeData(
        brightness: Brightness.dark,
      ),
      home: NBACalendarScreen(),
    );
  }
}

class NBACalendarScreen extends StatefulWidget {
  const NBACalendarScreen({super.key});

  @override
  State<NBACalendarScreen> createState() => _NBACalendarScreenState();
}

class _NBACalendarScreenState extends State<NBACalendarScreen> {
  int _selectedSegment = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('NBA Schedule'),
        backgroundColor: CupertinoColors.black,
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Logo de la NBA
            Image.asset(
              'assets/logo.webp',
              height: 80,
            ),
            const SizedBox(height: 30),
            // Fecha del partido
            const Text(
              'November 7, 2025',
              style: TextStyle(
                fontSize: 16,
                color: CupertinoColors.systemGrey,
              ),
            ),
            const SizedBox(height: 20),
            // Segmented Control para seleccionar vista
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CupertinoSegmentedControl<int>(
                children: const {
                  0: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Today'),
                  ),
                  1: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Week'),
                  ),
                  2: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Month'),
                  ),
                },
                groupValue: _selectedSegment,
                onValueChanged: (int value) {
                  setState(() {
                    _selectedSegment = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 40),
            // Card del partido
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.darkBackgroundGray,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: CupertinoColors.systemGrey,
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Hora del partido
                      const Text(
                        '8:00 PM ET',
                        style: TextStyle(
                          fontSize: 14,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Equipos
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          // Dallas Mavericks
                          Column(
                            children: [
                              Image.asset(
                                'assets/Dallas.webp',
                                height: 80,
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Dallas',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Mavericks',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: CupertinoColors.systemGrey,
                                ),
                              ),
                            ],
                          ),
                          // VS
                          const Column(
                            children: [
                              Text(
                                'VS',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: CupertinoColors.systemGrey,
                                ),
                              ),
                            ],
                          ),
                          // Denver Nuggets
                          Column(
                            children: [
                              Image.asset(
                                'assets/denver.webp',
                                height: 80,
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Denver',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                'Nuggets',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: CupertinoColors.systemGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Botón de compra
                      CupertinoButton.filled(
                        onPressed: () {
                          showCupertinoDialog(
                            context: context,
                            builder: (context) => CupertinoAlertDialog(
                              title: const Text('Tickets'),
                              content: const Text(
                                'Redirecting to ticket purchase...',
                              ),
                              actions: [
                                CupertinoDialogAction(
                                  child: const Text('OK'),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Buy Tickets'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Lista de acciones
            CupertinoListSection.insetGrouped(
              header: const Text('Game Options'),
              children: [
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.bell),
                  title: const Text('Set Reminder'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {},
                ),
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.tv),
                  title: const Text('Watch Live'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {},
                ),
                CupertinoListTile(
                  leading: const Icon(CupertinoIcons.info_circle),
                  title: const Text('Game Details'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
