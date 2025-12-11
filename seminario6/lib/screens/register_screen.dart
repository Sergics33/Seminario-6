import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/widgets.dart';
import '../ui/input_decorations.dart';
import '../providers/register_form_provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 250),
              CardContainer(
                child: ChangeNotifierProvider(
                  create: (_) => RegisterFormProvider(),
                  child: const _RegisterForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final registerForm = Provider.of<RegisterFormProvider>(context);

    return Form(
      key: registerForm.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          const SizedBox(height: 10),
          const Text(
            'Registro',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),

          TextFormField(
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecorations.authInputDecoration(
              hintText: 'Nombre de usuario',
              labelText: 'Usuario',
              prefixIcon: Icons.person,
            ),
            onChanged: (value) => registerForm.username = value,
            validator: (value) =>
                (value != null && value.isNotEmpty) ? null : 'Introduce un nombre',
          ),

          const SizedBox(height: 20),

          TextFormField(
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecorations.authInputDecoration(
              hintText: 'correo@ejemplo.com',
              labelText: 'Email',
              prefixIcon: Icons.alternate_email,
            ),
            onChanged: (value) => registerForm.email = value,
            validator: (value) {
              String pattern =
                  r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
              RegExp regExp = RegExp(pattern);
              return regExp.hasMatch(value ?? '') ? null : 'Introduce un email válido';
            },
          ),

          const SizedBox(height: 20),

          TextFormField(
            autocorrect: false,
            obscureText: true,
            keyboardType: TextInputType.text,
            decoration: InputDecorations.authInputDecoration(
              hintText: '********',
              labelText: 'Contraseña',
              prefixIcon: Icons.lock_outline,
            ),
            onChanged: (value) => registerForm.password = value,
            validator: (value) => (value != null && value.length >= 6)
                ? null
                : 'La contraseña debe tener al menos 6 caracteres',
          ),

          const SizedBox(height: 20),

          TextFormField(
            autocorrect: false,
            keyboardType: TextInputType.phone,
            decoration: InputDecorations.authInputDecoration(
              hintText: '600123456',
              labelText: 'Teléfono',
              prefixIcon: Icons.phone,
            ),
            onChanged: (value) => registerForm.phone = value,
            validator: (value) =>
                (value != null && value.length >= 9) ? null : 'Introduce un teléfono válido',
          ),

          const SizedBox(height: 20),

          DropdownButtonFormField<String>(
            decoration: InputDecorations.authInputDecoration(
              hintText: 'Selecciona tu sexo',
              labelText: 'Sexo',
              prefixIcon: Icons.wc,
            ),
            items: const [
              DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
              DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
              DropdownMenuItem(value: 'Otro', child: Text('Otro')),
            ],
            onChanged: (value) => registerForm.gender = value ?? '',
            validator: (value) =>
                (value != null && value.isNotEmpty) ? null : 'Selecciona tu sexo',
          ),

          const SizedBox(height: 20),

          TextFormField(
            readOnly: true,
            decoration: InputDecorations.authInputDecoration(
              hintText: 'Selecciona fecha',
              labelText: 'Fecha de nacimiento',
              prefixIcon: Icons.calendar_today,
            ),
            onTap: () async {
              DateTime? date = await showDatePicker(
                context: context,
                initialDate: DateTime(2000),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (date != null) {
                registerForm.birthDate = date;
              }
            },
            validator: (_) =>
                (registerForm.birthDate != null) ? null : 'Selecciona tu fecha de nacimiento',
          ),

          const SizedBox(height: 30),

          MaterialButton(
            onPressed: registerForm.isLoading
                ? null
                : () async {
                    FocusScope.of(context).unfocus();

                    if (!registerForm.isValidForm()) return;

                    registerForm.isLoading = true;

                    await Future.delayed(const Duration(seconds: 2));

                    registerForm.isLoading = false;

                    Navigator.pushReplacementNamed(context, '/login');
                  },
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 0,
            color: Colors.deepPurple,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
              child: Text(
                registerForm.isLoading ? 'Espere' : 'Registrarse',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
