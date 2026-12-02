import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color backgroundColor = Color(0xFF090909);
const Color panelColor = Color(0xFF171717);
const Color accentColor = Color(0xFFE50914);

class LocalLauncherData {
  static const coinsKey = 'urclaim_coins_v1';
  static const rewardKey = 'urclaim_reward_claimed_v1';
  static const ideasKey = 'urclaim_saved_ideas_v1';
  static const modsKey = 'urclaim_saved_mods_v1';
  static const postsKey = 'urclaim_local_posts_v1';
  static const packagesKey = 'urclaim_package_files_v1';

  static Future<List<String>> readList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? <String>[];
  }

  static Future<void> writeList(String key, List<String> value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, value);
  }
}


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const UrclaimLauncherApp());
}

class UrclaimLauncherApp extends StatelessWidget {
  const UrclaimLauncherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'URCLAIM LAUNCHER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: const ColorScheme.dark(
          primary: accentColor,
          secondary: accentColor,
          surface: panelColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: panelColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accentColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const DownloadCheckPage(),
    );
  }
}

class DownloadCheckPage extends StatelessWidget {
  const DownloadCheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shield_outlined, color: accentColor, size: 76),
              const SizedBox(height: 20),
              const Text(
                'URCLAIM LAUNCHER',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Did you download this from the real URCLAIM.COM?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomePage()),
                  ),
                  child: const Text('YES, CONTINUE'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const WarningPage()),
                ),
                child: const Text('NO / NOT SURE'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WarningPage extends StatelessWidget {
  const WarningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber_rounded,
                  color: accentColor, size: 76),
              const SizedBox(height: 18),
              const Text(
                'PLEASE CHECK THE SOURCE',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Only install apps from a source you trust. This reminder does not verify the APK.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomePage()),
                ),
                child: const Text('CONTINUE ANYWAY'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.extension, color: accentColor, size: 82),
              const SizedBox(height: 22),
              const Text(
                'WELCOME TO URCLAIM!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              const Text(
                'GEODE ALTERNATIVE',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'CREATE. CUSTOMIZE. SHARE.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 30),
              const Text(
                'Make sure to subscribe to my channel!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardPage(),
                    ),
                  ),
                  child: const Text('CONTINUE'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ModStorePage(),
    AiCreatorPage(),
    MyModsPage(),
    ExportPage(),
    CommunityPage(),
    AccountPage(),
  ];

  final List<String> titles = const [
    'Home', 'Mod Store', 'AI Creator', 'My Mods', 'Export', 'Community', 'Account'
  ];

  Future<bool> _confirmExit() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('EVERYTHING IS ALL RIGHT!'),
        content: const Text('Do you want to leave URCLAIM LAUNCHER?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('STAY'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('EXIT'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop && await _confirmExit() && mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('URCLAIM • ${titles[selectedIndex]}',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.amber),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CoinCurrencyPage(),
                  ),
                ),
                icon: const Icon(Icons.monetization_on_outlined),
                label: const Text('COIN CURRENCY'),
              ),
            ),
          ],
        ),
        body: IndexedStack(index: selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panelColor,
          indicatorColor: accentColor.withValues(alpha: 0.25),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'Store'),
            NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'AI'),
            NavigationDestination(icon: Icon(Icons.extension_outlined), label: 'My Mods'),
            NavigationDestination(icon: Icon(Icons.file_download_outlined), label: 'Export'),
            NavigationDestination(icon: Icon(Icons.people_outline), label: 'Community'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
          ],
        ),
      ),
    );
  }
}

class CoinCurrencyPage extends StatefulWidget {
  const CoinCurrencyPage({super.key});

  @override
  State<CoinCurrencyPage> createState() => _CoinCurrencyPageState();
}

class _CoinCurrencyPageState extends State<CoinCurrencyPage> {
  int coins = 0;
  bool rewardClaimed = false;
  bool loading = true;
  final List<String> activity = ['Welcome to Coin Currency'];

  @override
  void initState() {
    super.initState();
    _loadBalance();
  }

