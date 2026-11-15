#!/usr/bin/env python3
"""Genera gli sfondi del pacchetto «Oriente» in store/pacchetti/oriente_sfondi/.

    python3 tool/genera_sfondi_oriente.py

1080x1920 JPEG, disegnati qui: niente foto di terzi, niente licenze da
inseguire. Si disegna a 2x e si riduce: i bordi vengono lisci senza
antialiasing a mano. Seme fisso -> stessa immagine a ogni esecuzione.

Nota: in app l'immagine sta sopra il gradiente della scena con opacita' 0.85
e una velatura scura sopra, quindi sono volutamente morbidi e poco contrastati:
un'immagine «decisa» sotto quella velatura diventa fango.

Richiede numpy e Pillow.
"""
import numpy as np, os
from PIL import Image, ImageDraw, ImageFilter

L, A = 1080, 1920          # misura finale
S = 2                      # fattore di sovracampionamento
LW, AH = L * S, A * S
OUT = 'store/pacchetti/oriente_sfondi'
rng = np.random.default_rng(17)


# ------------------------------------------------------------------ utili
def gradiente(stop):
    """Sfumatura verticale da una lista [(posizione 0..1, (r,g,b)), ...]."""
    y = np.linspace(0, 1, AH)
    pos = np.array([p for p, _ in stop])
    col = np.array([c for _, c in stop], dtype=float)
    out = np.empty((AH, 3))
    for canale in range(3):
        out[:, canale] = np.interp(y, pos, col[:, canale])
    return Image.fromarray(
        np.repeat(out[:, None, :], LW, axis=1).astype(np.uint8), 'RGB')


def strato():
    return Image.new('RGBA', (LW, AH), (0, 0, 0, 0))


def fondi(base, sopra, sfocatura=0):
    if sfocatura:
        sopra = sopra.filter(ImageFilter.GaussianBlur(sfocatura * S))
    base.alpha_composite(sopra)


def alone(base, cx, cy, raggio, colore, forza=255, sfocatura=60):
    s = strato()
    ImageDraw.Draw(s).ellipse(
        [cx - raggio, cy - raggio, cx + raggio, cy + raggio],
        fill=colore + (forza,))
    fondi(base, s, sfocatura)


def grana(img, forza=3.0):
    """Un filo di rumore: toglie le bande del gradiente, che il JPEG
    altrimenti fa risaltare."""
    a = np.array(img, dtype=float)
    a[:, :, :3] += rng.normal(0, forza, a[:, :, :3].shape)
    return Image.fromarray(np.clip(a, 0, 255).astype(np.uint8), img.mode)


def salva(img, nome):
    img = img.convert('RGB').resize((L, A), Image.LANCZOS)
    img = grana(img, 2.2)
    p = f'{OUT}/scena_{nome}.jpg'
    img.save(p, 'JPEG', quality=84, optimize=True, progressive=True)
    print(f'  {nome}: {os.path.getsize(p) // 1024} KB')


