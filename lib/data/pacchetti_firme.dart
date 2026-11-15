// GENERATO DA tool/genera_firme_pacchetti.py — non modificare a mano.
//
// Dimensione e impronta di ogni file scaricabile. L'app rifiuta un file
// che non corrisponde: un download interrotto a meta' non deve finire
// nella cartella dei pacchetti e sembrare installato.

/// Quanto pesa un file e che impronta deve avere.
class Firma {
  const Firma(this.byte, this.sha256);
  final int byte;
  final String sha256;
}

/// Chiave: `<pacchetto>/<file>`.
const Map<String, Firma> firmePacchetti = {
  'oriente_sfondi/scena_bambu.jpg': Firma(133582, '5fe6cd85f8ef566dc4182e0a6f394dfa8b4ad03be887e3cf873e1df17fb17241'),
  'oriente_sfondi/scena_fuji.jpg': Firma(85266, 'affcd0552dba34bad679413e368994034f3d4f6b4d603762a41a3d1b6c55311c'),
  'oriente_sfondi/scena_lanterne.jpg': Firma(88720, '700eb736b7cbf6901ab997f8644011d85c9df56133db70ac0ecce04d07eb92a8'),
  'oriente_sfondi/scena_torii.jpg': Firma(91143, '923026927bbb8b3ef4c921e567bca119457a87c9f36bc16111df5a8432c61364'),
  'oriente_sfondi/scena_zen.jpg': Firma(163144, '9961482573d1afed47315503f1e9dfcca623b206d9cee455b632498902ed3417'),
  'oriente_suoni/acqua.m4a': Firma(694548, '830293c281cf30bf171392e5cc0515308933f79d600d1c51495061f23b4c7a0c'),
  'oriente_suoni/bambu.m4a': Firma(701767, '68424fcde77c0a55a7eeb24bea6d0ca6cdcbc69d4a113ae8f191c8c6eb88e6a2'),
  'oriente_suoni/campana.m4a': Firma(523470, '5b33740339cf561bfdfd7066aab693061c8417f29fe69dc24545139d6cc73207'),
  'oriente_suoni/flauto.m4a': Firma(599350, 'af77088169ea7de1fc5c2bc38decfd6281eeddb027ea57d2fc256b2014e9f94c'),
  'oriente_suoni/gong.m4a': Firma(569004, '656ad6f9f6b2638f5259a6a28c2246e4081678766bcebdbc4c098a505ca26ac3'),
};
