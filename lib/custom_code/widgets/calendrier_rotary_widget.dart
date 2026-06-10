// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// DO NOT REMOVE OR MODIFY THE CODE ABOVE

// =============================================================
//  CALENDRIER ROTARY CLUB PLOUBALAY
//  Version sans package intl — noms FR intégrés directement
//  À coller dans FlutterFlow > Custom Code > Custom Widget
// =============================================================

import 'package:table_calendar/table_calendar.dart';

// ─────────────────────────────────────────────
//  NOMS FRANÇAIS (sans intl)
// ─────────────────────────────────────────────
const List<String> _moisFR = [
  'Janvier',
  'Février',
  'Mars',
  'Avril',
  'Mai',
  'Juin',
  'Juillet',
  'Août',
  'Septembre',
  'Octobre',
  'Novembre',
  'Décembre'
];
const List<String> _moisFRlong = [
  '',
  'janvier',
  'février',
  'mars',
  'avril',
  'mai',
  'juin',
  'juillet',
  'août',
  'septembre',
  'octobre',
  'novembre',
  'décembre'
];
const List<String> _joursFR = [
  'Lundi',
  'Mardi',
  'Mercredi',
  'Jeudi',
  'Vendredi',
  'Samedi',
  'Dimanche'
];

// ─────────────────────────────────────────────
//  MODÈLE D'ÉVÉNEMENT
// ─────────────────────────────────────────────
class RotaryEvent {
  final String title;
  final String? location;
  final String? description;
  final String? time;
  final Color color;

  const RotaryEvent({
    required this.title,
    this.location,
    this.description,
    this.time,
    this.color = const Color(0xFF17458F),
  });
}

// ─────────────────────────────────────────────
//  ÉVÉNEMENTS — modifiez cette section !
// ─────────────────────────────────────────────
Map<DateTime, List<RotaryEvent>> _buildEvents() {
  final Map<DateTime, List<RotaryEvent>> events = {};
  final int year = DateTime.now().year;

  // Réunions mensuelles — 2e jeudi de chaque mois
  for (int month = 1; month <= 12; month++) {
    final date = _nthWeekday(
      year: year,
      month: month,
      weekday: DateTime.thursday,
      n: 2,
    );
    events[_norm(date)] = [
      const RotaryEvent(
        title: 'Réunion mensuelle du Club',
        location: "Restaurant La Côte d'Émeraude, Ploubalay",
        description: 'Réunion statutaire des membres. Repas et échanges.',
        time: '20h00',
        color: Color(0xFF17458F),
      ),
    ];
  }

  // ── Événements spéciaux ─────────────────────
  // Ajoutez vos événements ici de la même façon
  final extras = <DateTime, List<RotaryEvent>>{
    DateTime(2026, 2, 28): [
      const RotaryEvent(
        title: 'Soirée Théâtre – À la bière fraîche',
        location: 'Salle des fêtes Ploubalay',
        description: 'Venez découvrir cette pièce hilarante.',
        time: '20h30',
        color: Color(0xFF8B3FC8),
      ),
    ],
    DateTime(2026, 4, 26): [
      const RotaryEvent(
        title: 'Marche solidaire DEBRA',
        location: 'Salle des sports Ploubalay',
        description: "Collecte de fonds pour l'association DEBRA.",
        time: '9h00',
        color: Color(0xFF2E9B5F),
      ),
    ],
    // ── Ajoutez ici vos prochains événements ───
    // DateTime(2026, MM, JJ): [
    //   RotaryEvent(
    //     title: 'Titre de l\'événement',
    //     location: 'Lieu',
    //     description: 'Description courte.',
    //     time: 'HHhMM',
    //     color: Color(0xFF17458F),
    //   ),
    // ],
  };

  extras.forEach((date, evts) {
    final k = _norm(date);
    if (events.containsKey(k)) {
      events[k]!.addAll(evts);
    } else {
      events[k] = evts;
    }
  });

  return events;
}

// ─── Utilitaires ────────────────────────────
DateTime _norm(DateTime d) => DateTime.utc(d.year, d.month, d.day);

DateTime _nthWeekday({
  required int year,
  required int month,
  required int weekday,
  required int n,
}) {
  DateTime first = DateTime.utc(year, month, 1);
  int diff = (weekday - first.weekday + 7) % 7;
  return first.add(Duration(days: diff + (n - 1) * 7));
}

String _formatDate(DateTime d) {
  final dow = d.weekday - 1;
  return '${_joursFR[dow]} ${d.day} ${_moisFRlong[d.month]} ${d.year}';
}

/// ───────────────────────────────────────────── WIDGET PRINCIPAL — point
/// d'entrée FlutterFlow ─────────────────────────────────────────────
class CalendrierRotaryWidget extends StatefulWidget {
  const CalendrierRotaryWidget({super.key});

  @override
  State<CalendrierRotaryWidget> createState() => _CalendrierRotaryWidgetState();
}

