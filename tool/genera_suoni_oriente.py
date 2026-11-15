#!/usr/bin/env python3
"""Genera i suoni del pacchetto «Oriente» in store/pacchetti/oriente_suoni/.

    python3 tool/genera_suoni_oriente.py

Loop di 60 s, mono, AAC 96 kbps, come quelli del mixer incluso nell'app.
Tutto sintetizzato: nessun campione di terzi, nessun diritto da chiedere.
Seme fisso -> lo stesso file a ogni esecuzione.

Richiede numpy e afconvert (macOS).
"""
import numpy as np, wave, os, subprocess, tempfile

SR = 44100
DUR = 60
N = SR * DUR
OUT = 'store/pacchetti/oriente_suoni'
rng = np.random.default_rng(31)
T = np.arange(N) / SR


# ------------------------------------------------------------------ utili
def normalize(x, peak=0.6):
    x = x - x.mean()
    return x / np.max(np.abs(x)) * peak


def loopable(x, fade=2.0):
    """Incolla la coda sull'inizio: il loop non fa clic.

    Fade piu' lungo di quello del mixer (1 s) perche' qui ci sono code di
    campana che durano secondi: tagliarle corte si sente.
    """
    n = int(SR * fade)
    w = np.linspace(0, 1, n)
    x = x.copy()
    testa = x[:n].copy()
    x[:n] = testa * w + x[-n:] * (1 - w)
    return x[:-n]


def lowpass(x, cutoff):
    a = np.exp(-2 * np.pi * cutoff / SR)
    y = np.empty_like(x)
    s = 0.0
    for i in range(len(x)):
        s = a * s + (1 - a) * x[i]
        y[i] = s
    return y


def highpass(x, cutoff):
    return x - lowpass(x, cutoff)


def bandpass_fft(x, centro, q=4.0):
    """Risonanza larga attorno a `centro`. In frequenza invece che con un
    biquad: il file dura 60 s, una FFT sola costa meno di 2,6 milioni di
    passi di ricorsione in Python."""
    X = np.fft.rfft(x)
    f = np.fft.rfftfreq(len(x), 1 / SR)
    larghezza = centro / q
    curva = 1.0 / (1.0 + ((f - centro) / larghezza) ** 2)
    return np.fft.irfft(X * curva, n=len(x))


def fft_color(bianco, esponente):
    X = np.fft.rfft(bianco)
    f = np.fft.rfftfreq(len(bianco), 1 / SR)
    f[0] = f[1]
    return np.fft.irfft(X / (f ** (esponente / 2)), n=len(bianco))


def inserisci(dest, suono, inizio):
    """Somma `suono` in `dest` a partire dal campione `inizio`, troncando
    quel che esce dal fondo."""
    i = int(inizio)
    if i >= len(dest):
        return
    n = min(len(suono), len(dest) - i)
    dest[i:i + n] += suono[:n]


# ----------------------------------------------------------------- suoni
def campana():
    """Ciotola tibetana percossa.

    I parziali di una ciotola NON sono armonici: stanno a rapporti ~1, 2.7,
    5.4, 8.9, 13.3. Con parziali armonici verrebbe fuori un organo.
    Due copie leggermente scordate danno il battimento che fa «vibrare»
    la nota.
    """
    rapporti = [1.0, 2.71, 5.43, 8.91, 13.28]
    ampiezze = [1.0, 0.55, 0.30, 0.16, 0.08]
    decadimenti = [0.55, 0.9, 1.5, 2.3, 3.4]  # i parziali alti muoiono prima

    def colpo(f0, durata=14.0):
        n = int(SR * durata)
        t = np.arange(n) / SR
        y = np.zeros(n)
        for r, a, d in zip(rapporti, ampiezze, decadimenti):
            for scordatura in (-0.6, 0.6):  # battimento
                f = f0 * r + scordatura
                y += a * np.sin(2 * np.pi * f * t) * np.exp(-t * d)
        attacco = highpass(rng.standard_normal(n) * np.exp(-t * 90), 1800) * 0.25
        y = y / np.max(np.abs(y)) + attacco
        y *= 1 - np.exp(-t * 300)  # niente clic all'attacco
        return y

    x = np.zeros(N)
    # i rintocchi si diradano: la coda del precedente deve avere spazio
    for inizio, f0 in [(0.5, 214), (13.0, 214), (27.5, 160), (43.0, 214)]:
        inserisci(x, colpo(f0), SR * inizio)
    return x


def gong():
    """Gong grave: spettro denso e code lunghe."""
    def colpo(durata=26.0):
        n = int(SR * durata)
        t = np.arange(n) / SR
        y = np.zeros(n)
        base = 68.0
        for k in range(1, 26):
            f = base * (k ** 0.93) * (1 + rng.uniform(-0.01, 0.01))
            a = 1.0 / (k ** 1.15)
            d = 0.28 + k * 0.075
            fase = rng.uniform(0, 2 * np.pi)
            y += a * np.sin(2 * np.pi * f * t + fase) * np.exp(-t * d)
        tuono = lowpass(rng.standard_normal(n), 220) * np.exp(-t * 7) * 0.5
        y = y / np.max(np.abs(y)) + tuono
        y *= 1 - np.exp(-t * 160)
        return y

    x = np.zeros(N)
    for inizio in (1.0, 24.0, 44.0):
        inserisci(x, colpo(), SR * inizio)
    return x


