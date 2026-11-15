import 'package:flutter/material.dart';

import '../models/models.dart';
import '../services/sound_mixer.dart';
import 'pacchetti_firme.dart';

/// I pacchetti che si possono aggiungere dopo l'installazione.
///
/// Non stanno nell'APK: chi non li vuole non li paga in megabyte, e l'app
/// resta leggera da scaricare. Dimensioni e impronte arrivano da
/// [firmePacchetti], che e' generato dai file veri.
///
/// I contenuti sono sintetizzati e disegnati qui (vedi tool/genera_suoni_oriente.py
/// e tool/genera_sfondi_oriente.py): nessun campione e nessuna foto di terzi.
const List<Pacchetto> pacchetti = [
  Pacchetto(
    id: 'oriente_suoni',
    tipo: TipoPacchetto.suoni,
    icona: Icons.self_improvement,
    nome: LText(
      "Suoni d'Oriente",
      'Sounds of the East',
      more: {
        'es': 'Sonidos de Oriente',
        'pt': 'Sons do Oriente',
        'fr': "Sons d'Orient",
      },
    ),
    descrizione: LText(
      'Campana tibetana, gong, flauto di bambù, acqua su pietra e canne nel '
          'vento. Entrano nel mixer, accanto a pioggia e fuoco.',
      'Singing bowl, gong, bamboo flute, water over stones and reeds in the '
          'wind. They join the mixer, next to rain and fire.',
      more: {
        'es': 'Cuenco tibetano, gong, flauta de bambú, agua sobre piedra y '
            'cañas al viento. Entran en el mezclador, junto a la lluvia y el fuego.',
        'pt': 'Tigela tibetana, gongo, flauta de bambu, água sobre pedra e '
            'canas ao vento. Entram no mixer, ao lado da chuva e do fogo.',
        'fr': 'Bol tibétain, gong, flûte de bambou, eau sur la pierre et roseaux '
            'dans le vent. Ils rejoignent la table de mixage, à côté de la pluie '
            'et du feu.',
      },
    ),
    voci: [
      VocePacchetto(
        id: 'campana',
        file: 'campana.m4a',
        icona: Icons.notifications_none,
        nome: LText(
          'Campana tibetana',
          'Singing bowl',
          more: {
            'es': 'Cuenco tibetano',
            'pt': 'Tigela tibetana',
            'fr': 'Bol tibétain',
          },
        ),
      ),
      VocePacchetto(
        id: 'gong',
        file: 'gong.m4a',
        icona: Icons.album,
        nome: LText(
          'Gong',
          'Gong',
          more: {'es': 'Gong', 'pt': 'Gongo', 'fr': 'Gong'},
        ),
      ),
      VocePacchetto(
        id: 'flauto',
        file: 'flauto.m4a',
        icona: Icons.music_note,
        nome: LText(
          'Flauto di bambù',
          'Bamboo flute',
          more: {
            'es': 'Flauta de bambú',
            'pt': 'Flauta de bambu',
            'fr': 'Flûte de bambou',
          },
        ),
      ),
      VocePacchetto(
        id: 'acqua',
        file: 'acqua.m4a',
        icona: Icons.water,
        nome: LText(
          'Acqua su pietra',
          'Water over stones',
          more: {
            'es': 'Agua sobre piedra',
            'pt': 'Água sobre pedra',
            'fr': 'Eau sur la pierre',
          },
        ),
      ),
      VocePacchetto(
        id: 'bambu',
        file: 'bambu.m4a',
        icona: Icons.park,
        nome: LText(
          'Canne di bambù',
          'Bamboo in the wind',
          more: {
            'es': 'Cañas de bambú',
            'pt': 'Canas de bambu',
            'fr': 'Bambous dans le vent',
          },
        ),
      ),
    ],
  ),
  Pacchetto(
    id: 'oriente_sfondi',
    tipo: TipoPacchetto.sfondi,
    icona: Icons.image_outlined,
    nome: LText(
      "Sfondi d'Oriente",
      'Scenes of the East',
      more: {
        'es': 'Fondos de Oriente',
        'pt': 'Cenários do Oriente',
        'fr': "Décors d'Orient",
      },
    ),
    descrizione: LText(
      'Cinque scene disegnate: il monte all\'alba, il torii sull\'acqua, il '
          'canneto, il giardino di pietra, le lanterne. Entrano fra le scene '
          'della respirazione.',
      'Five drawn scenes: the mountain at dawn, the torii on the water, the '
          'bamboo grove, the stone garden, the lanterns. They join the '
          'breathing scenes.',
      more: {
        'es': 'Cinco escenas dibujadas: el monte al amanecer, el torii sobre el '
            'agua, el bosque de bambú, el jardín de piedras, los faroles. Entran '
            'entre las escenas de la respiración.',
        'pt': 'Cinco cenários desenhados: o monte ao amanhecer, o torii sobre a '
            'água, o bambuzal, o jardim de pedras, as lanternas. Entram entre os '
            'cenários da respiração.',
        'fr': 'Cinq décors dessinés : le mont à l\'aube, le torii sur l\'eau, la '
            'bambouseraie, le jardin de pierres, les lanternes. Ils rejoignent '
            'les scènes de la respiration.',
      },
    ),
    voci: [
      VocePacchetto(
        id: 'fuji',
        file: 'scena_fuji.jpg',
        nome: LText(
          "Monte all'alba",
          'Mountain at dawn',
          more: {
            'es': 'Monte al amanecer',
            'pt': 'Monte ao amanhecer',
            'fr': "Mont à l'aube",
          },
        ),
      ),
      VocePacchetto(
        id: 'torii',
        file: 'scena_torii.jpg',
        nome: LText(
          "Torii sull'acqua",
          'Torii on the water',
          more: {
            'es': 'Torii sobre el agua',
            'pt': 'Torii sobre a água',
            'fr': "Torii sur l'eau",
          },
        ),
      ),
      VocePacchetto(
        id: 'bambu',
        file: 'scena_bambu.jpg',
        nome: LText(
          'Canneto di bambù',
          'Bamboo grove',
          more: {
            'es': 'Bosque de bambú',
            'pt': 'Bambuzal',
            'fr': 'Bambouseraie',
          },
        ),
      ),
      VocePacchetto(
        id: 'zen',
        file: 'scena_zen.jpg',
        nome: LText(
          'Giardino di pietra',
          'Stone garden',
          more: {
            'es': 'Jardín de piedras',
            'pt': 'Jardim de pedras',
            'fr': 'Jardin de pierres',
          },
        ),
      ),
      VocePacchetto(
        id: 'lanterne',
        file: 'scena_lanterne.jpg',
        nome: LText(
          'Lanterne nel buio',
          'Lanterns in the dark',
          more: {
            'es': 'Faroles en la oscuridad',
            'pt': 'Lanternas no escuro',
            'fr': 'Lanternes dans le noir',
          },
        ),
      ),
    ],
  ),
];

