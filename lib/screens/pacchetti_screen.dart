import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config.dart';
import '../data/pacchetti.dart';
import '../l10n/l10n_ext.dart';
import '../models/models.dart';
import '../services/app_scope.dart';
import '../services/pacchetti.dart';
import '../theme.dart';
import '../widgets/breathing_box.dart';

/// «Suoni e sfondi»: i pacchetti che si scaricano dopo l'installazione.
class PacchettiScreen extends StatelessWidget {
  const PacchettiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final gestore = AppScope.of(context).pacchetti;
    return Scaffold(
      appBar: AppBar(title: Text(l.packsTitle)),
      body: ListenableBuilder(
        listenable: gestore,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 32),
          children: [
            Text(
              l.packsSubtitle,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 13.5,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            for (final p in pacchetti) ...[
              _CardPacchetto(pacchetto: p),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class _CardPacchetto extends StatelessWidget {
  const _CardPacchetto({required this.pacchetto});

  final Pacchetto pacchetto;

  String _mb(BuildContext context) {
    final mb = bytePacchetto(pacchetto) / 1024 / 1024;
    return context.l10n.packsSize(mb.toStringAsFixed(1));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.lang;
    final gestore = AppScope.of(context).pacchetti;
    final stato = gestore.stato(pacchetto.id);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.surface2,
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(pacchetto.icona, color: AppColors.accent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pacchetto.nome.of(lang),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _mb(context),
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (stato == StatoPacchetto.installato)
                const Icon(
                  Icons.check_circle,
                  color: AppColors.accent,
                  size: 20,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            pacchetto.descrizione.of(lang),
            style: const TextStyle(fontSize: 13.5, height: 1.45),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final v in pacchetto.voci)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.white.withValues(alpha: 0.05),
                  ),
                  child: Text(
                    v.nome.of(lang),
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.muted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            pacchetto.tipo == TipoPacchetto.suoni
                ? l.packsWhereSounds
                : l.packsWhereScenes,
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          _Azione(pacchetto: pacchetto, stato: stato),
        ],
      ),
    );
  }
}

class _Azione extends StatelessWidget {
  const _Azione({required this.pacchetto, required this.stato});

  final Pacchetto pacchetto;
  final StatoPacchetto stato;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final gestore = AppScope.of(context).pacchetti;

    switch (stato) {
      case StatoPacchetto.inCorso:
        final avanzamento = gestore.progresso(pacchetto.id);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                // Sempre determinata: una barra che gira all'infinito tiene
                // sveglia l'animazione e non dice niente di piu'.
                value: avanzamento,
                minHeight: 6,
                backgroundColor: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${l.packsDownloading}  ${(avanzamento * 100).round()}%',
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ],
        );

      case StatoPacchetto.installato:
        return Row(
          children: [
            Text(
              l.packsInstalled,
              style: const TextStyle(color: AppColors.accent, fontSize: 13),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _chiediERimuovi(context),
              icon: const Icon(Icons.delete_outline, size: 18),
              style: TextButton.styleFrom(foregroundColor: AppColors.muted),
              label: Text(l.packsRemove),
            ),
          ],
        );

      case StatoPacchetto.errore:
        final motivo = switch (gestore.errore(pacchetto.id)) {
          ErrorePacchetto.integrita => l.packsErrorCheck,
          ErrorePacchetto.disco => l.packsErrorDisk,
          _ => l.packsErrorNet,
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              motivo,
              style: const TextStyle(color: Color(0xFFE2857A), fontSize: 12.5),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => _scarica(context),
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(l.packsRetry),
            ),
          ],
        );

      case StatoPacchetto.assente:
        return FilledButton.icon(
          onPressed: () => _scarica(context),
          icon: const Icon(Icons.download, size: 18),
          label: Text(l.packsDownload),
        );
    }
  }

  Future<void> _scarica(BuildContext context) async {
    final gestore = AppScope.of(context).pacchetti;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l = context.l10n;
    final nome = pacchetto.nome.of(context.lang);

    final fatto = await gestore.scarica(pacchetto);
    if (!context.mounted || !fatto) return;

    // Prima il contenuto e' pronto e utilizzabile, POI si ringrazia. Se il
    // pannello comparisse prima somiglierebbe a un pedaggio, e non lo e':
    // il pacchetto e' gia' suo e non dipende da nessun contributo.
    messenger?.showSnackBar(SnackBar(content: Text(l.packsDone(nome))));
    await mostraGrazieSheet(context, pacchetto);
  }

  Future<void> _chiediERimuovi(BuildContext context) async {
    final l = context.l10n;
    final nome = pacchetto.nome.of(context.lang);
    final scope = AppScope.of(context);
    final conferma = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.packsRemoveTitle(nome)),
        content: Text(l.packsRemoveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.remove),
          ),
        ],
      ),
    );
    if (conferma != true) return;
    // I player vanno chiusi prima di cancellare i file: se no restano
    // aperti su un percorso che non esiste piu'.
    await scope.mixer.dimentica(pacchetto.voci.map((v) => v.id));
    await scope.pacchetti.elimina(pacchetto);
  }
}

/// Il ringraziamento dopo un'installazione riuscita.
///
/// Dice a chiare lettere che il pacchetto e' gia' suo: senza quella frase,
/// un pannello di donazioni che compare subito dopo un download si legge
/// come un pedaggio.
Future<void> mostraGrazieSheet(BuildContext context, Pacchetto pacchetto) {
  return showModalBottomSheet<void>(
    context: context,
    builder: (_) => _GrazieSheet(pacchetto: pacchetto),
  );
}

class _GrazieSheet extends StatelessWidget {
  const _GrazieSheet({required this.pacchetto});

  final Pacchetto pacchetto;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const BoxGlyph(size: 26),
                const SizedBox(width: 12),
                Text(
                  l.packsThanksTitle,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              l.packsThanksBody(pacchetto.nome.of(context.lang)),
              style: const TextStyle(fontSize: 14.5, height: 1.5),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () async {
                await launchUrl(
                  Uri.parse(kDonateUrl),
                  mode: LaunchMode.externalApplication,
                );
                if (context.mounted) Navigator.of(context).maybePop();
              },
              icon: const Icon(Icons.coffee),
              label: Text(l.buyMeCoffee),
            ),
            const SizedBox(height: 4),
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.muted,
                  textStyle: const TextStyle(fontSize: 13),
                ),
                child: Text(l.packsSkip),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