  Future<void> _loadBalance() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      coins = prefs.getInt(LocalLauncherData.coinsKey) ?? 0;
      rewardClaimed = prefs.getBool(LocalLauncherData.rewardKey) ?? false;
      loading = false;
    });
  }

  Future<void> completeDemoTest() async {
    if (rewardClaimed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This one-time local test reward was already claimed.')),
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final updated = coins + 5;
    await prefs.setInt(LocalLauncherData.coinsKey, updated);
    await prefs.setBool(LocalLauncherData.rewardKey, true);
    if (!mounted) return;
    setState(() {
      coins = updated;
      rewardClaimed = true;
      activity.insert(0, '+5 coins • One-time local test reward');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('+5 coins saved on this device!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('COIN CURRENCY'),
          bottom: const TabBar(
            indicatorColor: Colors.amber,
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.monetization_on_outlined), text: 'COIN CURRENCY'),
              Tab(icon: Icon(Icons.emoji_events_outlined), text: 'MOST COINS'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildCurrencyTab(),
            const MostCoinsPage(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrencyTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: panelColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.amber.withValues(alpha: 0.65)),
          ),
          child: Column(
            children: [
              const Icon(Icons.monetization_on, color: Colors.amber, size: 54),
              const SizedBox(height: 12),
              const Text('YOUR COIN BALANCE',
                  style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(loading ? '…' : '$coins',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                  )),
              const Text('COINS',
                  style: TextStyle(letterSpacing: 3, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text('EARN COINS',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.science_outlined, color: Colors.amber),
            title: const Text('ONE-TIME TEST REWARD (+5)'),
            subtitle: Text(rewardClaimed ? 'Already claimed on this device.' : 'Tap once to test the local coin wallet.'),
            trailing: Icon(rewardClaimed ? Icons.check_circle : Icons.add_circle_outline, color: Colors.amber),
            onTap: loading || rewardClaimed ? null : completeDemoTest,
          ),
        ),
        const SizedBox(height: 18),
        const Text('COIN ACTIVITY',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Card(
          color: panelColor,
          child: activity.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No coin activity yet.',
                      style: TextStyle(color: Colors.white70)),
                )
              : Column(
                  children: activity
                      .map((entry) => ListTile(
                            dense: true,
                            leading: const Icon(Icons.history, color: Colors.amber),
                            title: Text(entry),
                          ))
                      .toList(),
                ),
        ),
        const SizedBox(height: 12),
        const InfoCard(
          title: 'DEMO CURRENCY',
          message: 'Coins are fictional launcher points, not real money. This demo balance and activity reset when the launcher restarts. Real tasks, account syncing, and confirmed coin deductions are not connected yet.',
          icon: Icons.info_outline,
        ),
      ],
    );
  }
}

class MostCoinsPage extends StatelessWidget {
  const MostCoinsPage({super.key});

  static const List<Map<String, Object>> previewPlayers = [
    {'name': 'DemoPlayer1', 'coins': 2500},
    {'name': 'DemoPlayer2', 'coins': 1800},
    {'name': 'DemoPlayer3', 'coins': 1200},
    {'name': 'DemoPlayer4', 'coins': 850},
    {'name': 'DemoPlayer5', 'coins': 400},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: panelColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.amber.withValues(alpha: 0.6)),
          ),
          child: const Column(
            children: [
              Icon(Icons.emoji_events, color: Colors.amber, size: 48),
              SizedBox(height: 10),
              Text('MOST COINS',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              SizedBox(height: 6),
              Text('Players ranked by their coin balances',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('TOP PLAYERS',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...List.generate(previewPlayers.length, (index) {
          final player = previewPlayers[index];
          final rank = index + 1;
          final medal = rank == 1
              ? '🥇'
              : rank == 2
                  ? '🥈'
                  : rank == 3
                      ? '🥉'
                      : '#$rank';
          return Card(
            color: panelColor,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.amber.withValues(alpha: 0.16),
                child: Text(medal, style: const TextStyle(fontSize: 17)),
              ),
              title: Text(player['name']! as String,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: Text(
                '${(player['coins']! as int).toString()} coins',
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),
        const InfoCard(
          title: 'LEADERBOARD PREVIEW',
          message: 'These are sample players to show the leaderboard design. Live player names, shared coin balances, and automatic ranking updates need account sign-in and an online database. The demo list is not connected to real players yet.',
          icon: Icons.info_outline,
        ),
      ],
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const MethodChannel _channel =
      MethodChannel('urclaim_launcher/apps');

  static const String _youtubeChannelUrl =
      'https://youtube.com/@urclaim222?si=HHZfResOKKeLjH38';

  static const String _discordInviteUrl =
      'https://discord.gg/CdQgfYGMj';

  Future<void> _openDiscord(BuildContext context) async {
    try {
      final bool opened = await _channel.invokeMethod<bool>(
            'openExternalUrl',
            {'url': _discordInviteUrl},
          ) ??
          false;
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the URCLAIM Discord invite.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Could not open Discord.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Discord link integration is unavailable.')),
        );
      }
    }
  }

  Future<void> _openYoutubeChannel(BuildContext context) async {
    try {
      final bool opened = await _channel.invokeMethod<bool>(
            'openExternalUrl',
            {'url': _youtubeChannelUrl},
          ) ??
          false;
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the YouTube channel.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Could not open YouTube.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('YouTube link integration is unavailable.')),
        );
      }
    }
  }

  Future<void> _checkAndLaunch(
    BuildContext context,
    String packageName,
    String gameName,
  ) async {
    try {
      final bool installed = await _channel.invokeMethod<bool>(
            'isAppInstalled',
            {'packageName': packageName},
          ) ??
          false;

      if (!context.mounted) return;

      if (!installed) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$gameName is not installed. Please install it first.')),
        );
        return;
      }

      final bool launched = await _channel.invokeMethod<bool>(
            'launchApp',
            {'packageName': packageName},
          ) ??
          false;

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $gameName.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Unable to open game.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Android game-launch integration is unavailable.')),
        );
      }
    }
  }

  Future<void> _launchGeometryDashWithMods(BuildContext context) async {
    try {
      final bool gameInstalled = await _channel.invokeMethod<bool>(
            'isAppInstalled',
            {'packageName': 'com.robtopx.geometryjump'},
          ) ??
          false;

      if (!context.mounted) return;

      if (!gameInstalled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('The full Geometry Dash app is not installed.'),
          ),
        );
        return;
      }

      final bool geodeInstalled = await _channel.invokeMethod<bool>(
            'isGeodeLauncherInstalled',
          ) ??
          false;

      if (!context.mounted) return;

      if (!geodeInstalled) {
        await showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: panelColor,
            title: const Text('GEODE IS REQUIRED'),
            content: const Text(
              'To load mods inside the real Geometry Dash game, install the official Geode Android launcher first. URCLAIM will then open Geode, which starts your installed full game with its supported mods. Geometry Dash Lite is not supported by Geode.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }

      final bool launched = await _channel.invokeMethod<bool>('launchGeode') ??
          false;

      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open the Geode launcher.'),
          ),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Unable to start Geode.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Geode launch integration is unavailable.'),
          ),
        );
      }
    }
  }

  Future<void> _openFullGameStore(BuildContext context) async {
    try {
      final bool opened =
          await _channel.invokeMethod<bool>('openFullGameStore') ?? false;
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the Google Play page.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Unable to open Google Play.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Store link integration is unavailable.')),
        );
      }
    }
  }

  void _showGameOptions(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CHOOSE YOUR GAME'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.bolt, color: accentColor),
              title: const Text('Geometry Dash'),
              onTap: () {
                Navigator.pop(dialogContext);
                _launchGeometryDashWithMods(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.flash_on, color: accentColor),
              title: const Text('Geometry Dash Lite'),
              onTap: () {
                Navigator.pop(dialogContext);
                _checkAndLaunch(
                  context,
                  'com.robtopx.geometryjumplite',
                  'Geometry Dash Lite',
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined, color: accentColor),
              title: const Text('UPGRADE TO FULL GAME'),
              subtitle: const Text('Open the official Google Play listing'),
              onTap: () {
                Navigator.pop(dialogContext);
                _openFullGameStore(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: panelColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accentColor.withValues(alpha: 0.5)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('YOUR MODDING HUB',
                  style: TextStyle(color: accentColor, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text('Create something amazing.',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Browse mods, save ideas, and manage your projects.',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.play_circle_fill, color: accentColor, size: 32),
            title: const Text('SUBSCRIBE TO URCLAIM222',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Optional — support the channel on YouTube.'),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _openYoutubeChannel(context),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 54,
          child: OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VirtualDashPage()),
            ),
            icon: const Icon(Icons.videogame_asset, color: accentColor),
            label: const Text('OPEN VIRTUAL GEOMETRY DASH'),
          ),
        ),
        const SizedBox(height: 22),
        SizedBox(
          height: 62,
          child: ElevatedButton.icon(
            onPressed: () => _showGameOptions(context),
            icon: const Icon(Icons.play_arrow),
            label: const Text('PLAY GEOMETRY DASH',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 20),
        const InfoCard(
          title: 'MOD LOADER STATUS',
          message: 'GEODE IS REQUIRED FOR MODS. Install the official Geode Android launcher to load compatible mods in the full Geometry Dash game. Without Geode, mods will not load. Geometry Dash Lite is not supported.',
          icon: Icons.info_outline,
        ),
        const SizedBox(height: 12),
        Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.discord, color: accentColor, size: 32),
            title: const Text('MODS NOT WORKING?',
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text(
              'Join the URCLAIM Discord server for help and support.',
              style: TextStyle(color: Colors.white70),
            ),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _openDiscord(context),
          ),
        ),
      ],
    );
  }
}

class VirtualDashPage extends StatelessWidget {
  const VirtualDashPage({super.key});

  static const List<Map<String, String>> levels = [
    {'name': 'First Flight', 'length': 'Tiny'},
    {'name': 'Neon Steps', 'length': 'Short'},
    {'name': 'Pixel Rush', 'length': 'Medium'},
    {'name': 'Skyline Sprint', 'length': 'Long'},
    {'name': 'Overdrive', 'length': 'XL'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VIRTUAL GEOMETRY DASH')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: panelColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('LEVEL UPDATES',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    'You are viewing the latest level list available in this demo.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: null,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('UP TO DATE'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text('LEVELS',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: levels.length,
            itemBuilder: (context, index) {
              final level = levels[index];
              return Card(
                color: panelColor,
                child: ListTile(
                  title: Text(level['name']!),
                  trailing: Text(
                    level['length']!,
                    style: const TextStyle(
                      color: accentColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Playable level files have not been added yet.',
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            color: panelColor,
            child: ListTile(
              leading: const Icon(Icons.lock_outline, color: accentColor),
              title: const Text('CREATOR ONLY'),
              subtitle: const Text(
                'Creator is offline. Please try again later.',
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('CREATOR OFFLINE — Please try again later.'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ModStorePage extends StatefulWidget {
  const ModStorePage({super.key});

  @override
  State<ModStorePage> createState() => _ModStorePageState();
}

class _ModStorePageState extends State<ModStorePage> {
  final TextEditingController controller = TextEditingController();
  final List<Map<String, String>> mods = const [
    {'name': 'Auto Deco', 'description': 'Decoration helper concept'},
    {'name': 'Frame Perfect Counter', 'description': 'Timing counter concept'},
    {'name': 'Impossible Layout List', 'description': 'Level list concept'},
    {'name': 'Practice Helper', 'description': 'Practice utility concept'},
  ];
  List<String> savedMods = [];
  bool loadingMods = true;

  @override
  void initState() {
    super.initState();
    _loadMods();
  }

  Future<void> _loadMods() async {
    final saved = await LocalLauncherData.readList(LocalLauncherData.modsKey);
    if (!mounted) return;
    setState(() { savedMods = saved; loadingMods = false; });
  }

  Future<void> _saveMod(String name) async {
    if (savedMods.contains(name)) return;
    final updated = [...savedMods, name];
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, updated);
    if (!mounted) return;
    setState(() => savedMods = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name saved to My Mods. This is a saved listing, not a Geode installation.')),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = controller.text.toLowerCase();
    final results = mods.where((mod) =>
        mod['name']!.toLowerCase().contains(query) ||
        mod['description']!.toLowerCase().contains(query)).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Search mod listings...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const Center(child: Text('No matching listings.'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: results.length,
                  itemBuilder: (context, index) => Card(
                    color: panelColor,
                    child: ListTile(
                      leading: const Icon(Icons.extension, color: accentColor),
                      title: Text(results[index]['name']!),
                      subtitle: Text(results[index]['description']!),
                      trailing: Icon(savedMods.contains(results[index]['name']) ? Icons.check_circle : Icons.add_circle_outline,
                          color: savedMods.contains(results[index]['name']) ? Colors.green : accentColor),
                      onTap: () => _saveMod(results[index]['name']!),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class AiCreatorPage extends StatefulWidget {
  const AiCreatorPage({super.key});

  @override
  State<AiCreatorPage> createState() => _AiCreatorPageState();
}

class _AiCreatorPageState extends State<AiCreatorPage> {
  final TextEditingController controller = TextEditingController();
  List<String> ideas = [];
  bool loadingIdeas = true;
  bool generating = false;
  String generatedMod = '';
  String? generationError;

  @override
  void initState() {
    super.initState();
    _loadIdeas();
  }

  Future<void> _loadIdeas() async {
    final saved = await LocalLauncherData.readList(LocalLauncherData.ideasKey);
    if (!mounted) return;
    setState(() { ideas = saved; loadingIdeas = false; });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> saveIdea() async {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    final updated = [value, ...ideas];
    await LocalLauncherData.writeList(LocalLauncherData.ideasKey, updated);
    if (!mounted) return;
    setState(() { ideas = updated; });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Idea saved on this device.')),
    );
  }

  Future<void> generateMod() async {
    final request = controller.text.trim();
    if (request.isEmpty || generating) return;
    if (request.length > 3000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please keep your mod description under 3,000 characters.')),
      );
      return;
    }
    setState(() {
      generating = true;
      generatedMod = '';
      generationError = null;
    });
    try {
      final model = FirebaseAI.googleAI().generativeModel(
        model: 'gemini-2.5-flash',
      );
      final prompt = '''
You are the URCLAIM mod command designer.
Return ONLY one valid JSON object. Do not use Markdown fences or extra text.
Schema:
{
  "name": "Short mod name",
  "description": "One sentence",
  "commands": [
    {"type":"show_message","message":"A short message to show in URCLAIM"},
    {"type":"set_preference","key":"example","value":"enabled"},
    {"type":"launch_geometry_dash"}
  ]
}
Allowed command types ONLY:
- show_message: requires message (1-300 characters)
- set_preference: requires key (1-40 characters, letters/numbers/underscore only) and value (string, number, or boolean)
- launch_geometry_dash: no other fields
Use at most 10 commands. Prefer commands that make sense for the user's request. Do not claim to change Geometry Dash gameplay: these commands run in the URCLAIM launcher only. The launch command only opens the installed Geometry Dash app. Never output executable Dart, Java, Kotlin, shell, or native code. Never include network access, file access, account access, arbitrary code, or commands outside this allowlist.
User request:
$request
''';
      final response = await model.generateContent([Content.text(prompt)]);
      final textResult = response.text?.trim() ?? '';
      if (textResult.isEmpty) {
        throw Exception('The AI returned an empty response. Please try again.');
      }
      var cleaned = textResult.trim();
      if (cleaned.startsWith('```')) {
        final firstLine = cleaned.indexOf('\\n');
        if (firstLine >= 0) cleaned = cleaned.substring(firstLine + 1);
      }
      if (cleaned.endsWith('```')) {
        cleaned = cleaned.substring(0, cleaned.length - 3).trim();
      }
      final jsonStart = cleaned.indexOf('{');
      final jsonEnd = cleaned.lastIndexOf('}');
      if (jsonStart < 0 || jsonEnd <= jsonStart) {
        throw Exception('The AI response was not valid JSON. Please try again.');
      }
      final decoded = jsonDecode(cleaned.substring(jsonStart, jsonEnd + 1));
      if (decoded is! Map || decoded['commands'] is! List ||
          (decoded['commands'] as List).isEmpty ||
          (decoded['commands'] as List).length > 10) {
        throw Exception('The AI response did not contain a valid command list.');
      }
      final normalizedResult = const JsonEncoder.withIndent('  ').convert(decoded);
      if (!mounted) return;
      setState(() { generatedMod = normalizedResult; });
      await saveGeneratedIdea(request);
    } on FirebaseAIException catch (error) {
      if (!mounted) return;
      setState(() {
        final raw = error.message;
        generationError = raw.contains('genai-config-not-found')
            ? 'Firebase AI Logic is not fully configured. In Firebase Console, open AI Logic, finish Get started, select Gemini Developer API, and enable the service for this project. Then restart the app.'
            : raw;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        generationError = error.toString();
      });
    } finally {
      if (mounted) setState(() { generating = false; });
    }
  }

  Future<void> saveGeneratedIdea(String request) async {
    if (ideas.contains(request)) return;
    final updated = [request, ...ideas];
    await LocalLauncherData.writeList(LocalLauncherData.ideasKey, updated);
    if (mounted) setState(() { ideas = updated; });
  }

  Future<void> saveGeneratedPackage() async {
    if (generatedMod.isEmpty) return;
    try {
      final name = 'AI_Mod_${DateTime.now().millisecondsSinceEpoch}';
      final file = await YourclaimPackageService.createPackage(
        name: name,
        description: controller.text.trim(),
        generatedSource: generatedMod,
      );
      final prefs = await SharedPreferences.getInstance();
      final paths = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
      await prefs.setStringList(LocalLauncherData.packagesKey, [...paths, file.path]);
      final mods = await LocalLauncherData.readList(LocalLauncherData.modsKey);
      await LocalLauncherData.writeList(LocalLauncherData.modsKey, [...mods, name]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved ${file.uri.pathSegments.last} to My Mods.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save package: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AI MOD CREATOR',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text(
          'Describe a mod and Gemini will generate safe URCLAIM commands that can run in the launcher.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 6,
          maxLength: 3000,
          decoration: const InputDecoration(
            hintText: 'Describe the mod you want to create...',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: generating ? null : generateMod,
            icon: generating
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.auto_awesome),
            label: Text(generating ? 'GENERATING...' : 'GENERATE WITH AI'),
          ),
        ),
        if (generationError != null) ...[
          const SizedBox(height: 12),
          Card(
            color: panelColor,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'AI connection error: $generationError\n\nCheck that Firebase AI Logic is enabled for the URCLAIM Firebase project and try again.',
                style: const TextStyle(color: Colors.orangeAccent),
              ),
            ),
          ),
        ],
        if (generatedMod.isNotEmpty) ...[
          const SizedBox(height: 20),
          const Text('AI GENERATED MOD',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: panelColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SelectableText(generatedMod),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: saveGeneratedPackage,
              icon: const Icon(Icons.inventory_2_outlined),
              label: const Text('SAVE AS .YOURCLAIM'),
            ),
          ),
          const InfoCard(
            title: 'SOURCE PACKAGE ONLY',
            message: 'The AI output is saved as commands.json. These allowlisted commands run in URCLAIM; they do not modify Geometry Dash gameplay.',
            icon: Icons.info_outline,
          ),
        ],
        const SizedBox(height: 20),
        const Text('SAVED IDEAS',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        if (loadingIdeas)
          const LinearProgressIndicator(color: accentColor),
        if (ideas.isEmpty && !loadingIdeas)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('No ideas saved yet.',
                style: TextStyle(color: Colors.white60)),
          )
        else
          ...ideas.map((idea) => Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.lightbulb_outline, color: accentColor),
                  title: Text(idea),
                ),
              )),
      ],
    );
  }
}


class YourclaimPackageService {
  static const formatId = 'yourclaim.mod';
  static const version = 1;

  static Future<File> createPackage({required String name, required String description, String? generatedSource}) async {
    final safeName = name.trim().replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    if (safeName.isEmpty) throw Exception('Enter a valid mod name.');
    final manifest = <String, dynamic>{
      'format': formatId, 'formatVersion': version, 'name': name.trim(),
      'id': safeName.toLowerCase(), 'version': '1.0.0',
      'description': description.trim(), 'createdAt': DateTime.now().toUtc().toIso8601String(),
      'runtime': 'urclaim-command-v1', 'entrypoint': generatedSource == null ? null : 'commands.json',
      'status': generatedSource == null ? 'package-only' : 'runtime-commands',
    };
    final manifestBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(manifest));
    final readmeBytes = utf8.encode('URCLAIM mod package\n\n${name.trim()}\n${description.trim()}\n\n'
      'This package uses the URCLAIM allowlisted command runtime.\n'
      'Commands run inside URCLAIM; they do not inject code into Geometry Dash.\n');
    final archive = Archive()
      ..addFile(ArchiveFile('manifest.json', manifestBytes.length, manifestBytes))
      ..addFile(ArchiveFile('README.txt', readmeBytes.length, readmeBytes));
    if (generatedSource != null && generatedSource.trim().isNotEmpty) {
      final decoded = jsonDecode(generatedSource);
      if (decoded is! Map || decoded['commands'] is! List) {
        throw Exception('AI output is not a valid URCLAIM command document.');
      }
      final sourceBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(decoded));
      archive.addFile(ArchiveFile('commands.json', sourceBytes.length, sourceBytes));
    }
    final bytes = ZipEncoder().encode(archive);
    final directory = await getApplicationDocumentsDirectory();
    final folder = Directory('${directory.path}/yourclaim_mods');
    await folder.create(recursive: true);
    final file = File('${folder.path}/$safeName.yourclaim');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  static Future<File> importPackage(PlatformFile picked) async {
    final bytes = picked.bytes ?? (picked.path == null ? null : await File(picked.path!).readAsBytes());
    if (bytes == null) throw Exception('Could not read the selected file.');
    final archive = ZipDecoder().decodeBytes(bytes, verify: true);
    final manifestFile = archive.files.where((f) => f.name == 'manifest.json' && f.isFile).firstOrNull;
    if (manifestFile == null) throw Exception('This file has no URCLAIM manifest.');
    final manifest = jsonDecode(utf8.decode(manifestFile.content as List<int>));
    if (manifest is! Map || manifest['format'] != formatId ||
        manifest['formatVersion'] != version ||
        !['urclaim', 'urclaim-command-v1'].contains(manifest['runtime'])) {
      throw Exception('Unsupported or invalid .yourclaim package.');
    }
    final fileName = (picked.name.toLowerCase().endsWith('.yourclaim') ? picked.name : '${picked.name}.yourclaim')
      .replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final directory = await getApplicationDocumentsDirectory();
    final folder = Directory('${directory.path}/yourclaim_mods');
    await folder.create(recursive: true);
    final destination = File('${folder.path}/$fileName');
    await destination.writeAsBytes(bytes, flush: true);
    return destination;
  }

  static Future<String?> exportPackage(File file) async {
    if (!await file.exists()) throw Exception('The package file is missing.');
    return FilePicker.platform.saveFile(
      dialogTitle: 'Save your .yourclaim file',
      fileName: file.uri.pathSegments.last,
      bytes: await file.readAsBytes(),
    );
  }
}


class YourclaimRuntime {
  static const MethodChannel _channel = MethodChannel('urclaim_launcher/apps');

  // This is an allowlisted data-command interpreter. It never evaluates source code.
  static Future<List<String>> execute(File packageFile) async {
    if (!await packageFile.exists()) throw Exception('Package file not found.');
    final archive = ZipDecoder().decodeBytes(await packageFile.readAsBytes(), verify: true);
    final manifestEntry = archive.files.where((f) => f.name == 'manifest.json' && f.isFile).firstOrNull;
    final commandsEntry = archive.files.where((f) => f.name == 'commands.json' && f.isFile).firstOrNull;
    if (manifestEntry == null) throw Exception('Package manifest is missing.');
    final manifest = jsonDecode(utf8.decode(manifestEntry.content as List<int>));
    if (manifest is! Map || manifest['format'] != YourclaimPackageService.formatId ||
        manifest['runtime'] != 'urclaim-command-v1') {
      throw Exception('This package does not target the URCLAIM command runtime.');
    }
    if (commandsEntry == null) {
      throw Exception('This package has no commands.json. It is a package container, not a runnable command mod.');
    }
    final document = jsonDecode(utf8.decode(commandsEntry.content as List<int>));
    if (document is! Map || document['commands'] is! List) {
      throw Exception('commands.json has an invalid format.');
    }
    final commands = document['commands'] as List;
    if (commands.isEmpty || commands.length > 10) {
      throw Exception('A mod must contain between 1 and 10 commands.');
    }
    final modId = (manifest['id'] ?? 'mod').toString().replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
    final prefs = await SharedPreferences.getInstance();
    final log = <String>[];
    for (final item in commands) {
      if (item is! Map) throw Exception('Invalid command entry.');
      final type = item['type'];
      switch (type) {
        case 'show_message':
          final message = item['message'];
          if (message is! String || message.trim().isEmpty || message.length > 300) {
            throw Exception('show_message needs a message of 1–300 characters.');
          }
          log.add('MESSAGE: ${message.trim()}');
          break;
        case 'set_preference':
          final key = item['key'];
          final value = item['value'];
          if (key is! String || !RegExp(r'^[A-Za-z0-9_]{1,40}
  const MyModsPage({super.key});

  @override
  State<MyModsPage> createState() => _MyModsPageState();
}


class _MyModsPageState extends State<MyModsPage> {
  static const packagesKey = 'urclaim_package_files_v1';
  List<String> savedMods = [];
  List<String> packagePaths = [];
  bool loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.modsKey);
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      savedMods = values;
      packagePaths = prefs.getStringList(packagesKey) ?? <String>[];
      loading = false;
    });
  }

  Future<void> _rememberPackage(File file) async {
    final prefs = await SharedPreferences.getInstance();
    final paths = [...packagePaths.where((p) => p != file.path), file.path];
    await prefs.setStringList(packagesKey, paths);
    final label = file.uri.pathSegments.last.replaceAll('.yourclaim', '');
    final names = [...savedMods.where((n) => n != label), label];
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, names);
    if (mounted) setState(() { packagePaths = paths; savedMods = names; });
  }

  Future<void> _createPackage() async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CREATE .YOURCLAIM PACKAGE'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Mod name')),
          TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('CANCEL')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('CREATE')),
        ],
      ),
    );
    if (result != true) { nameController.dispose(); descriptionController.dispose(); return; }
    try {
      final file = await YourclaimPackageService.createPackage(name: nameController.text, description: descriptionController.text);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Created ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Package error: $e')));
    } finally {
      nameController.dispose(); descriptionController.dispose();
    }
  }

  Future<void> _importPackage() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['yourclaim'], withData: true);
      if (result == null || result.files.isEmpty) return;
      final file = await YourclaimPackageService.importPackage(result.files.single);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imported ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Import failed: $e')));
    }
  }

  Future<void> _remove(String name) async {
    final values = [...savedMods]..remove(name);
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, values);
    if (mounted) setState(() => savedMods = values);
  }

  Future<void> _execute(String path) async {
    try {
      final results = await YourclaimRuntime.execute(File(path));
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: panelColor,
          title: const Text('MOD COMMAND RESULTS'),
          content: SingleChildScrollView(child: Text(results.join('\\n'))),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('CLOSE')),
          ],
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not execute mod: $error')),
        );
      }
    }
  }

  Future<void> _export(String path) async {
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null ? 'Export cancelled.' : 'Saved .yourclaim file to $savedPath'),
      ));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('URCLAIM PACKAGE MANAGER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Create, import and export .yourclaim package files. Packages are validated before import.'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ElevatedButton.icon(onPressed: _createPackage, icon: const Icon(Icons.add_box), label: const Text('CREATE PACKAGE')),
          OutlinedButton.icon(onPressed: _importPackage, icon: const Icon(Icons.file_open), label: const Text('IMPORT .YOURCLAIM')),
        ]),
        const SizedBox(height: 18),
        const Text('PACKAGE FILES', style: TextStyle(fontWeight: FontWeight.bold)),
        if (packagePaths.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No .yourclaim packages yet.')),
        ...packagePaths.map((path) {
          final name = path.split(Platform.pathSeparator).last;
          return Card(color: panelColor, child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
            title: Text(name),
            subtitle: const Text('URCLAIM command package'),
            trailing: Wrap(mainAxisSize: MainAxisSize.min, children: [
              IconButton(tooltip: 'Execute commands', icon: const Icon(Icons.play_arrow, color: Colors.greenAccent), onPressed: () => _execute(path)),
              IconButton(tooltip: 'Export package', icon: const Icon(Icons.ios_share), onPressed: () => _export(path)),
            ]),
          ));
        }),
        const SizedBox(height: 18),
        const Text('SAVED MOD LISTINGS', style: TextStyle(fontWeight: FontWeight.bold)),
        if (savedMods.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No saved listings yet.')),
        ...savedMods.map((name) => Card(color: panelColor, child: ListTile(
          leading: const Icon(Icons.extension, color: accentColor),
          title: Text(name),
          subtitle: const Text('Saved listing — not necessarily an installed runnable mod'),
          trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => _remove(name)),
        ))),
      ],
    );
  }
}


