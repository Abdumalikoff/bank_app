import 'package:flutter/material.dart';

class LoginScreenWidget extends StatefulWidget {
  const LoginScreenWidget({super.key});

  @override
  State<LoginScreenWidget> createState() => _LoginScreenWidgetState();
}

class _LoginScreenWidgetState extends State<LoginScreenWidget> {
  bool visibility = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFF161622),
      appBar: AppBar(backgroundColor: const Color(0xFF161622)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            20 + MediaQuery.of(context).viewInsets.bottom, // ✅ сдвиг над клавой
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 40),
                RegisterTextFields(label: 'Full name', icon: Icons.person),
                SizedBox(height: 20),
                RegisterTextFields(label: 'Phone number', icon: Icons.phone),
                SizedBox(height: 20),
                RegisterTextFields(label: 'Email adress', icon: Icons.email),
                SizedBox(height: 20),
                RegisterTextFields(
                  label: 'Password',
                  icon: Icons.lock_outline,
                  obscureText: !visibility,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        visibility = !visibility; // переключаем
                      });
                    },
                    icon: Icon(
                      visibility
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Color(0xFF7E848D),
                    ),
                  ),
                ),
                SizedBox(height: 50),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {}
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0066FF),
                      foregroundColor: const Color(0xFFFFFFFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Sign up',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterTextFields extends StatefulWidget {
  final String label;
  final IconData icon;
  final IconButton? suffixIcon;
  final bool obscureText;
  const RegisterTextFields({
    super.key,
    required this.label,
    required this.icon,
    this.suffixIcon,
    this.obscureText = false,
  });

  @override
  State<RegisterTextFields> createState() => _RegisterTextFieldsState();
}

class _RegisterTextFieldsState extends State<RegisterTextFields> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'The field cannot be empty';
        }
        return null;
      },
      obscureText: widget.obscureText,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(widget.icon, color: const Color(0xFF7E848D)),
        suffixIcon: widget.suffixIcon,
        labelText: widget.label,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: const Color(0xFF7E848D)),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: const Color(0xFFFF0000)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        labelStyle: TextStyle(color: const Color(0xFF7E848D)),
      ),
      cursorColor: const Color.fromARGB(255, 255, 255, 255),
      keyboardType: widget.label == 'Phone number'
          ? TextInputType.phone
          : TextInputType.text,
    );
  }
}
