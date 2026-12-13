
import 'package:flutter/material.dart';

void main() => runApp(const MusicaApp());

const fundo = Color(0xFF090A0E);
const rosa = Color(0xFFF0A0BD);
const painel = Color(0xFF191A21);

class MusicaApp extends StatelessWidget {
  const MusicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Música.',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: fundo,
        colorScheme: const ColorScheme.dark(primary: rosa),
        useMaterial3: true,
      ),
      home: const Inicio(),
    );
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  int aba = 0;
  int musicaAtual = 0;
  bool tocando = false;

  final favoritas = <int>{0};

  final musicas = [
    ['Noite de Neon', 'Aurora'],
    ['Depois das 2', 'Luna Vale'],
    ['Céu de Vidro', 'NOVA'],
    ['Entre Nós', 'Maré'],
    ['Horizonte', 'Luna Vale'],
  ];

  final cores = [
    [const Color(0xFF8E416C), const Color(0xFF241B4D)],
    [const Color(0xFFCA7895), const Color(0xFF55334F)],
    [const Color(0xFF436D82), const Color(0xFF202B48)],
    [const Color(0xFFB17B55), const Color(0xFF59354D)],
    [const Color(0xFF695B9A), const Color(0xFF24213D)],
  ];

  void selecionarMusica(int i) {
    setState(() {
      musicaAtual = i;
      tocando = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final titulos = [
      'Início', 'Músicas', 'Vídeos', 'Biblioteca', 'Downloads'
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 15),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('M Ú S I C A .',
                            style: TextStyle(
                                color: rosa,
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('Sua música. Seu mundo.',
                            style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search_rounded),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.account_circle_outlined),
                  ),
                ],
              ),
            ),
            Expanded(child: conteudo()),
            if (aba != 2) miniPlayer(),
            NavigationBar(
              backgroundColor: fundo,
              indicatorColor: rosa.withOpacity(.13),
              selectedIndex: aba,
              onDestinationSelected: (i) => setState(() => aba = i),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Início'),
                NavigationDestination(
                    icon: Icon(Icons.music_note_outlined),
                    label: 'Músicas'),
                NavigationDestination(
                    icon: Icon(Icons.smart_display_outlined),
                    label: 'Vídeos'),
                NavigationDestination(
                    icon: Icon(Icons.library_music_outlined),
                    label: 'Biblioteca'),
                NavigationDestination(
                    icon: Icon(Icons.download_outlined),
                    label: 'Downloads'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget conteudo() {
    if (aba == 0) {
      return ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            height: 210,
            padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(27),
              gradient: const LinearGradient(
                colors: [Color(0xFF693A5B), Color(0xFF211C38)],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('DESCUBRA NOVOS SONS',
                    style: TextStyle(
                        color: Colors.white70,
                        letterSpacing: 2,
                        fontSize: 11)),
                SizedBox(height: 10),
                Text('Sua próxima\ntrilha sonora.',
                    style: TextStyle(
                        fontSize: 31,
                        fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          const SizedBox(height: 28),
          titulo('OUÇA AGORA'),
          const SizedBox(height: 15),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: musicas.length,
              itemBuilder: (context, i) => GestureDetector(
                onTap: () => selecionarMusica(i),
                child: Container(
                  width: 125,
                  margin: const EdgeInsets.only(right: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      capa(i, 112),
                      const SizedBox(height: 8),
                      Text(musicas[i][0],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      Text(musicas[i][1],
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          titulo('SUA BIBLIOTECA'),
          ListTile(
            leading: const Icon(Icons.favorite, color: rosa),
            title: const Text('Músicas favoritas'),
            subtitle: Text('${favoritas.length} músicas'),
            onTap: () => setState(() => aba = 3),
          ),
        ],
      );
    }

    if (aba == 1) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          titulo('TODAS AS MÚSICAS'),
          const SizedBox(height: 15),
          for (int i = 0; i < musicas.length; i++)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 5),
              leading: capa(i, 54),
              title: Text(musicas[i][0]),
              subtitle: Text(musicas[i][1]),
              trailing: IconButton(
                icon: Icon(
                  favoritas.contains(i)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: favoritas.contains(i) ? rosa : Colors.white54,
                ),
                onPressed: () => setState(() {
                  if (!favoritas.add(i)) favoritas.remove(i);
                }),
              ),
              onTap: () => selecionarMusica(i),
            ),
        ],
      );
    }

    if (aba == 2) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.smart_display_outlined, size: 65, color: rosa),
            SizedBox(height: 15),
            Text('Vídeos', style: TextStyle(fontSize: 25)),
            SizedBox(height: 8),
            Text('Integração com YouTube em desenvolvimento.',
                style: TextStyle(color: Colors.white54)),
          ],
        ),
      );
    }

    if (aba == 3) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          titulo('SUAS FAVORITAS'),
          const SizedBox(height: 15),
          for (final i in favoritas.toList()..sort())
            ListTile(
              leading: capa(i, 54),
              title: Text(musicas[i][0]),
              subtitle: Text(musicas[i][1]),
              onTap: () => selecionarMusica(i),
            ),
        ],
      );
    }

    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.download_for_offline_outlined,
              size: 65, color: rosa),
          SizedBox(height: 15),
          Text('Seus downloads',
              style: TextStyle(fontSize: 23)),
          SizedBox(height: 8),
          Text('Suas músicas offline aparecerão aqui.',
              style: TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }

  Widget titulo(String texto) => Text(
        texto,
        style: const TextStyle(
            color: Colors.white60,
            fontSize: 11,
            letterSpacing: 1.8,
            fontWeight: FontWeight.bold),
      );

  Widget capa(int i, double tamanho) => Container(
        width: tamanho,
        height: tamanho,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(17),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: cores[i],
          ),
        ),
        child: Icon(Icons.graphic_eq_rounded,
            size: tamanho * .43, color: Colors.white.withOpacity(.85)),
      );

  Widget miniPlayer() => GestureDetector(
        onTap: () => showModalBottomSheet(
          context: context,
          backgroundColor: painel,
          isScrollControlled: true,
          builder: (context) => Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 15),
                capa(musicaAtual, 230),
                const SizedBox(height: 25),
                Text(musicas[musicaAtual][0],
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
                Text(musicas[musicaAtual][1],
                    style: const TextStyle(color: Colors.white54)),
                const SizedBox(height: 25),
                const LinearProgressIndicator(
                    value: .3, color: rosa),
                const SizedBox(height: 20),
                IconButton(
                  iconSize: 65,
                  color: rosa,
                  onPressed: () => setState(() => tocando = !tocando),
                  icon: Icon(tocando
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill),
                ),
                const SizedBox(height: 25),
                const Text('Player demonstrativo — áudio real será integrado.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54)),
              ],
            ),
          ),
        ),
        child: Container(
          margin: const EdgeInsets.fromLTRB(13, 8, 13, 8),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: painel,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: Colors.white12),
          ),
          child: Row(
            children: [
              capa(musicaAtual, 45),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(musicas[musicaAtual][0],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold)),
                    Text(musicas[musicaAtual][1],
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 11)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => setState(() => tocando = !tocando),
                icon: Icon(
                  tocando ? Icons.pause : Icons.play_arrow,
                  color: rosa,
                ),
              ),
              IconButton(
                onPressed: () => setState(() {
                  musicaAtual = (musicaAtual + 1) % musicas.length;
                  tocando = true;
                }),
                icon: const Icon(Icons.skip_next),
              ),
            ],
          ),
        ),
      );
}