class ExportPage extends StatefulWidget {
  const ExportPage({super.key});

  @override
  State<ExportPage> createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  List<String> packagePaths = [];
  bool loading = true;
  final Set<String> exporting = <String>{};

  @override
  void initState() {
    super.initState();
    _loadPackages();
  }

  Future<void> _loadPackages() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
    final existing = <String>[];
    for (final path in saved) {
      if (await File(path).exists()) existing.add(path);
    }
    if (!mounted) return;
    setState(() {
      packagePaths = existing;
      loading = false;
    });
    if (existing.length != saved.length) {
      await prefs.setStringList(LocalLauncherData.packagesKey, existing);
    }
  }

  Future<void> _export(String path) async {
    if (exporting.contains(path)) return;
    setState(() => exporting.add(path));
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null
            ? 'Export cancelled. No file was saved.'
            : 'Exported successfully: $savedPath'),
      ));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not export file: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => exporting.remove(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return RefreshIndicator(
      onRefresh: _loadPackages,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.file_download_outlined, color: accentColor, size: 54),
          const SizedBox(height: 10),
          const Text('EXPORT YOUR .YOURCLAIM FILES',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Choose a package and save a real .yourclaim file to your phone. '
            'Android will open the save-location picker; choose Downloads if you want it there.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          if (packagePaths.isEmpty)
            const Card(
              color: panelColor,
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No package files yet. Create or import a .yourclaim package in My Mods first.'),
              ),
            ),
          ...packagePaths.map((path) {
            final fileName = path.split(Platform.pathSeparator).last;
            final busy = exporting.contains(path);
            return Card(
              color: panelColor,
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
                title: Text(fileName),
                subtitle: const Text('Local .yourclaim package file'),
                trailing: busy
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        tooltip: 'Export file',
                        icon: const Icon(Icons.file_download),
                        onPressed: () => _export(path),
                      ),
                onTap: busy ? null : () => _export(path),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final controller = TextEditingController();
  List<String> posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.postsKey);
    if (!mounted) return;
    setState(() { posts = values; loading = false; });
  }

  Future<void> _savePost() async {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    if (value.length > 400) return;
    final values = [value, ...posts];
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (!mounted) return;
    setState(() { posts = values; controller.clear(); });
  }

  Future<void> _deletePost(int index) async {
    final values = [...posts]..removeAt(index);
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (mounted) setState(() => posts = values);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('COMMUNITY WALL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text('Your posts are saved on this device only; other players cannot see them yet.',
            style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          maxLength: 400,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Write a community update...'),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _savePost,
            icon: const Icon(Icons.save_outlined),
            label: const Text('SAVE POST'),
          ),
        ),
        const SizedBox(height: 16),
        if (loading) const Center(child: CircularProgressIndicator()),
        if (!loading && posts.isEmpty)
          const Text('No posts yet.', style: TextStyle(color: Colors.white60)),
        ...posts.asMap().entries.map((entry) => Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.forum_outlined, color: accentColor),
            title: Text(entry.value),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deletePost(entry.key),
            ),
          ),
        )),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 18),
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: accentColor,
                child: const Icon(Icons.person, size: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text('URCLAIM ACCOUNT',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                user == null
                    ? 'Sign in or create your URCLAIM account'
                    : 'Signed in as ${user.displayName ?? 'URCLAIM player'}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 28),
            if (user == null) ...[
              _accountButton(
                context,
                title: 'REGISTER',
                subtitle: 'Create a new username account',
                icon: Icons.person_add_alt_1,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: true))),
              ),
              const SizedBox(height: 14),
              _accountButton(
                context,
                title: 'LOGIN',
                subtitle: 'I already have an account',
                icon: Icons.login,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: false))),
              ),
            ] else ...[
              Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.workspace_premium, color: Colors.amber),
                  title: const Text('URcLAiMM? CREATOR',
                      style: TextStyle(fontWeight: FontWeight.w900)),
                  subtitle: const Text('Check or activate verified Creator access'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CreatorAccessPage())),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.logout, color: accentColor),
                  title: const Text('LOG OUT'),
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                  },
                ),
              ),
            ],
            const SizedBox(height: 24),
            const InfoCard(
              title: 'VERSION',
              message: 'URCLAIM LAUNCHER 1.3.1',
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 10),
            const InfoCard(
              title: 'FIREBASE ACCOUNTS',
              message: 'Username and password sign-in is connected to Firebase Authentication. Usernames are unique. Email addresses are not requested; an internal sign-in identifier is generated from each username.',
              icon: Icons.verified_user_outlined,
            ),
          ],
        );
      },
    );
  }

  Widget _accountButton(BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: panelColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: Icon(icon, color: accentColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class CreatorAccessPage extends StatefulWidget {
  const CreatorAccessPage({super.key});

  @override
  State<CreatorAccessPage> createState() => _CreatorAccessPageState();
}

class _CreatorAccessPageState extends State<CreatorAccessPage> {
  final _setupCodeController = TextEditingController();
  bool _busy = false;
  bool _isCreator = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    _refreshRole();
  }

  @override
  void dispose() {
    _setupCodeController.dispose();
    super.dispose();
  }

  Future<void> _refreshRole() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      final token = await user.getIdTokenResult(true);
      if (!mounted) return;
      setState(() {
        _isCreator = token.claims?['urclaimRole'] == 'creator';
        _status = _isCreator
            ? 'Firebase verified this account as Creator.'
            : 'This account is signed in, but Firebase has not assigned Creator permissions yet.';
      });
    } catch (error) {
      if (mounted) setState(() => _status = 'Could not check Creator permissions: $error');
    }
  }

  Future<void> _activate() async {
    if (_busy || _setupCodeController.text.trim().isEmpty) return;
    setState(() { _busy = true; _status = null; });
    try {
      final callable = FirebaseFunctions.instance.httpsCallable('activateCreator');
      await callable.call(<String, dynamic>{'setupCode': _setupCodeController.text.trim()});
      _setupCodeController.clear();
      await _refreshRole();
      if (mounted && _isCreator) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Creator access verified!')),
        );
      }
    } on FirebaseFunctionsException catch (error) {
      if (mounted) setState(() => _status = error.message ?? 'Creator activation failed (${error.code}).');
    } catch (error) {
      if (mounted) setState(() => _status = 'Creator activation failed: $error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URcLAiMM? CREATOR')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.workspace_premium, color: Colors.amber, size: 64),
          const SizedBox(height: 12),
          const Text('URcLAiMM? CREATOR',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Card(
            color: panelColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_status ?? 'Checking Firebase Creator permissions...',
                  textAlign: TextAlign.center),
            ),
          ),
          if (_isCreator) ...[
            const SizedBox(height: 12),
            const InfoCard(
              title: 'CREATOR ACCESS ACTIVE',
              message: 'This account has the verified urclaimRole=creator permission.',
              icon: Icons.verified,
            ),
          ] else ...[
            const SizedBox(height: 16),
            const Text('CREATOR ACTIVATION',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              'Enter the private setup code only after the URCLAIM Firebase administrator has deployed the secure activation function. Never share this code.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _setupCodeController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'PRIVATE CREATOR SETUP CODE',
                prefixIcon: Icon(Icons.key),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _busy ? null : _activate,
                child: _busy
                    ? const CircularProgressIndicator(strokeWidth: 2)
                    : const Text('VERIFY CREATOR ACCESS'),
              ),
            ),
            TextButton(
              onPressed: _busy ? null : _refreshRole,
              child: const Text('REFRESH PERMISSIONS'),
            ),
          ],
        ],
      ),
    );
  }
}

