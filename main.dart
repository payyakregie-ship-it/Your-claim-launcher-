import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_core/firebase_core.dart';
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
                'URCLAIM MOD PLATFORM',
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
    LoaderPage(),
    ExportPage(),
    CommunityPage(),
    AccountPage(),
  ];

  final List<String> titles = const [
    'Home', 'Mod Store', 'AI Creator', 'My Mods', 'Mod Loader', 'Export', 'Community', 'Account'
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
            NavigationDestination(icon: Icon(Icons.memory_outlined), label: 'Mod Loader'),
            NavigationDestination(icon: Icon(Icons.file_download_outlined), label: 'Export'),
            NavigationDestination(icon: Icon(Icons.people_outline), label: 'Community'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
          ],
        ),
      ),
    );
  }
}

class LoaderPage extends StatelessWidget {
  const LoaderPage({super.key});

  static const MethodChannel _channel = MethodChannel('urclaim_launcher/apps');
  static const String _loaderPackage = 'com.urclaim.urclaim_loader';

  Future<void> _openLoader(BuildContext context) async {
    try {
      final installed = await _channel.invokeMethod<bool>(
            'isAppInstalled',
            {'packageName': _loaderPackage},
          ) ??
          false;
      if (!context.mounted) return;

      if (!installed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('URCLAIM Loader is not installed yet. Install its APK from the Loader GitHub Actions artifact.'),
          ),
        );
        return;
      }

      final opened = await _channel.invokeMethod<bool>(
            'launchApp',
            {'packageName': _loaderPackage},
          ) ??
          false;
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open URCLAIM Loader.')),
        );
      }
    } on PlatformException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? 'Could not open URCLAIM Loader.')),
        );
      }
    } on MissingPluginException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Android app-launch integration is unavailable.')),
        );
      }
    }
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
              Icon(Icons.memory, color: accentColor, size: 42),
              SizedBox(height: 12),
              Text('URCLAIM LOADER', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              SizedBox(height: 8),
              Text('The separate mod manager for URCLAIM Launcher.', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 54,
          child: ElevatedButton.icon(
            onPressed: () => _openLoader(context),
            icon: const Icon(Icons.open_in_new),
            label: const Text('OPEN URCLAIM LOADER'),
          ),
        ),
        const SizedBox(height: 12),
        const InfoCard(
          title: 'LOADER CONNECTION',
          message: 'URCLAIM Launcher now checks for the URCLAIM Loader app and opens it. The Loader preview currently imports and inspects .yourclaim packages; native in-game mod execution and automatic package sharing are not implemented yet.',
          icon: Icons.link,
        ),
      ],
    );
  }
}

class CoinCurrencyPage extends StatefulWidget {
  const CoinCurrencyPage({super.key});

  @override
  State<CoinCurrencyPage> createState() => _CoinCurrencyPageState();
}