# ----------------------------------------------------------------- scene
def fuji():
    """Monte all'alba. Il profilo del Fuji e' concavo, non un triangolo:
    e' quella curva a renderlo riconoscibile. Il sole sta di lato, non
    dietro la cima, se no sparisce."""
    base = gradiente([
        (0.00, (26, 26, 62)), (0.26, (74, 52, 98)), (0.46, (148, 90, 112)),
        (0.62, (214, 134, 112)), (0.74, (240, 186, 142)), (1.00, (248, 218, 186)),
    ]).convert('RGBA')

    sole_x, sole_y = LW * 0.30, AH * 0.415
    alone(base, sole_x, sole_y, LW * 0.50, (255, 196, 140), 72, 170)
    alone(base, sole_x, sole_y, LW * 0.16, (255, 220, 170), 90, 60)
    alone(base, sole_x, sole_y, LW * 0.052, (255, 246, 226), 255, 8)

    # fasce di foschia sopra l'orizzonte
    for y, alt, forza in [(0.64, 0.015, 54), (0.695, 0.011, 44), (0.755, 0.018, 36)]:
        s_ = strato()
        ImageDraw.Draw(s_).rectangle(
            [0, AH * y, LW, AH * (y + alt)], fill=(255, 226, 200, forza))
        fondi(base, s_, 30)

    # creste lontane
    for quota, colore, alfa, sfoca in [(0.700, (168, 128, 142), 150, 9),
                                       (0.752, (132, 100, 124), 185, 5)]:
        s_ = strato()
        d = ImageDraw.Draw(s_)
        punti = [(0, AH)]
        x = 0.0
        while x < LW:
            punti.append((x, AH * quota + rng.uniform(-AH * 0.016, AH * 0.010)))
            x += LW * rng.uniform(0.06, 0.15)
        punti += [(LW, AH)]
        d.polygon(punti, fill=colore + (alfa,))
        fondi(base, s_, sfoca)

    # profilo del monte
    cima_y, base_y = AH * 0.470, AH * 0.955
    mezza = LW * 1.18
    def profilo(t):
        """t 0 = cima, 1 = base. Restituisce la meta' larghezza."""
        return mezza * (t ** 1.55)

    sinistra = [(LW * 0.5 - profilo(i / 400), cima_y + (base_y - cima_y) * i / 400)
                for i in range(401)]
    destra = [(LW * 0.5 + profilo(i / 400), cima_y + (base_y - cima_y) * i / 400)
              for i in range(401)]
    # Il contorno va percorso UNA volta sola: lato sinistro dall'alto in
    # basso, fondo, lato destro dal basso in alto. Aggiungendo i due angoli
    # DOPO essere tornati alla cima si chiudevano due anelli sovrapposti e il
    # riempimento even-odd svuotava l'interno: restavano solo i bordi.
    sagoma = (sinistra + [(sinistra[-1][0], AH), (destra[-1][0], AH)]
              + destra[::-1])

    # il monte prende un suo gradiente attraverso la maschera: in tinta
    # unita sembra ritagliato nella carta
    maschera = Image.new('L', (LW, AH), 0)
    ImageDraw.Draw(maschera).polygon(sagoma, fill=255)
    maschera = maschera.filter(ImageFilter.GaussianBlur(1.5 * S))
    monte = gradiente([
        (0.00, (126, 100, 134)), (0.52, (104, 80, 116)), (0.66, (86, 66, 102)),
        (0.82, (62, 48, 80)), (1.00, (40, 32, 60)),
    ]).convert('RGBA')
    monte.putalpha(maschera)
    base.alpha_composite(monte)

    # neve: il bordo basso e' ondulato. I due lati vanno percorsi in versi
    # opposti, se no il poligono si chiude a Z e viene fuori una scheggia.
    s_ = strato()
    d = ImageDraw.Draw(s_)
    t_neve = 0.300
    bordo_sx = [(LW * 0.5 - profilo(t_neve * i / 120),
                 cima_y + (base_y - cima_y) * t_neve * i / 120) for i in range(121)]
    bordo_dx = [(LW * 0.5 + profilo(t_neve * i / 120),
                 cima_y + (base_y - cima_y) * t_neve * i / 120) for i in range(121)]
    fondo = []
    for i in range(61):
        t = i / 60
        x = bordo_sx[-1][0] + (bordo_dx[-1][0] - bordo_sx[-1][0]) * t
        y = bordo_sx[-1][1] - AH * 0.014 * (0.30 + 0.70 * abs(np.sin(i * 0.36)))
        fondo.append((x, y))
    d.polygon(bordo_sx + fondo + bordo_dx[::-1], fill=(246, 234, 236, 225))
    fondi(base, s_, 3)

    # colate di neve lungo i canaloni
    s_ = strato()
    d = ImageDraw.Draw(s_)
    for frazione in (-0.55, -0.20, 0.30):
        punti = []
        for i in range(40):
            t = t_neve + (0.16 * i / 39)
            w = profilo(t)
            punti.append((LW * 0.5 + frazione * w,
                          cima_y + (base_y - cima_y) * t))
        d.line(punti, fill=(238, 228, 232, 70),
               width=int(LW * 0.016 * rng.uniform(0.7, 1.2)), joint='curve')
    fondi(base, s_, 12)

    # foschia davanti alle pendici: senza, il monte sembra incollato sopra
    for y, alt, forza in [(0.790, 0.030, 56), (0.860, 0.040, 48)]:
        s_ = strato()
        ImageDraw.Draw(s_).rectangle(
            [0, AH * y, LW, AH * (y + alt)], fill=(248, 206, 184, forza))
        fondi(base, s_, 46)

    # primo piano scuro
    s_ = strato()
    ImageDraw.Draw(s_).rectangle([0, AH * 0.952, LW, AH], fill=(28, 22, 46, 255))
    fondi(base, s_, 16)
    return base