class _CalendrierRotaryWidgetState extends State<CalendrierRotaryWidget>
    with TickerProviderStateMixin {
  static const kBleu = Color(0xFF17458F);
  static const kOr = Color(0xFFF7A800);
  static const kFond = Color(0xFFF4F6FB);
  static const kCarte = Colors.white;

  late final Map<DateTime, List<RotaryEvent>> _events;
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  late AnimationController _panelCtrl;
  late Animation<double> _panelAnim;

  @override
  void initState() {
    super.initState();
    _events = _buildEvents();
    _focusedDay = DateTime.now();
    _selectedDay = _norm(DateTime.now());
    _panelCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _panelAnim = CurvedAnimation(
      parent: _panelCtrl,
      curve: Curves.easeOutCubic,
    );
    _panelCtrl.forward();
  }

  @override
  void dispose() {
    _panelCtrl.dispose();
    super.dispose();
  }

  List<RotaryEvent> _getEvents(DateTime day) => _events[_norm(day)] ?? [];

  void _onDaySelected(DateTime selected, DateTime focused) {
    setState(() {
      _selectedDay = _norm(selected);
      _focusedDay = focused;
    });
    _panelCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kFond,
      body: Column(
        children: [
          _buildHeader(context),
          _buildCalendar(),
          Expanded(
            child: FadeTransition(
              opacity: _panelAnim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.08),
                  end: Offset.zero,
                ).animate(_panelAnim),
                child: _buildEventPanel(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── En-tête bleu Rotary ───────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kBleu,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 16, 18),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.maybePop(context),
              ),
              const SizedBox(width: 4),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calendrier',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Rotary Club Ploubalay',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: kOr,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.calendar_month, color: Colors.white, size: 15),
                    SizedBox(width: 4),
                    Text(
                      '2026',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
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

  // ── Calendrier ───────────────────────────
  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      decoration: BoxDecoration(
        color: kCarte,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kBleu.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TableCalendar<RotaryEvent>(
        // Pas de locale — on surcharge les en-têtes manuellement
        firstDay: DateTime.utc(2024, 1, 1),
        lastDay: DateTime.utc(2028, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (d) => isSameDay(d, _selectedDay),
        eventLoader: _getEvents,
        onDaySelected: _onDaySelected,
        onPageChanged: (f) => setState(() => _focusedDay = f),
        startingDayOfWeek: StartingDayOfWeek.monday,
        calendarBuilders: CalendarBuilders(
          // En-tête du mois en français
          headerTitleBuilder: (context, day) => Center(
            child: Text(
              '${_moisFR[day.month - 1]} ${day.year}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: kBleu,
              ),
            ),
          ),
          // Noms des jours en français
          dowBuilder: (context, day) {
            const labels = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
            final idx = day.weekday - 1;
            return Center(
              child: Text(
                labels[idx],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: idx >= 5
                      ? kBleu.withOpacity(0.35)
                      : kBleu.withOpacity(0.55),
                ),
              ),
            );
          },
        ),
        calendarStyle: CalendarStyle(
          outsideDaysVisible: false,
          todayDecoration: BoxDecoration(
            color: kOr.withOpacity(0.22),
            shape: BoxShape.circle,
          ),
          todayTextStyle: const TextStyle(
            color: Color(0xFF8B6A00),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          selectedDecoration: const BoxDecoration(
            color: kBleu,
            shape: BoxShape.circle,
          ),
          selectedTextStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          markerDecoration: const BoxDecoration(
            color: kOr,
            shape: BoxShape.circle,
          ),
          markerSize: 6,
          markerMargin: const EdgeInsets.symmetric(horizontal: 1),
          weekendTextStyle:
              TextStyle(color: kBleu.withOpacity(0.4), fontSize: 13),
          defaultTextStyle:
              TextStyle(color: Colors.grey.shade800, fontSize: 13),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronIcon:
              const Icon(Icons.chevron_left, color: kBleu, size: 22),
          rightChevronIcon:
              const Icon(Icons.chevron_right, color: kBleu, size: 22),
        ),
      ),
    );
  }

  // ── Panneau événements du jour ────────────
  Widget _buildEventPanel() {
    final evts = _getEvents(_selectedDay);
    final isToday = _norm(DateTime.now()) == _selectedDay;
    final dateLabel = isToday
        ? "Aujourd'hui · ${_formatDate(_selectedDay)}"
        : _formatDate(_selectedDay);

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 2, 12, 12),
      decoration: BoxDecoration(
        color: kCarte,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: kBleu.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre du jour
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: kOr,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    dateLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: kBleu.withOpacity(0.7),
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: evts.isNotEmpty
                        ? kBleu.withOpacity(0.10)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    evts.isEmpty
                        ? 'Aucun événement'
                        : '${evts.length} événement${evts.length > 1 ? 's' : ''}',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: evts.isNotEmpty ? kBleu : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 0.5, indent: 16, endIndent: 16),

          // Liste
          Expanded(
            child: evts.isEmpty
                ? _buildEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: evts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, i) => _buildEventCard(evts[i]),
                  ),
          ),
        ],
      ),
    );
  }

  // ── Carte événement ──────────────────────
  Widget _buildEventCard(RotaryEvent ev) {
    return Container(
      decoration: BoxDecoration(
        color: ev.color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border(left: BorderSide(color: ev.color, width: 4)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (ev.time != null) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: ev.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    ev.time!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: ev.color,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  ev.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),
            ],
          ),
          if (ev.location != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 13, color: ev.color),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    ev.location!,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (ev.description != null) ...[
            const SizedBox(height: 5),
            Text(
              ev.description!,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade400,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── État vide ────────────────────────────
  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_available_outlined,
              size: 44, color: kBleu.withOpacity(0.18)),
          const SizedBox(height: 10),
          Text(
            'Pas d\'événement ce jour',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade400,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
