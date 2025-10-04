import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ProviderScope(child: TokiApp()));
}

class TokiApp extends StatelessWidget {
  const TokiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = _router;
    final lightScheme = const ColorScheme.light(
      primary: Color(0xFF6C5CE7),
      secondary: Color(0xFF00D2D3),
      surface: Color(0xFFF7F8FA),
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Color(0xFF23262F),
    );
    final darkScheme = const ColorScheme.dark(
      primary: Color(0xFF6C5CE7),
      secondary: Color(0xFF00D2D3),
      surface: Color(0xFF0F1220),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Colors.white,
    );

    ThemeData baseFrom(ColorScheme s) => ThemeData(
          colorScheme: s,
          useMaterial3: true,
          textTheme: GoogleFonts.poppinsTextTheme(),
          appBarTheme: AppBarTheme(
            backgroundColor: s.surface,
            foregroundColor: s.onSurface,
            elevation: 0,
          ),
        );

    return MaterialApp.router(
      title: 'Toki',
      debugShowCheckedModeBanner: false,
      theme: baseFrom(lightScheme),
      darkTheme: baseFrom(darkScheme),
      routerConfig: router,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const _HomePage(),
      routes: [
        GoRoute(
          path: 'c/:id',
          name: 'chat',
          builder: (context, state) => _ChatPage(
            channelId: state.pathParameters['id']!,
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/signin',
      builder: (context, state) => const _SignInPage(),
    ),
  ],
);

class _HomePage extends StatefulWidget {
  const _HomePage({super.key});
  @override
  State<_HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<_HomePage> {
  final servers = const ['Tokians', 'Dev BR', 'Games', 'Estudos'];
  final channels = const ['geral', 'app', 'off-topic', 'suporte'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/branding/toki-logo-icon-dark.png', height: 28),
            const SizedBox(width: 8),
            const Text('Toki'),
          ],
        ),
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          final wide = c.maxWidth > 900;
          if (wide) {
            return Row(
              children: [
                _Sidebar(
                  width: 88,
                  title: 'Servidores',
                  items: servers,
                  onTap: (i) {},
                ),
                _Sidebar(
                  width: 220,
                  title: 'Canais',
                  items: channels,
                  onTap: (i) => context.go('/c/${channels[i]}'),
                ),
                const Expanded(
                  child: Center(
                    child: Text('Selecione um canal →'),
                  ),
                ),
              ],
            );
          }
          return ListView.builder(
            itemCount: channels.length,
            itemBuilder: (context, i) => ListTile(
              leading: const Icon(Icons.tag),
              title: Text('# ${channels[i]}'),
              onTap: () => context.go('/c/${channels[i]}'),
            ),
          );
        },
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final double width;
  final String title;
  final List<String> items;
  final void Function(int index) onTap;
  const _Sidebar({
    required this.width,
    required this.title,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: cs.surface,
        border: Border(
          right: BorderSide(color: cs.outlineVariant.withOpacity(0.3)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) => ListTile(
                dense: true,
                title: Text(items[i]),
                onTap: () => onTap(i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatPage extends ConsumerStatefulWidget {
  final String channelId;
  const _ChatPage({required this.channelId});
  @override
  ConsumerState<_ChatPage> createState() => _ChatPageState();
}

final messagesProvider = StateNotifierProvider<_MessagesController, List<_Msg>>(
  (ref) => _MessagesController([
    _Msg('system', 'Bem-vindo ao canal!', DateTime.now()),
  ]),
);

class _MessagesController extends StateNotifier<List<_Msg>> {
  _MessagesController(super.state);
  void send(String author, String content) {
    state = [
      ...state,
      _Msg(author, content, DateTime.now()),
    ];
  }
}

class _Msg {
  final String author;
  final String content;
  final DateTime ts;
  _Msg(this.author, this.content, this.ts);
}

class _ChatPageState extends ConsumerState<_ChatPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final messages = ref.watch(messagesProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('# ${widget.channelId}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, i) {
                final m = messages[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: cs.primary,
                        child: Text(
                          m.author.substring(0, 1).toUpperCase(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m.author,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 2),
                            Text(m.content),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        hintText: 'Escreva uma mensagem...',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onSubmitted: _submit,
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => _submit(controller.text),
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submit(String value) {
    final text = value.trim();
    if (text.isEmpty) return;
    ref.read(messagesProvider.notifier).send('você', text);
    controller.clear();
  }
}

class _SignInPage extends StatelessWidget {
  const _SignInPage();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar no Toki')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/branding/toki-logo-horizontal-dark.png', height: 64),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Continuar como convidado'),
            ),
          ],
        ),
      ),
    );
  }
}