class AccountFormPage extends StatefulWidget {
  const AccountFormPage({super.key, required this.register});
  final bool register;

  @override
  State<AccountFormPage> createState() => _AccountFormPageState();
}

class _AccountFormPageState extends State<AccountFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _busy = false;

  // Firebase Auth requires an email-shaped identifier. This deterministic,
  // non-inbox identifier lets players use usernames without collecting email.
  String _firebaseIdentifier(String username) {
    final encoded = base64Url.encode(utf8.encode(username.trim().toLowerCase()))
        .replaceAll('=', '');
    return '$encoded@urclaim.invalid';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _busy) return;
    setState(() => _busy = true);
    final username = _nameController.text.trim();
    final identifier = _firebaseIdentifier(username);
    try {
      if (widget.register) {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
        await credential.user?.updateDisplayName(username);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.register
            ? 'Account created! You are now signed in.'
            : 'Login successful. Welcome back!')),
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      String message;
      switch (error.code) {
        case 'email-already-in-use':
          message = 'That username is already taken. Please choose another.';
          break;
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          message = 'Username or password is incorrect.';
          break;
        case 'weak-password':
          message = 'Choose a stronger password with at least 6 characters.';
          break;
        case 'operation-not-allowed':
          message = 'Firebase setup needed: enable Email/Password in Authentication sign-in providers.';
          break;
        default:
          message = error.message ?? 'Firebase sign-in failed. Please try again.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not connect to Firebase: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.register;
    return Scaffold(
      appBar: AppBar(title: Text(isRegister ? 'REGISTER' : 'LOGIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.extension, color: accentColor, size: 62),
                  const SizedBox(height: 12),
                  Text(isRegister ? 'CREATE ACCOUNT' : 'WELCOME BACK',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(isRegister ? 'Join the URCLAIM community' : 'Log in to URCLAIM',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 26),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'USERNAME',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      final name = value?.trim() ?? '';
                      if (name.length < 3 || name.length > 24) {
                        return 'Username must be 3–24 characters';
                      }
                      if (name.contains('@')) return 'Please enter a username, not an email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'PASSWORD',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              height: 22, width: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isRegister ? 'CREATE ACCOUNT' : 'LOGIN',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _busy ? null : () => Navigator.pop(context),
                    child: const Text('BACK TO ACCOUNT'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No email address is required. Use a unique username and a password you do not reuse elsewhere.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(message, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
).hasMatch(key)) {
            throw Exception('set_preference has an invalid key.');
          }
          final storageKey = 'yourclaim_mod_${modId}_$key';
          if (value is String) {
            await prefs.setString(storageKey, value);
          } else if (value is bool) {
            await prefs.setBool(storageKey, value);
          } else if (value is num) {
            await prefs.setDouble(storageKey, value.toDouble());
          } else {
            throw Exception('Preference values must be text, numbers, or true/false.');
          }
          log.add('SAVED: $key = $value');
          break;
        case 'launch_geometry_dash':
          final opened = await _channel.invokeMethod<bool>(
            'launchApp', {'packageName': 'com.robtopx.geometryjump'},
          ) ?? false;
          log.add(opened
              ? 'Geometry Dash launch requested.'
              : 'Geometry Dash is not installed or could not be opened.');
          break;
        default:
          throw Exception('Unsupported command type: $type');
      }
    }
    return log;
  }
}

class MyModsPage extends StatefulWidget {
  const MyModsPage({super.key});

  @override
  State<MyModsPage> createState() => _MyModsPageState();
}


class _MyModsPageState extends State<MyModsPage> {
  static const packagesKey = 'urclaim_package_files_v1';
  List<String> savedMods = [];
  List<String> packagePaths = [];
  bool loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.modsKey);
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      savedMods = values;
      packagePaths = prefs.getStringList(packagesKey) ?? <String>[];
      loading = false;
    });
  }

  Future<void> _rememberPackage(File file) async {
    final prefs = await SharedPreferences.getInstance();
    final paths = [...packagePaths.where((p) => p != file.path), file.path];
    await prefs.setStringList(packagesKey, paths);
    final label = file.uri.pathSegments.last.replaceAll('.yourclaim', '');
    final names = [...savedMods.where((n) => n != label), label];
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, names);
    if (mounted) setState(() { packagePaths = paths; savedMods = names; });
  }

  Future<void> _createPackage() async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CREATE .YOURCLAIM PACKAGE'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Mod name')),
          TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('CANCEL')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('CREATE')),
        ],
      ),
    );
    if (result != true) { nameController.dispose(); descriptionController.dispose(); return; }
    try {
      final file = await YourclaimPackageService.createPackage(name: nameController.text, description: descriptionController.text);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Created ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Package error: $e')));
    } finally {
      nameController.dispose(); descriptionController.dispose();
    }
  }

  Future<void> _importPackage() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['yourclaim'], withData: true);
      if (result == null || result.files.isEmpty) return;
      final file = await YourclaimPackageService.importPackage(result.files.single);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imported ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Import failed: $e')));
    }
  }

  Future<void> _remove(String name) async {
    final values = [...savedMods]..remove(name);
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, values);
    if (mounted) setState(() => savedMods = values);
  }

  Future<void> _export(String path) async {
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null ? 'Export cancelled.' : 'Saved .yourclaim file to $savedPath'),
      ));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('URCLAIM PACKAGE MANAGER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Create, import and export .yourclaim package files. Packages are validated before import.'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ElevatedButton.icon(onPressed: _createPackage, icon: const Icon(Icons.add_box), label: const Text('CREATE PACKAGE')),
          OutlinedButton.icon(onPressed: _importPackage, icon: const Icon(Icons.file_open), label: const Text('IMPORT .YOURCLAIM')),
        ]),
        const SizedBox(height: 18),
        const Text('PACKAGE FILES', style: TextStyle(fontWeight: FontWeight.bold)),
        if (packagePaths.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No .yourclaim packages yet.')),
        ...packagePaths.map((path) {
          final name = path.split(Platform.pathSeparator).last;
          return Card(color: panelColor, child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
            title: Text(name),
            subtitle: const Text('Validated package container — not yet executable'),
            trailing: IconButton(icon: const Icon(Icons.ios_share), onPressed: () => _export(path)),
          ));
        }),
        const SizedBox(height: 18),
        const Text('SAVED MOD LISTINGS', style: TextStyle(fontWeight: FontWeight.bold)),
        if (savedMods.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No saved listings yet.')),
        ...savedMods.map((name) => Card(color: panelColor, child: ListTile(
          leading: const Icon(Icons.extension, color: accentColor),
          title: Text(name),
          subtitle: const Text('Saved listing — not necessarily an installed runnable mod'),
          trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => _remove(name)),
        ))),
      ],
    );
  }
}


