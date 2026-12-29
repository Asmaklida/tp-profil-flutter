import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Interface de profil',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2DCDDC)),
        useMaterial3: true,
      ),
      // Fond clair pour faire ressortir la carte de profil (maquette slide 196)
      home: const Scaffold(
        backgroundColor: Color(0xFFF2F6FC),
        body: ProfilePage(),
      ),
    );
  }
}

// StatefulWidget : nécessaire pour gérer Like et Follow avec setState()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Couleurs de la maquette (diapositive 196)
  static const Color _cardColor = Color(0xFF1F3048);
  static const Color _accentColor = Color(0xFF2DCDDC);
  static const Color _textColor = Color(0xFFF2F6FC);

  static const List<({String label, Color color})> _tags = [
    (label: 'Flutter', color: Color(0xFF4182E6)),
    (label: 'Dart', color: Color(0xFF37BE91)),
    (label: 'UI/UX', color: Color(0xFFF5A541)),
  ];

  // État modifié par setState()
  bool _isLiked = false;
  bool _isFollowing = false;

  void _toggleLike() {
    setState(() => _isLiked = !_isLiked);
  }

  void _toggleFollow() {
    setState(() => _isFollowing = !_isFollowing);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Container(
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1F3048).withValues(alpha: 0.22),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1) STACK + 2) POSITIONED :
                // l'avatar orange est superposé sur le fond dégradé violet
                // Le SizedBox donne une hauteur finie au Stack dans une Column
                SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: Stack(
                    clipBehavior: Clip.none, // autorise le débordement de l'avatar
                    children: [
                      // Fond dégradé du bandeau
                      Positioned.fill(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFB695F0), Color(0xFF9B78E6)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(28),
                            ),
                          ),
                        ),
                      ),
                      // Avatar placé précisément : centré horizontalement et
                      // débordant de 48 px sous le bandeau (à cheval sur les deux zones)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: -48,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: _cardColor,
                              shape: BoxShape.circle,
                            ),
                            child: const CircleAvatar(
                              radius: 48,
                              backgroundColor: Color(0xFFF5A541),
                              child: Text(
                                'AK',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 48 px pour le débordement de l'avatar + 16 px de marge
                const SizedBox(height: 64),

                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nom du profil',
                        style: TextStyle(
                          color: _textColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 3) WRAP : les tags passent automatiquement à la ligne
                      // s'il n'y a pas assez de place
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: _tags
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: tag.color,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  tag.label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 24),

                      // 4) setState() : Like et Follow changent d'état au clic
                      Row(
                        children: [
                          Expanded(
                            child: _actionButton(
                              icon: _isLiked
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              label: 'Like',
                              active: _isLiked,
                              onPressed: _toggleLike,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _actionButton(
                              icon: _isFollowing ? Icons.check : Icons.add,
                              label: _isFollowing ? 'Following' : '+ Follow',
                              active: _isFollowing,
                              onPressed: _toggleFollow,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: active ? _cardColor : _accentColor,
        backgroundColor: active ? _accentColor : Colors.transparent,
        side: const BorderSide(color: _accentColor),
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
