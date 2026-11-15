import 'package:flutter/material.dart';

import '../models/models.dart';

/// Categorie ASMR. L'ordine è quello mostrato nella griglia.
/// Nomi e descrizioni tradotti: lib/l10n/app_*.arb (chiavi cat*).
const List<AsmrCategory> asmrCategorie = [
  AsmrCategory(
    id: 'bianco',
    icona: Icons.graphic_eq,
    colori: [Color(0xFF2C2F3A), Color(0xFF6B7080)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'barber',
    icona: Icons.content_cut,
    colori: [Color(0xFF3A2A4D), Color(0xFF7A4E8C)],
  ),
  AsmrCategory(
    id: 'giappone',
    icona: Icons.spa,
    colori: [Color(0xFF3A1F2E), Color(0xFF8C4E5E)],
  ),
  AsmrCategory(
    id: 'casa',
    icona: Icons.cleaning_services,
    colori: [Color(0xFF1E3A4C), Color(0xFF3E7C93)],
  ),
  AsmrCategory(
    id: 'scarpe',
    icona: Icons.brush,
    colori: [Color(0xFF4A2E1E), Color(0xFF9A6B45)],
  ),
  AsmrCategory(
    id: 'fuoco',
    icona: Icons.local_fire_department,
    colori: [Color(0xFF4A1E12), Color(0xFFC2531F)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'pioggia',
    icona: Icons.water_drop,
    colori: [Color(0xFF12283A), Color(0xFF3B6E8F)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'temporale',
    icona: Icons.thunderstorm,
    colori: [Color(0xFF141A2E), Color(0xFF3F4C8A)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'onde',
    icona: Icons.waves,
    colori: [Color(0xFF0A2A3A), Color(0xFF1F7A8C)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'foresta',
    icona: Icons.forest,
    colori: [Color(0xFF0F2E1F), Color(0xFF3D7A4E)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'sussurri',
    icona: Icons.record_voice_over,
    colori: [Color(0xFF2E1F3A), Color(0xFF7A4E7C)],
  ),
  AsmrCategory(
    id: 'tastiera',
    icona: Icons.keyboard,
    colori: [Color(0xFF1F2A2E), Color(0xFF4E7A7C)],
  ),
  AsmrCategory(
    id: 'grilli',
    icona: Icons.nightlight_round,
    colori: [Color(0xFF14261E), Color(0xFF3E6A4A)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'treno',
    icona: Icons.train,
    colori: [Color(0xFF22262E), Color(0xFF5A6478)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'pagine',
    icona: Icons.menu_book,
    colori: [Color(0xFF3A2E1E), Color(0xFF8A6A3E)],
  ),
  AsmrCategory(
    id: 'gatto',
    icona: Icons.pets,
    colori: [Color(0xFF2E2A3A), Color(0xFF7A6A8C)],
    calmante: true,
  ),
  AsmrCategory(
    id: 'lofi',
    icona: Icons.radio,
    colori: [Color(0xFF2A1F3A), Color(0xFF8C4E7A)],
    calmante: true,
  ),
];

/// Categoria virtuale per i video aggiunti dall'utente.
const AsmrCategory categoriaMiei = AsmrCategory(
  id: 'miei',
  icona: Icons.playlist_add_check,
  colori: [Color(0xFF2A2A2A), Color(0xFF555555)],
);

/// Video YouTube incorporati (embed ufficiale, nessun download).
/// Tutti gli ID sono stati verificati come embeddabili tramite oEmbed.
const List<AsmrVideo> asmrVideos = [
  // Barber: solo forbici (i preferiti dell'autore in cima)
  AsmrVideo(
    id: 'kugOo5WllEk',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText(
      'Taglio uomo solo forbici, 3 ore',
      'Men\'s haircut with scissors only, 3 hours',
      more: {'es': 'Corte de caballero solo con tijeras, 3 horas', 'pt': 'Corte masculino só com tesoura, 3 horas', 'fr': 'Coupe homme aux ciseaux seuls, 3 heures'},
    ),
  ),
  AsmrVideo(
    id: 'se-qWTTad8I',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText('Taglio uomo, 3 ore', 'Men\'s haircut, 3 hours',
      more: {'es': 'Corte de caballero, 3 horas', 'pt': 'Corte masculino, 3 horas', 'fr': 'Coupe homme, 3 heures'},
    ),
  ),
  AsmrVideo(
    id: '00hKOxcuBb0',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText(
      'Forbici sfoltitrici, 1 ora',
      'Thinning scissors haircut, 1 hour',
      more: {'es': 'Tijeras de entresacar, 1 hora', 'pt': 'Tesoura de desbaste, 1 hora', 'fr': 'Ciseaux à effiler, 1 heure'},
    ),
  ),
  AsmrVideo(
    id: 'hKhGNzVRA28',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText(
      'Taglio a forbice "shingling", 1 ora',
      'Shingling scissors haircut, 1 hour',
      more: {'es': 'Corte a tijera "shingling", 1 hora', 'pt': 'Corte à tesoura «shingling», 1 hora', 'fr': 'Coupe aux ciseaux « shingling », 1 heure'},
    ),
  ),
  AsmrVideo(
    id: 'rGRNVy2ylKw',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText('Forbici + pioggia', 'Scissors haircut + rain sound',
      more: {'es': 'Tijeras + lluvia', 'pt': 'Tesoura + chuva', 'fr': 'Ciseaux + pluie'},
    ),
  ),
  AsmrVideo(
    id: 'cDaMksWkt3w',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText(
      'Taglio uomo di SWITCHSCISSORS',
      'SWITCHSCISSORS\' men\'s haircut',
      more: {'es': 'Corte de caballero de SWITCHSCISSORS', 'pt': 'Corte masculino do SWITCHSCISSORS', 'fr': 'Coupe homme par SWITCHSCISSORS'},
    ),
  ),
  AsmrVideo(
    id: 'WpAaK3ShK3w',
    categoriaId: 'barber',
    autore: 'SWITCHSCISSORS',
    titolo: LText('Taglio uomo, solo forbici', 'Men\'s haircut, scissors',
      more: {'es': 'Corte de caballero, solo tijeras', 'pt': 'Corte masculino, só com tesoura', 'fr': 'Coupe homme, ciseaux seuls'},
    ),
  ),
  AsmrVideo(
    id: 'yIBc4AbkN9w',
    categoriaId: 'barber',
    autore: 'CalmCuts',
    titolo: LText(
      'Solo forbici, 1 ora, no talking (parte 1)',
      'Scissors only, 1 hour, no talking (part 1)',
      more: {'es': 'Solo tijeras, 1 hora, sin hablar (parte 1)', 'pt': 'Só tesoura, 1 hora, sem falar (parte 1)', 'fr': 'Ciseaux seuls, 1 heure, sans parler (partie 1)'},
    ),
  ),
  AsmrVideo(
    id: 'xqoEALKAIG8',
    categoriaId: 'barber',
    autore: 'CalmCuts',
    titolo: LText(
      'Solo forbici, 1 ora, no talking (parte 2)',
      'Scissors only, 1 hour, no talking (part 2)',
      more: {'es': 'Solo tijeras, 1 hora, sin hablar (parte 2)', 'pt': 'Só tesoura, 1 hora, sem falar (parte 2)', 'fr': 'Ciseaux seuls, 1 heure, sans parler (partie 2)'},
    ),
  ),
  AsmrVideo(
    id: '8WGC7PvqZjg',
    categoriaId: 'barber',
    autore: 'CalmCuts',
    titolo: LText(
      'Textured crop, solo forbici, no talking',
      'Textured crop haircut, scissors only, no talking',
      more: {'es': 'Textured crop, solo tijeras, sin hablar', 'pt': 'Textured crop, só com tesoura, sem falar', 'fr': 'Textured crop, ciseaux seuls, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'M5P07dkqIUk',
    categoriaId: 'barber',
    autore: 'Hair Hood',
    titolo: LText(
      'Taglio a forbice rilassante, sonno immediato',
      'Relaxing scissor haircut, instant sleep',
      more: {'es': 'Corte a tijera relajante, sueño inmediato', 'pt': 'Corte à tesoura relaxante, sono imediato', 'fr': 'Coupe aux ciseaux relaxante, sommeil immédiat'},
    ),
  ),
  AsmrVideo(
    id: 'i5tFNI6_mSw',
    categoriaId: 'barber',
    autore: 'Tonyy Asmr',
    titolo: LText(
      'Forbici e suoni da barbiere in stereo, no talking',
      'Scissors & barbershop sounds in stereo, no talking',
      more: {'es': 'Tijeras y sonidos de barbería en estéreo, sin hablar', 'pt': 'Tesoura e sons de barbearia em estéreo, sem falar', 'fr': 'Ciseaux et sons de barbier en stéréo, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'S17mHuZQ968',
    categoriaId: 'barber',
    autore: 'ASMR Den',
    titolo: LText(
      '1 ora di suoni da barbiere, senza pubblicità in mezzo',
      '1 hour of barbershop sounds, no mid-roll ads',
      more: {'es': '1 hora de sonidos de barbería, sin anuncios en medio', 'pt': '1 hora de sons de barbearia, sem anúncios no meio', 'fr': '1 heure de sons de barbier, sans publicité au milieu'},
    ),
  ),
  // Barbiere giapponese
  AsmrVideo(
    id: 'PVWrdXzJBqg',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'La vecchia scuola del barbiere tradizionale giapponese',
      'How old-school barbering is meant to be done, traditional Japan',
      more: {'es': 'La vieja escuela de la barbería tradicional japonesa', 'pt': 'A velha escola da barbearia tradicional japonesa', 'fr': 'La vieille école du barbier traditionnel japonais'},
    ),
  ),
  AsmrVideo(
    id: 'HJ_A6cBKCjo',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Vecchia scuola con le forbici: taglio classico e rasoio',
      'Old-school barbering with scissors: classic haircut & straight razor',
      more: {'es': 'Vieja escuela con tijeras: corte clásico y navaja', 'pt': 'Velha escola com a tesoura: corte clássico e navalha', 'fr': 'Vieille école aux ciseaux : coupe classique et rasoir'},
    ),
  ),
  AsmrVideo(
    id: 'HWpkXVmsJrM',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Solo forbici dal barbiere tradizionale giapponese',
      'Scissors-only haircut by a traditional Japanese barber',
      more: {'es': 'Solo tijeras en la barbería tradicional japonesa', 'pt': 'Só tesoura na barbearia tradicional japonesa', 'fr': 'Ciseaux seuls chez le barbier traditionnel japonais'},
    ),
  ),
  AsmrVideo(
    id: 'px8wwnOJPSI',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Taglio e rasatura in una bottega su misura a Tokyo, no talking',
      'Haircut & shave at a bespoke barber in Tokyo, no talking',
      more: {'es': 'Corte y afeitado en un taller a medida de Tokio, sin hablar', 'pt': 'Corte e barba numa alfaiataria em Tóquio, sem falar', 'fr': 'Coupe et rasage dans un atelier sur mesure à Tokyo, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'bvvTIsoviQI',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Barbiera giapponese: taglio, barba e massaggio a Tokyo',
      'Japanese female barber: haircut, shave & massage in Tokyo',
      more: {'es': 'Barbera japonesa: corte, barba y masaje en Tokio', 'pt': 'Barbeira japonesa: corte, barba e massagem em Tóquio', 'fr': 'Barbière japonaise : coupe, barbe et massage à Tokyo'},
    ),
  ),
  AsmrVideo(
    id: 'S-BSLjv50wc',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Barbiere veterano: taglio, shampoo e massaggio',
      'Veteran barber: traditional haircut, shampoo & massage',
      more: {'es': 'Barbero veterano: corte, lavado y masaje', 'pt': 'Barbeiro veterano: corte, xampu e massagem', 'fr': 'Barbier vétéran : coupe, shampoing et massage'},
    ),
  ),
  AsmrVideo(
    id: 'kWQzJ9htbpo',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Servizio completo: taglio, shampoo, rasatura e massaggio',
      'Full service: haircut, shampoo, shave & massage',
      more: {'es': 'Servicio completo: corte, lavado, afeitado y masaje', 'pt': 'Serviço completo: corte, xampu, barba e massagem', 'fr': 'Service complet : coupe, shampoing, rasage et massage'},
    ),
  ),
  AsmrVideo(
    id: 'Rxl1-tisAls',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Ha fatto tutto: taglio, rasatura, massaggio',
      'He did everything: haircut, shave, massage',
      more: {'es': 'Lo hizo todo: corte, afeitado, masaje', 'pt': 'Ele fez tudo: corte, barba, massagem', 'fr': 'Il a tout fait : coupe, rasage, massage'},
    ),
  ),
  AsmrVideo(
    id: '3a5xFfX9O8w',
    categoriaId: 'giappone',
    autore: 'Yes Plz ASMR',
    titolo: LText(
      'Lei ha fatto tutto: servizio completo dal barbiere',
      'She did everything: full barbering service',
      more: {'es': 'Ella lo hizo todo: servicio completo en la barbería', 'pt': 'Ela fez tudo: serviço completo na barbearia', 'fr': 'Elle a tout fait : service complet chez le barbier'},
    ),
  ),
  AsmrVideo(
    id: 'fI5a3V1G4aQ',
    categoriaId: 'giappone',
    autore: 'Nomad Barber',
    titolo: LText(
      'Taglio e rasatura in una barberia giapponese di 105 anni',
      'Haircut & shave at a 105-year-old Japanese barbershop',
      more: {'es': 'Corte y afeitado en una barbería japonesa de 105 años', 'pt': 'Corte e barba numa barbearia japonesa de 105 anos', 'fr': 'Coupe et rasage dans un salon japonais de 105 ans'},
    ),
  ),
  AsmrVideo(
    id: 'PLna-heet9Y',
    categoriaId: 'giappone',
    autore: 'Svetlana Yuminova',
    titolo: LText(
      'Rasatura tradizionale in POV: schiuma densa e rasoio',
      'Traditional shave POV: thick foam & sharp razor, no talking',
      more: {'es': 'Afeitado tradicional en POV: espuma densa y navaja', 'pt': 'Barba tradicional em POV: espuma densa e navalha', 'fr': 'Rasage traditionnel en POV : mousse épaisse et rasoir'},
    ),
  ),
  // Clean shoes: Angelo Shoe Shine
  AsmrVideo(
    id: 'RwDf-2Wuclw',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText('Restauro completo', 'Full restoration',
      more: {'es': 'Restauración completa', 'pt': 'Restauração completa', 'fr': 'Restauration complète'},
    ),
  ),
  AsmrVideo(
    id: 'fHOcD2HiYZA',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Restauro totale: da vecchie a nuove',
      'Total restoration: old to new',
      more: {'es': 'Restauración total: de viejas a nuevas', 'pt': 'Restauração total: de velhas a novas', 'fr': 'Restauration totale : du vieux au neuf'},
    ),
  ),
  AsmrVideo(
    id: 'y7x0teONz94',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Il restauro di stivali più soddisfacente',
      'The most satisfying boot restoration',
      more: {'es': 'La restauración de botas más satisfactoria', 'pt': 'A restauração de botas mais satisfatória', 'fr': 'La restauration de bottes la plus satisfaisante'},
    ),
  ),
  AsmrVideo(
    id: 'ytVrWKagDJQ',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Il miglior restauro di stivali',
      'The best boot restoration',
      more: {'es': 'La mejor restauración de botas', 'pt': 'A melhor restauração de botas', 'fr': 'La meilleure restauration de bottes'},
    ),
  ),
  AsmrVideo(
    id: 'iBpByL7neok',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Restauro di stivali, il migliore in assoluto',
      'The very best boot restoration',
      more: {'es': 'Restauración de botas, la mejor de todas', 'pt': 'Restauração de botas, a melhor de todas', 'fr': 'Restauration de bottes, la meilleure de toutes'},
    ),
  ),
  AsmrVideo(
    id: 'Y3rrclN8ybA',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Stivali distrutti, restaurati',
      'Destroyed boot restoration',
      more: {'es': 'Botas destrozadas, restauradas', 'pt': 'Botas destruídas, restauradas', 'fr': 'Bottes détruites, restaurées'},
    ),
  ),
  AsmrVideo(
    id: 'tugo7rkNUE8',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText('Un restauro incredibile', 'Unbelievable restoration',
      more: {'es': 'Una restauración increíble', 'pt': 'Uma restauração incrível', 'fr': 'Une restauration incroyable'},
    ),
  ),
  AsmrVideo(
    id: 'CgDR2j0gq1g',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText('Restauro di vecchi stivali', 'Old boot restoration',
      more: {'es': 'Restauración de botas viejas', 'pt': 'Restauração de botas velhas', 'fr': 'Restauration de vieilles bottes'},
    ),
  ),
  AsmrVideo(
    id: '3-MI3Zw0n9k',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Stivali vecchi e opachi, restaurati',
      'Old and dull boot restoration',
      more: {'es': 'Botas viejas y apagadas, restauradas', 'pt': 'Botas velhas e opacas, restauradas', 'fr': 'Bottes vieilles et ternes, restaurées'},
    ),
  ),
  AsmrVideo(
    id: '8Y7uHaU-nl8',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Restaurare stivali per rilassarsi',
      'Restoring your boots for relaxation',
      more: {'es': 'Restaurar botas para relajarse', 'pt': 'Restaurar botas para relaxar', 'fr': 'Restaurer des bottes pour se détendre'},
    ),
  ),
  AsmrVideo(
    id: 'IcB5Mdl3qTg',
    categoriaId: 'scarpe',
    autore: 'Angelo Shoe Shine',
    titolo: LText(
      'Stivali vecchi e secchi, restaurati',
      'Restoring old and dry boots',
      more: {'es': 'Botas viejas y resecas, restauradas', 'pt': 'Botas velhas e ressecadas, restauradas', 'fr': 'Bottes vieilles et sèches, restaurées'},
    ),
  ),
  // Barber
  AsmrVideo(
    id: 'vmlvi9DjOdg',
    categoriaId: 'barber',
    autore: 'Pandorixs ASMR',
    titolo: LText(
      'Barber Shop: taglio, barba e rasoio per dormire',
      'Barber shop: haircut, beard trim & razor shave for sleep',
      more: {'es': 'Barber Shop: corte, barba y navaja para dormir', 'pt': 'Barber Shop: corte, barba e navalha para dormir', 'fr': 'Barber Shop : coupe, barbe et rasoir pour dormir'},
    ),
  ),
  AsmrVideo(
    id: 'o65gyb_-rcc',
    categoriaId: 'barber',
    autore: 'Pandorixs ASMR',
    titolo: LText(
      'Barber shop: taglio e rasatura',
      'Barber shop cut and shave',
      more: {'es': 'Barber shop: corte y afeitado', 'pt': 'Barber shop: corte e barba', 'fr': 'Barber shop : coupe et rasage'},
    ),
  ),
  AsmrVideo(
    id: 'UrmhZiwdqjE',
    categoriaId: 'barber',
    autore: 'Bubs ASMR',
    titolo: LText(
      'Barber Shop 💈 taglio e rasatura (personal attention)',
      'Barber shop 💈 haircut & beard shave (personal attention)',
      more: {'es': 'Barber Shop 💈 corte y afeitado (personal attention)', 'pt': 'Barber Shop 💈 corte e barba (personal attention)', 'fr': 'Barber Shop 💈 coupe et rasage (personal attention)'},
    ),
  ),
  AsmrVideo(
    id: 'wTCIF6mVtsA',
    categoriaId: 'barber',
    autore: 'Bubs ASMR',
    titolo: LText(
      'Haircut & Shave 💈 roleplay rilassante',
      'Haircut & shave 💈 relaxing barbershop roleplay',
      more: {'es': 'Haircut & Shave 💈 roleplay relajante', 'pt': 'Haircut & Shave 💈 roleplay relaxante', 'fr': 'Haircut & Shave 💈 roleplay relaxant'},
    ),
  ),
  AsmrVideo(
    id: 'DJ6H1n0B_E0',
    categoriaId: 'barber',
    autore: 'Tingting ASMR',
    titolo: LText(
      'Dreamy Barber Shop: rasatura e taglio',
      'Dreamy barber shop: shave and haircut',
      more: {'es': 'Dreamy Barber Shop: afeitado y corte', 'pt': 'Dreamy Barber Shop: barba e corte', 'fr': 'Dreamy Barber Shop : rasage et coupe'},
    ),
  ),
  AsmrVideo(
    id: 'ge0PywZjSDo',
    categoriaId: 'barber',
    autore: 'ieva ASMR',
    titolo: LText(
      '3 ore di rasoio a mano libera e massaggio, no talking',
      '3h straight razor shave & scalp massage, no talking',
      more: {'es': '3 horas de navaja a mano alzada y masaje, sin hablar', 'pt': '3 horas de navalha livre e massagem, sem falar', 'fr': '3 heures de rasoir à main levée et massage, sans parler'},
    ),
  ),
  // Clean house
  AsmrVideo(
    id: '0InM0zoNTEg',
    categoriaId: 'casa',
    autore: 'Mandy Flores',
    titolo: LText(
      'Pulizie di casa super soddisfacenti, no talking',
      'Super satisfying house cleaning, no talking',
      more: {'es': 'Limpieza del hogar muy satisfactoria, sin hablar', 'pt': 'Faxina da casa super satisfatória, sem falar', 'fr': 'Ménage ultra satisfaisant, sans parler'},
    ),
  ),
  AsmrVideo(
    id: '1b5XXQia9_k',
    categoriaId: 'casa',
    autore: 'Coline Cleans',
    titolo: LText(
      'Cleaning Home no talking 🧹 clean with me',
      'Cleaning home no talking 🧹 clean with me',
      more: {'es': 'Cleaning Home sin hablar 🧹 clean with me', 'pt': 'Cleaning Home sem falar 🧹 clean with me', 'fr': 'Cleaning Home sans parler 🧹 clean with me'},
    ),
  ),
  AsmrVideo(
    id: '1D1KngJFU7g',
    categoriaId: 'casa',
    autore: 'Kriss Relax Home',
    titolo: LText(
      'Pulizia della stanza, routine silenziosa',
      'Relaxing room cleaning, quiet home routine',
      more: {'es': 'Limpieza de la habitación, rutina silenciosa', 'pt': 'Limpeza do quarto, rotina silenciosa', 'fr': 'Rangement de la chambre, routine silencieuse'},
    ),
  ),
  AsmrVideo(
    id: '7T-_8C4ssVU',
    categoriaId: 'casa',
    autore: 'Hattie Homemaking',
    titolo: LText(
      'Pulisco tutta la casa, time lapse rilassante',
      'Cleaning my whole house, relaxing time lapse',
      more: {'es': 'Limpio toda la casa, time lapse relajante', 'pt': 'Limpo a casa inteira, time lapse relaxante', 'fr': 'Je nettoie toute la maison, time lapse relaxant'},
    ),
  ),
  AsmrVideo(
    id: '7v7UlkQf5Uk',
    categoriaId: 'casa',
    autore: 'Classic ASMR',
    titolo: LText(
      'Pulizie e faccende di casa, no talking',
      'Cleaning and house chores, no talking',
      more: {'es': 'Limpieza y tareas del hogar, sin hablar', 'pt': 'Faxina e tarefas de casa, sem falar', 'fr': 'Ménage et tâches de la maison, sans parler'},
    ),
  ),
  AsmrVideo(
    id: '72iwbGUrEJ8',
    categoriaId: 'casa',
    autore: 'Classic ASMR',
    titolo: LText(
      'Spolverare e spazzare, lo-fi, no talking',
      'Dusting and sweeping, lo-fi, no talking',
      more: {'es': 'Quitar el polvo y barrer, lo-fi, sin hablar', 'pt': 'Tirar o pó e varrer, lo-fi, sem falar', 'fr': 'Dépoussiérer et balayer, lo-fi, sans parler'},
    ),
  ),
  // Clean shoes
  AsmrVideo(
    id: 'h94esGEn1Ow',
    categoriaId: 'scarpe',
    autore: 'Shoe Shine Street ASMR',
    titolo: LText(
      'Shoe Shine 😌 pulizia sneakers per dormire',
      'Shoe shine 😌 sneaker cleaning to fall asleep',
      more: {'es': 'Shoe Shine 😌 limpieza de zapatillas para dormir', 'pt': 'Shoe Shine 😌 limpeza de tênis para dormir', 'fr': 'Shoe Shine 😌 nettoyage de sneakers pour dormir'},
    ),
  ),
  AsmrVideo(
    id: 'iAlYg7kjAv0',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText(
      'Scarpe vecchie: pulizia e lucidatura a specchio',
      'Old shoes: cleaning and mirror shine',
      more: {'es': 'Zapatos viejos: limpieza y brillo espejo', 'pt': 'Sapatos velhos: limpeza e brilho espelhado', 'fr': 'Vieilles chaussures : nettoyage et glaçage miroir'},
    ),
  ),
  AsmrVideo(
    id: 'whO5PFcYVJE',
    categoriaId: 'scarpe',
    autore: 'Shoe Shine & Revival',
    titolo: LText(
      'Restauro scarpe: pulizia profonda e lucido',
      'Shoe restoration: deep cleaning & high gloss shine',
      more: {'es': 'Restauración de zapatos: limpieza profunda y brillo', 'pt': 'Restauração de sapatos: limpeza profunda e graxa', 'fr': 'Restauration de chaussures : nettoyage profond et cirage'},
    ),
  ),
  AsmrVideo(
    id: 'bcqWCe54Y7Y',
    categoriaId: 'scarpe',
    autore: 'Jason Dornstar',
    titolo: LText(
      'La lucidatura di scarpe più raffinata: picking, scraping, brushing',
      "World's finest shoe shine: picking, scraping, brushing",
      more: {'es': 'El lustrado de zapatos más fino: picking, scraping, brushing', 'pt': 'O engraxate mais refinado: picking, scraping, brushing', 'fr': 'Le cirage de chaussures le plus raffiné : picking, scraping, brushing'},
    ),
  ),
  AsmrVideo(
    id: 's_OeDGV6Wb4',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText(
      'Extreme shoe shine, suoni rilassanti',
      'Extreme shoe shine, relaxing sounds',
      more: {'es': 'Extreme shoe shine, sonidos relajantes', 'pt': 'Extreme shoe shine, sons relaxantes', 'fr': 'Extreme shoe shine, sons relaxants'},
    ),
  ),
  AsmrVideo(
    id: 'sZFIZwcH5cs',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText(
      'Mirror shine e pulizia dettagliata',
      'Ultimate mirror shine and detailed cleaning',
      more: {'es': 'Mirror shine y limpieza detallada', 'pt': 'Mirror shine e limpeza detalhada', 'fr': 'Glaçage miroir et nettoyage détaillé'},
    ),
  ),
  AsmrVideo(
    id: 'dKFp4Ylop1U',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText(
      'Lucidatura e restauro stivali in pelle',
      'Shoe shining & leather boot restoration',
      more: {'es': 'Lustrado y restauración de botas de piel', 'pt': 'Brilho e restauração de botas de couro', 'fr': 'Cirage et restauration de bottes en cuir'},
    ),
  ),
  // Rumore bianco
  AsmrVideo(
    id: 'XR3yzT4PTXs',
    categoriaId: 'bianco',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Rumore bianco per dormire, 10 ore, schermo nero',
      'White noise for sleeping, 10 hours, black screen',
      more: {'es': 'Ruido blanco para dormir, 10 horas, pantalla negra', 'pt': 'Ruído branco para dormir, 10 horas, tela preta', 'fr': 'Bruit blanc pour dormir, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'nMfPqeZjc2c',
    categoriaId: 'bianco',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'White noise, schermo nero: sonno, studio, focus',
      'White noise, black screen: sleep, study, focus',
      more: {'es': 'White noise, pantalla negra: sueño, estudio, concentración', 'pt': 'White noise, tela preta: sono, estudo, foco', 'fr': 'White noise, écran noir : sommeil, étude, concentration'},
    ),
  ),
  AsmrVideo(
    id: 'Og40mpl8VNc',
    categoriaId: 'bianco',
    autore: "Let's Find Out",
    titolo: LText(
      'Rumore bianco morbido, 10 ore, no ads',
      'Soft white noise, 10 hours, no ads',
      more: {'es': 'Ruido blanco suave, 10 horas, sin anuncios', 'pt': 'Ruído branco suave, 10 horas, sem anúncios', 'fr': 'Bruit blanc doux, 10 heures, sans pub'},
    ),
  ),
  AsmrVideo(
    id: '_v0L-WbuJoE',
    categoriaId: 'bianco',
    autore: 'SottoDreams',
    titolo: LText(
      'Brown noise profondo, 10 ore, schermo nero',
      'Deep brown noise, 10 hours, black screen',
      more: {'es': 'Brown noise profundo, 10 horas, pantalla negra', 'pt': 'Brown noise profundo, 10 horas, tela preta', 'fr': 'Brown noise profond, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'n3YSh6Z8qeY',
    categoriaId: 'bianco',
    autore: 'Cat Trumpet',
    titolo: LText(
      'Brown noise, 10 ore: relax e acufeni',
      'Brown noise, 10 hours: relaxation & tinnitus relief',
      more: {'es': 'Brown noise, 10 horas: relax y acúfenos', 'pt': 'Brown noise, 10 horas: relaxar e zumbido no ouvido', 'fr': 'Brown noise, 10 heures : détente et acouphènes'},
    ),
  ),
  AsmrVideo(
    id: 'E1bbH03JhKA',
    categoriaId: 'bianco',
    autore: 'NeuroscIQ',
    titolo: LText('10 ore di rumore bianco', '10 hours of white noise',
      more: {'es': '10 horas de ruido blanco', 'pt': '10 horas de ruído branco', 'fr': '10 heures de bruit blanc'},
    ),
  ),
  // Fuoco
  AsmrVideo(
    id: 'Hvtc9BWahMQ',
    categoriaId: 'fuoco',
    autore: 'Fireplace 4K',
    titolo: LText(
      'Camino 4K, 10 ore di fuoco che scoppietta',
      'Fireplace 4K, 10 hours of crackling fire',
      more: {'es': 'Chimenea 4K, 10 horas de fuego crepitando', 'pt': 'Lareira 4K, 10 horas de fogo crepitando', 'fr': 'Cheminée 4K, 10 heures de feu qui crépite'},
    ),
  ),
  AsmrVideo(
    id: '6VB4bgiB0yA',
    categoriaId: 'fuoco',
    autore: 'Fireplace 4K',
    titolo: LText(
      'Camino rilassante, ceppi che bruciano, 10 ore',
      'Relaxing fireplace, burning logs, 10 hours',
      more: {'es': 'Chimenea relajante, leños ardiendo, 10 horas', 'pt': 'Lareira relaxante, lenha queimando, 10 horas', 'fr': 'Cheminée relaxante, bûches qui brûlent, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'wp2GVCZgpPE',
    categoriaId: 'fuoco',
    autore: 'Relax with TV Backgrounds',
    titolo: LText(
      'Cozy fire crackling, 10 ore, senza musica',
      'Cozy fire crackling, 10 hours, no music',
      more: {'es': 'Cozy fire crackling, 10 horas, sin música', 'pt': 'Cozy fire crackling, 10 horas, sem música', 'fr': 'Cozy fire crackling, 10 heures, sans musique'},
    ),
  ),
  AsmrVideo(
    id: 'rWO4CVxOJcs',
    categoriaId: 'fuoco',
    autore: 'Juicy fire',
    titolo: LText(
      'Camino 4K, 10 ore per dormire e studiare',
      'Fireplace 4K, 10 hours for sleep & study',
      more: {'es': 'Chimenea 4K, 10 horas para dormir y estudiar', 'pt': 'Lareira 4K, 10 horas para dormir e estudar', 'fr': 'Cheminée 4K, 10 heures pour dormir et étudier'},
    ),
  ),
  AsmrVideo(
    id: 'EiwLa7pGy5Q',
    categoriaId: 'fuoco',
    autore: 'Zolaq Fireplace Ambience 4K',
    titolo: LText(
      'Camino in baita, 10 ore di scoppiettio',
      'Cozy cabin fireplace, 10 hours of crackling',
      more: {'es': 'Chimenea de cabaña, 10 horas de crepitar', 'pt': 'Lareira de cabana, 10 horas de crepitar', 'fr': 'Cheminée de chalet, 10 heures de crépitement'},
    ),
  ),
  // Pioggia
  AsmrVideo(
    id: 'c1XOgrBz6sU',
    categoriaId: 'pioggia',
    autore: 'The Relaxed Guy',
    titolo: LText(
      'Pioggia gentile sulla finestra, 10 ore, schermo nero',
      'Gentle rain on window, 10 hours, black screen',
      more: {'es': 'Lluvia suave en la ventana, 10 horas, pantalla negra', 'pt': 'Chuva leve na janela, 10 horas, tela preta', 'fr': 'Pluie douce sur la vitre, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'aqZnwSNrNK4',
    categoriaId: 'pioggia',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Pioggia sulla finestra, senza tuoni, 10 ore',
      'Rain on window, no thunder, 10 hours',
      more: {'es': 'Lluvia en la ventana, sin truenos, 10 horas', 'pt': 'Chuva na janela, sem trovões, 10 horas', 'fr': 'Pluie sur la vitre, sans tonnerre, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'p7Mbl-SqVEU',
    categoriaId: 'pioggia',
    autore: 'Nightfall Ambient',
    titolo: LText(
      'Rain on window, 10 ore di ambience per dormire',
      'Rain on window, 10 hours of sleep ambience',
      more: {'es': 'Rain on window, 10 horas de ambiente para dormir', 'pt': 'Rain on window, 10 horas de ambiência para dormir', 'fr': 'Rain on window, 10 heures d\'ambiance pour dormir'},
    ),
  ),
  AsmrVideo(
    id: 'blVKVI-AphI',
    categoriaId: 'pioggia',
    autore: 'Nature Soundzzz',
    titolo: LText(
      'Pioggia gentile, schermo nero dopo 5 minuti',
      'Gentle rain, black screen after 5 minutes',
      more: {'es': 'Lluvia suave, pantalla negra tras 5 minutos', 'pt': 'Chuva leve, tela preta depois de 5 minutos', 'fr': 'Pluie douce, écran noir après 5 minutes'},
    ),
  ),
  AsmrVideo(
    id: 'P3Wg0QKsb-M',
    categoriaId: 'pioggia',
    autore: 'smilemedia',
    titolo: LText(
      '🌧️ Pioggia sulla finestra, schermo scuro, 10 ore',
      '🌧️ Rain on window, dark screen, 10 hours',
      more: {'es': '🌧️ Lluvia en la ventana, pantalla oscura, 10 horas', 'pt': '🌧️ Chuva na janela, tela escura, 10 horas', 'fr': '🌧️ Pluie sur la vitre, écran sombre, 10 heures'},
    ),
  ),
  // Temporale
  AsmrVideo(
    id: '3RMqRC5fzd0',
    categoriaId: 'temporale',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Pioggia e tuoni per dormire, 10 ore',
      'Rain and thunder for sleeping, 10 hours',
      more: {'es': 'Lluvia y truenos para dormir, 10 horas', 'pt': 'Chuva e trovões para dormir, 10 horas', 'fr': 'Pluie et tonnerre pour dormir, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: '73RTs236cII',
    categoriaId: 'temporale',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Temporale nella foresta pluviale, 10 ore',
      'Rainforest thunderstorm, 10 hours',
      more: {'es': 'Tormenta en la selva tropical, 10 horas', 'pt': 'Temporal na floresta tropical, 10 horas', 'fr': 'Orage dans la forêt tropicale, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'ekXFslHOvZ8',
    categoriaId: 'temporale',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Pioggia e tuoni, 10 ore: sonno, studio, relax',
      'Rain & thunder, 10 hours: sleep, study, relax',
      more: {'es': 'Lluvia y truenos, 10 horas: sueño, estudio, relax', 'pt': 'Chuva e trovões, 10 horas: sono, estudo, relaxamento', 'fr': 'Pluie et tonnerre, 10 heures : sommeil, étude, détente'},
    ),
  ),
  AsmrVideo(
    id: 'BSmYxnvUDHw',
    categoriaId: 'temporale',
    autore: 'New Bliss',
    titolo: LText(
      'Pioggia e tuoni lontani, sonno profondo, 4K',
      'Rain and distant thunder, deep sleep, 4K',
      more: {'es': 'Lluvia y truenos lejanos, sueño profundo, 4K', 'pt': 'Chuva e trovões ao longe, sono profundo, 4K', 'fr': 'Pluie et tonnerre au loin, sommeil profond, 4K'},
    ),
  ),
  AsmrVideo(
    id: 'AIjwrIdtlRg',
    categoriaId: 'temporale',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Dormi con tuoni e pioggia, 10 ore',
      'Sleep to thunder & rain, 10 hours',
      more: {'es': 'Duerme con truenos y lluvia, 10 horas', 'pt': 'Durma com trovões e chuva, 10 horas', 'fr': 'Dormez avec le tonnerre et la pluie, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'nDq6TstdEi8',
    categoriaId: 'temporale',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Epic thunder & rain, 10 ore',
      'Epic thunder & rain, 10 hours',
      more: {'es': 'Epic thunder & rain, 10 horas', 'pt': 'Epic thunder & rain, 10 horas', 'fr': 'Epic thunder & rain, 10 heures'},
    ),
  ),
  // Onde
  AsmrVideo(
    id: 'SfqQNf-tkYM',
    categoriaId: 'onde',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Onde del mare per dormire, 10 ore',
      'Ocean waves for sleeping, 10 hours',
      more: {'es': 'Olas del mar para dormir, 10 horas', 'pt': 'Ondas do mar para dormir, 10 horas', 'fr': 'Vagues de la mer pour dormir, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'iEy9BXGs2R4',
    categoriaId: 'onde',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Onde di notte, sonno profondo, 10 ore',
      'Nighttime ocean waves, deep sleep, 10 hours',
      more: {'es': 'Olas de noche, sueño profundo, 10 horas', 'pt': 'Ondas à noite, sono profundo, 10 horas', 'fr': 'Vagues la nuit, sommeil profond, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'JekUNGo-RVk',
    categoriaId: 'onde',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Onde come rumore bianco, 10 ore',
      'Ocean waves as white noise, 10 hours',
      more: {'es': 'Olas como ruido blanco, 10 horas', 'pt': 'Ondas como ruído branco, 10 horas', 'fr': 'Vagues en guise de bruit blanc, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'uY7l_4unbnE',
    categoriaId: 'onde',
    autore: 'Christopher Lloyd Clarke',
    titolo: LText(
      'Onde sognanti, 10 ore di relax',
      'Dreamy ocean waves, 10 hours of relaxation',
      more: {'es': 'Olas de ensueño, 10 horas de relax', 'pt': 'Ondas dos sonhos, 10 horas de relaxamento', 'fr': 'Vagues de rêve, 10 heures de détente'},
    ),
  ),
  AsmrVideo(
    id: '5qBu4cgpdzk',
    categoriaId: 'onde',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Ocean waves sleep sounds, 10 ore',
      'Ocean waves sleep sounds, 10 hours',
      more: {'es': 'Ocean waves sleep sounds, 10 horas', 'pt': 'Ocean waves sleep sounds, 10 horas', 'fr': 'Ocean waves sleep sounds, 10 heures'},
    ),
  ),
  // Foresta
  AsmrVideo(
    id: 'bN6PNAN3ZCc',
    categoriaId: 'foresta',
    autore: 'TopRelaxMusic',
    titolo: LText(
      'Foresta in primavera, uccellini, 10 ore',
      'Spring forest, birds singing, 10 hours',
      more: {'es': 'Bosque en primavera, pájaros, 10 horas', 'pt': 'Floresta na primavera, passarinhos, 10 horas', 'fr': 'Forêt au printemps, oiseaux, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: '2cLQjwf4Y9g',
    categoriaId: 'foresta',
    autore: 'ZenScape',
    titolo: LText(
      'Foresta tranquilla con canto degli uccelli, 4K',
      'Peaceful forest with birdsong, 4K',
      more: {'es': 'Bosque tranquilo con canto de pájaros, 4K', 'pt': 'Floresta tranquila com canto dos pássaros, 4K', 'fr': 'Forêt tranquille avec chants d\'oiseaux, 4K'},
    ),
  ),
  AsmrVideo(
    id: '1N-ytsA_p8s',
    categoriaId: 'foresta',
    autore: 'Nature Forest Ambience',
    titolo: LText(
      'Ruscello, uccelli e grilli, 10 ore',
      'Forest stream, birds and crickets, 10 hours',
      more: {'es': 'Arroyo, pájaros y grillos, 10 horas', 'pt': 'Riacho, pássaros e grilos, 10 horas', 'fr': 'Ruisseau, oiseaux et grillons, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'GJpZ3ExYmWs',
    categoriaId: 'foresta',
    autore: 'Fobos Relax',
    titolo: LText(
      'Forest ambience 4K, uccelli e acqua, 10 ore',
      'Forest ambience 4K, birds and water, 10 hours',
      more: {'es': 'Forest ambience 4K, pájaros y agua, 10 horas', 'pt': 'Forest ambience 4K, pássaros e água, 10 horas', 'fr': 'Forest ambience 4K, oiseaux et eau, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'EHklxmBvzwc',
    categoriaId: 'foresta',
    autore: 'TheSilentWatcher',
    titolo: LText(
      'La foresta che canta, 10 ore in tempo reale',
      'The singing forest, 10 hours in real time',
      more: {'es': 'El bosque que canta, 10 horas en tiempo real', 'pt': 'A floresta que canta, 10 horas em tempo real', 'fr': 'La forêt qui chante, 10 heures en temps réel'},
    ),
  ),
  AsmrVideo(
    id: 'xuu1pBvCkz0',
    categoriaId: 'foresta',
    autore: 'Overtone Ambient',
    titolo: LText(
      'Suoni della foresta: uccelli, insetti, grilli',
      'Forest sounds: birds, insects, crickets',
      more: {'es': 'Sonidos del bosque: pájaros, insectos, grillos', 'pt': 'Sons da floresta: pássaros, insetos, grilos', 'fr': 'Sons de la forêt : oiseaux, insectes, grillons'},
    ),
  ),
  // Sussurri ITA
  AsmrVideo(
    id: 'VVNi37Snjcc',
    categoriaId: 'sussurri',
    autore: 'EL ASMR',
    titolo: LText(
      'Sussurri intensi per dormire 💤',
      'Intense Italian whispers for sleep 💤',
      more: {'es': 'Susurros intensos para dormir 💤', 'pt': 'Sussurros intensos para dormir 💤', 'fr': 'Chuchotements intenses pour dormir 💤'},
    ),
  ),
  AsmrVideo(
    id: '1xpEtlWUBCk',
    categoriaId: 'sussurri',
    autore: 'AppleTingles ASMR',
    titolo: LText(
      'Per quando hai davvero bisogno di dormire',
      'For when you really need to sleep (ITA)',
      more: {'es': 'Para cuando de verdad necesitas dormir', 'pt': 'Para quando você precisa mesmo dormir', 'fr': 'Pour quand vous avez vraiment besoin de dormir'},
    ),
  ),
  AsmrVideo(
    id: 'w8wcasN20lM',
    categoriaId: 'sussurri',
    autore: 'ari asmr',
    titolo: LText(
      'Chiacchiere notturne e sussurri per addormentarti',
      'Night-time chatter and whispers to fall asleep (ITA)',
      more: {'es': 'Charla nocturna y susurros para dormirte', 'pt': 'Conversas noturnas e sussurros para pegar no sono', 'fr': 'Bavardages nocturnes et chuchotements pour s\'endormir'},
    ),
  ),
  AsmrVideo(
    id: 'tn4fh0v8h6U',
    categoriaId: 'sussurri',
    autore: 'AppleTingles ASMR',
    titolo: LText(
      'Il video che ti farà dormire prima della fine',
      'The video that puts you to sleep before the end (ITA)',
      more: {'es': 'El vídeo que te dormirá antes de terminar', 'pt': 'O vídeo que vai fazer você dormir antes do fim', 'fr': 'La vidéo qui vous endormira avant la fin'},
    ),
  ),
  AsmrVideo(
    id: '5AVY41g_TfA',
    categoriaId: 'sussurri',
    autore: 'WelshASMR82_Italian',
    titolo: LText(
      'Sussurri lenti per dormire, lavorare o studiare',
      'Slow whispers to sleep, work or study (ITA)',
      more: {'es': 'Susurros lentos para dormir, trabajar o estudiar', 'pt': 'Sussurros lentos para dormir, trabalhar ou estudar', 'fr': 'Chuchotements lents pour dormir, travailler ou étudier'},
    ),
  ),
  AsmrVideo(
    id: 'BIIWByin6BI',
    categoriaId: 'sussurri',
    autore: 'AppleTingles ASMR',
    titolo: LText(
      'Per chi ha bisogno di dormire subito',
      'For those who need to sleep right now (ITA)',
      more: {'es': 'Para quien necesita dormir ya', 'pt': 'Para quem precisa dormir agora', 'fr': 'Pour qui a besoin de dormir tout de suite'},
    ),
  ),
  // Tastiera & tapping
  AsmrVideo(
    id: 'hO3gC7kEC3E',
    categoriaId: 'tastiera',
    autore: 'Ana Aster ASMR',
    titolo: LText(
      'Digitazione su 5 tastiere, no talking',
      'Typing on 5 keyboards, no talking',
      more: {'es': 'Tecleo en 5 teclados, sin hablar', 'pt': 'Digitação em 5 teclados, sem falar', 'fr': 'Frappe sur 5 claviers, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'jFRNUtEmUn0',
    categoriaId: 'tastiera',
    autore: 'Ana Aster ASMR',
    titolo: LText(
      '4 tastiere diverse per dormire, no talking',
      '4 different keyboards for sleep, no talking',
      more: {'es': '4 teclados distintos para dormir, sin hablar', 'pt': '4 teclados diferentes para dormir, sem falar', 'fr': '4 claviers différents pour dormir, sans parler'},
    ),
  ),
  AsmrVideo(
    id: '43Sw9MkTi_M',
    categoriaId: 'tastiera',
    autore: 'Aismr glow',
    titolo: LText(
      'Tastiera con ambience di foresta, no talking',
      'Keyboard typing with forest ambience, no talking',
      more: {'es': 'Teclado con ambiente de bosque, sin hablar', 'pt': 'Teclado com ambiência de floresta, sem falar', 'fr': 'Clavier avec ambiance de forêt, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'YXIS3_kg8IQ',
    categoriaId: 'tastiera',
    autore: 'Voxil',
    titolo: LText(
      'Tastiera meccanica per studiare, 20 min',
      'Mechanical keyboard for studying, 20 min',
      more: {'es': 'Teclado mecánico para estudiar, 20 min', 'pt': 'Teclado mecânico para estudar, 20 min', 'fr': 'Clavier mécanique pour étudier, 20 min'},
    ),
  ),
  AsmrVideo(
    id: 'Pa8FO9P-oLE',
    categoriaId: 'tastiera',
    autore: "Jojo's ASMR",
    titolo: LText(
      'Tastiere dal suono celestiale, no talking',
      'Keyboards that sound heavenly, no talking',
      more: {'es': 'Teclados de sonido celestial, sin hablar', 'pt': 'Teclados de som celestial, sem falar', 'fr': 'Claviers au son céleste, sans parler'},
    ),
  ),
  // Lo-fi
  AsmrVideo(
    id: 'jfKfPfyJRdk',
    categoriaId: 'lofi',
    autore: 'Lofi Girl',
    titolo: LText(
      'lofi hip hop radio 📚 beats to relax/study to',
      'lofi hip hop radio 📚 beats to relax/study to',
      more: {'es': 'lofi hip hop radio 📚 beats to relax/study to', 'pt': 'lofi hip hop radio 📚 beats to relax/study to', 'fr': 'lofi hip hop radio 📚 beats to relax/study to'},
    ),
  ),
  AsmrVideo(
    id: 'rUxyKA_-grg',
    categoriaId: 'lofi',
    autore: 'Lofi Girl',
    titolo: LText(
      'lofi hip hop radio 💤 beats to sleep/chill to',
      'lofi hip hop radio 💤 beats to sleep/chill to',
      more: {'es': 'lofi hip hop radio 💤 beats to sleep/chill to', 'pt': 'lofi hip hop radio 💤 beats to sleep/chill to', 'fr': 'lofi hip hop radio 💤 beats to sleep/chill to'},
    ),
  ),
  AsmrVideo(
    id: '4xDzrJKXOOY',
    categoriaId: 'lofi',
    autore: 'Lofi Girl',
    titolo: LText(
      'synthwave radio 🌌 beats to chill/game to',
      'synthwave radio 🌌 beats to chill/game to',
      more: {'es': 'synthwave radio 🌌 beats to chill/game to', 'pt': 'synthwave radio 🌌 beats to chill/game to', 'fr': 'synthwave radio 🌌 beats to chill/game to'},
    ),
  ),
  // Barber (2)
  AsmrVideo(
    id: 'd2Sz4h3xLq0',
    categoriaId: 'barber',
    autore: 'ASMR Treasury',
    titolo: LText(
      'Barbershop: veri suoni di tosatrice, no talking',
      'Barbershop: real clipper sounds, no talking',
      more: {'es': 'Barbershop: sonidos reales de maquinilla, sin hablar', 'pt': 'Barbershop: sons reais de máquina, sem falar', 'fr': 'Barbershop : vrais sons de tondeuse, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'b1w75CSRc8M',
    categoriaId: 'barber',
    autore: 'Crisp Cuts ASMR',
    titolo: LText(
      'Taglio ultra rilassante: massaggio, forbici, rasoio',
      'Ultra-relaxing haircut: scalp massage, scissors, razor',
      more: {'es': 'Corte ultrarrelajante: masaje, tijeras, navaja', 'pt': 'Corte ultra relaxante: massagem, tesoura, navalha', 'fr': 'Coupe ultra relaxante : massage, ciseaux, rasoir'},
    ),
  ),
  AsmrVideo(
    id: 'BUJ_mwBUgy0',
    categoriaId: 'barber',
    autore: 'DoubleCut Twins ASMR',
    titolo: LText(
      'Taper haircut ✂️ veri suoni da barbiere, no talking',
      'Taper haircut ✂️ real barber sounds, no talking',
      more: {'es': 'Taper haircut ✂️ sonidos reales de barbería, sin hablar', 'pt': 'Taper haircut ✂️ sons reais de barbearia, sem falar', 'fr': 'Taper haircut ✂️ vrais sons de barbier, sans parler'},
    ),
  ),
  AsmrVideo(
    id: '-1DOOYKTsEo',
    categoriaId: 'barber',
    autore: 'HooligansASMR',
    titolo: LText(
      '💈 Taglio rilassante dal barbiere, no talking',
      '💈 Relaxing barber shop haircut, no talking',
      more: {'es': '💈 Corte relajante en la barbería, sin hablar', 'pt': '💈 Corte relaxante na barbearia, sem falar', 'fr': '💈 Coupe relaxante chez le barbier, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'kHfA6gzOeq0',
    categoriaId: 'barber',
    autore: 'Hermes ASMR',
    titolo: LText(
      'Barber ASMR no talking: tapping e taglio',
      'Barber ASMR no talking: tapping and cutting',
      more: {'es': 'Barber ASMR sin hablar: tapping y corte', 'pt': 'Barber ASMR sem falar: tapping e corte', 'fr': 'Barber ASMR sans parler : tapping et coupe'},
    ),
  ),
  AsmrVideo(
    id: 'sTR5J6w0TA0',
    categoriaId: 'barber',
    autore: 'ASMR Den',
    titolo: LText(
      '1 ora di suoni da barbiere, no talking, stereo',
      '1 hour of barbershop sounds, no talking, stereo',
      more: {'es': '1 hora de sonidos de barbería, sin hablar, estéreo', 'pt': '1 hora de sons de barbearia, sem falar, estéreo', 'fr': '1 heure de sons de barbier, sans parler, stéréo'},
    ),
  ),
  AsmrVideo(
    id: 'JEbhH8u_CYg',
    categoriaId: 'barber',
    autore: 'Alex Barber ASMR',
    titolo: LText(
      'Servizio completo: taglio, barba e lavaggio',
      'Full barber service: haircut, beard trim & hair wash',
      more: {'es': 'Servicio completo: corte, barba y lavado', 'pt': 'Serviço completo: corte, barba e lavagem', 'fr': 'Service complet : coupe, barbe et shampoing'},
    ),
  ),
  // Clean house (2)
  AsmrVideo(
    id: 'FSnoyOQJ4YE',
    categoriaId: 'casa',
    autore: "Rebecca's Beautiful ASMR Addiction",
    titolo: LText(
      'Extreme clean, no talking: spolverare, spruzzare, lucidare',
      'Extreme clean, no talking: wiping, dusting, polishing',
      more: {'es': 'Extreme clean, sin hablar: quitar polvo, pulverizar, lustrar', 'pt': 'Extreme clean, sem falar: tirar o pó, borrifar, lustrar', 'fr': 'Extreme clean, sans parler : dépoussiérer, vaporiser, faire briller'},
    ),
  ),
  AsmrVideo(
    id: 'I2Bmtu02VeI',
    categoriaId: 'casa',
    autore: 'Vacuuming and Cleaning Tips',
    titolo: LText(
      'Pulizia del bagno con tanti suoni di sapone',
      'Bathroom cleaning with lots of soapy sounds',
      more: {'es': 'Limpieza del baño con muchos sonidos de jabón', 'pt': 'Limpeza do banheiro com muitos sons de sabão', 'fr': 'Nettoyage de la salle de bain avec beaucoup de sons de savon'},
    ),
  ),
  AsmrVideo(
    id: 'X7ThJIA-Ffc',
    categoriaId: 'casa',
    autore: 'Vacuum Vibe',
    titolo: LText(
      'Battiscopa e legno: suoni di panno, no talking',
      'Baseboard & woodwork wiping sounds, no talking',
      more: {'es': 'Rodapiés y madera: sonidos de paño, sin hablar', 'pt': 'Rodapé e madeira: sons de pano, sem falar', 'fr': 'Plinthes et bois : sons de chiffon, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'RA8DHqSzMqA',
    categoriaId: 'casa',
    autore: "Rebecca's Beautiful ASMR Addiction",
    titolo: LText(
      'Spolverare e pulire: spray, panno, spazzola',
      'Dusting & cleaning: spray cans, wiping, brushing',
      more: {'es': 'Quitar el polvo y limpiar: espray, paño, cepillo', 'pt': 'Tirar o pó e limpar: spray, pano, escova', 'fr': 'Dépoussiérer et nettoyer : spray, chiffon, brosse'},
    ),
  ),
  // Clean shoes (2)
  AsmrVideo(
    id: 'ctw7h0xRZmU',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText('Pure shoe shine, no talking', 'Pure shoe shine, no talking',
      more: {'es': 'Pure shoe shine, sin hablar', 'pt': 'Pure shoe shine, sem falar', 'fr': 'Pure shoe shine, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'ZBqMqmx5MaY',
    categoriaId: 'scarpe',
    autore: 'Paul - The Guy From Vienna',
    titolo: LText(
      'Come pulire gli stivali, passo passo, no talking',
      'How to clean boots, step by step, no talking',
      more: {'es': 'Cómo limpiar las botas, paso a paso, sin hablar', 'pt': 'Como limpar botas, passo a passo, sem falar', 'fr': 'Comment nettoyer des bottes, pas à pas, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'fgGcY9QcH20',
    categoriaId: 'scarpe',
    autore: 'wiping stuff ASMR',
    titolo: LText(
      'Pulizia e lucidatura delle scarpe da lavoro',
      'Cleaning & polishing my work shoes',
      more: {'es': 'Limpieza y lustrado de los zapatos de trabajo', 'pt': 'Limpeza e brilho dos sapatos de trabalho', 'fr': 'Nettoyage et cirage de chaussures de travail'},
    ),
  ),
  AsmrVideo(
    id: 'cGgR7BADuQE',
    categoriaId: 'scarpe',
    autore: 'DDAKS Shoe shine ASMR',
    titolo: LText(
      'Stivali militari: 1 ora di pulizia e lucidatura',
      'Military boot shine: 1 hour of cleaning & polishing',
      more: {'es': 'Botas militares: 1 hora de limpieza y lustrado', 'pt': 'Botas militares: 1 hora de limpeza e brilho', 'fr': 'Bottes militaires : 1 heure de nettoyage et de cirage'},
    ),
  ),
  AsmrVideo(
    id: '0M6JL8SnHFA',
    categoriaId: 'scarpe',
    autore: 'TALIA SHINNE REVIVAL',
    titolo: LText(
      'Scarpe in pelle: puro restauro, no talking',
      'Leather shoe cleaning: pure restoration sounds',
      more: {'es': 'Zapatos de piel: pura restauración, sin hablar', 'pt': 'Sapatos de couro: pura restauração, sem falar', 'fr': 'Chaussures en cuir : pure restauration, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'MAhoi0c-ulg',
    categoriaId: 'scarpe',
    autore: 'TALIA SHINNE REVIVAL',
    titolo: LText(
      'Ti addormenterai prima che la scarpa sia pulita 😴',
      "You'll be asleep before this shoe is clean 😴",
      more: {'es': 'Te dormirás antes de que el zapato esté limpio 😴', 'pt': 'Você vai dormir antes de o sapato ficar limpo 😴', 'fr': 'Vous vous endormirez avant que la chaussure soit propre 😴'},
    ),
  ),
  AsmrVideo(
    id: 'vQFnFa7AU1Q',
    categoriaId: 'scarpe',
    autore: "Peter's ShoeRevive",
    titolo: LText(
      'Da sporche a specchio: restauro completo',
      'Dirty to mirror shine: full restoration',
      more: {'es': 'De sucios a espejo: restauración completa', 'pt': 'De sujos a espelhados: restauração completa', 'fr': 'De sales à miroir : restauration complète'},
    ),
  ),
  // Sussurri ITA (2)
  AsmrVideo(
    id: '3pw42RT9_yA',
    categoriaId: 'sussurri',
    autore: 'EL ASMR Ita',
    titolo: LText(
      'Per un sonno profondo 💤 sussurri, tongue clicking, tapping',
      'Deep sleep 💤 whispers, tongue clicking, tapping (ITA)',
      more: {'es': 'Para un sueño profundo 💤 susurros, tongue clicking, tapping', 'pt': 'Para um sono profundo 💤 sussurros, tongue clicking, tapping', 'fr': 'Pour un sommeil profond 💤 chuchotements, tongue clicking, tapping'},
    ),
  ),
  AsmrVideo(
    id: 'czRObEiv3uY',
    categoriaId: 'sussurri',
    autore: 'Ale ASMR Therapy',
    titolo: LText(
      'Sussurri e carezze sul viso per dormire subito',
      'Whispers and face touching to fall asleep fast (ITA)',
      more: {'es': 'Susurros y caricias en la cara para dormir enseguida', 'pt': 'Sussurros e carinho no rosto para dormir logo', 'fr': 'Chuchotements et caresses sur le visage pour dormir vite'},
    ),
  ),
  AsmrVideo(
    id: '3wmEChnF4dY',
    categoriaId: 'sussurri',
    autore: 'Carlotta ASMR',
    titolo: LText(
      'Sussurri intensi per te, 45 minuti di relax',
      'Intense whispers for you, 45 minutes of relaxation (ITA)',
      more: {'es': 'Susurros intensos para ti, 45 minutos de relax', 'pt': 'Sussurros intensos para você, 45 minutos de relaxamento', 'fr': 'Chuchotements intenses pour vous, 45 minutes de détente'},
    ),
  ),
  AsmrVideo(
    id: 'MXsyt1qHbag',
    categoriaId: 'sussurri',
    autore: 'EL ASMR',
    titolo: LText(
      '💖 Sussurri nelle tue orecchie + mic scratching',
      '💖 Whispers in your ears + mic scratching (ITA)',
      more: {'es': '💖 Susurros en tus oídos + mic scratching', 'pt': '💖 Sussurros nos seus ouvidos + mic scratching', 'fr': '💖 Chuchotements dans vos oreilles + mic scratching'},
    ),
  ),
  AsmrVideo(
    id: 'kkqccDx0KAc',
    categoriaId: 'sussurri',
    autore: 'Chiara ASMR',
    titolo: LText(
      "Un'ora e 14 trigger per farti dormire",
      'One hour and 14 triggers to make you sleep (ITA)',
      more: {'es': 'Una hora y 14 triggers para dormirte', 'pt': 'Uma hora e 14 gatilhos para fazer você dormir', 'fr': 'Une heure et 14 triggers pour vous endormir'},
    ),
  ),
  // Pagine di libri
  AsmrVideo(
    id: 'j-jdcJaRYcM',
    categoriaId: 'pagine',
    autore: 'TheASMRGirl',
    titolo: LText(
      'Sfogliare un libro, no talking',
      'Book page turning, no talking',
      more: {'es': 'Hojear un libro, sin hablar', 'pt': 'Folhear um livro, sem falar', 'fr': 'Feuilleter un livre, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 'YIumDOcSPT4',
    categoriaId: 'pagine',
    autore: 'Maxence Rodier ASMR',
    titolo: LText(
      'Pagine di libri antichi che scricchiolano 📖',
      'Crinkly old books page turning 📖',
      more: {'es': 'Páginas de libros antiguos que crujen 📖', 'pt': 'Páginas de livros antigos rangendo 📖', 'fr': 'Pages de vieux livres qui craquent 📖'},
    ),
  ),
  AsmrVideo(
    id: 'xthg-1Y4R3E',
    categoriaId: 'pagine',
    autore: 'TheASMRGirl',
    titolo: LText(
      'Sfogliare lentamente, no talking',
      'Slow book page turning, no talking',
      more: {'es': 'Hojear despacio, sin hablar', 'pt': 'Folhear devagar, sem falar', 'fr': 'Feuilleter lentement, sans parler'},
    ),
  ),
  AsmrVideo(
    id: 's2Z5rdu_2ME',
    categoriaId: 'pagine',
    autore: 'Just Paper ASMR',
    titolo: LText(
      'Pagine sottili: suoni di carta per dormire e studiare',
      'Thin page turning: paper sounds for sleep & study',
      more: {'es': 'Páginas finas: sonidos de papel para dormir y estudiar', 'pt': 'Páginas finas: sons de papel para dormir e estudar', 'fr': 'Pages fines : sons de papier pour dormir et étudier'},
    ),
  ),
  AsmrVideo(
    id: 'UgcqREaVFcg',
    categoriaId: 'pagine',
    autore: 'Mia Lasswell',
    titolo: LText(
      'Suoni di pagine girate, relax profondo',
      'Page turning sounds, deep relaxation',
      more: {'es': 'Sonidos de páginas pasando, relax profundo', 'pt': 'Sons de páginas viradas, relaxamento profundo', 'fr': 'Sons de pages tournées, détente profonde'},
    ),
  ),
  AsmrVideo(
    id: 'QE2ErXN3grA',
    categoriaId: 'pagine',
    autore: 'Maxence Rodier ASMR',
    titolo: LText(
      'Libri antichi in libreria, 1 ora',
      'Crinkly antique books in a bookshop, 1 hour',
      more: {'es': 'Libros antiguos en la librería, 1 hora', 'pt': 'Livros antigos na livraria, 1 hora', 'fr': 'Vieux livres en librairie, 1 heure'},
    ),
  ),
  AsmrVideo(
    id: 'A2MVpzcIPJo',
    categoriaId: 'pagine',
    autore: 'TheASMRGirl',
    titolo: LText(
      'Sfogliare accanto al fuoco, no talking',
      'Page turning next to fire, no talking',
      more: {'es': 'Hojear junto al fuego, sin hablar', 'pt': 'Folhear ao lado do fogo, sem falar', 'fr': 'Feuilleter près du feu, sans parler'},
    ),
  ),
  // Fusa di gatto
  AsmrVideo(
    id: 'HRxp-IWVu7Y',
    categoriaId: 'gatto',
    autore: 'TMSOFT',
    titolo: LText(
      'Fusa di gatto, 10 ore, schermo nero',
      'Cat purring, 10 hours, black screen',
      more: {'es': 'Ronroneo de gato, 10 horas, pantalla negra', 'pt': 'Ronronar de gato, 10 horas, tela preta', 'fr': 'Ronronnement de chat, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'cqlPHCc7xYo',
    categoriaId: 'gatto',
    autore: 'Calming Audio',
    titolo: LText('Fusa di gatto per 10 ore', 'Cat purring sound for 10 hours',
      more: {'es': 'Ronroneo de gato durante 10 horas', 'pt': 'Ronronar de gato por 10 horas', 'fr': 'Ronronnement de chat pendant 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'j4_3HJmXOFk',
    categoriaId: 'gatto',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Fusa 🐱 con rumore bianco, 10 ore',
      'Cat purring 🐱 with white noise, 10 hours',
      more: {'es': 'Ronroneo 🐱 con ruido blanco, 10 horas', 'pt': 'Ronronar 🐱 com ruído branco, 10 horas', 'fr': 'Ronronnement 🐱 avec bruit blanc, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'gL6zxsQMC5A',
    categoriaId: 'gatto',
    autore: 'Moonlight Aura Vibes',
    titolo: LText(
      'Fusa, 10 ore, schermo nero',
      'Cat purring, 10 hours, black screen',
      more: {'es': 'Ronroneo, 10 horas, pantalla negra', 'pt': 'Ronronar, 10 horas, tela preta', 'fr': 'Ronronnement, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'DF_RF3q6tAU',
    categoriaId: 'gatto',
    autore: 'Soothing Sounds for Sleep',
    titolo: LText(
      'Fusa, 10 ore: relax, studio, calma',
      'Cat purring, 10 hours: relax, study, calm',
      more: {'es': 'Ronroneo, 10 horas: relax, estudio, calma', 'pt': 'Ronronar, 10 horas: relaxar, estudar, acalmar', 'fr': 'Ronronnement, 10 heures : détente, étude, calme'},
    ),
  ),
  AsmrVideo(
    id: 'EpqyaFrzYvI',
    categoriaId: 'gatto',
    autore: 'Relaxing Sounds',
    titolo: LText(
      'Gatto che fa le fusa, 10 ore, sonno profondo',
      'Purring cat, 10 hours, deep sleep',
      more: {'es': 'Gato ronroneando, 10 horas, sueño profundo', 'pt': 'Gato ronronando, 10 horas, sono profundo', 'fr': 'Chat qui ronronne, 10 heures, sommeil profond'},
    ),
  ),
  // Lo-fi (2)
  AsmrVideo(
    id: 'E2vONfzoyRI',
    categoriaId: 'lofi',
    autore: 'Lofi Girl',
    titolo: LText(
      'jazz lofi radio 🎷 beats to chill/study to',
      'jazz lofi radio 🎷 beats to chill/study to',
      more: {'es': 'jazz lofi radio 🎷 beats to chill/study to', 'pt': 'jazz lofi radio 🎷 beats to chill/study to', 'fr': 'jazz lofi radio 🎷 beats to chill/study to'},
    ),
  ),
  AsmrVideo(
    id: 'KsfdFd10358',
    categoriaId: 'lofi',
    autore: 'Jazzy Lofi Beats',
    titolo: LText(
      'Jazz lofi con pioggia, per concentrarsi',
      'Rainy jazz lofi for concentration & deep work',
      more: {'es': 'Jazz lofi con lluvia, para concentrarse', 'pt': 'Jazz lofi com chuva, para se concentrar', 'fr': 'Jazz lofi avec pluie, pour se concentrer'},
    ),
  ),
  AsmrVideo(
    id: 'e4wvocg8U2I',
    categoriaId: 'lofi',
    autore: 'The Japanese Town',
    titolo: LText(
      'Pioggia tranquilla 🌙 lofi per dormire, live',
      'Tranquil rain 🌙 lofi beats to sleep, live',
      more: {'es': 'Lluvia tranquila 🌙 lofi para dormir, en directo', 'pt': 'Chuva tranquila 🌙 lofi para dormir, ao vivo', 'fr': 'Pluie tranquille 🌙 lofi pour dormir, live'},
    ),
  ),
  AsmrVideo(
    id: 'asWn6GSVvKk',
    categoriaId: 'lofi',
    autore: 'The Japanese Town',
    titolo: LText(
      'Sussurri di pioggia 🌙 lofi hip hop, live',
      'Whispers of rain 🌙 lofi hip hop, live',
      more: {'es': 'Susurros de lluvia 🌙 lofi hip hop, en directo', 'pt': 'Sussurros de chuva 🌙 lofi hip hop, ao vivo', 'fr': 'Murmures de pluie 🌙 lofi hip hop, live'},
    ),
  ),
  AsmrVideo(
    id: '_Cnpoo8EMn8',
    categoriaId: 'lofi',
    autore: 'chill chill journal',
    titolo: LText(
      'Pioggia e jazz lofi per riposare',
      'Peaceful rain & lofi jazz to rest and sleep',
      more: {'es': 'Lluvia y jazz lofi para descansar', 'pt': 'Chuva e jazz lofi para descansar', 'fr': 'Pluie et jazz lofi pour se reposer'},
    ),
  ),
  AsmrVideo(
    id: 'YCiCeGp9MgA',
    categoriaId: 'lofi',
    autore: 'Groove Boom Hop',
    titolo: LText(
      'Jazz x hip hop soulful, radio 24/7',
      'Soulful jazz x hip hop, 24/7 radio',
      more: {'es': 'Jazz x hip hop soulful, radio 24/7', 'pt': 'Jazz x hip hop soulful, rádio 24/7', 'fr': 'Jazz x hip hop soulful, radio 24/7'},
    ),
  ),
  // Notte d'estate: grilli e fuoco da campo
  AsmrVideo(
    id: 'EUCzn76UFE0',
    categoriaId: 'grilli',
    autore: 'TMSOFT',
    titolo: LText(
      'Fuoco da campo e grilli, 10 ore, schermo nero',
      'Summer campfire and crickets, 10 hours, black screen',
      more: {'es': 'Fogata y grillos, 10 horas, pantalla negra', 'pt': 'Fogueira e grilos, 10 horas, tela preta', 'fr': 'Feu de camp et grillons, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'QMJYlmX1sNU',
    categoriaId: 'grilli',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Fuoco da campo con grilli',
      'Campfire sleep sounds with crickets chirping',
      more: {'es': 'Fogata con grillos', 'pt': 'Fogueira com grilos', 'fr': 'Feu de camp avec grillons'},
    ),
  ),
  AsmrVideo(
    id: '_RqfH05VcrQ',
    categoriaId: 'grilli',
    autore: 'Serene Sounds',
    titolo: LText(
      'Notte d\'estate: grilli, 10 ore',
      'Summer night sounds: crickets, 10 hours',
      more: {'es': 'Noche de verano: grillos, 10 horas', 'pt': 'Noite de verão: grilos, 10 horas', 'fr': 'Nuit d\'été : grillons, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'qUaF33IE3jw',
    categoriaId: 'grilli',
    autore: 'SleepySounds',
    titolo: LText(
      'Fuoco da campo e grilli, 10 ore',
      'Campfire and crickets, 10 hour sleep sound',
      more: {'es': 'Fogata y grillos, 10 horas', 'pt': 'Fogueira e grilos, 10 horas', 'fr': 'Feu de camp et grillons, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: '5-UWXylsgag',
    categoriaId: 'grilli',
    autore: 'TheSilentWatcher',
    titolo: LText(
      'Lucciole e grilli, 10 ore',
      'Fireflies & crickets, 10 hours',
      more: {'es': 'Luciérnagas y grillos, 10 horas', 'pt': 'Vaga-lumes e grilos, 10 horas', 'fr': 'Lucioles et grillons, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'L_awYF03B0Q',
    categoriaId: 'grilli',
    autore: 'FIREOS',
    titolo: LText(
      'Fuoco da campo 4K con grilli nel bosco',
      '4K campfire with gentle crickets, forest night',
      more: {'es': 'Fogata 4K con grillos en el bosque', 'pt': 'Fogueira 4K com grilos no bosque', 'fr': 'Feu de camp 4K avec grillons dans les bois'},
    ),
  ),
  AsmrVideo(
    id: 'nINkKPFTrG4',
    categoriaId: 'grilli',
    autore: 'KDeKay Sleep Sounds',
    titolo: LText(
      'Conversazioni di grilli, 10 ore binaurali',
      'Cricket conversations, 10 hours binaural',
      more: {'es': 'Conversaciones de grillos, 10 horas binaurales', 'pt': 'Conversas de grilos, 10 horas binaurais', 'fr': 'Conversations de grillons, 10 heures binaurales'},
    ),
  ),
  AsmrVideo(
    id: 'vR7rWIs4wbc',
    categoriaId: 'grilli',
    autore: 'Beautiful Relaxation',
    titolo: LText(
      'Fuoco che crepita e grilli nella foresta, live',
      'Crackling campfire & crickets in the forest, live',
      more: {'es': 'Fuego crepitando y grillos en el bosque, en directo', 'pt': 'Fogo crepitando e grilos na floresta, ao vivo', 'fr': 'Feu qui crépite et grillons dans la forêt, live'},
    ),
  ),
  // Viaggio in treno
  AsmrVideo(
    id: 'pqfQhPM8reU',
    categoriaId: 'treno',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Treno per dormire, rumore bianco, 10 ore',
      'Train sound for sleep, white noise, 10 hours',
      more: {'es': 'Tren para dormir, ruido blanco, 10 horas', 'pt': 'Trem para dormir, ruído branco, 10 horas', 'fr': 'Train pour dormir, bruit blanc, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'pyyJQD91qMU',
    categoriaId: 'treno',
    autore: 'Relaxing White Noise',
    titolo: LText(
      'Treno di lusso, 10 ore di viaggio',
      'Luxury train ride, 10 hours',
      more: {'es': 'Tren de lujo, 10 horas de viaje', 'pt': 'Trem de luxo, 10 horas de viagem', 'fr': 'Train de luxe, 10 heures de voyage'},
    ),
  ),
  AsmrVideo(
    id: 'XpgXGyiQvqc',
    categoriaId: 'treno',
    autore: 'Sleep Sounds Express',
    titolo: LText(
      'In treno di notte, 10 ore',
      'Riding a train at night, 10 hours',
      more: {'es': 'En tren de noche, 10 horas', 'pt': 'De trem à noite, 10 horas', 'fr': 'En train la nuit, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'o05TB15lVQY',
    categoriaId: 'treno',
    autore: 'AfterHours Music Studio',
    titolo: LText(
      'Treno, 10 ore, schermo nero',
      'Train sleep sounds, 10 hours, black screen',
      more: {'es': 'Tren, 10 horas, pantalla negra', 'pt': 'Trem, 10 horas, tela preta', 'fr': 'Train, 10 heures, écran noir'},
    ),
  ),
  AsmrVideo(
    id: 'KtPj5rLNbeY',
    categoriaId: 'treno',
    autore: 'CalmYourStress',
    titolo: LText(
      'Treno notturno, binari gentili, 10 ore',
      'Night train ride, gentle tracks, 10 hours',
      more: {'es': 'Tren nocturno, raíles suaves, 10 horas', 'pt': 'Trem noturno, trilhos suaves, 10 horas', 'fr': 'Train de nuit, rails doux, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'Hq7-lwQBJMU',
    categoriaId: 'treno',
    autore: 'Focus Flow',
    titolo: LText(
      'Ritmo dei binari e natura lontana, 10 ore',
      'Rhythmic railway sounds & distant nature, 10 hours',
      more: {'es': 'Ritmo de los raíles y naturaleza lejana, 10 horas', 'pt': 'Ritmo dos trilhos e natureza ao longe, 10 horas', 'fr': 'Rythme des rails et nature au loin, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'BELKTFzdjPU',
    categoriaId: 'treno',
    autore: 'Amtrak',
    titolo: LText(
      '10 ore a bordo di un Amtrak',
      '10-hour Amtrak train ambiance',
      more: {'es': '10 horas a bordo de un Amtrak', 'pt': '10 horas a bordo de um Amtrak', 'fr': '10 heures à bord d\'un Amtrak'},
    ),
  ),
  AsmrVideo(
    id: '0Ujw4Zq1D9o',
    categoriaId: 'treno',
    autore: 'Serene Soundscape',
    titolo: LText(
      'Pioggia sul treno notturno, 10 ore',
      'Rain on a cozy sleeper train, 10 hours',
      more: {'es': 'Lluvia sobre el tren nocturno, 10 horas', 'pt': 'Chuva no trem noturno, 10 horas', 'fr': 'Pluie sur le train de nuit, 10 heures'},
    ),
  ),
  AsmrVideo(
    id: 'UcC365Wf58s',
    categoriaId: 'treno',
    autore: 'Black & White Ambience',
    titolo: LText(
      'Treno e pioggia battente, 10 ore',
      'Heavy rain & train sounds, 10 hours',
      more: {'es': 'Tren y lluvia torrencial, 10 horas', 'pt': 'Trem e chuva forte, 10 horas', 'fr': 'Train et pluie battante, 10 heures'},
    ),
  ),
];

AsmrCategory categoriaById(String id) =>
    asmrCategorie.firstWhere((c) => c.id == id, orElse: () => categoriaMiei);

List<AsmrVideo> videoDiCategoria(String id) =>
    asmrVideos.where((v) => v.categoriaId == id).toList();
