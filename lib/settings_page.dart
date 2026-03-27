import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final void Function(int) onNavigate;

  const SettingsPage({required this.onNavigate, super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  double _containerSize = 300;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _shakeController.forward();
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _triggerShake() {
    _shakeController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings Page"),
        backgroundColor: Colors.pinkAccent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pinkAccent),
              child: Text(
                'Drawer Header',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            _buildStaggeredDrawerItem(
              context,
              0,
              Icons.home,
              'Home',
              () => widget.onNavigate(0),
            ),
            _buildStaggeredDrawerItem(
              context,
              1,
              Icons.settings,
              'Settings',
              () => widget.onNavigate(1),
            ),
            _buildStaggeredDrawerItem(
              context,
              2,
              Icons.contact_page,
              'Contacts',
              () => widget.onNavigate(2),
            ),
            _buildStaggeredDrawerItem(
              context,
              3,
              Icons.person,
              'Profile',
              () => widget.onNavigate(3),
            ),
          ],
        ),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _containerSize = _containerSize == 300 ? 350 : 300;
            });
            _triggerShake();
          },
          child: SlideTransition(
            position:
                Tween<Offset>(
                  begin: const Offset(0, 0),
                  end: const Offset(0.05, 0),
                ).animate(
                  CurvedAnimation(
                    parent: _shakeController,
                    curve: Curves.elasticIn,
                  ),
                ),
            child: FadeTransition(
              opacity: _shakeController,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOutQuint,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/dartfart.png'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pinkAccent.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                width: _containerSize,
                height: 200,
                child: const Text(
                  "Settings",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 50,
                    color: Color.fromARGB(255, 206, 18, 18),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStaggeredDrawerItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 120)),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(-50 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        onTap: () {
          Navigator.pop(context);
          onTap();
        },
      ),
    );
  }
}