Pacchetto? pacchettoById(String id) {
  for (final p in pacchetti) {
    if (p.id == id) return p;
  }
  return null;
}

/// I suoni del mixer che arrivano dai pacchetti (installati o no).
const List<MixerSound> suoniDaiPacchetti = [
  MixerSound('campana', Icons.notifications_none, pacchetto: 'oriente_suoni'),
  MixerSound('gong', Icons.album, pacchetto: 'oriente_suoni'),
  MixerSound('flauto', Icons.music_note, pacchetto: 'oriente_suoni'),
  MixerSound('acqua', Icons.water, pacchetto: 'oriente_suoni'),
  MixerSound('bambu', Icons.park, pacchetto: 'oriente_suoni'),
];

/// Le scene che arrivano dai pacchetti. Hanno sempre un'immagine (per questo
/// `foto: true`): il gradiente sotto e' ripreso dai colori dell'immagine, cosi'
/// la scena resta coerente anche nei pochi istanti prima che il file sia letto.
const List<CalmSceneDef> sceneDaiPacchetti = [
  CalmSceneDef(
    id: 'foto_fuji',
    pacchetto: 'oriente_sfondi',
    foto: true,
    gradiente: [Color(0xFF1A1A3E), Color(0xFF945A70), Color(0xFFF8DABA)],
    blob: [Color(0xFFF2C08E), Color(0xFF7A5090), Color(0xFFE8A07E)],
    prompt: '',
  ),
  CalmSceneDef(
    id: 'foto_torii',
    pacchetto: 'oriente_sfondi',
    foto: true,
    gradiente: [Color(0xFF0E2036), Color(0xFFD6764A), Color(0xFF141C2C)],
    blob: [Color(0xFFECA466), Color(0xFF2E4A5C), Color(0xFF8A6A6A)],
    prompt: '',
  ),
  CalmSceneDef(
    id: 'foto_bambu',
    pacchetto: 'oriente_sfondi',
    foto: true,
    gradiente: [Color(0xFF142C20), Color(0xFF5C7C56), Color(0xFF96AA80)],
    blob: [Color(0xFFB4C89E), Color(0xFF36603E), Color(0xFFD6E2C2)],
    prompt: '',
  ),
  CalmSceneDef(
    id: 'foto_zen',
    pacchetto: 'oriente_sfondi',
    foto: true,
    gradiente: [Color(0xFFCEBE9E), Color(0xFFBEAC8C), Color(0xFFA08E72)],
    blob: [Color(0xFFE2D4B4), Color(0xFF8A7C62), Color(0xFF6E7C4C)],
    prompt: '',
  ),
  CalmSceneDef(
    id: 'foto_lanterne',
    pacchetto: 'oriente_sfondi',
    foto: true,
    gradiente: [Color(0xFF0A0E1C), Color(0xFF12182C), Color(0xFF1C1622)],
    blob: [Color(0xFFE25C3E), Color(0xFF2A2038), Color(0xFFFFC480)],
    prompt: '',
  ),
];

/// Quanto pesa un pacchetto, in byte. Zero se manca una firma: vuol dire che
/// i file non sono stati rigenerati, e meglio mostrare 0 che un numero finto.
int bytePacchetto(Pacchetto p) {
  var totale = 0;
  for (final v in p.voci) {
    totale += firmePacchetti['${p.id}/${v.file}']?.byte ?? 0;
  }
  return totale;
}

/// Nome tradotto di una voce di un pacchetto, o null se quell'id non e' di
/// nessun pacchetto.
String? nomeVocePacchetto(String id, TipoPacchetto tipo, String lang) {
  for (final p in pacchetti) {
    if (p.tipo != tipo) continue;
    for (final v in p.voci) {
      if (v.id == id) return v.nome.of(lang);
    }
  }
  return null;
}