def flauto():
    """Flauto di bambu': note lente su scala pentatonica, con il soffio.

    Il soffio e' meta' del suono: senza, sembra un sintetizzatore.
    """
    scala = [293.66, 349.23, 392.00, 440.00, 523.25, 587.33]  # Re minore pent.

    def nota(f, durata):
        n = int(SR * durata)
        t = np.arange(n) / SR
        vibrato = 1 + 0.004 * np.sin(2 * np.pi * 4.6 * t) * np.minimum(t / 0.8, 1)
        y = np.zeros(n)
        for k, a in [(1, 1.0), (2, 0.22), (3, 0.09), (4, 0.04)]:
            y += a * np.sin(2 * np.pi * f * k * np.cumsum(vibrato) / SR)
        inviluppo = np.minimum(t / 0.35, 1) * np.minimum((durata - t) / 0.7, 1)
        inviluppo = np.clip(inviluppo, 0, 1)
        soffio = bandpass_fft(rng.standard_normal(n), f * 2.2, q=1.2)
        soffio = soffio / (np.max(np.abs(soffio)) + 1e-9)
        return (y / np.max(np.abs(y)) * 0.75 + soffio * 0.33) * inviluppo

    x = np.zeros(N)
    t = 0.6
    while t < DUR + 4:
        durata = rng.uniform(3.2, 5.8)
        inserisci(x, nota(rng.choice(scala), durata) * rng.uniform(0.6, 1.0), SR * t)
        t += durata + rng.uniform(1.0, 2.6)
    return x


def acqua():
    """Ruscello su pietra: fruscio largo piu' gorgoglii."""
    base = bandpass_fft(fft_color(rng.standard_normal(N), 0.7), 900, q=0.8)
    base = base / np.max(np.abs(base)) * 0.55

    gorgoglii = np.zeros(N)
    for _ in range(420):
        durata = rng.uniform(0.04, 0.16)
        n = int(SR * durata)
        t = np.arange(n) / SR
        # glissando discendente: e' quello che fa «goccia» invece di «bip»
        f0, f1 = rng.uniform(700, 1900), rng.uniform(280, 650)
        f = f0 * (f1 / f0) ** (t / durata)
        y = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 16)
        inserisci(gorgoglii, y * rng.uniform(0.1, 0.5), rng.integers(0, N))

    profondi = np.zeros(N)
    for _ in range(60):
        n = int(SR * 0.3)
        t = np.arange(n) / SR
        y = np.sin(2 * np.pi * rng.uniform(90, 190) * t) * np.exp(-t * 9)
        inserisci(profondi, y * rng.uniform(0.15, 0.4), rng.integers(0, N))

    return base + gorgoglii * 0.5 + profondi * 0.4


def bambu():
    """Canne di bambu' nel vento, con i tocchi di legno.

    Tre bande di rumore con il volume mosso da LFO lenti e sfasati: e' cosi'
    che il vento smette di sembrare un fruscio piatto.
    """
    x = np.zeros(N)
    for centro, velocita, fase, peso in [(260, 0.045, 0.0, 1.0),
                                         (700, 0.071, 2.1, 0.7),
                                         (1600, 0.033, 4.0, 0.45)]:
        banda = bandpass_fft(fft_color(rng.standard_normal(N), 1.2), centro, q=1.6)
        banda /= np.max(np.abs(banda))
        lfo = 0.45 + 0.55 * (0.5 + 0.5 * np.sin(2 * np.pi * velocita * T + fase))
        x += banda * lfo * peso

    tocchi = np.zeros(N)
    for _ in range(26):
        f = rng.uniform(380, 920)
        n = int(SR * 0.25)
        t = np.arange(n) / SR
        y = np.zeros(n)
        for k, a, d in [(1, 1.0, 22), (2.1, 0.4, 34), (3.7, 0.2, 48)]:
            y += a * np.sin(2 * np.pi * f * k * t) * np.exp(-t * d)
        y += highpass(rng.standard_normal(n) * np.exp(-t * 200), 2500) * 0.3
        inserisci(tocchi, y / np.max(np.abs(y)) * rng.uniform(0.2, 0.5),
                  rng.integers(0, N))

    return x * 0.8 + tocchi * 0.5


SUONI = {
    'campana': campana,
    'gong': gong,
    'flauto': flauto,
    'acqua': acqua,
    'bambu': bambu,
}

if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    for nome, fai in SUONI.items():
        y = loopable(normalize(fai()))
        with tempfile.NamedTemporaryFile(suffix='.wav', delete=False) as tmp:
            wav = tmp.name
        with wave.open(wav, 'wb') as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(SR)
            w.writeframes((y * 32767).astype(np.int16).tobytes())
        fuori = f'{OUT}/{nome}.m4a'
        subprocess.run(['afconvert', '-f', 'm4af', '-d', 'aac', '-b', '96000',
                        wav, fuori], check=True)
        os.unlink(wav)
        print(f'  {nome}: {os.path.getsize(fuori) // 1024} KB')