class ExportPage extends StatefulWidget {
  const ExportPage({super.key});

  @override
  State<ExportPage> createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  List<String> packagePaths = [];
  bool loading = true;
  final Set<String> exporting = <String>{};

  @override
  void initState() {
    super.initState();
    _loadPackages();
  }

  Future<void> _loadPackages() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
    final existing = <String>[];
    for (final path in saved) {
      if (await File(path).exists()) existing.add(path);
    }
    if (!mounted) return;
    setState(() {
      packagePaths = existing;
      loading = false;
    });
    if (existing.length != saved.length) {
      await prefs.setStringList(LocalLauncherData.packagesKey, existing);
    }
  }

  Future<void> _export(String path) async {
    if (exporting.contains(path)) return;
    setState(() => exporting.add(path));
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null
            ? 'Export cancelled. No file was saved.'
            : 'Exported successfully: $savedPath'),
      ));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not export file: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => exporting.remove(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return RefreshIndicator(
      onRefresh: _loadPackages,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.file_download_outlined, color: accentColor, size: 54),
          const SizedBox(height: 10),
          const Text('EXPORT YOUR .YOURCLAIM FILES',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Choose a package and save a real .yourclaim file to your phone. '
            'Android will open the save-location picker; choose Downloads if you want it there.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          if (packagePaths.isEmpty)
            const Card(
              color: panelColor,
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No package files yet. Create or import a .yourclaim package in My Mods first.'),
              ),
            ),
          ...packagePaths.map((path) {
            final fileName = path.split(Platform.pathSeparator).last;
            final busy = exporting.contains(path);
            return Card(
              color: panelColor,
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
                title: Text(fileName),
                subtitle: const Text('Local .yourclaim package file'),
                trailing: busy
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        tooltip: 'Export file',
                        icon: const Icon(Icons.file_download),
                        onPressed: () => _export(path),
                      ),
                onTap: busy ? null : () => _export(path),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final controller = TextEditingController();
  List<String> posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.postsKey);
    if (!mounted) return;
    setState(() { posts = values; loading = false; });
  }

  Future<void> _savePost() async {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    if (value.length > 400) return;
    final values = [value, ...posts];
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (!mounted) return;
    setState(() { posts = values; controller.clear(); });
  }

  Future<void> _deletePost(int index) async {
    final values = [...posts]..removeAt(index);
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (mounted) setState(() => posts = values);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('COMMUNITY WALL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text('Your posts are saved on this device only; other players cannot see them yet.',
            style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          maxLength: 400,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Write a community update...'),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _savePost,
            icon: const Icon(Icons.save_outlined),
            label: const Text('SAVE POST'),
          ),
        ),
        const SizedBox(height: 16),
        if (loading) const Center(child: CircularProgressIndicator()),
        if (!loading && posts.isEmpty)
          const Text('No posts yet.', style: TextStyle(color: Colors.white60)),
        ...posts.asMap().entries.map((entry) => Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.forum_outlined, color: accentColor),
            title: Text(entry.value),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deletePost(entry.key),
            ),
          ),
        )),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 18),
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: accentColor,
                child: const Icon(Icons.person, size: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text('URCLAIM ACCOUNT',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                user == null
                    ? 'Sign in or create your URCLAIM account'
                    : 'Signed in as ${user.displayName ?? 'URCLAIM player'}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 28),
            if (user == null) ...[
              _accountButton(
                context,
                title: 'REGISTER',
                subtitle: 'Create a new username account',
                icon: Icons.person_add_alt_1,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: true))),
              ),
              const SizedBox(height: 14),
              _accountButton(
                context,
                title: 'LOGIN',
                subtitle: 'I already have an account',
                icon: Icons.login,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: false))),
              ),
            ] else
              Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.logout, color: accentColor),
                  title: const Text('LOG OUT'),
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                  },
                ),
              ),
            const SizedBox(height: 24),
            const InfoCard(
              title: 'VERSION',
              message: 'URCLAIM LAUNCHER 1.3.1',
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 10),
            const InfoCard(
              title: 'FIREBASE ACCOUNTS',
              message: 'Username and password sign-in is connected to Firebase Authentication. Usernames are unique. Email addresses are not requested; an internal sign-in identifier is generated from each username.',
              icon: Icons.verified_user_outlined,
            ),
          ],
        );
      },
    );
  }

  Widget _accountButton(BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: panelColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: Icon(icon, color: accentColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class AccountFormPage extends StatefulWidget {
  const AccountFormPage({super.key, required this.register});
  final bool register;

  @override
  State<AccountFormPage> createState() => _AccountFormPageState();
}

class _AccountFormPageState extends State<AccountFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _busy = false;

  // Firebase Auth requires an email-shaped identifier. This deterministic,
  // non-inbox identifier lets players use usernames without collecting email.
  String _firebaseIdentifier(String username) {
    final encoded = base64Url.encode(utf8.encode(username.trim().toLowerCase()))
        .replaceAll('=', '');
    return '$encoded@urclaim.invalid';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _busy) return;
    setState(() => _busy = true);
    final username = _nameController.text.trim();
    final identifier = _firebaseIdentifier(username);
    try {
      if (widget.register) {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
        await credential.user?.updateDisplayName(username);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.register
            ? 'Account created! You are now signed in.'
            : 'Login successful. Welcome back!')),
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      String message;
      switch (error.code) {
        case 'email-already-in-use':
          message = 'That username is already taken. Please choose another.';
          break;
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          message = 'Username or password is incorrect.';
          break;
        case 'weak-password':
          message = 'Choose a stronger password with at least 6 characters.';
          break;
        case 'operation-not-allowed':
          message = 'Firebase setup needed: enable Email/Password in Authentication sign-in providers.';
          break;
        default:
          message = error.message ?? 'Firebase sign-in failed. Please try again.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not connect to Firebase: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.register;
    return Scaffold(
      appBar: AppBar(title: Text(isRegister ? 'REGISTER' : 'LOGIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.extension, color: accentColor, size: 62),
                  const SizedBox(height: 12),
                  Text(isRegister ? 'CREATE ACCOUNT' : 'WELCOME BACK',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(isRegister ? 'Join the URCLAIM community' : 'Log in to URCLAIM',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 26),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'USERNAME',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      final name = value?.trim() ?? '';
                      if (name.length < 3 || name.length > 24) {
                        return 'Username must be 3–24 characters';
                      }
                      if (name.contains('@')) return 'Please enter a username, not an email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'PASSWORD',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              height: 22, width: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isRegister ? 'CREATE ACCOUNT' : 'LOGIN',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _busy ? null : () => Navigator.pop(context),
                    child: const Text('BACK TO ACCOUNT'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No email address is required. Use a unique username and a password you do not reuse elsewhere.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(message, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
), '')
          .trim();
      final start = cleaned.indexOf('{');
      final end = cleaned.lastIndexOf('}');
      if (start < 0 || end <= start) {
        throw Exception('The AI response was not valid JSON. Please try again.');
      }
      final decoded = jsonDecode(cleaned.substring(start, end + 1));
      if (decoded is! Map || decoded['commands'] is! List ||
          (decoded['commands'] as List).isEmpty ||
          (decoded['commands'] as List).length > 10) {
        throw Exception('The AI response did not contain a valid command list.');
      }
      final normalizedResult = const JsonEncoder.withIndent('  ').convert(decoded);
      if (!mounted) return;
      setState(() { generatedMod = normalizedResult; });
      await saveGeneratedIdea(request);
    } on FirebaseAIException catch (error) {
      if (!mounted) return;
      setState(() {
        final raw = error.message;
        generationError = raw.contains('genai-config-not-found')
            ? 'Firebase AI Logic is not fully configured. In Firebase Console, open AI Logic, finish Get started, select Gemini Developer API, and enable the service for this project. Then restart the app.'
            : raw;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        generationError = error.toString();
      });
    } finally {
      if (mounted) setState(() { generating = false; });
    }
  }

  Future<void> saveGeneratedIdea(String request) async {
    if (ideas.contains(request)) return;
    final updated = [request, ...ideas];
    await LocalLauncherData.writeList(LocalLauncherData.ideasKey, updated);
    if (mounted) setState(() { ideas = updated; });
  }

  Future<void> saveGeneratedPackage() async {
    if (generatedMod.isEmpty) return;
    try {
      final name = 'AI_Mod_${DateTime.now().millisecondsSinceEpoch}';
      final file = await YourclaimPackageService.createPackage(
        name: name,
        description: controller.text.trim(),
        generatedSource: generatedMod,
      );
      final prefs = await SharedPreferences.getInstance();
      final paths = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
      await prefs.setStringList(LocalLauncherData.packagesKey, [...paths, file.path]);
      final mods = await LocalLauncherData.readList(LocalLauncherData.modsKey);
      await LocalLauncherData.writeList(LocalLauncherData.modsKey, [...mods, name]);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Saved ${file.uri.pathSegments.last} to My Mods.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save package: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AI MOD CREATOR',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text(
          'Describe a mod and Gemini will generate a design, feature list and Dart source proposal.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 6,
          maxLength: 3000,
          decoration: const InputDecoration(
            hintText: 'Describe the mod you want to create...',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: generating ? null : generateMod,
            icon: generating
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.auto_awesome),
            label: Text(generating ? 'GENERATING...' : 'GENERATE WITH AI'),
          ),
        ),
        if (generationError != null) ...[
          const SizedBox(height: 12),
          Card(
            color: panelColor,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'AI connection error: $generationError\n\nCheck that Firebase AI Logic is enabled for the URCLAIM Firebase project and try again.',
                style: const TextStyle(color: Colors.orangeAccent),
              ),
            ),
          ),
        ],
        if (generatedMod.isNotEmpty) ...[
          const SizedBox(height: 20),
          const Text('AI GENERATED MOD',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: panelColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SelectableText(generatedMod),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: saveGeneratedPackage,
              icon: const Icon(Icons.inventory_2_outlined),
              label: const Text('SAVE AS .YOURCLAIM'),
            ),
          ),
          const InfoCard(
            title: 'SOURCE PACKAGE ONLY',
            message: 'The AI output is saved as commands.json. These allowlisted commands run in URCLAIM; they do not modify Geometry Dash gameplay.',
            icon: Icons.info_outline,
          ),
        ],
        const SizedBox(height: 20),
        const Text('SAVED IDEAS',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        if (loadingIdeas)
          const LinearProgressIndicator(color: accentColor),
        if (ideas.isEmpty && !loadingIdeas)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('No ideas saved yet.',
                style: TextStyle(color: Colors.white60)),
          )
        else
          ...ideas.map((idea) => Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.lightbulb_outline, color: accentColor),
                  title: Text(idea),
                ),
              )),
      ],
    );
  }
}