def torii():
    """Torii nell'acqua al tramonto, con il riflesso."""
    orizzonte = 0.615
    base = gradiente([
        (0.00, (14, 32, 54)), (0.30, (40, 68, 92)), (0.50, (150, 92, 86)),
        (0.60, (214, 118, 74)), (orizzonte, (236, 164, 102)),
        (0.63, (120, 96, 92)), (0.80, (46, 58, 78)), (1.00, (20, 28, 44)),
    ]).convert('RGBA')

    alone(base, LW * 0.50, AH * orizzonte, LW * 0.30, (255, 190, 120), 110, 110)
    alone(base, LW * 0.50, AH * (orizzonte - 0.01), LW * 0.055, (255, 236, 196), 240, 10)

    # increspature: righe chiare spezzate, piu' rade verso il fondo
    s = strato()
    d = ImageDraw.Draw(s)
    y = AH * (orizzonte + 0.004)
    passo = AH * 0.0035
    while y < AH:
        prof = (y - AH * orizzonte) / (AH * (1 - orizzonte))
        n = int(rng.integers(2, 6))
        for _ in range(n):
            x0 = rng.uniform(0, LW)
            largo = LW * rng.uniform(0.03, 0.22) * (0.5 + prof)
            a = int(42 * (1 - prof * 0.6))
            d.line([(x0, y), (x0 + largo, y)],
                   fill=(255, 226, 198, a), width=max(1, int(2 * S * (0.4 + prof))))
        y += passo * (1 + prof * 5)
        passo *= 1.012
    fondi(base, s, 1)

    # colonna di luce sul riflesso del sole
    s = strato()
    d = ImageDraw.Draw(s)
    y = AH * orizzonte
    while y < AH * 0.92:
        prof = (y - AH * orizzonte) / (AH * (1 - orizzonte))
        largo = LW * (0.016 + 0.10 * prof) * rng.uniform(0.5, 1.2)
        d.line([(LW * 0.5 - largo, y), (LW * 0.5 + largo, y)],
               fill=(255, 212, 150, int(90 * (1 - prof))), width=int(3 * S))
        y += AH * 0.006
    fondi(base, s, 3)

    def disegna_torii(d, cima, scala, colore):
        """Kasagi (trave superiore ricurva), nuki (traversa), due pilastri."""
        mezzo = LW * 0.5
        larg_p = LW * 0.030 * scala
        meta_luce = LW * 0.185 * scala
        piede = AH * (orizzonte + 0.055 * scala)
        # pilastri, leggermente inclinati verso l'interno
        for segno in (-1, 1):
            x_alto = mezzo + segno * meta_luce
            x_basso = mezzo + segno * (meta_luce + larg_p * 0.45)
            d.polygon([(x_alto - larg_p / 2, cima + AH * 0.035 * scala),
                       (x_alto + larg_p / 2, cima + AH * 0.035 * scala),
                       (x_basso + larg_p / 2, piede),
                       (x_basso - larg_p / 2, piede)], fill=colore)
        # traversa
        d.rectangle([mezzo - meta_luce - larg_p * 1.5, cima + AH * 0.052 * scala,
                     mezzo + meta_luce + larg_p * 1.5, cima + AH * 0.066 * scala],
                    fill=colore)
        # tavoletta centrale
        d.rectangle([mezzo - LW * 0.020 * scala, cima + AH * 0.020 * scala,
                     mezzo + LW * 0.020 * scala, cima + AH * 0.052 * scala],
                    fill=colore)
        # kasagi: spezzata che sale alle estremita'
        sp = AH * 0.016 * scala
        est = meta_luce + larg_p * 3.2
        punti_alto, punti_basso = [], []
        for i in range(61):
            t = i / 60
            x = mezzo - est + 2 * est * t
            curva = -AH * 0.020 * scala * (2 * t - 1) ** 2 * -1  # sale ai bordi
            punti_alto.append((x, cima + curva))
            punti_basso.append((x, cima + curva + sp))
        d.polygon(punti_alto + punti_basso[::-1], fill=colore)

    # riflesso: stesso torii ribaltato, piu' chiaro e sfocato
    s = strato()
    d = ImageDraw.Draw(s)
    disegna_torii(d, AH * 0.300, 1.0, (16, 24, 36, 255))
    riflesso = s.transpose(Image.FLIP_TOP_BOTTOM)
    rif = Image.new('RGBA', (LW, AH), (0, 0, 0, 0))
    rif.paste(riflesso, (0, int(AH * (2 * orizzonte - 1) + AH * 0.012)))
    rif.putalpha(rif.getchannel('A').point(lambda v: int(v * 0.26)))
    fondi(base, rif, 9)
    fondi(base, s, 1)
    return base