class _CoinCurrencyPageState extends State<CoinCurrencyPage> {
  static const activityKey = 'urclaim_coin_activity_v1';
  int coins = 0;
  List<String> activity = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadWallet();
  }

  Future<void> _loadWallet() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      coins = prefs.getInt(LocalLauncherData.coinsKey) ?? 0;
      activity = prefs.getStringList(activityKey) ?? <String>[];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URCLAIM COIN WALLET')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: panelColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.amber.withValues(alpha: 0.7)),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.account_balance_wallet, color: Colors.amber, size: 54),
                      const SizedBox(height: 12),
                      const Text('YOUR COIN BALANCE',
                          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('$coins',
                          style: const TextStyle(color: Colors.amber, fontSize: 42, fontWeight: FontWeight.w900)),
                      const Text('COINS',
                          style: TextStyle(letterSpacing: 3, fontWeight: FontWeight.bold)),
                    ],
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
                          child: Text('No coin transactions yet.',
                              style: TextStyle(color: Colors.white70)),
                        )
                      : Column(
                          children: activity.map((entry) => ListTile(
                            dense: true,
                            leading: const Icon(Icons.history, color: Colors.amber),
                            title: Text(entry),
                          )).toList(),
                        ),
                ),
                const SizedBox(height: 12),
                const InfoCard(
                  title: 'WALLET STATUS',
                  message: 'Your coin balance and transaction history are saved on this device. The test +5 reward and sample leaderboard have been removed. Online earning tasks, purchases, and account-wide coin syncing still need a connected rewards backend.',
                  icon: Icons.info_outline,
                ),
              ],
            ),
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
    // Launch the real, installed Geometry Dash app directly.
    // URCLAIM Loader is opened separately from the Mod Loader navigation tab.
    await _checkAndLaunch(
      context,
      'com.robtopx.geometryjump',
      'Geometry Dash',
    );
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
          title: 'URCLAIM MOD LOADER STATUS',
          message: 'Play Geometry Dash opens the real installed game. Use the Mod Loader tab to open the separate URCLAIM Loader app. The current Loader can inspect .yourclaim packages, but in-game mod execution is not connected yet.',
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

  Future<void> _showCreatorAccess(BuildContext context) async {
    final controller = TextEditingController();
    final unlocked = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: panelColor,
        title: const Text('CREATOR ACCESS'),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          decoration: const InputDecoration(
            labelText: 'ACCESS CODE',
            prefixIcon: Icon(Icons.key),
          ),
          onSubmitted: (_) => Navigator.pop(dialogContext, true),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('UNLOCK'),
          ),
        ],
      ),
    );
    final enteredCode = controller.text;
    controller.dispose();
    if (!context.mounted || unlocked != true) return;
    if (enteredCode != 'OOOOBYUOCRC') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect creator access code.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreatorToolsPage()),
    );
  }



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
              leading: const Icon(Icons.admin_panel_settings, color: accentColor),
              title: const Text('CREATOR TOOLS'),
              subtitle: const Text('Enter the creator access code to unlock tools.'),
              trailing: const Icon(Icons.lock_outline),
              onTap: () => _showCreatorAccess(context),
            ),
          ),
        ],
      ),
    );
  }
}

class CreatorToolsPage extends StatelessWidget {
  const CreatorToolsPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URCLAIM CREATOR TOOLS')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: panelColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: accentColor.withValues(alpha: 0.6)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_user, color: accentColor, size: 38),
                SizedBox(height: 10),
                Text('CREATOR ACCESS GRANTED',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                SizedBox(height: 6),
                Text('Manage your mod projects and creator workflow.',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _CreatorToolTile(
            icon: Icons.auto_awesome,
            title: 'URCLAIM AI • MOD CREATOR',
            subtitle: 'Generate a .yourclaim project from a description.',
            onTap: () => _open(context, const AiCreatorPage()),
          ),
          _CreatorToolTile(
            icon: Icons.folder_open,
            title: 'MY MOD PROJECTS',
            subtitle: 'View, import, and manage saved project packages.',
            onTap: () => _open(context, const MyModsPage()),
          ),
          _CreatorToolTile(
            icon: Icons.file_download_outlined,
            title: 'EXPORT PROJECTS',
            subtitle: 'Save .yourclaim packages to your device.',
            onTap: () => _open(context, const ExportPage()),
          ),
          const SizedBox(height: 12),
          const InfoCard(
            title: 'BUILD STATUS',
            message: 'Project generation and package export are available in this launcher. Creating a source package does not by itself compile or install a working .geode mod; that still requires a successful Geode build.',
            icon: Icons.info_outline,
          ),
          const InfoCard(
            title: 'ACCESS NOTE',
            message: 'This access-code check is performed inside the app. It is a convenience gate, not strong security against someone inspecting or modifying the APK. Protect genuinely sensitive creator actions with server-side authentication.',
            icon: Icons.lock_outline,
          ),
        ],
      ),
    );
  }
}

