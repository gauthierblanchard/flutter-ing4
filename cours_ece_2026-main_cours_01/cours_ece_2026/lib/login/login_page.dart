import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mon Application',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class EmailAddressField extends StatelessWidget {
  const EmailAddressField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text('Champ adresse email');
  }
}

class ContinueButton extends StatelessWidget {
  const ContinueButton({
    super.key,
    this.onPressed, // Ajout du paramètre onPressed
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white, // Couleur du texte du bouton
        minimumSize: const Size(double.infinity, 50), // Bouton pleine largeur, hauteur de 50
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0), // Coins arrondis
        ),
      ),
      child: const Text(
        'Continue',
        style: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class OrSeparator extends StatelessWidget {
  const OrSeparator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text('Séparateur "Or"');
  }
}

class ContinueWithButton extends StatelessWidget {
  const ContinueWithButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text('Bouton "Continuer avec"');
  }
}
