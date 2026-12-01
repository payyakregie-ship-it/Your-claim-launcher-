import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color backgroundColor = Color(0xFF090909);
const Color panelColor = Color(0xFF171717);
const Color accentColor = Color(0xFFE50914);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
    CommunityPage(),
    AccountPage(),
  ];

  final List<String> titles = const [
    'Home', 'Mod Store', 'AI Creator', 'My Mods', 'Community', 'Account'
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
  final List<String> activity = ['Welcome to Coin Currency'];

  void completeDemoTest() {
    setState(() {
      coins += 5;
      activity.insert(0, '+5 coins • Demo mod test completed');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('+5 demo coins added!')),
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
              Text('$coins',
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
            title: const Text('MOD TEST REWARD (DEMO)'),
            subtitle: const Text('Try the sample test task to receive 5 demo coins.'),
            trailing: const Icon(Icons.add_circle_outline, color: Colors.amber),
            onTap: completeDemoTest,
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
                'Level publishing will be available after secure creator sign-in is connected.',
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Creator sign-in is not connected yet.'),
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
              hintText: 'Search demo mod listings...',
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
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('A real mod catalog and download service have not been connected.')),
                      ),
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
  final List<String> ideas = [];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void saveIdea() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      ideas.insert(0, value);
      controller.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Idea saved in this session.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AI MOD CREATOR',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Write down your mod idea. An AI generation service is not connected yet.',
            style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 16),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 6,
          decoration: const InputDecoration(
            hintText: 'Describe your mod idea...',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: saveIdea,
            icon: const Icon(Icons.save_outlined),
            label: const Text('SAVE IDEA'),
          ),
        ),
        const SizedBox(height: 20),
        const Text('SAVED IDEAS',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        if (ideas.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('No ideas saved in this session.',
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

class MyModsPage extends StatelessWidget {
  const MyModsPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: InfoCard(
            title: 'MY MODS',
            message: 'Installed mod management needs a compatible native mod-loader integration.',
            icon: Icons.extension_outlined,
          ),
        ),
      );
}

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: InfoCard(
            title: 'COMMUNITY',
            message: 'Community posts and sharing require an online service and user accounts.',
            icon: Icons.people_outline,
          ),
        ),
      );
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 18),
        const Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: accentColor,
            child: Icon(Icons.person, size: 48, color: Colors.white),
          ),
        ),
        const SizedBox(height: 16),
        const Center(
          child: Text('URCLAIM ACCOUNT',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 8),
        const Center(
          child: Text('Sign in or create your URCLAIM account',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70)),
        ),
        const SizedBox(height: 28),
        _accountButton(
          context,
          title: 'REGISTER',
          subtitle: 'Create a new account',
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
        const SizedBox(height: 24),
        const InfoCard(
          title: 'VERSION',
          message: 'URCLAIM LAUNCHER 1.3.1',
          icon: Icons.info_outline,
        ),
        const SizedBox(height: 10),
        const InfoCard(
          title: 'ACCOUNT SYSTEM',
          message: 'The register and login screens are a preview. Online account creation and sign-in are not connected yet.',
          icon: Icons.info_outline,
        ),
      ],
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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (widget.register) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AccountEmailVerificationPage(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
          ),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Secure login is not connected yet. No account was signed in.'),
      ),
    );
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
                    textInputAction: isRegister ? TextInputAction.next : TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'NAME',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Enter your name'
                        : null,
                  ),
                  if (isRegister) ...[
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'EMAIL',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';
                        if (email.isEmpty || !email.contains('@') || !email.contains('.')) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                  ],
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
                      onPressed: _submit,
                      child: Text(isRegister ? 'CREATE ACCOUNT' : 'LOGIN',
                          style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('BACK TO ACCOUNT'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Preview only: do not enter a password you use elsewhere. Real secure account storage is not connected.',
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


class AccountEmailVerificationPage extends StatefulWidget {
  const AccountEmailVerificationPage({
    super.key,
    required this.name,
    required this.email,
  });

  final String name;
  final String email;

  @override
  State<AccountEmailVerificationPage> createState() =>
      _AccountEmailVerificationPageState();
}

class _AccountEmailVerificationPageState
    extends State<AccountEmailVerificationPage> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _verifyCode() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Email code verification is not connected yet. No account has been verified.',
        ),
      ),
    );
  }

  void _resendCode() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Code delivery is not available until the secure email service is connected.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VERIFY EMAIL')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.mark_email_unread_outlined,
                    color: accentColor, size: 68),
                const SizedBox(height: 18),
                const Text(
                  'CHECK YOUR EMAIL',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                const Text(
                  'A verification code will be sent to:',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.email,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 25,
                    letterSpacing: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: const InputDecoration(
                    labelText: '6-DIGIT VERIFICATION CODE',
                    counterText: '',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _verifyCode,
                    child: const Text('VERIFY EMAIL'),
                  ),
                ),
                TextButton(
                  onPressed: _resendCode,
                  child: const Text('RESEND CODE'),
                ),
                const SizedBox(height: 12),
                const InfoCard(
                  title: 'SECURE VERIFICATION NOT CONNECTED',
                  message:
                      'This screen is the registration flow preview. It does not send or accept verification codes yet, and it will not create or verify an account. A secure email-code service must be connected before registration can finish.',
                  icon: Icons.info_outline,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('BACK TO REGISTER'),
                ),
              ],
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
