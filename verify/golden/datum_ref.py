#!/usr/bin/env python3
"""Unabhängige Referenzrechnung für verify/golden/DatumJahre.lean (Vergleichsrechnung, Issue #914).

Dieses Skript rechnet dieselbe Tabelle wie das Lean-Programm (Zeilenarten und Raster: Kopf von DatumJahre.lean), aber NUR aus den
Rechenregeln des Gesetzes und mit der Python-Standardbibliothek (datetime, calendar). Es ist nicht aus dem Lean-Code übersetzt und
darf ihn beim Schreiben und Ändern nicht nachbilden: Die Regeln unten stehen so im Gesetz, jede Zeile nennt ihre Quelle. Wer hier
eine Rechnung "so wie in Lean" schreibt, prüft nur die Übersetzung und nicht das Modell.

Rechtsgrundlagen (Wortlaut im RIS, abgerufen am 14. 12. 2026 mit `python3 tools/ris.py "<Gesetz>" § <Nr>`):

* § 902 Abs 1 ABGB (NOR12018626): "Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu
  berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der
  Fristenlauf beginnt." Ebenso § 32 Abs 1 AVG (NOR12063019).
* § 902 Abs 2 ABGB: "Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche
  oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist
  beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats." Ebenso § 32 Abs 2 AVG ("endet mit dem
  Ablauf desjenigen Tages").
* § 903 Satz 3 ABGB (NOR12018627): "Fällt der ... letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag."
* Art 5 EuFrÜb (BGBl. Nr. 254/1983, NOR12010626): "Samstage, Sonntage und gesetzliche Feiertage werden ... mitgezählt. Fällt jedoch
  der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag
  oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden
  Werktag einschließt." Notifiziert hat Österreich (NOR40232557) unter anderem den Karfreitag; ob die Notifikation seit der
  Abschaffung des Karfreitags als Feiertag (BGBl. I Nr. 22/2019) fortgilt, ist offen (Issue #832): beide Annahmen werden gerechnet.
* § 33 Abs 2 AVG (NOR40254631): "Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder
  24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen."
* § 126 Abs 2 ZPO (NOR40138482): "Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste
  Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen."
* § 7 Abs 2 ARG (NOR40213419): die Feiertage: 1. Jänner, 6. Jänner, Ostermontag, 1. Mai, Christi Himmelfahrt, Pfingstmontag,
  Fronleichnam, 15. August, 26. Oktober, 1. November, 8. Dezember, 25. Dezember, 26. Dezember. Die beweglichen Feiertage folgen dem
  Kirchenjahr (Kalender, nicht Gesetz): Ostersonntag nach der gregorianischen Osterrechnung (hier die Gaußsche Osterformel),
  Christi Himmelfahrt am 40. Tag der Osterzeit (der Ostersonntag ist der 1. Tag), Pfingstsonntag am 50. Tag, Fronleichnam am
  Donnerstag nach dem Dreifaltigkeitssonntag (dem Sonntag nach Pfingsten).

Die gregorianische Schaltjahrregel und die Wochentage kommen aus `calendar` und `datetime` (Standardbibliothek), nicht aus einer
eigenen Zählung. Aufruf: `python3 verify/golden/datum_ref.py > ref.tsv`.
"""
import calendar
import datetime as dt
import sys

EIN_TAG = dt.timedelta(days=1)


def iso(d):
    return d.isoformat()


def tage(von, bis):
    """Alle Kalendertage der Jahre von..bis (einschließlich), vom 1. Jänner `von` bis zum 31. Dezember `bis`."""
    d = dt.date(von, 1, 1)
    ende = dt.date(bis, 12, 31)
    while d <= ende:
        yield d
        d += EIN_TAG


# --- Fristberechnung nach § 902 ABGB / § 32 AVG ------------------------------------------------------------------------------

def frist_tage(ereignis, n):
    """§ 902 Abs 1: der Tag des Ereignisses wird nicht mitgezählt; gezählt wird ab dem Folgetag, der n-te gezählte Tag ist der letzte."""
    tag = ereignis
    for _ in range(n):
        tag += EIN_TAG
    return tag


def frist_wochen(ereignis, n):
    """§ 902 Abs 2: der Tag der letzten (n-ten) Woche, der nach der Benennung dem Tag des Ereignisses entspricht.
    Die n-te Woche nach dem Ereignis sind die Tage 7(n-1)+1 bis 7n nach ihm; darin liegt der Wochentag genau einmal."""
    erste = frist_tage(ereignis, 7 * (n - 1) + 1)
    for i in range(7):
        tag = erste + dt.timedelta(days=i)
        if tag.weekday() == ereignis.weekday():
            return tag
    raise AssertionError("jeder Wochentag kommt in sieben aufeinanderfolgenden Tagen vor")


def monat_nach(jahr, monat, n):
    """Der Monat, der n Monate nach (jahr, monat) liegt, als (jahr, monat)."""
    index = jahr * 12 + (monat - 1) + n
    return index // 12, index % 12 + 1