class YourclaimPackageService {
  static const formatId = 'yourclaim.mod';
  static const version = 1;

  static Future<File> createPackage({required String name, required String description, String? generatedSource}) async {
    final safeName = name.trim().replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    if (safeName.isEmpty) throw Exception('Enter a valid mod name.');
    final manifest = <String, dynamic>{
      'format': formatId, 'formatVersion': version, 'name': name.trim(),
      'id': safeName.toLowerCase(), 'version': '1.0.0',
      'description': description.trim(), 'createdAt': DateTime.now().toUtc().toIso8601String(),
      'runtime': 'urclaim-command-v1', 'entrypoint': generatedSource == null ? null : 'commands.json',
      'status': generatedSource == null ? 'package-only' : 'runtime-commands',
    };
    final manifestBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(manifest));
    final readmeBytes = utf8.encode('URCLAIM mod package\n\n${name.trim()}\n${description.trim()}\n\n'
      'This package uses the URCLAIM allowlisted command runtime.\n'
      'Commands run inside URCLAIM; they do not inject code into Geometry Dash.\n');
    final archive = Archive()
      ..addFile(ArchiveFile('manifest.json', manifestBytes.length, manifestBytes))
      ..addFile(ArchiveFile('README.txt', readmeBytes.length, readmeBytes));
    if (generatedSource != null && generatedSource.trim().isNotEmpty) {
      final decoded = jsonDecode(generatedSource);
      if (decoded is! Map || decoded['commands'] is! List) {
        throw Exception('AI output is not a valid URCLAIM command document.');
      }
      final sourceBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(decoded));
      archive.addFile(ArchiveFile('commands.json', sourceBytes.length, sourceBytes));
    }
    final bytes = ZipEncoder().encode(archive);
    final directory = await getApplicationDocumentsDirectory();
    final folder = Directory('${directory.path}/yourclaim_mods');
    await folder.create(recursive: true);
    final file = File('${folder.path}/$safeName.yourclaim');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  static Future<File> importPackage(PlatformFile picked) async {
    final bytes = picked.bytes ?? (picked.path == null ? null : await File(picked.path!).readAsBytes());
    if (bytes == null) throw Exception('Could not read the selected file.');
    final archive = ZipDecoder().decodeBytes(bytes, verify: true);
    final manifestFile = archive.files.where((f) => f.name == 'manifest.json' && f.isFile).firstOrNull;
    if (manifestFile == null) throw Exception('This file has no URCLAIM manifest.');
    final manifest = jsonDecode(utf8.decode(manifestFile.content as List<int>));
    if (manifest is! Map || manifest['format'] != formatId ||
        manifest['formatVersion'] != version ||
        !['urclaim', 'urclaim-command-v1'].contains(manifest['runtime'])) {
      throw Exception('Unsupported or invalid .yourclaim package.');
    }
    final fileName = (picked.name.toLowerCase().endsWith('.yourclaim') ? picked.name : '${picked.name}.yourclaim')
      .replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final directory = await getApplicationDocumentsDirectory();
    final folder = Directory('${directory.path}/yourclaim_mods');
    await folder.create(recursive: true);
    final destination = File('${folder.path}/$fileName');
    await destination.writeAsBytes(bytes, flush: true);
    return destination;
  }

  static Future<String?> exportPackage(File file) async {
    if (!await file.exists()) throw Exception('The package file is missing.');
    return FilePicker.platform.saveFile(
      dialogTitle: 'Save your .yourclaim file',
      fileName: file.uri.pathSegments.last,
      bytes: await file.readAsBytes(),
    );
  }
}


class YourclaimRuntime {
  static const MethodChannel _channel = MethodChannel('urclaim_launcher/apps');

  // This is an allowlisted data-command interpreter. It never evaluates source code.
  static Future<List<String>> execute(File packageFile) async {
    if (!await packageFile.exists()) throw Exception('Package file not found.');
    final archive = ZipDecoder().decodeBytes(await packageFile.readAsBytes(), verify: true);
    final manifestEntry = archive.files.where((f) => f.name == 'manifest.json' && f.isFile).firstOrNull;
    final commandsEntry = archive.files.where((f) => f.name == 'commands.json' && f.isFile).firstOrNull;
    if (manifestEntry == null) throw Exception('Package manifest is missing.');
    final manifest = jsonDecode(utf8.decode(manifestEntry.content as List<int>));
    if (manifest is! Map || manifest['format'] != YourclaimPackageService.formatId ||
        manifest['runtime'] != 'urclaim-command-v1') {
      throw Exception('This package does not target the URCLAIM command runtime.');
    }
    if (commandsEntry == null) {
      throw Exception('This package has no commands.json. It is a package container, not a runnable command mod.');
    }
    final document = jsonDecode(utf8.decode(commandsEntry.content as List<int>));
    if (document is! Map || document['commands'] is! List) {
      throw Exception('commands.json has an invalid format.');
    }
    final commands = document['commands'] as List;
    if (commands.isEmpty || commands.length > 10) {
      throw Exception('A mod must contain between 1 and 10 commands.');
    }
    final modId = (manifest['id'] ?? 'mod').toString().replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
    final prefs = await SharedPreferences.getInstance();
    final log = <String>[];
    for (final item in commands) {
      if (item is! Map) throw Exception('Invalid command entry.');
      final type = item['type'];
      switch (type) {
        case 'show_message':
          final message = item['message'];
          if (message is! String || message.trim().isEmpty || message.length > 300) {
            throw Exception('show_message needs a message of 1–300 characters.');
          }
          log.add('MESSAGE: ${message.trim()}');
          break;
        case 'set_preference':
          final key = item['key'];
          final value = item['value'];
          if (key is! String || !RegExp(r'^[A-Za-z0-9_]{1,40}
  const MyModsPage({super.key});

  @override
  State<MyModsPage> createState() => _MyModsPageState();
}


class _MyModsPageState extends State<MyModsPage> {
  static const packagesKey = 'urclaim_package_files_v1';
  List<String> savedMods = [];
  List<String> packagePaths = [];
  bool loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.modsKey);
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      savedMods = values;
      packagePaths = prefs.getStringList(packagesKey) ?? <String>[];
      loading = false;
    });
  }

  Future<void> _rememberPackage(File file) async {
    final prefs = await SharedPreferences.getInstance();
    final paths = [...packagePaths.where((p) => p != file.path), file.path];
    await prefs.setStringList(packagesKey, paths);
    final label = file.uri.pathSegments.last.replaceAll('.yourclaim', '');
    final names = [...savedMods.where((n) => n != label), label];
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, names);
    if (mounted) setState(() { packagePaths = paths; savedMods = names; });
  }

