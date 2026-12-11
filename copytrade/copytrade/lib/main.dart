import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const AutomateApp());

class AutomateApp extends StatelessWidget {
  const AutomateApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Automate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2B6CB0),
        scaffoldBackgroundColor: const Color(0xFFF0F0F0),
      ),
      home: const LoginPage(),
    );
  }
}

// ---------------------------------------------------------------- LOGIN

class Broker {
  final String name;
  final IconData icon;
  final Color color;
  const Broker(this.name, this.icon, this.color);
}

const brokers = [
  Broker('IQOption', Icons.account_circle, Color(0xFFF59E0B)),
  Broker('Binary/Deriv', Icons.account_circle, Color(0xFF111827)),
  Broker('Alpari', Icons.account_circle, Color(0xFF16A34A)),
  Broker('GCOption', Icons.account_circle, Color(0xFF7C3AED)),
  Broker('PocketOption', Icons.account_circle, Color(0xFF2563EB)),
  Broker('Bitness', Icons.account_circle, Color(0xFFDC2626)),
  Broker('MangoTrade', Icons.account_circle, Color(0xFFEA580C)),
];

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  int mode = 0; // 0 binary, 1 forex
  int broker = 0;
  bool obscure = true;
  bool savePw = true;
  final email = TextEditingController();
  final pass = TextEditingController();

  void login() {
    if (email.text.trim().isEmpty || pass.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter e-mail and password')),
      );
      return;
    }
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => DashboardPage(
        email: email.text.trim(),
        broker: brokers[broker].name,
        mode: mode == 0 ? 'Binary Options' : 'Forex Options',
      ),
    ));
  }

  Widget modeTab(int i, String label, IconData icon, Color c) {
    final sel = mode == i;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => mode = i),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: sel ? Colors.white : const Color(0xFFE5E5E5),
            border: Border.all(color: const Color(0xFFD0D0D0)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: c),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: sel ? Colors.black : Colors.black54)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Row(children: [
                modeTab(0, 'Binary Options', Icons.swap_vert, Colors.green),
                modeTab(1, 'Forex Options', Icons.show_chart, Colors.redAccent),
              ]),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        'Select the broker. Enter your trading account login details for authorization.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 44,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: brokers.length,
                        itemBuilder: (_, i) {
                          final b = brokers[i];
                          final sel = i == broker;
                          return InkWell(
                            onTap: () => setState(() => broker = i),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: sel
                                    ? Colors.white
                                    : const Color(0xFFEDEDED),
                                border: Border.all(
                                    color: const Color(0xFFD0D0D0)),
                              ),
                              child: Row(children: [
                                Icon(b.icon, color: b.color, size: 22),
                                const SizedBox(width: 6),
                                Text(b.name,
                                    style: const TextStyle(fontSize: 13)),
                              ]),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 22),
                    const Text('Account E-mail:',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.zero),
                          isDense: true),
                    ),
                    const SizedBox(height: 16),
                    const Text('Password:',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: pass,
                      obscureText: obscure,
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.zero),
                        isDense: true,
                        suffixIcon: IconButton(
                          icon: Icon(obscure
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () =>
                              setState(() => obscure = !obscure),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Save Password'),
                          Checkbox(
                              value: savePw,
                              onChanged: (v) =>
                                  setState(() => savePw = v ?? false)),
                        ],
                      ),
                    ),
                    Row(children: [
                      const Text("Don't have an account yet? ",
                          style: TextStyle(color: Colors.black54)),
                      const Text('Start Now',
                          style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline)),
                    ]),
                    const SizedBox(height: 22),
                    Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFFE1E1E1),
                          foregroundColor: Colors.black,
                          side: const BorderSide(
                              color: Color(0xFF0078D7), width: 1.5),
                          shape: const RoundedRectangleBorder(),
                          minimumSize: const Size(110, 38),
                        ),
                        onPressed: login,
                        child: const Text('Login'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- DASHBOARD

class DashboardPage extends StatefulWidget {
  final String email, broker, mode;
  const DashboardPage(
      {super.key,
      required this.email,
      required this.broker,
      required this.mode});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late final String apiKey;
  bool copyTrading = false;
  bool connecting = false;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final r = Random();
    apiKey =
        List.generate(32, (_) => chars[r.nextInt(chars.length)]).join();
  }

  Future<void> toggleCopy(bool v) async {
    setState(() {
      copyTrading = v;
      failed = false;
    });
    if (!v) return;
    setState(() => connecting = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      connecting = false;
      failed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginPage())),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(widget.email),
              subtitle: Text('${widget.broker} • ${widget.mode}'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('API',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  SelectableText(apiKey,
                      style: const TextStyle(
                          fontFamily: 'monospace', fontSize: 15)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Copy Trading',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    value: copyTrading,
                    onChanged: connecting ? null : toggleCopy,
                  ),
                  if (connecting)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: LinearProgressIndicator(),
                    ),
                  if (failed) ...[
                    const SizedBox(height: 8),
                    const Text('Could not connect',
                        style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                    const SizedBox(height: 4),
                    const Text(
                      "Cannot connect because this API doesn't have the capacity to support it.",
                      style: TextStyle(color: Colors.black87),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
