import 'package:flutter/material.dart';

class ButtonsScreen extends StatefulWidget {
  const ButtonsScreen({super.key});

  @override
  State<ButtonsScreen> createState() => _ButtonsScreenState();
}

class _ButtonsScreenState extends State<ButtonsScreen> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutons (Cours 2.3)'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('ElevatedButton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => _showSnackBar('ElevatedButton cliqué !'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Cliquez-moi'),
            ),
            const SizedBox(height: 20),
            const Text('TextButton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => _showSnackBar('TextButton cliqué !'),
              child: const Text('TextButton simple'),
            ),
            const SizedBox(height: 20),
            const Text('OutlinedButton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _showSnackBar('OutlinedButton cliqué !'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.green, width: 2),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Avec bordure'),
            ),
            const SizedBox(height: 20),
            const Text('IconButton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite),
                  color: Colors.red,
                  iconSize: 40,
                  onPressed: () => _showSnackBar('❤️ J\'aime !'),
                ),
                IconButton(
                  icon: const Icon(Icons.share),
                  color: Colors.blue,
                  iconSize: 40,
                  onPressed: () => _showSnackBar('Partagé !'),
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark),
                  color: Colors.orange,
                  iconSize: 40,
                  onPressed: () => _showSnackBar('Sauvegardé !'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Bouton désactivé', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: null,
              child: const Text('Je suis désactivé'),
            ),
            const SizedBox(height: 20),
            const Text('Compteur avec setState()', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Compteur : $_counter',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _counter++),
                  child: const Text('+1'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => setState(() => _counter = 0),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Reset', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }
}