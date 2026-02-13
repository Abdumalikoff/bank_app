import 'package:bank_app/main_screen/main_screen.dart';
import 'package:bank_app/theme/nav_theme.dart';
import 'package:flutter/material.dart';

// Экран регистрации / логина.
// Здесь пользователь вводит свои данные (имя, телефон, email, пароль),
// форма проверяется, и при успешной валидации мы переводим его на главный экран приложения.
class LoginScreenWidget extends StatefulWidget {
  const LoginScreenWidget({super.key});

  @override
  State<LoginScreenWidget> createState() => _LoginScreenWidgetState();
}

class _LoginScreenWidgetState extends State<LoginScreenWidget> {
  // visibility — отвечает за то, скрыт ли пароль (true/false для иконки "глаз").
  bool visibility = false;

  // Ключ формы — через него вызываем валидацию всех полей сразу.
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Разрешаем экрану "поджиматься", когда появляется клавиатура.
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFF161622),
      appBar: AppBar(backgroundColor: const Color(0xFF161622)),
      body: SafeArea(
        // SafeArea защищает контент от "выемок" экрана (камера, статус-бар и т.п.).
        child: SingleChildScrollView(
          // Отступ снизу учитывает высоту клавиатуры,
          // чтобы кнопка и поля не прятались под ней.
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            20 + MediaQuery.of(context).viewInsets.bottom, // ✅ сдвиг над клавой
          ),
          // Form объединяет все TextFormField, чтобы можно было разом их валидировать.
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Заголовок страницы.
                Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 40),

                // Поле "Full name".
                // Каждый RegisterTextFields — это один TextFormField с одинаковым стилем.
                RegisterTextFields(label: 'Full name', icon: Icons.person),
                SizedBox(height: 20),

                // Поле "Phone number".
                RegisterTextFields(label: 'Phone number', icon: Icons.phone),
                SizedBox(height: 20),

                // Поле "Email adress".
                RegisterTextFields(label: 'Email adress', icon: Icons.email),
                SizedBox(height: 20),

                // Поле "Password" c возможностью показать/скрыть вводимый текст.
                RegisterTextFields(
                  label: 'Password',
                  icon: Icons.lock_outline,
                  obscureText: !visibility,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        // Меняем значение visibility, чтобы переключить иконку и режим показа.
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

                // Кнопка "Sign up" — по нажатию проверяем форму и, если всё ок,
                // переводим пользователя на главный экран (очищая стек навигации).
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      // validate() вызывает validator у каждого TextFormField.
                      if (_formKey.currentState!.validate()) {
                        // Если все поля валидны — переходим на главный экран
                        // и очищаем предыдущие (экран логина уже не нужен).
                        context.clearStackTo(
                          const MainScreen(),
                          anim: NavAnim.fade,
                        );
                      }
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
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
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

// Универсальный виджет одного поля ввода (TextFormField),
// чтобы не дублировать один и тот же код для имени/телефона/email/пароля.
class RegisterTextFields extends StatefulWidget {
  // label — текст подписи поля (что вводим).
  final String label;

  // icon — иконка слева в поле.
  final IconData icon;

  // suffixIcon — иконка справа (например, "глаз" для пароля).
  final IconButton? suffixIcon;

  // obscureText — скрывать ли вводимый текст (true для пароля).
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
      // Простая валидация: поле не должно быть пустым.
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'The field cannot be empty';
        }
        return null;
      },
      // Если это поле для пароля — скрываем вводимый текст.
      obscureText: widget.obscureText,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        // Иконка слева.
        prefixIcon: Icon(widget.icon, color: const Color(0xFF7E848D)),
        // Иконка справа (может быть null, тогда её не будет).
        suffixIcon: widget.suffixIcon,
        // Текст подписи над/внутри поля.
        labelText: widget.label,
        // Стили для разных состояний бордера.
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
      // Если это поле "Phone number" — открываем цифровую клавиатуру, иначе обычную.
      keyboardType: widget.label == 'Phone number'
          ? TextInputType.phone
          : TextInputType.text,
    );
  }
}