  Future<void> _createPackage() async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CREATE .YOURCLAIM PACKAGE'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Mod name')),
          TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('CANCEL')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('CREATE')),
        ],
      ),
    );
    if (result != true) { nameController.dispose(); descriptionController.dispose(); return; }
    try {
      final file = await YourclaimPackageService.createPackage(name: nameController.text, description: descriptionController.text);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Created ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Package error: $e')));
    } finally {
      nameController.dispose(); descriptionController.dispose();
    }
  }

  Future<void> _importPackage() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['yourclaim'], withData: true);
      if (result == null || result.files.isEmpty) return;
      final file = await YourclaimPackageService.importPackage(result.files.single);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imported ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Import failed: $e')));
    }
  }

  Future<void> _remove(String name) async {
    final values = [...savedMods]..remove(name);
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, values);
    if (mounted) setState(() => savedMods = values);
  }

  Future<void> _execute(String path) async {
    try {
      final results = await YourclaimRuntime.execute(File(path));
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: panelColor,
          title: const Text('MOD COMMAND RESULTS'),
          content: SingleChildScrollView(child: Text(results.join('\\n'))),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('CLOSE')),
          ],
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not execute mod: $error')),
        );
      }
    }
  }

  Future<void> _export(String path) async {
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null ? 'Export cancelled.' : 'Saved .yourclaim file to $savedPath'),
      ));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('URCLAIM PACKAGE MANAGER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Create, import and export .yourclaim package files. Packages are validated before import.'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ElevatedButton.icon(onPressed: _createPackage, icon: const Icon(Icons.add_box), label: const Text('CREATE PACKAGE')),
          OutlinedButton.icon(onPressed: _importPackage, icon: const Icon(Icons.file_open), label: const Text('IMPORT .YOURCLAIM')),
        ]),
        const SizedBox(height: 18),
        const Text('PACKAGE FILES', style: TextStyle(fontWeight: FontWeight.bold)),
        if (packagePaths.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No .yourclaim packages yet.')),
        ...packagePaths.map((path) {
          final name = path.split(Platform.pathSeparator).last;
          return Card(color: panelColor, child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
            title: Text(name),
            subtitle: const Text('URCLAIM command package'),
            trailing: Wrap(mainAxisSize: MainAxisSize.min, children: [
              IconButton(tooltip: 'Execute commands', icon: const Icon(Icons.play_arrow, color: Colors.greenAccent), onPressed: () => _execute(path)),
              IconButton(tooltip: 'Export package', icon: const Icon(Icons.ios_share), onPressed: () => _export(path)),
            ]),
          ));
        }),
        const SizedBox(height: 18),
        const Text('SAVED MOD LISTINGS', style: TextStyle(fontWeight: FontWeight.bold)),
        if (savedMods.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No saved listings yet.')),
        ...savedMods.map((name) => Card(color: panelColor, child: ListTile(
          leading: const Icon(Icons.extension, color: accentColor),
          title: Text(name),
          subtitle: const Text('Saved listing — not necessarily an installed runnable mod'),
          trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => _remove(name)),
        ))),
      ],
    );
  }
}


class ExportPage extends StatefulWidget {
  const ExportPage({super.key});

  @override
  State<ExportPage> createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  List<String> packagePaths = [];
  bool loading = true;
  final Set<String> exporting = <String>{};

  @override
  void initState() {
    super.initState();
    _loadPackages();
  }

  Future<void> _loadPackages() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
    final existing = <String>[];
    for (final path in saved) {
      if (await File(path).exists()) existing.add(path);
    }
    if (!mounted) return;
    setState(() {
      packagePaths = existing;
      loading = false;
    });
    if (existing.length != saved.length) {
      await prefs.setStringList(LocalLauncherData.packagesKey, existing);
    }
  }

  Future<void> _export(String path) async {
    if (exporting.contains(path)) return;
    setState(() => exporting.add(path));
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null
            ? 'Export cancelled. No file was saved.'
            : 'Exported successfully: $savedPath'),
      ));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not export file: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => exporting.remove(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return RefreshIndicator(
      onRefresh: _loadPackages,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.file_download_outlined, color: accentColor, size: 54),
          const SizedBox(height: 10),
          const Text('EXPORT YOUR .YOURCLAIM FILES',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Choose a package and save a real .yourclaim file to your phone. '
            'Android will open the save-location picker; choose Downloads if you want it there.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          if (packagePaths.isEmpty)
            const Card(
              color: panelColor,
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No package files yet. Create or import a .yourclaim package in My Mods first.'),
              ),
            ),
          ...packagePaths.map((path) {
            final fileName = path.split(Platform.pathSeparator).last;
            final busy = exporting.contains(path);
            return Card(
              color: panelColor,
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
                title: Text(fileName),
                subtitle: const Text('Local .yourclaim package file'),
                trailing: busy
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        tooltip: 'Export file',
                        icon: const Icon(Icons.file_download),
                        onPressed: () => _export(path),
                      ),
                onTap: busy ? null : () => _export(path),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final controller = TextEditingController();
  List<String> posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.postsKey);
    if (!mounted) return;
    setState(() { posts = values; loading = false; });
  }

  Future<void> _savePost() async {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    if (value.length > 400) return;
    final values = [value, ...posts];
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (!mounted) return;
    setState(() { posts = values; controller.clear(); });
  }

  Future<void> _deletePost(int index) async {
    final values = [...posts]..removeAt(index);
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (mounted) setState(() => posts = values);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('COMMUNITY WALL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text('Your posts are saved on this device only; other players cannot see them yet.',
            style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          maxLength: 400,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Write a community update...'),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _savePost,
            icon: const Icon(Icons.save_outlined),
            label: const Text('SAVE POST'),
          ),
        ),
        const SizedBox(height: 16),
        if (loading) const Center(child: CircularProgressIndicator()),
        if (!loading && posts.isEmpty)
          const Text('No posts yet.', style: TextStyle(color: Colors.white60)),
        ...posts.asMap().entries.map((entry) => Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.forum_outlined, color: accentColor),
            title: Text(entry.value),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deletePost(entry.key),
            ),
          ),
        )),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 18),
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: accentColor,
                child: const Icon(Icons.person, size: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text('URCLAIM ACCOUNT',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                user == null
                    ? 'Sign in or create your URCLAIM account'
                    : 'Signed in as ${user.displayName ?? 'URCLAIM player'}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 28),
            if (user == null) ...[
              _accountButton(
                context,
                title: 'REGISTER',
                subtitle: 'Create a new username account',
                icon: Icons.person_add_alt_1,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: true))),
              ),
              const SizedBox(height: 14),
              _accountButton(
                context,
                title: 'LOGIN',
                subtitle: 'I already have an account',
                icon: Icons.login,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: false))),
              ),
            ] else
              Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.logout, color: accentColor),
                  title: const Text('LOG OUT'),
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                  },
                ),
              ),
            const SizedBox(height: 24),
            const InfoCard(
              title: 'VERSION',
              message: 'URCLAIM LAUNCHER 1.3.1',
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 10),
            const InfoCard(
              title: 'FIREBASE ACCOUNTS',
              message: 'Username and password sign-in is connected to Firebase Authentication. Usernames are unique. Email addresses are not requested; an internal sign-in identifier is generated from each username.',
              icon: Icons.verified_user_outlined,
            ),
          ],
        );
      },
    );
  }

  Widget _accountButton(BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: panelColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: Icon(icon, color: accentColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class AccountFormPage extends StatefulWidget {
  const AccountFormPage({super.key, required this.register});
  final bool register;

  @override
  State<AccountFormPage> createState() => _AccountFormPageState();
}

class _AccountFormPageState extends State<AccountFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _busy = false;

  // Firebase Auth requires an email-shaped identifier. This deterministic,
  // non-inbox identifier lets players use usernames without collecting email.
  String _firebaseIdentifier(String username) {
    final encoded = base64Url.encode(utf8.encode(username.trim().toLowerCase()))
        .replaceAll('=', '');
    return '$encoded@urclaim.invalid';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _busy) return;
    setState(() => _busy = true);
    final username = _nameController.text.trim();
    final identifier = _firebaseIdentifier(username);
    try {
      if (widget.register) {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
        await credential.user?.updateDisplayName(username);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.register
            ? 'Account created! You are now signed in.'
            : 'Login successful. Welcome back!')),
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      String message;
      switch (error.code) {
        case 'email-already-in-use':
          message = 'That username is already taken. Please choose another.';
          break;
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          message = 'Username or password is incorrect.';
          break;
        case 'weak-password':
          message = 'Choose a stronger password with at least 6 characters.';
          break;
        case 'operation-not-allowed':
          message = 'Firebase setup needed: enable Email/Password in Authentication sign-in providers.';
          break;
        default:
          message = error.message ?? 'Firebase sign-in failed. Please try again.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not connect to Firebase: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.register;
    return Scaffold(
      appBar: AppBar(title: Text(isRegister ? 'REGISTER' : 'LOGIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.extension, color: accentColor, size: 62),
                  const SizedBox(height: 12),
                  Text(isRegister ? 'CREATE ACCOUNT' : 'WELCOME BACK',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(isRegister ? 'Join the URCLAIM community' : 'Log in to URCLAIM',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 26),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'USERNAME',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      final name = value?.trim() ?? '';
                      if (name.length < 3 || name.length > 24) {
                        return 'Username must be 3–24 characters';
                      }
                      if (name.contains('@')) return 'Please enter a username, not an email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'PASSWORD',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              height: 22, width: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isRegister ? 'CREATE ACCOUNT' : 'LOGIN',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _busy ? null : () => Navigator.pop(context),
                    child: const Text('BACK TO ACCOUNT'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No email address is required. Use a unique username and a password you do not reuse elsewhere.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(message, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
).hasMatch(key)) {
            throw Exception('set_preference has an invalid key.');
          }
          final storageKey = 'yourclaim_mod_${modId}_$key';
          if (value is String) {
            await prefs.setString(storageKey, value);
          } else if (value is bool) {
            await prefs.setBool(storageKey, value);
          } else if (value is num) {
            await prefs.setDouble(storageKey, value.toDouble());
          } else {
            throw Exception('Preference values must be text, numbers, or true/false.');
          }
          log.add('SAVED: $key = $value');
          break;
        case 'launch_geometry_dash':
          final opened = await _channel.invokeMethod<bool>(
            'launchApp', {'packageName': 'com.robtopx.geometryjump'},
          ) ?? false;
          log.add(opened
              ? 'Geometry Dash launch requested.'
              : 'Geometry Dash is not installed or could not be opened.');
          break;
        default:
          throw Exception('Unsupported command type: $type');
      }
    }
    return log;
  }
}

class MyModsPage extends StatefulWidget {
  const MyModsPage({super.key});

  @override
  State<MyModsPage> createState() => _MyModsPageState();
}


class _MyModsPageState extends State<MyModsPage> {
  static const packagesKey = 'urclaim_package_files_v1';
  List<String> savedMods = [];
  List<String> packagePaths = [];
  bool loading = true;

  @override
  void initState() { super.initState(); _load(); }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.modsKey);
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      savedMods = values;
      packagePaths = prefs.getStringList(packagesKey) ?? <String>[];
      loading = false;
    });
  }

  Future<void> _rememberPackage(File file) async {
    final prefs = await SharedPreferences.getInstance();
    final paths = [...packagePaths.where((p) => p != file.path), file.path];
    await prefs.setStringList(packagesKey, paths);
    final label = file.uri.pathSegments.last.replaceAll('.yourclaim', '');
    final names = [...savedMods.where((n) => n != label), label];
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, names);
    if (mounted) setState(() { packagePaths = paths; savedMods = names; });
  }

  Future<void> _createPackage() async {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CREATE .YOURCLAIM PACKAGE'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Mod name')),
          TextField(controller: descriptionController, decoration: const InputDecoration(labelText: 'Description')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('CANCEL')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('CREATE')),
        ],
      ),
    );
    if (result != true) { nameController.dispose(); descriptionController.dispose(); return; }
    try {
      final file = await YourclaimPackageService.createPackage(name: nameController.text, description: descriptionController.text);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Created ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Package error: $e')));
    } finally {
      nameController.dispose(); descriptionController.dispose();
    }
  }

  Future<void> _importPackage() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['yourclaim'], withData: true);
      if (result == null || result.files.isEmpty) return;
      final file = await YourclaimPackageService.importPackage(result.files.single);
      await _rememberPackage(file);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imported ${file.uri.pathSegments.last}')));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Import failed: $e')));
    }
  }

  Future<void> _remove(String name) async {
    final values = [...savedMods]..remove(name);
    await LocalLauncherData.writeList(LocalLauncherData.modsKey, values);
    if (mounted) setState(() => savedMods = values);
  }

  Future<void> _export(String path) async {
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null ? 'Export cancelled.' : 'Saved .yourclaim file to $savedPath'),
      ));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('URCLAIM PACKAGE MANAGER', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Create, import and export .yourclaim package files. Packages are validated before import.'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ElevatedButton.icon(onPressed: _createPackage, icon: const Icon(Icons.add_box), label: const Text('CREATE PACKAGE')),
          OutlinedButton.icon(onPressed: _importPackage, icon: const Icon(Icons.file_open), label: const Text('IMPORT .YOURCLAIM')),
        ]),
        const SizedBox(height: 18),
        const Text('PACKAGE FILES', style: TextStyle(fontWeight: FontWeight.bold)),
        if (packagePaths.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No .yourclaim packages yet.')),
        ...packagePaths.map((path) {
          final name = path.split(Platform.pathSeparator).last;
          return Card(color: panelColor, child: ListTile(
            leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
            title: Text(name),
            subtitle: const Text('Validated package container — not yet executable'),
            trailing: IconButton(icon: const Icon(Icons.ios_share), onPressed: () => _export(path)),
          ));
        }),
        const SizedBox(height: 18),
        const Text('SAVED MOD LISTINGS', style: TextStyle(fontWeight: FontWeight.bold)),
        if (savedMods.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('No saved listings yet.')),
        ...savedMods.map((name) => Card(color: panelColor, child: ListTile(
          leading: const Icon(Icons.extension, color: accentColor),
          title: Text(name),
          subtitle: const Text('Saved listing — not necessarily an installed runnable mod'),
          trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => _remove(name)),
        ))),
      ],
    );
  }
}


