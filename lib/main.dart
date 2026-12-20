import 'package:flutter/material.dart';
import 'data/integekanya_data.dart';

void main() {
  runApp(const IntegekanyaApp());
}

class IntegekanyaAlertReport {
  final String hazard;
  final String location;
  final String description;

  const IntegekanyaAlertReport({
    required this.hazard,
    required this.location,
    required this.description,
  });
}

class IntegekanyaApp extends StatefulWidget {
  const IntegekanyaApp({super.key});

  @override
  State<IntegekanyaApp> createState() => _IntegekanyaAppState();
}

class _IntegekanyaAppState extends State<IntegekanyaApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<IntegekanyaPrepItem> _prepItems = initialIntegekanyaPrep
      .map((p) => IntegekanyaPrepItem(
            id: p.id,
            labelFr: p.labelFr,
            labelRn: p.labelRn,
            checked: p.checked,
          ))
      .toList();
  final List<IntegekanyaAlertReport> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Integekanya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          primary: const Color(0xFF1565C0),
          secondary: const Color(0xFFD84315),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F6FA),
      ),
      home: !_entered
          ? IntegekanyaWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IntegekanyaMainShell(
              isKirundi: _isKirundi,
              prepItems: _prepItems,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onTogglePrep: (i) {
                setState(() {
                  _prepItems[i].checked = !_prepItems[i].checked;
                });
              },
              onAddReport: (hazard, location, description) {
                setState(() {
                  _reports.insert(
                    0,
                    IntegekanyaAlertReport(
                      hazard: hazard,
                      location: location,
                      description: description,
                    ),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IntegekanyaWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IntegekanyaWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'INTEGEKANYA',
                    style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Gutegura imbere y’ibiza, gukingira abanyagihugu, kurokora ubuzima. »'
                        : '« Anticiper les catastrophes, protéger les populations, sauver des vies. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Kugenzura ibiza, gutanga amakuru y’imbere y’igihe n’ugutegura umuryango.'
                        : 'Surveillance des zones à risque, signalements hors-ligne, préparation familiale et consignes de sécurité.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.shield_outlined),
                label: Text(
                  rn ? 'TANGURA INTEGEKANYA' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IntegekanyaMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<IntegekanyaPrepItem> prepItems;
  final List<IntegekanyaAlertReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onTogglePrep;
  final void Function(String hazard, String location, String description) onAddReport;
  final VoidCallback onBackHome;

  const IntegekanyaMainShell({
    super.key,
    required this.isKirundi,
    required this.prepItems,
    required this.reports,
    required this.onLanguageChanged,
    required this.onTogglePrep,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<IntegekanyaMainShell> createState() => _IntegekanyaMainShellState();
}

class _IntegekanyaMainShellState extends State<IntegekanyaMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IntegekanyaZonesScreen(isKirundi: rn),
      IntegekanyaReportScreen(
        isKirundi: rn,
        reports: widget.reports,
        onAddReport: widget.onAddReport,
      ),
      IntegekanyaPrepScreen(
        isKirundi: rn,
        prepItems: widget.prepItems,
        onTogglePrep: widget.onTogglePrep,
      ),
      IntegekanyaGuidesScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text('Integekanya', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined),
            selectedIcon: const Icon(Icons.warning_amber),
            label: rn ? 'Amakuru' : 'Zones',
          ),
          NavigationDestination(
            icon: const Icon(Icons.report_outlined),
            selectedIcon: const Icon(Icons.report),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.checklist_outlined),
            selectedIcon: const Icon(Icons.checklist),
            label: rn ? 'Umuryango' : 'Préparer',
          ),
          NavigationDestination(
            icon: const Icon(Icons.health_and_safety_outlined),
            selectedIcon: const Icon(Icons.health_and_safety),
            label: rn ? 'Impanuro' : 'Conseils',
          ),
        ],
      ),
    );
  }
}