class _CreatorToolTile extends StatelessWidget {
  const _CreatorToolTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: panelColor,
      child: ListTile(
        leading: Icon(icon, color: accentColor, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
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
  String aiStatusLine = '';
  String generatedMod = '';

  static const List<String> _workingLines = [
    'OK SIR YES SIR',
    'OK NICE',
    "LET'S WORK",
    'OFF',
    'URCLAIM AI IS THINKING...',
    'IDEA RECEIVED. LET ME BUILD THIS.',
    'LOADING THE GEOMETRY DASH KNOWLEDGE...',
    'TIME TO TURN THAT IDEA INTO CODE.',
    'CHECKING THE ANDROID32 TARGET...',
    'ONE MOD COMING RIGHT UP.',
    'LET ME COOK.',
    'BUILD MODE: ACTIVATED.',
  ];

  static const List<String> _successLines = [
    'OK NICE',
    'NICE',
    'SIR YES SIR',
    'WE GOT A PROJECT!',
    'CODE GENERATED. YOUR NEXT MOVE, CREATOR.',
    'THAT IDEA IS NOW A PROJECT.',
    'CLEAN BUILD PLAN. LET\'S GO!',
    'URCLAIM AI DELIVERS!',
    'ANOTHER MOD IDEA BROUGHT TO LIFE.',
    'MISSION COMPLETE... FOR THIS STEP!',
    'NICE WORK. TEST IT BEFORE INSTALLING.',
    'THE SOURCE IS READY. TIME FOR A REAL BUILD.',
  ];

  static const List<String> _failureLines = [
    'NO',
    'FAILD',
    'BAD WORD MY CREATOR',
    'NICE',
    'NOOOOOO',
    'OK F### YOU',
    'OOPS. THE CODE DID NOT COOPERATE.',
    'BUG DETECTED. LET ME CHECK THAT.',
    'THAT DID NOT WORK. TRYING TO UNDERSTAND WHY.',
    'BUILD FAILED. WE CAN LEARN FROM THIS.',
    'UH-OH. SOMETHING WENT WRONG.',
    'NOT THIS TIME. CHECK THE ERROR DETAILS.',
    'I NEED A FIX BEFORE THIS MOD CAN WORK.',
    'ERROR FOUND. BACK TO THE CODE!',
  ];

  String _pickLine(List<String> lines) {
    final index = DateTime.now().microsecondsSinceEpoch % lines.length;
    return lines[index];
  }
  String? generatedPackagePath;
  String? generationError;
  bool buildingExecutable = false;
  String? executableBuildUrl;
  String? executableBuildError;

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
      aiStatusLine = _pickLine(_workingLines);
      generatedMod = '';
      generationError = null;
    });
    try {
      final model = FirebaseAI.googleAI().generativeModel(
        model: 'gemini-2.5-flash',
      );
      final prompt = '''
You are URCLAIM AI, the official Geometry Dash mod-generation assistant built for URCLAIM Launcher. Your specialty is Geometry Dash mod design and Geode C++ development. You must be clear, practical, and honest. Generate a complete URCLAIM .yourclaim source project for a Geometry Dash Geode mod targeting Android32, Geometry Dash Android 2.2081, and Geode SDK 5.11.2.
First respond in URCLAIM AI's helpful creator voice. Return a concise project summary, feature list, and setup notes, followed by exactly one fenced C++ code block containing a complete src/main.cpp. Do not claim that code was built or tested unless a real build result is provided.
The source must include the correct Geode headers, a valid Geode entry point or \$modify hook appropriate to the requested feature, and compile-safe code. Use only documented public Geode SDK APIs you are confident exist. Do not add custom data members directly to a \$modify class; use struct Fields where needed. If the requested feature cannot be implemented confidently, create a safe minimal working scaffold and clearly mark the missing part as TODO rather than inventing APIs. Do not claim it has been compiled or tested. Do not generate code that steals data, bypasses security, harms devices, or accesses accounts without permission.
User's mod request:
$request
''';
      final response = await model.generateContent([Content.text(prompt)]);
      final textResult = response.text?.trim() ?? '';
      if (textResult.isEmpty) {
        throw Exception('The AI returned an empty response. Please try again.');
      }
      if (!mounted) return;
      setState(() {
        generatedMod = textResult;
        generatedPackagePath = null;
        aiStatusLine = _pickLine(_successLines);
      });
      await saveGeneratedIdea(request);
      final packageName = 'URCLAIM_${DateTime.now().millisecondsSinceEpoch}';
      final packageFile = await YourclaimPackageService.createPackage(
        name: packageName,
        description: request,
        generatedSource: textResult,
      );
      final prefs = await SharedPreferences.getInstance();
      final paths = prefs.getStringList(LocalLauncherData.packagesKey) ?? <String>[];
      if (!paths.contains(packageFile.path)) {
        await prefs.setStringList(LocalLauncherData.packagesKey, [...paths, packageFile.path]);
      }
      final mods = await LocalLauncherData.readList(LocalLauncherData.modsKey);
      if (!mods.contains(packageName)) {
        await LocalLauncherData.writeList(LocalLauncherData.modsKey, [...mods, packageName]);
      }
      if (mounted) setState(() { generatedPackagePath = packageFile.path; });
    } on FirebaseAIException catch (error) {
      if (!mounted) return;
      setState(() {
        generationError = error.message;
        aiStatusLine = _pickLine(_failureLines);
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        generationError = error.toString();
        aiStatusLine = _pickLine(_failureLines);
      });
    } finally {
      if (mounted) setState(() { generating = false; });
    }
  }

  Future<void> buildExecutableMod() async {
    if (buildingExecutable || generatedMod.isEmpty) return;
    final match = RegExp(r'```(?:cpp|c\+\+)?\s*([\s\S]*?)```', caseSensitive: false)
        .firstMatch(generatedMod);
    final cppSource = match?.group(1)?.trim() ?? '';
    if (cppSource.isEmpty) {
      setState(() => executableBuildError = 'The AI response did not contain a C++ source block. Generate the mod again.');
      return;
    }

    setState(() {
      buildingExecutable = true;
      executableBuildError = null;
      executableBuildUrl = null;
    });
    try {
      final callable = FirebaseFunctions.instance.httpsCallable('requestGeodeBuild');
      final result = await callable.call(<String, dynamic>{'cppSource': cppSource});
      final data = Map<String, dynamic>.from(result.data as Map);
      if (!mounted) return;
      setState(() {
        executableBuildUrl = data['workflowUrl'] as String?;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Executable Geode build queued. Check the build page for the result.')),
      );
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;
      setState(() => executableBuildError = error.message ?? error.code);
    } catch (error) {
      if (!mounted) return;
      setState(() => executableBuildError = error.toString());
    } finally {
      if (mounted) setState(() => buildingExecutable = false);
    }
  }

  Future<void> saveGeneratedIdea(String request) async {
    if (ideas.contains(request)) return;
    final updated = [request, ...ideas];
    await LocalLauncherData.writeList(LocalLauncherData.ideasKey, updated);
    if (mounted) setState(() { ideas = updated; });
  }

  Future<void> exportGeneratedPackage() async {
    final path = generatedPackagePath;
    if (path == null) return;
    try {
      final savedPath = await YourclaimPackageService.exportPackage(File(path));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(savedPath == null ? 'Export cancelled.' : 'Downloaded .yourclaim project to $savedPath'),
      ));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export failed: $error')),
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
          'Describe a Geometry Dash mod. URCLAIM AI creates a .yourclaim source project with mod.json, CMakeLists.txt, README, and src/main.cpp for Android32 / Geometry Dash 2.2081 / Geode 5.11.2. You can then request a Geode build.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 6,
          maxLength: 3000,
          decoration: const InputDecoration(
            hintText: 'URCLAIM AI, create a Geometry Dash mod that...',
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
            label: Text(generating ? 'GENERATING...' : 'GENERATE WITH URCLAIM AI'),
          ),
        ),
        if (aiStatusLine.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            aiStatusLine,
            style: TextStyle(
              color: generationError == null ? Colors.amberAccent : Colors.orangeAccent,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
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
              onPressed: generatedPackagePath == null ? null : exportGeneratedPackage,
              icon: const Icon(Icons.file_download_outlined),
              label: const Text('DOWNLOAD .YOURCLAIM FILE'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: buildingExecutable ? null : buildExecutableMod,
              icon: buildingExecutable
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.build_circle_outlined),
              label: Text(buildingExecutable ? 'STARTING ANDROID32 BUILD...' : 'BUILD EXECUTABLE .GEODE MOD'),
            ),
          ),
          if (executableBuildError != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('Build request error: $executableBuildError', style: const TextStyle(color: Colors.orangeAccent)),
            ),
          if (executableBuildUrl != null)
            Card(
              color: panelColor,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('BUILD QUEUED', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                    const SizedBox(height: 6),
                    const Text('Open this GitHub Actions page. When the run succeeds, download the URCLAIM-EXECUTABLE-GEODE-MOD artifact.'),
                    const SizedBox(height: 8),
                    SelectableText(executableBuildUrl!),
                    TextButton.icon(
                      onPressed: () => Clipboard.setData(ClipboardData(text: executableBuildUrl!)),
                      icon: const Icon(Icons.copy),
                      label: const Text('COPY BUILD LINK'),
                    ),
                  ],
                ),
              ),
            ),
          if (generatedPackagePath != null)
            Card(color: panelColor, child: ListTile(leading: const Icon(Icons.check_circle, color: Colors.green), title: const Text('YOUR .YOURCLAIM FILE IS READY'), subtitle: Text(generatedPackagePath!.split('/').last))),
          const InfoCard(
            title: 'GEODE PROJECT SOURCE',
            message: 'The .yourclaim file contains an editable Geode project: manifest.json, mod.json, CMakeLists.txt, README.md, AI_GENERATED_SOURCE.md, and src/main.cpp. Use BUILD EXECUTABLE .GEODE MOD to request an Android32 build. A successful build creates a .geode artifact; install it through Geode and test it before relying on it.',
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
    final sourceText = generatedSource?.trim() ?? '';
    final codeMatch = RegExp(r'```(?:cpp|c\+\+)?\s*([\s\S]*?)```', caseSensitive: false).firstMatch(sourceText);
    final cppSource = codeMatch?.group(1)?.trim() ?? '';
    final hasCppSource = cppSource.isNotEmpty;
    final manifest = <String, dynamic>{
      'format': formatId,
      'formatVersion': version,
      'name': name.trim(),
      'id': safeName.toLowerCase(),
      'version': '1.0.0',
      'description': description.trim(),
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'runtime': 'geode',
      'entrypoint': hasCppSource ? 'src/main.cpp' : null,
      'status': hasCppSource ? 'geode-source-project-not-compiled' : 'generated-specification',
      'sourceLanguage': hasCppSource ? 'cpp' : null,
    };
    final manifestBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(manifest));
    final geodeMetadata = <String, dynamic>{
      'geode': '5.11.2',
      'gd': {'android': '2.2081'},
      'id': safeName.toLowerCase(),
      'name': name.trim(),
      'version': '1.0.0',
      'developer': 'URCLAIM Creator',
      'description': description.trim(),
    };
    final geodeBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(geodeMetadata));
    final cmakeText = 'cmake_minimum_required(VERSION 3.21)\n'
      'project(${safeName.toLowerCase()} VERSION 1.0.0)\n'
      'find_package(Geode REQUIRED)\n'
      'add_library(${safeName.toLowerCase()} SHARED src/main.cpp)\n'
      'setup_geode_mod(${safeName.toLowerCase()})\n';
    final readmeBytes = utf8.encode('URCLAIM Geode mod project\n\n${name.trim()}\n${description.trim()}\n\n'
      'Project target: Android32, Geometry Dash Android 2.2081, Geode SDK 5.11.2.\n'
      'The src/main.cpp file is AI-generated source. This .yourclaim archive is an editable project, not a compiled .geode binary. Build and test it with the matching Geode SDK before installing.\n');
    final archive = Archive()
      ..addFile(ArchiveFile('manifest.json', manifestBytes.length, manifestBytes))
      ..addFile(ArchiveFile('mod.json', geodeBytes.length, geodeBytes))
      ..addFile(ArchiveFile('CMakeLists.txt', utf8.encode(cmakeText).length, utf8.encode(cmakeText)))
      ..addFile(ArchiveFile('README.md', readmeBytes.length, readmeBytes));
    if (sourceText.isNotEmpty) {
      final sourceBytes = utf8.encode(sourceText);
      archive.addFile(ArchiveFile('AI_GENERATED_SOURCE.md', sourceBytes.length, sourceBytes));
    }
    if (hasCppSource) {
      final cppBytes = utf8.encode(cppSource);
      archive.addFile(ArchiveFile('src/main.cpp', cppBytes.length, cppBytes));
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
    final runtime = manifest is Map ? manifest['runtime'] : null;
    if (manifest is! Map ||
        manifest['format'] != formatId ||
        manifest['formatVersion'] != version ||
        !const <String>{'urclaim', 'geode'}.contains(runtime)) {
      throw Exception('Unsupported or invalid .yourclaim package.');
    }
    // Geode source projects are valid URCLAIM packages too. Importing one
    // preserves its source files; it does not compile or install the mod.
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
              message: 'URCLAIM LAUNCHER 1.3.9',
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
