# Bericht: BauRG Paket 1 (Baurechtsgesetz vollständig), 22. 12. 2026

Branch `baurg-1` (Ausgangsstand `main`, `f3ad859b`). Paket und Behebung der Befunde aus `reviews/2026-12-22-baurg-paket-1-review.md`.

## Umfang

Alle Stellen des BauRG sind zugeordnet (`@key` oder `@nicht-modelliert`): `tools/stellen.py AustrianLawLean/BauRG/*.lean --streng`: 39/39 Absätze, 61/61 Sätze, 0 Fehler, 0 Warnungen.

| Modul | Inhalt |
|---|---|
| `Bestellung` | §§ 1, 3, 4, 5 Abs 2 Satz 1, 13 Satz 2 (alte und neue Fassung); die eine Lesart zum Endtag |
| `Regime` (neu) | Art. III Abs 1, §§ 2 und 3 alte Fassung |
| `Rechtsstellung` (neu) | §§ 5, 6, 6a, 8, 9 Abs 1, 10, 11 |
| `Erloeschen` | §§ 4 Abs 2, 7, 9 Abs 2 |
| `Uebergang1990` (neu) | Art. III Abs 2 bis 7 |
| `Verfahren` (neu) | §§ 13 Satz 1, 21, Art. 39 Abs 5 |
| `Wert` | §§ 15 bis 19 |
| `Gesetzeskopf` (neu) | § 0 |

Dazu `Fragen/Baurecht`, `site/befunde.md`, `stand/BauRG-10001732.json`.

## Lesarten

* Endtag: Ob das Baurecht mit Beginn oder Ablauf des vereinbarten Endtags erlischt, ist nicht geregelt (§ 903 Satz 2 ABGB betrifft Nichterfüllung und Versäumnis, § 902 Abs 2 nur den Tag des Fristendes; keine Entscheidung gefunden). `erloschenDurchZeit` ist am Endtag `offen`; Dauer, Heimfall und die Fragen verwenden sie.
* Beginn der Dauer mit Anfang des Tages (§ 903 Satz 1 ABGB), Jahre mit `Datum.plusJahre`.
* § 13 Satz 2 und § 21: ‚Antragstellung‘ ist das Einlangen beim Grundbuchsgericht (§§ 29 Abs 1, 93 GBG 1955).
* Art. III Abs 7: beide Lesarten des Fristendes führen zum 1. Juli 1991.
* § 4 Abs 2: volle Jahre. § 6a mit § 56 Abs 14 WEG 2002: auch der Gesamtverweis auf das WEG 1975 wird ersetzt.
* § 19: sonst `offen` (kein Umkehrschluss).

## Übergangsrecht

| Novelle | Ereignis | Stichtag, Richtung | Gerechnet in |
|---|---|---|---|
| Art. III Abs 1 (1990), Dauer, §§ 2, 3 | Vertrag und Eintragung | ab 1. 7. 1990 neu; verschiedene Seiten: offen | `Regime.regime` |
| Abs 2 | Vereinbarung | wirksam ab dem späteren von Vereinbarungstag und 1. 7. 1990 | `wertsicherungWirksam` |
| Abs 3, 4 | Zahlung, Klage | vor 1. 7.; anhängige Klage nach 31. 3. 1990 | `rueckforderungAusgeschlossen` |
| Abs 5, 7 | Vertrag, Wahrung | vor 1. 7. 1990; bis 1. 7. 1991 | `erhoehungVerlangbar`, `anspruchGewahrt` |
| § 6a (1990) | Tag | vor 1. 7. 1990 kein § 6a | `wohnungseigentumsgesetz` |
| § 21 (2012) | verfahrenseinleitender Antrag | nach 30. 4. 2012 neu | `verfahrensfassung13`, `p14InKraft` |
| Art. 39 Abs 5 (2010) | Abfertigung | nach 30. 4. 2011; nur im bisherigen Verfahren | `zustellart13` |
| BGBl. Nr. 403/1977 (§ 7) | – | seit 1. 1. 1978, nur Verweis auf § 230 ABGB gestrichen; keine Übergangsregel zum Baurecht | – |

Vorfassungen am RIS gelesen: §§ 1, 4, 5, 6, 9 wortgleich ohne Absatzbezeichnungen; §§ 8, 10, 11, 12 seit 1912 unverändert; § 13 alte Fassung mit demselben Zustellsatz wie 1990.

## Mutation

`tools/mutiere.py`. Erster Durchgang (Paket) je Modul, letzter Stand; nach der Behebung nur die geänderten Definitionen (`-j 1`).