class IntegekanyaZonesScreen extends StatelessWidget {
  final bool isKirundi;
  const IntegekanyaZonesScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFFFF3E0),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Amakuru yo kwimenyereza (hors-ligne). Mu gihe c’ikiza c’ukuri, kurikiza impanuro z’abategetsi.'
                  : 'Données démo hors-ligne. En cas de danger réel, suivez immédiatement les consignes officielles des autorités.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...integekanyaZones.map((z) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(z.zone, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                        ),
                        Chip(
                          label: Text(rn ? z.levelRn : z.levelFr, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rn ? z.riskRn : z.riskFr,
                      style: const TextStyle(color: Color(0xFFD84315), fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Text(rn ? z.adviceRn : z.adviceFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

class IntegekanyaReportScreen extends StatefulWidget {
  final bool isKirundi;
  final List<IntegekanyaAlertReport> reports;
  final void Function(String hazard, String location, String description) onAddReport;

  const IntegekanyaReportScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<IntegekanyaReportScreen> createState() => _IntegekanyaReportScreenState();
}

class _IntegekanyaReportScreenState extends State<IntegekanyaReportScreen> {
  int _selectedIdx = 0;
  final _locCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _locCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final hazard = integekanyaHazards[_selectedIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'MENYESHA IKIZA (HORS-LIGNE)' : 'SIGNALER UN DANGER (HORS-LIGNE)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _selectedIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            integekanyaHazards.length,
            (i) => DropdownMenuItem(
              value: i,
              child: Text('${integekanyaHazards[i].icon} ${rn ? integekanyaHazards[i].labelRn : integekanyaHazards[i].labelFr}'),
            ),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _selectedIdx = v);
          },
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFFFFEBEE),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn ? hazard.warningRn : hazard.warningFr,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFB71C1C), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Gatumba, Kajaga, Umusozi...)' : 'Localisation (Quartier / Colline)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Sigura ivyo wabonye' : 'Description de la situation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD84315),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'BIKA RAPORO' : 'ENREGISTRER LE SIGNALEMENT'),
          onPressed: () {
            final loc = _locCtrl.text.trim();
            final desc = _descCtrl.text.trim();
            if (desc.isEmpty) return;
            widget.onAddReport(
              rn ? hazard.labelRn : hazard.labelFr,
              loc.isEmpty ? (rn ? 'Ntitwamenyekanye' : 'Non précisée') : loc,
              desc,
            );
            _locCtrl.clear();
            _descCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  rn ? 'Raporo yabitswe (irindiriye interineti).' : 'Signalement enregistré localement (en attente de connexion).',
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        if (widget.reports.isNotEmpty)
          ...widget.reports.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.warning_amber, color: Color(0xFFD84315)),
                  title: Text(r.hazard, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text('📍 ${r.location}\n${r.description}'),
                  isThreeLine: true,
                ),
              )),
      ],
    );
  }
}

class IntegekanyaPrepScreen extends StatelessWidget {
  final bool isKirundi;
  final List<IntegekanyaPrepItem> prepItems;
  final ValueChanged<int> onTogglePrep;

  const IntegekanyaPrepScreen({
    super.key,
    required this.isKirundi,
    required this.prepItems,
    required this.onTogglePrep,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final doneCount = prepItems.where((p) => p.checked).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(
              '${rn ? 'Ibiteguwe' : 'Éléments prêts'} : $doneCount / ${prepItems.length}',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        ...List.generate(prepItems.length, (i) {
          final item = prepItems[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: item.checked,
              onChanged: (_) => onTogglePrep(i),
              title: Text(rn ? item.labelRn : item.labelFr, style: const TextStyle(fontSize: 14)),
            ),
          );
        }),
      ],
    );
  }
}

class IntegekanyaGuidesScreen extends StatelessWidget {
  final bool isKirundi;
  const IntegekanyaGuidesScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: integekanyaGuides.length,
      itemBuilder: (context, i) {
        final g = integekanyaGuides[i];
        final tips = rn ? g.tipsRn : g.tipsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: const Icon(Icons.health_and_safety, color: Color(0xFF1565C0)),
            title: Text(rn ? g.phaseRn : g.phaseFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: tips
                      .map((t) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $t', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