def bambu():
    """Canneto nella nebbia: le canne lontane piu' chiare e sfocate."""
    base = gradiente([
        (0.00, (20, 44, 32)), (0.35, (44, 78, 54)), (0.70, (92, 124, 86)),
        (1.00, (150, 170, 128)),
    ]).convert('RGBA')

    def canne(n, larghezza, colore, alfa, sfoca, inclina):
        s = strato()
        d = ImageDraw.Draw(s)
        for _ in range(n):
            x = rng.uniform(-LW * 0.1, LW * 1.1)
            w = LW * larghezza * rng.uniform(0.75, 1.3)
            dx = LW * inclina * rng.uniform(-1, 1)
            d.polygon([(x, 0), (x + w, 0), (x + w + dx, AH), (x + dx, AH)],
                      fill=colore + (alfa,))
            # nodi
            y = rng.uniform(0, AH * 0.2)
            while y < AH:
                t = y / AH
                xn = x + dx * t
                d.rectangle([xn - w * 0.1, y, xn + w * 1.1, y + AH * 0.004],
                            fill=(max(colore[0] - 22, 0), max(colore[1] - 26, 0),
                                  max(colore[2] - 20, 0), alfa))
                y += AH * rng.uniform(0.16, 0.26)
            # luce su un lato
            d.polygon([(x + w * 0.70, 0), (x + w, 0),
                       (x + w + dx, AH), (x + w * 0.70 + dx, AH)],
                      fill=(min(colore[0] + 40, 255), min(colore[1] + 46, 255),
                            min(colore[2] + 34, 255), int(alfa * 0.5)))
        fondi(base, s, sfoca)

    canne(16, 0.016, (120, 148, 112), 120, 9, 0.03)   # fondo
    canne(10, 0.026, (74, 104, 70), 185, 3, 0.04)     # mezzo
    canne(5, 0.040, (38, 62, 42), 240, 0, 0.05)       # primo piano

    # foglie
    s = strato()
    d = ImageDraw.Draw(s)
    for _ in range(90):
        x, y = rng.uniform(0, LW), rng.uniform(0, AH)
        lung = LW * rng.uniform(0.05, 0.13)
        alt = lung * rng.uniform(0.10, 0.18)
        ang = rng.uniform(-0.9, 0.9)
        d.polygon([(x, y),
                   (x + lung * np.cos(ang) * 0.5 - alt * np.sin(ang),
                    y + lung * np.sin(ang) * 0.5 + alt * np.cos(ang)),
                   (x + lung * np.cos(ang), y + lung * np.sin(ang))],
                  fill=(54, 86, 56, int(rng.uniform(90, 190))))
    fondi(base, s, 2)

    # nebbia a fasce
    for y, alt, forza in [(0.12, 0.10, 54), (0.44, 0.13, 42), (0.78, 0.14, 46)]:
        s = strato()
        ImageDraw.Draw(s).rectangle([0, AH * y, LW, AH * (y + alt)],
                                    fill=(214, 228, 206, forza))
        fondi(base, s, 70)
    return base