| Modul | Stand |
|---|---|
| `Bestellung` | geänderte Definitionen: 28/28 gültig getötet (7 ungültig); Rest ohne Überlebende |
| `Rechtsstellung` | geänderte: 14/14 (2 ungültig); Rest: 1 Überlebender |
| `Uebergang1990` | geänderte: 32/32 |
| `Verfahren` | geänderte: 16/16 (2 ungültig); Rest: 2 Überlebende |
| `Wert` | geänderte: 9/9; Rest ohne Überlebende (50 gültige Mutanten im ersten Durchgang) |
| `Gesetzeskopf` | ganz: 26/26 |
| `Erloeschen` (nur Kopf geändert) | 29/29 |
| `Regime` (unverändert) | 39/40, 1 Überlebender |

Überlebende: `darfNichtVorgehen` und zweimal `unterlagenEntsprechen` mit vertauschten Argumenten von `Wertung.und`/`oder`, `unterRegime` (`f .neu`/`f .alt` bei Gleichheit): alle gleichwertig.

Sätze ohne brechenden Mutanten: `zulaessig_regime`, `verfall_mono`, `entschaedigung_mono`, `vereinbarung_geht_vor`, `plusJahre_vier_le_fuenf` (Struktureigenschaften und Hilfssätze), `massgebendesEnde_hoechstes` (entfaltet `dauerZulaessig`).

## Geänderte Ergebnisse (nach dem Review)

Nur Module und Antworten, die schon auf `main` waren. Vorlage für `CORRECTIONS.md`; ‚vorher‘ ist der Stand auf `main`.

| Modul | Funktion | vorher | jetzt | Norm |
|---|---|---|---|---|
| `Bestellung` | `zulaessig`, Vertrag vor 1. 7. 1990, etwa 20 Jahre | ja (heutiges Recht) | nein | § 3 Abs 1 alt |
| `Bestellung` | `zulaessig`, alter Index-Bauzins | ja | nein; der Index ist seit 1. 7. 1990 wirksam (`wertsicherungWirksam`) | § 3 Abs 2 alt, Art. III Abs 2 |
| `Bestellung` | `zulaessig`, § 2 alt, privater Eigentümer | ja | nein | § 2 alt |
| `Bestellung` | `zulaessig`, Vertrag und Eintragung beiderseits des 1. 7. 1990, Fassungen uneins | ohne Unterscheidung | offen | Art. III |
| `Bestellung` | `dauerZulaessig`, Ende am Höchsttag (100 Jahre) | ja (`Bool`) | offen (`Wertung`) | § 3 Abs 1 |
| `Bestellung` | `dauerZulaessig`, Ende einen Tag vor dem Mindesttag | nein | offen | § 3 Abs 1 |
| `Bestellung` | `zulaessig` in diesen beiden Fällen | ja bzw. nein | offen | § 3 Abs 1 |
| `Bestellung` | `bescheinigungAktuell` | `Bool`; nach freiem Grenztag am nächsten Werktag nein | `Wertung`; dort offen | § 13 Satz 2 |
| `Wert` | `massgebendesEnde`, § 18, alte Fassung | 100 Jahre | 80 Jahre; bei offenem Regime `none` | § 18 mit § 3 Abs 1 |
| `Fragen/Baurecht` | `frage_dauer`, Ende am 1. 3. 2127 | zulässig | offen (Bestellung ‚auf hundert Jahre‘ bleibt zulässig, steht in der Antwort) | § 3 Abs 1 |
| `Fragen/Baurecht` | Index im Vertrag | nur neue Fassung | alte Verträge: eigene Frage, seit 1. 7. 1990 wirksam | Art. III Abs 2 |
| `site/befunde.md` | Baurecht-Befund | ‚Wer … nicht einklagte‘ | Grundeigentümer, Wirksamkeit des Index genannt | Art. III |

`Erloeschen`: keine geänderten Ergebnisse. Neue Funktionen oder Signaturen (noch nicht auf `main`): `erhoehungVerlangbar` (Tag, `Wahrung`, Goldklausel, Parteiwille), `anspruchGewahrt` (`Bool`), `wohnungseigentumsgesetz` und `zustellart13` (`Option`), `loeschungWirktGegenueber` (neu); entfallen: `einlageGleichzeitig`, `novellen_geordnet`.

## Nicht geprüft

* Höhe des angemessenen Bauzinses (Aufwertung nach RS0052446) und das Verfahren außer Streit.
* Ob § 19 heute noch eine Wirkung hat; ob eine Abgabe noch an §§ 16 bis 18 anknüpft.
* Die Entscheidungstexte hinter den OGH-Rechtssätzen (gelesen sind die Rechtssätze; bei VfGH die Entscheidungstexte).
* Entscheidungen der Landesverwaltungsgerichte.
* Gegenprobe gegen Offenes Recht.
* Kein Gate und kein Vollbau (Vorgabe zur VM-Last); nur die geänderten Module und `Fragen/Baurecht`.

## Gate

Gemeinsames Gate für BTVG und BauRG auf `44291443` (22. 12. 2026, enthält PR #1255): alle Prüfungen grün; die Negativkontrollen entfielen, weil kein Prüfcode geändert ist.