def frist_monate(ereignis, n):
    """§ 902 Abs 2: der Tag des letzten Monats, der nach der Zahl dem Tag des Ereignisses entspricht; fehlt er, der letzte Tag des Monats."""
    j, m = monat_nach(ereignis.year, ereignis.month, n)
    letzter = calendar.monthrange(j, m)[1]
    if ereignis.day <= letzter:
        return dt.date(j, m, ereignis.day)
    return dt.date(j, m, letzter)


def frist_jahre(ereignis, n):
    """§ 902 Abs 2: derselbe Monat und Tag im n-ten Jahr danach; fehlt der Tag in diesem Monat (29. Februar im Nichtschaltjahr),
    der letzte Tag dieses Monats."""
    j = ereignis.year + n
    letzter = calendar.monthrange(j, ereignis.month)[1]
    return dt.date(j, ereignis.month, min(ereignis.day, letzter))


# --- Ostern und Feiertage (§ 7 Abs 2 ARG) -------------------------------------------------------------------------------------

def ostersonntag(jahr):
    """Gaußsche Osterformel (gregorianisch, mit den Sonderfällen über r): Ergebnis als Datum."""
    k = jahr // 100
    m = 15 + (3 * k + 3) // 4 - (8 * k + 13) // 25
    s = 2 - (3 * k + 3) // 4
    a = jahr % 19
    d = (19 * a + m) % 30
    r = (d + a // 11) // 29
    og = 21 + d - r                       # Ostergrenze: Tag des Märzes (kann über 31 liegen)
    sz = 7 - (jahr + jahr // 4 + s) % 7   # erster Sonntag im März
    oe = 7 - (og - sz) % 7                # Abstand der Ostergrenze zum nächsten Sonntag
    return dt.date(jahr, 3, 1) + dt.timedelta(days=og + oe - 1)


# Selbsttest der Osterformel an Daten, die in jedem Kalender stehen (bricht bei einem Fehler ab, bevor eine Tabelle entsteht).
for _j, _m, _t in [(2000, 4, 23), (2011, 4, 24), (2024, 3, 31), (2025, 4, 20), (2026, 4, 5), (2027, 3, 28), (2038, 4, 25)]:
    assert ostersonntag(_j) == dt.date(_j, _m, _t), f"Osterformel falsch für {_j}"


def donnerstag_nach(tag):
    """Der erste Donnerstag nach dem Tag `tag`."""
    t = tag + EIN_TAG
    while t.weekday() != 3:
        t += EIN_TAG
    return t


def feiertage(jahr):
    """Die dreizehn Feiertage des § 7 Abs 2 ARG im Jahr `jahr`."""
    ostern = ostersonntag(jahr)
    pfingsten = ostern + dt.timedelta(weeks=7)                    # 50. Tag der Osterzeit (Ostern ist der 1. Tag)
    himmelfahrt = ostern + dt.timedelta(days=39)                  # 40. Tag der Osterzeit
    assert himmelfahrt.weekday() == 3 and pfingsten.weekday() == 6
    dreifaltigkeit = pfingsten + dt.timedelta(weeks=1)            # Sonntag nach Pfingsten
    fronleichnam = donnerstag_nach(dreifaltigkeit)                # Donnerstag danach
    return sorted([
        dt.date(jahr, 1, 1), dt.date(jahr, 1, 6),
        ostern + EIN_TAG,                                         # Ostermontag
        dt.date(jahr, 5, 1),
        himmelfahrt,
        pfingsten + EIN_TAG,                                      # Pfingstmontag
        fronleichnam,
        dt.date(jahr, 8, 15), dt.date(jahr, 10, 26), dt.date(jahr, 11, 1), dt.date(jahr, 12, 8),
        dt.date(jahr, 12, 25), dt.date(jahr, 12, 26),
    ])


_FEIERTAGE_CACHE = {}


def ist_feiertag(tag):
    if tag.year not in _FEIERTAGE_CACHE:
        _FEIERTAGE_CACHE[tag.year] = set(feiertage(tag.year))
    return tag in _FEIERTAGE_CACHE[tag.year]


def ist_karfreitag(tag):
    return tag == ostersonntag(tag.year) - dt.timedelta(days=2)


# --- Fristende an freien Tagen -------------------------------------------------------------------------------------------------

def frei(regel, tag, karfreitag_notifiziert):
    """Ist `tag` für die Regel ein Tag, auf den ein Fristende nicht fallen darf?"""
    samstag, sonntag = tag.weekday() == 5, tag.weekday() == 6
    if regel == "abgb903":            # § 903 Satz 3 ABGB: Sonntag oder anerkannter Feiertag (der Samstag steht nicht darin)
        return sonntag or ist_feiertag(tag)
    if regel == "art5":               # Art 5 EuFrÜb: Samstag, Sonntag, gesetzlicher Feiertag, wie ein Feiertag behandelter Tag
        return samstag or sonntag or ist_feiertag(tag) or (karfreitag_notifiziert and ist_karfreitag(tag))
    heiligabend = tag.month == 12 and tag.day == 24
    if regel == "avg33":              # § 33 Abs 2 AVG; der 24. Dezember steht erst in der Fassung ab 1. März 2013 (NOR40148217, davor NOR40095824)
        return samstag or sonntag or ist_feiertag(tag) or ist_karfreitag(tag) or (heiligabend and tag >= dt.date(2013, 3, 1))
    if regel == "bao108":             # § 108 Abs 3 BAO: der 24. Dezember schon in der Fassung ab 1980 (NOR12043881)
        return samstag or sonntag or ist_feiertag(tag) or ist_karfreitag(tag) or heiligabend
    if regel == "zpo126":             # § 126 Abs 2 ZPO
        return samstag or sonntag or ist_feiertag(tag) or ist_karfreitag(tag)
    raise ValueError(regel)


def fristende(regel, tag, karfreitag_notifiziert):
    """Der nächste Tag ab `tag` (einschließlich), der nicht frei ist."""
    while frei(regel, tag, karfreitag_notifiziert):
        tag += EIN_TAG
    return tag


def fristende_offen(tag):
    """Art 5 bei offener Notifikation: Stimmen beide Annahmen überein, steht das Ende fest, sonst ist es offen."""
    f = fristende("art5", tag, False)
    s = fristende("art5", tag, True)
    return iso(f) if f == s else f"offen:{iso(f)}/{iso(s)}"


# --- Schranken für Jahresfristen (aus der tatsächlichen Länge, ohne Formel) ---------------------------------------------------

def schranken(k):
    """Kürzeste und längste Frist von k Jahren in Tagen über alle Starttage einer Periode des gregorianischen Kalenders
    (400 Jahre, 2000 bis 2399; danach wiederholt sich der Kalender). Gezählt wird mit datetime-Ordnungszahlen."""
    kurz, lang = None, None
    start = dt.date(2000, 1, 1)
    ende_start = dt.date(2399, 12, 31)
    o = start.toordinal()
    while o <= ende_start.toordinal():
        d = dt.date.fromordinal(o)
        laenge = frist_jahre(d, k).toordinal() - o
        if kurz is None or laenge < kurz:
            kurz = laenge
        if lang is None or laenge > lang:
            lang = laenge
        o += 1
    return kurz, lang


# Jahre k, für die die Schranken durch Ausprobieren aller Starttage einer 400-Jahres-Periode bestimmt werden (Rechenzeit; alle k von
# 1 bis 103 kosteten etwa 15 Sekunden mehr). Das Lean-Programm gibt dieselbe Liste aus (nur das Raster ist gemeinsam, nicht die Rechnung).
SCHRANKEN_K = list(range(1, 17)) + [20, 24, 25, 28, 32, 40, 50, 64, 75, 99, 100, 101, 102, 103]


def main():
    ausgabe = sys.stdout
    zeilen = []

    def z(*felder):
        zeilen.append("\t".join(str(f) for f in felder))
        if len(zeilen) >= 50000:
            ausgabe.write("\n".join(zeilen) + "\n")
            zeilen.clear()

    starts = list(tage(2000, 2005)) + list(tage(2096, 2104)) + list(tage(2396, 2404))
    end_tage = list(tage(2000, 2030)) + list(tage(2099, 2101)) + list(tage(2399, 2401))

    for j in range(2000, 2501):
        z("L", j, 1 if calendar.isleap(j) else 0, calendar.monthrange(j, 2)[1])
    for d in starts:
        z("K", iso(d), d.weekday(), iso(d + EIN_TAG), iso(d - EIN_TAG))
    for d in starts:
        s = iso(d)
        for n in range(1, 15):
            z("T", s, n, iso(frist_tage(d, n)))
        for n in range(1, 9):
            z("W", s, n, iso(frist_wochen(d, n)))
        for n in list(range(1, 15)) + [24, 48]:
            z("M", s, n, iso(frist_monate(d, n)))
        for n in [1, 2, 3, 4, 5, 8, 10, 100]:
            z("J", s, n, iso(frist_jahre(d, n)))
    for k in SCHRANKEN_K:
        kurz, lang = schranken(k)
        z("S", k, kurz, lang)
    for j in range(2000, 2501):
        z("O", j, iso(ostersonntag(j)))
    for j in range(2000, 2201):
        z("H", j, ";".join(iso(t) for t in feiertage(j)))
    for d in end_tage:
        s = iso(d)
        z("F", s, "abgb903", iso(fristende("abgb903", d, False)))
        z("F", s, "art5_kf_ja", iso(fristende("art5", d, True)))
        z("F", s, "art5_kf_nein", iso(fristende("art5", d, False)))
        z("F", s, "art5_offen", fristende_offen(d))
        z("F", s, "avg33", iso(fristende("avg33", d, False)))
        z("F", s, "bao108", iso(fristende("bao108", d, False)))
        z("F", s, "zpo126", iso(fristende("zpo126", d, False)))
    ausgabe.write("\n".join(zeilen) + "\n")


if __name__ == "__main__":
    main()
