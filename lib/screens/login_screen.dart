import 'package:dman2026/firebase/email_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;
  final conEmail = TextEditingController();
  final conPass = TextEditingController();

  final EmailAuth emailAuth = EmailAuth();
  @override
  Widget build(BuildContext context) {
    final txtUser = TextFormField(
      controller: conEmail,
      decoration: const InputDecoration(
        labelText: 'Usuario',
        prefixIcon: Icon(Icons.person),
        border: OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
      ),
    );

    final txtPwd = TextFormField(
      obscureText: true,
      controller: conPass,
      decoration: const InputDecoration(
        labelText: 'Contraseña',
        prefixIcon: Icon(Icons.lock),
        border: OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
      ),
    );

    final btnLogin = Positioned(
      bottom: 10,
      child: InkWell(
        onTap: () async {
          setState(() => isLoading = true);

          final success = await emailAuth.Login(conEmail.text, conPass.text);

          if (!mounted) return;
          setState(() => isLoading = false);

          if (success) {
            Navigator.pushNamed(context, "/dash");
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Error: Verifica tu correo electrónico'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Lottie.asset('assets/dollar.json', height: 200),
      ),
    );

    final imgLoading = isLoading
        ? Positioned(
            top: 10,
            child: Image.asset('assets/loading.gif', height: 300),
          )
        : const SizedBox.shrink();

    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/chapulin.webp'),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Título
            const Positioned(
              top: 200,
              child: SizedBox(
                width: 300,
                child: Text(
                  "No contaban con mi astucia",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontFamily: 'Jedi',
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Formulario de login
            Positioned(
              bottom: 100,
              child: Container(
                height: 240,
                width: 400,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.yellow.withOpacity(.8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    txtUser,
                    const SizedBox(height: 10),
                    txtPwd,
                    const SizedBox(height: 14),

                    // ¿No tienes cuenta? Regístrate
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "¿No tienes una cuenta? ",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, "/register"),
                          child: const Text(
                            "Regístrate",
                            style: TextStyle(
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            btnLogin,
            imgLoading,
          ],
        ),
      ),
    );
  }
}
