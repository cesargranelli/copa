import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../authentication/data/user_repository.dart';
import '../data/palpite_repository.dart';
import '../data/rodada_repository.dart';

part 'palpite_page.g.dart';

/// Provider for the currently selected round ID
@riverpod
class SelectedRoundId extends _$SelectedRoundId {
  @override
  String build() => '1';

  void set(String value) => state = value;
}

/// Provider that watches hunches for the current user and selected round
@riverpod
Stream<List<Map<String, dynamic>>> hunches(Ref ref) {
  final user = ref.watch(authStateChangesProvider).value;
  if (user == null) return Stream.value([]);

  final userDataAsync = ref.watch(userStreamProvider(user.uid));
  final slug = userDataAsync.value?.slug ?? '';
  if (slug.isEmpty) return Stream.value([]);

  final roundId = ref.watch(selectedRoundIdProvider);
  return ref.watch(palpiteRepositoryProvider).watchHunches(slug, roundId);
}

class PalpitePage extends ConsumerStatefulWidget {
  const PalpitePage({super.key});

  @override
  ConsumerState<PalpitePage> createState() => _PalpitePageState();
}

class _PalpitePageState extends ConsumerState<PalpitePage> {
  String _selectedRound = 'Rodada 1';
  final Map<String, TextEditingController> _homeControllers = {};
  final Map<String, TextEditingController> _awayControllers = {};
  bool _isSaving = false;

  @override
  void dispose() {
    for (final c in _homeControllers.values) {
      c.dispose();
    }
    for (final c in _awayControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _roundNameToId(String name) {
    switch (name) {
      case 'Rodada 1':
        return '1';
      case 'Rodada 2':
        return '2';
      case 'Rodada 3':
        return '3';
      case 'Oitavas 1/8':
        return '4';
      case 'Quartas 1/4':
        return '5';
      case 'Semifinais':
        return '6';
      case 'Final':
        return '7';
      default:
        return '1';
    }
  }

  void _onRoundChanged(String? value) {
    if (value == null) return;
    setState(() {
      _selectedRound = value;
      _homeControllers.clear();
      _awayControllers.clear();
    });
    ref.read(selectedRoundIdProvider.notifier).set(_roundNameToId(value));
  }

  Future<void> _saveHunches(List<Map<String, dynamic>> matches) async {
    final user = ref.read(authStateChangesProvider).value;
    if (user == null) return;

    final userDataAsync = ref.read(userStreamProvider(user.uid));
    final slug = userDataAsync.value?.slug ?? '';
    if (slug.isEmpty) return;

    setState(() => _isSaving = true);

    final roundId = ref.read(selectedRoundIdProvider);
    final repo = ref.read(palpiteRepositoryProvider);

    try {
      for (final match in matches) {
        final docId =
            match['docId']?.toString() ?? match['id']?.toString() ?? '';
        final homeCtrl = _homeControllers[docId];
        final awayCtrl = _awayControllers[docId];

        if (homeCtrl != null &&
            awayCtrl != null &&
            homeCtrl.text.isNotEmpty &&
            awayCtrl.text.isNotEmpty) {
          await repo.saveHunch(
            slug: slug,
            roundId: roundId,
            docId: docId,
            homeScore: int.parse(homeCtrl.text),
            awayScore: int.parse(awayCtrl.text),
          );
        }
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Palpites salvos com sucesso!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erro ao salvar: $e')));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rodadasAsync = ref.watch(rodadasStreamProvider);
    final hunchesAsync = ref.watch(hunchesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Palpites')),
      body: Column(
        children: [
          // Round selector
          Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: rodadasAsync.when(
                data: (rodadas) => DropdownButton<String>(
                  value: _selectedRound,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: rodadas.map((r) {
                    return DropdownMenuItem<String>(
                      value: r.name,
                      child: Text(r.name),
                    );
                  }).toList(),
                  onChanged: _onRoundChanged,
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
                error: (e, _) => Text('Erro: $e'),
              ),
            ),
          ),
          // Matches list
          Expanded(
            child: hunchesAsync.when(
              data: (matches) {
                if (matches.isEmpty) {
                  return const Center(
                    child: Text('Nenhum palpite encontrado para esta rodada.'),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: matches.length + 1, // +1 for save button
                  itemBuilder: (context, index) {
                    if (index == matches.length) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: ElevatedButton(
                          onPressed: _isSaving
                              ? null
                              : () => _saveHunches(matches),
                          child: _isSaving
                              ? const CircularProgressIndicator()
                              : const Text('Gravar'),
                        ),
                      );
                    }

                    final match = matches[index];
                    final docId =
                        match['docId']?.toString() ??
                        match['id']?.toString() ??
                        index.toString();

                    _homeControllers.putIfAbsent(docId, () {
                      final ctrl = TextEditingController();
                      final val = match['homeScore'];
                      if (val != null) ctrl.text = val.toString();
                      return ctrl;
                    });
                    _awayControllers.putIfAbsent(docId, () {
                      final ctrl = TextEditingController();
                      final val = match['awayScore'];
                      if (val != null) ctrl.text = val.toString();
                      return ctrl;
                    });

                    final isSaved = match['saved'] == true;

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Text(
                              '${match['formatedStartDate'] ?? ''} ${match['startTime'] ?? ''}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                // Home team
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    children: [
                                      if ((match['homeLogo'] ?? '')
                                          .toString()
                                          .isNotEmpty)
                                        Image.network(
                                          match['homeLogo'],
                                          width: 40,
                                          height: 40,
                                          errorBuilder: (_, __, ___) =>
                                              const Icon(
                                                Icons.shield,
                                                size: 40,
                                              ),
                                        ),
                                      const SizedBox(height: 4),
                                      Text(
                                        match['homeTeam'] ?? '',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                // Home score input
                                SizedBox(
                                  width: 50,
                                  child: TextField(
                                    controller: _homeControllers[docId],
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(2),
                                    ],
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 4,
                                      ),
                                    ),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    'X',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                // Away score input
                                SizedBox(
                                  width: 50,
                                  child: TextField(
                                    controller: _awayControllers[docId],
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(2),
                                    ],
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 4,
                                      ),
                                    ),
                                  ),
                                ),
                                // Away team
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    children: [
                                      if ((match['awayLogo'] ?? '')
                                          .toString()
                                          .isNotEmpty)
                                        Image.network(
                                          match['awayLogo'],
                                          width: 40,
                                          height: 40,
                                          errorBuilder: (_, __, ___) =>
                                              const Icon(
                                                Icons.shield,
                                                size: 40,
                                              ),
                                        ),
                                      const SizedBox(height: 4),
                                      Text(
                                        match['awayTeam'] ?? '',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            if (isSaved)
                              const Padding(
                                padding: EdgeInsets.only(top: 4),
                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 20,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erro: $e')),
            ),
          ),
        ],
      ),
    );
  }
}
