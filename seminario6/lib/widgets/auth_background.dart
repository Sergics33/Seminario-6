import 'package:flutter/material.dart';
import 'widgets.dart';

class AuthBackground extends StatelessWidget {
  final Widget child; // Atributo para el widget hijo

  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          const PurpleBox(),   // Fondo morado con burbujas
          const _HeaderIcon(), // Icono central
          child,               // Aquí irá la CardContainer con formulario
        ],
      ),
    );
  }
}

// Icono central
class _HeaderIcon extends StatelessWidget {
  const _HeaderIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 30),
        child: const Icon(
          Icons.person_pin,
          color: Colors.white,
          size: 250,
        ),
      ),
    );
  }
}
