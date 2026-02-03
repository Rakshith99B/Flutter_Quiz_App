import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

/* ===================== APP ROOT ===================== */
class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Role Based Quiz App',
      theme: ThemeData(useMaterial3: true),
      home: const RoleSelectionScreen(),
    );
  }
}

/* ===================== ANIMATED PURPLE BACKGROUND ===================== */
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC), Color(0xFF8E2DE2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: widget.child,
        );
      },
    );
  }
}

/* ===================== MODEL ===================== */
class Question {
  String question;
  List<String> options;
  int answerIndex;
  Question(this.question, this.options, this.answerIndex);
}

/* ===================== QUESTIONS ===================== */
List<Question> questionBank = [
  Question("What does CPU stand for?", [
    "Central Processing Unit",
    "Computer Power Unit",
    "Control Program Unit",
    "Core Processing Utility",
  ], 0),
  Question("Which language is used in Flutter?", [
    "Java",
    "Kotlin",
    "Dart",
    "Swift",
  ], 2),
  Question("What is RAM?", [
    "Permanent Memory",
    "Temporary Memory",
    "Hard Disk",
    "Processor",
  ], 1),
  Question("Which OS is open-source?", ["Windows", "Linux", "macOS", "DOS"], 1),
  ...List.generate(
    20,
    (i) => Question("IT Question ${i + 5}: Which is software?", [
      "Keyboard",
      "Mouse",
      "Operating System",
      "Monitor",
    ], 2),
  ),
];

/* ===================== AUTH DATA ===================== */
Map<String, String> users = {};
const String adminEmail = "admin@quiz.com";
const String adminPassword = "admin123";

/* ===================== COMMON BUTTON ===================== */
Widget appButton(String text, VoidCallback onTap, {bool enabled = true}) {
  return ElevatedButton(
    onPressed: enabled ? onTap : null,
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.deepPurple,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    child: Text(text, style: const TextStyle(fontSize: 16)),
  );
}

/* ===================== ROLE SELECTION ===================== */
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Select Role", style: TextStyle(fontSize: 24)),
                  const SizedBox(height: 20),
                  appButton("Admin Login", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminLoginScreen(),
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  appButton("User Login", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UserLoginScreen(),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================== ADMIN LOGIN ===================== */
class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  String error = "";

  void login() {
    if (email.text == adminEmail && pass.text == adminPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminScreen()),
      );
    } else {
      setState(() => error = "Invalid admin credentials");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("ADMIN LOGIN", style: TextStyle(fontSize: 24)),
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    controller: pass,
                    decoration: const InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  if (error.isNotEmpty)
                    Text(error, style: const TextStyle(color: Colors.red)),
                  appButton("Login", login),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================== USER LOGIN ===================== */
class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  String error = "";

  void login() {
    if (users[email.text] == pass.text) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const QuizScreen()),
      );
    } else {
      setState(() => error = "User not registered or wrong password");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("USER LOGIN", style: TextStyle(fontSize: 24)),
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    controller: pass,
                    decoration: const InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  if (error.isNotEmpty)
                    Text(error, style: const TextStyle(color: Colors.red)),
                  appButton("Login", login),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    ),
                    child: const Text("New User? Register"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================== USER REGISTER ===================== */
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      body: AnimatedBackground(
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("USER REGISTER", style: TextStyle(fontSize: 24)),
                  TextField(
                    controller: email,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    controller: pass,
                    decoration: const InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  appButton("Register", () {
                    users[email.text] = pass.text;
                    Navigator.pop(context);
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================== QUIZ SCREEN (FIXED) ===================== */
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;

  final Map<int, int> selectedAnswers = {};
  final Set<int> evaluatedQuestions = {};

  void nextQuestion() {
    if (!evaluatedQuestions.contains(index)) {
      if (selectedAnswers[index] == questionBank[index].answerIndex) {
        score++;
      }
      evaluatedQuestions.add(index);
    }

    if (index < questionBank.length - 1) {
      setState(() => index++);
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Quiz Finished"),
          content: Text("Your Score: $score / ${questionBank.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RoleSelectionScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  void prevQuestion() {
    if (index > 0) {
      setState(() => index--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = questionBank[index];

    return Scaffold(
      body: AnimatedBackground(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                "Question ${index + 1} / ${questionBank.length}",
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(q.question),
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(
                q.options.length,
                (i) => Card(
                  child: RadioListTile<int>(
                    value: i,
                    groupValue: selectedAnswers[index],
                    title: Text(q.options[i]),
                    onChanged: (val) =>
                        setState(() => selectedAnswers[index] = val!),
                  ),
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: index == 0 ? null : prevQuestion,
                      child: const Text("Previous"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: selectedAnswers.containsKey(index)
                          ? nextQuestion
                          : null,
                      child: const Text("Next"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===================== ADMIN PANEL ===================== */
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final qCtrl = TextEditingController();
  final opts = List.generate(4, (_) => TextEditingController());
  int correct = 0;

  void addQuestion() {
    if (qCtrl.text.isEmpty || opts.any((e) => e.text.isEmpty)) return;
    setState(() {
      questionBank.add(
        Question(qCtrl.text, opts.map((e) => e.text).toList(), correct),
      );
      qCtrl.clear();
      for (var o in opts) o.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "ADMIN PANEL",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RoleSelectionScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    child: const Text("Logout"),
                  ),
                ],
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TextField(
                        controller: qCtrl,
                        decoration: const InputDecoration(
                          labelText: "Question",
                        ),
                      ),
                      ...List.generate(
                        4,
                        (i) => TextField(
                          controller: opts[i],
                          decoration: InputDecoration(
                            labelText: "Option ${i + 1}",
                          ),
                        ),
                      ),
                      DropdownButton<int>(
                        value: correct,
                        items: List.generate(
                          4,
                          (i) => DropdownMenuItem(
                            value: i,
                            child: Text("Correct Option ${i + 1}"),
                          ),
                        ),
                        onChanged: (v) => setState(() => correct = v!),
                      ),
                      appButton("Add Question", addQuestion),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: questionBank.length,
                  itemBuilder: (_, i) => Card(
                    child: ListTile(
                      title: Text(questionBank[i].question),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () =>
                            setState(() => questionBank.removeAt(i)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