def zen():
    """Giardino secco visto dall'alto: sabbia rastrellata e tre pietre."""
    base = gradiente([
        (0.00, (206, 190, 158)), (0.45, (190, 172, 140)), (1.00, (160, 142, 114)),
    ]).convert('RGBA')

    pietre = [(0.30, 0.34, 0.110), (0.57, 0.48, 0.066), (0.40, 0.72, 0.092)]

    # solchi del rastrello: righe lunghe ondulate su tutta la sabbia
    s = strato()
    d = ImageDraw.Draw(s)
    y = -AH * 0.02
    while y < AH * 1.02:
        punti_scuri, punti_chiari = [], []
        for i in range(161):
            x = LW * i / 160
            onda = AH * 0.012 * np.sin(x / LW * 5.0 + y / AH * 2.2)
            punti_scuri.append((x, y + onda))
            punti_chiari.append((x, y + onda + AH * 0.0045))
        d.line(punti_scuri, fill=(142, 124, 98, 120), width=int(2.4 * S), joint='curve')
        d.line(punti_chiari, fill=(228, 214, 186, 95), width=int(2.0 * S), joint='curve')
        y += AH * 0.026
    fondi(base, s, 1)

    # cerchi concentrici attorno a ogni pietra: cancellano i solchi dritti
    for cx, cy, r in pietre:
        s = strato()
        d = ImageDraw.Draw(s)
        # sabbia pulita attorno alla pietra
        rr = LW * (r + 0.17)
        d.ellipse([LW * cx - rr, AH * cy - rr * LW / AH * (AH / LW),
                   LW * cx + rr, AH * cy + rr], fill=(192, 175, 143, 255))
        passo = LW * 0.026
        raggio = LW * r * 1.5
        while raggio < LW * (r + 0.155):
            box = [LW * cx - raggio, AH * cy - raggio * 0.92,
                   LW * cx + raggio, AH * cy + raggio * 0.92]
            d.ellipse(box, outline=(144, 126, 100, 150), width=int(2.4 * S))
            box2 = [b + (AH * 0.004 if i >= 2 else AH * 0.004) for i, b in enumerate(box)]
            d.ellipse(box2, outline=(230, 216, 188, 110), width=int(2.0 * S))
            raggio += passo
        fondi(base, s, 1)

    # le pietre
    for cx, cy, r in pietre:
        rx, ry = LW * r, LW * r * rng.uniform(0.64, 0.80)
        s = strato()
        ImageDraw.Draw(s).ellipse(
            [LW * cx - rx * 1.06, AH * cy - ry * 0.80 + ry * 0.55,
             LW * cx + rx * 1.06, AH * cy + ry * 1.25],
            fill=(84, 76, 62, 120))
        fondi(base, s, 16)                                   # ombra
        s = strato()
        d = ImageDraw.Draw(s)
        d.ellipse([LW * cx - rx, AH * cy - ry, LW * cx + rx, AH * cy + ry],
                  fill=(86, 80, 70, 255))
        d.ellipse([LW * cx - rx * 0.78, AH * cy - ry * 0.86,
                   LW * cx + rx * 0.30, AH * cy + ry * 0.10],
                  fill=(138, 130, 112, 165))                  # luce
        d.ellipse([LW * cx - rx * 0.30, AH * cy + ry * 0.10,
                   LW * cx + rx * 0.92, AH * cy + ry * 0.90],
                  fill=(52, 48, 42, 140))                     # ombra propria
        fondi(base, s, 2)

    # muschio ai piedi di una pietra
    s = strato()
    d = ImageDraw.Draw(s)
    for _ in range(140):
        cx, cy, r = pietre[0]
        a = rng.uniform(0, 2 * np.pi)
        dist = LW * r * rng.uniform(0.85, 1.25)
        x, y = LW * cx + np.cos(a) * dist, AH * cy + np.sin(a) * dist * 0.7
        rr = LW * rng.uniform(0.004, 0.013)
        d.ellipse([x - rr, y - rr, x + rr, y + rr],
                  fill=(104, 124, 76, int(rng.uniform(60, 150))))
    fondi(base, s, 5)
    return base


