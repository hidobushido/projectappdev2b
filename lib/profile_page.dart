import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final void Function(int) onNavigate;

  const ProfilePage({required this.onNavigate, super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _rotateController;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _rotateController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _rotateController.forward();
  }

  @override
  void dispose() {
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Page"),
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
        child: MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: () {
              _rotateController.repeat(reverse: true);
            },
            child: Hero(
              tag: 'profile_container',
              child: RotationTransition(
                turns: Tween(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(
                    parent: _rotateController,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: ScaleTransition(
                  scale: Tween(begin: 0.8, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _rotateController,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: FadeTransition(
                    opacity: _rotateController,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: AssetImage('assets/dartfart.png'),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(20),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _isHovered
                                ? Colors.pinkAccent.withOpacity(0.8)
                                : Colors.black26,
                            blurRadius: _isHovered ? 20 : 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      width: _isHovered ? 330 : 300,
                      height: _isHovered ? 220 : 200,
                      child: const Text(
                        "Profile",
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
      duration: Duration(milliseconds: 500 + (index * 80)),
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
