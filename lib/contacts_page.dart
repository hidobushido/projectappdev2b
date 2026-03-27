import 'package:flutter/material.dart';

class ContactsPage extends StatefulWidget {
  final void Function(int) onNavigate;

  const ContactsPage({required this.onNavigate, super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _bounceController.forward();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts Page"),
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
        child: ScaleTransition(
          scale: Tween(begin: 0.5, end: 1.0).animate(
            CurvedAnimation(
              parent: _bounceController,
              curve: Curves.elasticOut,
            ),
          ),
          child: FadeTransition(
            opacity: _bounceController,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/dartfart.png'),
                  fit: BoxFit.cover,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.5),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              width: 300,
              height: 200,
              child: const Text(
                "Contacts",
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
      duration: Duration(milliseconds: 400 + (index * 100)),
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