def lanterne():
    """Lanterne di carta appese nel buio."""
    base = gradiente([
        (0.00, (10, 14, 28)), (0.50, (18, 24, 44)), (1.00, (28, 22, 34)),
    ]).convert('RGBA')

    # lanterne: (x, y, scala, luminosita')
    lotto = [(0.18, 0.30, 0.60, 0.55), (0.78, 0.22, 0.52, 0.45),
             (0.34, 0.60, 1.00, 1.00), (0.66, 0.74, 0.86, 0.90),
             (0.50, 0.42, 0.72, 0.70), (0.88, 0.56, 0.44, 0.40),
             (0.08, 0.72, 0.40, 0.35)]
    lotto.sort(key=lambda v: v[2])          # le lontane per prime

    for x, y, sc, lum in lotto:
        cx, cy = LW * x, AH * y
        rx, ry = LW * 0.085 * sc, LW * 0.115 * sc
        sfoca = max(0, (1 - sc) * 9)

        # cordone
        s = strato()
        ImageDraw.Draw(s).line([(cx, 0), (cx, cy - ry)],
                               fill=(126, 104, 86, int(190 * lum)), width=int(2.2 * S))
        fondi(base, s, 1 + sfoca)

        alone(base, cx, cy, rx * 2.3, (255, 150, 86), int(46 * lum), int(52 + sfoca * 8))

        s = strato()
        d = ImageDraw.Draw(s)
        d.ellipse([cx - rx, cy - ry, cx + rx, cy + ry],
                  fill=(226, 92, 62, 255))
        # nervature
        for i in range(1, 7):
            yy = cy - ry + 2 * ry * i / 7
            w = rx * np.sqrt(max(0.0, 1 - ((yy - cy) / ry) ** 2))
            d.line([(cx - w, yy), (cx + w, yy)], fill=(176, 62, 44, 190),
                   width=int(1.6 * S))
        # cuore luminoso
        d.ellipse([cx - rx * 0.52, cy - ry * 0.42, cx + rx * 0.52, cy + ry * 0.42],
                  fill=(255, 196, 128, 170))
        # cappello e base
        d.rectangle([cx - rx * 0.42, cy - ry * 1.10, cx + rx * 0.42, cy - ry * 0.90],
                    fill=(34, 28, 32, 255))
        d.rectangle([cx - rx * 0.36, cy + ry * 0.90, cx + rx * 0.36, cy + ry * 1.08],
                    fill=(34, 28, 32, 255))
        fondi(base, s, sfoca)
        alone(base, cx, cy, rx * 0.8, (255, 214, 160), int(70 * lum), int(26 + sfoca * 6))

    # pulviscolo luminoso
    s = strato()
    d = ImageDraw.Draw(s)
    for _ in range(70):
        x, y = rng.uniform(0, LW), rng.uniform(0, AH)
        r = LW * rng.uniform(0.002, 0.010)
        d.ellipse([x - r, y - r, x + r, y + r],
                  fill=(255, 196, 140, int(rng.uniform(18, 60))))
    fondi(base, s, 5)
    return base


SCENE = {'fuji': fuji, 'torii': torii, 'bambu': bambu,
         'zen': zen, 'lanterne': lanterne}

if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    for nome, fai in SCENE.items():
        salva(fai(), nome)