class ExportPage extends StatefulWidget {
  const ExportPage({super.key});

  @override
  State<ExportPage> createState() => _ExportPageState();
}

class _ExportPageState extends State<ExportPage> {
  List<String> packagePaths = [];
  bool loading = true;
  final Set<String> exporting = <String>{};

  @override
  void initState() {
    super.initState();
    _loadPackages();
  }

  Future<void> _loadPackages() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
    final existing = <String>[];
    for (final path in saved) {
      if (await File(path).exists()) existing.add(path);
    }
    if (!mounted) return;
    setState(() {
      packagePaths = existing;
      loading = false;
    });
    if (existing.length != saved.length) {
      await prefs.setStringList(LocalLauncherData.packagesKey, existing);
    }
  }

  Future<void> _export(String path) async {
    if (exporting.contains(path)) return;
    setState(() => exporting.add(path));
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null
            ? 'Export cancelled. No file was saved.'
            : 'Exported successfully: $savedPath'),
      ));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not export file: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => exporting.remove(path));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    return RefreshIndicator(
      onRefresh: _loadPackages,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.file_download_outlined, color: accentColor, size: 54),
          const SizedBox(height: 10),
          const Text('EXPORT YOUR .YOURCLAIM FILES',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Choose a package and save a real .yourclaim file to your phone. '
            'Android will open the save-location picker; choose Downloads if you want it there.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          if (packagePaths.isEmpty)
            const Card(
              color: panelColor,
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text('No package files yet. Create or import a .yourclaim package in My Mods first.'),
              ),
            ),
          ...packagePaths.map((path) {
            final fileName = path.split(Platform.pathSeparator).last;
            final busy = exporting.contains(path);
            return Card(
              color: panelColor,
              child: ListTile(
                leading: const Icon(Icons.inventory_2_outlined, color: accentColor),
                title: Text(fileName),
                subtitle: const Text('Local .yourclaim package file'),
                trailing: busy
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        tooltip: 'Export file',
                        icon: const Icon(Icons.file_download),
                        onPressed: () => _export(path),
                      ),
                onTap: busy ? null : () => _export(path),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final controller = TextEditingController();
  List<String> posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final values = await LocalLauncherData.readList(LocalLauncherData.postsKey);
    if (!mounted) return;
    setState(() { posts = values; loading = false; });
  }

  Future<void> _savePost() async {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    if (value.length > 400) return;
    final values = [value, ...posts];
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (!mounted) return;
    setState(() { posts = values; controller.clear(); });
  }

  Future<void> _deletePost(int index) async {
    final values = [...posts]..removeAt(index);
    await LocalLauncherData.writeList(LocalLauncherData.postsKey, values);
    if (mounted) setState(() => posts = values);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('COMMUNITY WALL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Text('Your posts are saved on this device only; other players cannot see them yet.',
            style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          maxLength: 400,
          maxLines: 3,
          decoration: const InputDecoration(hintText: 'Write a community update...'),
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _savePost,
            icon: const Icon(Icons.save_outlined),
            label: const Text('SAVE POST'),
          ),
        ),
        const SizedBox(height: 16),
        if (loading) const Center(child: CircularProgressIndicator()),
        if (!loading && posts.isEmpty)
          const Text('No posts yet.', style: TextStyle(color: Colors.white60)),
        ...posts.asMap().entries.map((entry) => Card(
          color: panelColor,
          child: ListTile(
            leading: const Icon(Icons.forum_outlined, color: accentColor),
            title: Text(entry.value),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deletePost(entry.key),
            ),
          ),
        )),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 18),
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: accentColor,
                child: const Icon(Icons.person, size: 48, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text('URCLAIM ACCOUNT',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                user == null
                    ? 'Sign in or create your URCLAIM account'
                    : 'Signed in as ${user.displayName ?? 'URCLAIM player'}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 28),
            if (user == null) ...[
              _accountButton(
                context,
                title: 'REGISTER',
                subtitle: 'Create a new username account',
                icon: Icons.person_add_alt_1,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: true))),
              ),
              const SizedBox(height: 14),
              _accountButton(
                context,
                title: 'LOGIN',
                subtitle: 'I already have an account',
                icon: Icons.login,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AccountFormPage(register: false))),
              ),
            ] else
              Card(
                color: panelColor,
                child: ListTile(
                  leading: const Icon(Icons.logout, color: accentColor),
                  title: const Text('LOG OUT'),
                  onTap: () async {
                    await FirebaseAuth.instance.signOut();
                  },
                ),
              ),
            const SizedBox(height: 24),
            const InfoCard(
              title: 'VERSION',
              message: 'URCLAIM LAUNCHER 1.3.1',
              icon: Icons.info_outline,
            ),
            const SizedBox(height: 10),
            const InfoCard(
              title: 'FIREBASE ACCOUNTS',
              message: 'Username and password sign-in is connected to Firebase Authentication. Usernames are unique. Email addresses are not requested; an internal sign-in identifier is generated from each username.',
              icon: Icons.verified_user_outlined,
            ),
          ],
        );
      },
    );
  }

  Widget _accountButton(BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: panelColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        leading: Icon(icon, color: accentColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class AccountFormPage extends StatefulWidget {
  const AccountFormPage({super.key, required this.register});
  final bool register;

  @override
  State<AccountFormPage> createState() => _AccountFormPageState();
}

class _AccountFormPageState extends State<AccountFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _busy = false;

  // Firebase Auth requires an email-shaped identifier. This deterministic,
  // non-inbox identifier lets players use usernames without collecting email.
  String _firebaseIdentifier(String username) {
    final encoded = base64Url.encode(utf8.encode(username.trim().toLowerCase()))
        .replaceAll('=', '');
    return '$encoded@urclaim.invalid';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _busy) return;
    setState(() => _busy = true);
    final username = _nameController.text.trim();
    final identifier = _firebaseIdentifier(username);
    try {
      if (widget.register) {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
        await credential.user?.updateDisplayName(username);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: identifier,
          password: _passwordController.text,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.register
            ? 'Account created! You are now signed in.'
            : 'Login successful. Welcome back!')),
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      String message;
      switch (error.code) {
        case 'email-already-in-use':
          message = 'That username is already taken. Please choose another.';
          break;
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          message = 'Username or password is incorrect.';
          break;
        case 'weak-password':
          message = 'Choose a stronger password with at least 6 characters.';
          break;
        case 'operation-not-allowed':
          message = 'Firebase setup needed: enable Email/Password in Authentication sign-in providers.';
          break;
        default:
          message = error.message ?? 'Firebase sign-in failed. Please try again.';
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not connect to Firebase: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.register;
    return Scaffold(
      appBar: AppBar(title: Text(isRegister ? 'REGISTER' : 'LOGIN')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.extension, color: accentColor, size: 62),
                  const SizedBox(height: 12),
                  Text(isRegister ? 'CREATE ACCOUNT' : 'WELCOME BACK',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(isRegister ? 'Join the URCLAIM community' : 'Log in to URCLAIM',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 26),
                  TextFormField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'USERNAME',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      final name = value?.trim() ?? '';
                      if (name.length < 3 || name.length > 24) {
                        return 'Username must be 3–24 characters';
                      }
                      if (name.contains('@')) return 'Please enter a username, not an email';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidePassword,
                    decoration: InputDecoration(
                      labelText: 'PASSWORD',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _hidePassword = !_hidePassword),
                        icon: Icon(_hidePassword ? Icons.visibility : Icons.visibility_off),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              height: 22, width: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(isRegister ? 'CREATE ACCOUNT' : 'LOGIN',
                              style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _busy ? null : () => Navigator.pop(context),
                    child: const Text('BACK TO ACCOUNT'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'No email address is required. Use a unique username and a password you do not reuse elsewhere.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accentColor, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(message, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
