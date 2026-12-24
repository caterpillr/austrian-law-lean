# Gegenprüfung: Wiener Garagengesetz 2008 (Gebäudearten, Umbau, Erfüllung, Ladeinfrastruktur), 24. 12. 2026

Grundlage: die am 24. 12. 2026 gespeicherten RIS-Seiten (Gesamtfassung, LGBl. 37/2023 und 25/2026, Rechtssätze, Entscheidungstexte VwGH 2004/05/0207, 2006/05/0182, 2007/05/0272, 2012/17/0169 und VGW-111/077/32445/2014, 111/026/2854/2015, 111/077/13686/2024). Kein neuer Abruf, kein Build.

**Ergebnis:** Die Entscheidungsgründe widersprechen dem Modell bei 500-m-Umkreis, Aufrechnung und Ausgleichsabgabe nicht. Zur vertraglichen Sicherstellung fehlt der weitere Instanzenzug (3b).

## Klasse 1
Keine.

## Klasse 2
* **2a. `WrGarG/Gebaeudearten`: `zahl`, `bedarf`, `zonenBedarf` (`.beherbergung`); `Fragen/GaragenUmfang.frage_hotel`.** § 50 Abs 1 Z 2 lässt „oder für je 30 … ein Busstellplatz“ zu. Das Modell gibt für 40 Einheiten fest `⟨8, 8⟩` aus, die Alternative steht nur getrennt in `busstellplaetze`. Die Antwort „Nein, nicht zwingend“ beweist der Satz nicht: Er sagt `bedarf = some ⟨8, 8⟩`. Vorschlag: eigener Ergebnisausgang mit beiden Wegen, oder `bedarf` ausdrücklich als Pkw-Weg benennen und die Frage entsprechend fassen.
* **2b. `WrGarG/Erfuellung`, Kopf „Rechtsprechung“:** Bei Ro 2018/16/0029 steht die ECLI `…RO2018160029.J02` für die Wiedergabe von § 52 Abs 3. Dieser Rechtssatz ist J01; J02 betrifft § 48 Abs 4.
* **2c. Ebenda und Docstring `ausserhalb`, `frage_neunhundertfuenfzig_meter`:** § 37 Abs 1 alt hat nicht „denselben Wortlaut“ („Einstellplätze oder Garagen mit der erforderlichen Anzahl … errichtet werden“, dazu Gemeinschaftsanlagen). Gleich ist nur die Wendung zum Umkreis von zirka 500 m und zur vertraglichen Sicherstellung.

## Klasse 3
* **3a. `WrGarG/Aenderung`, Befund „Beim Umbau … Ob 150 m² oder 40 m² groß“ und Docstring `umbau_wohnungen_gegen_flaeche`:** `wohnUmbau` hat keine Bestandsfläche; der Satz (`wohnUmbau 2 300 = 1 ∧ wohnUmbau 1 100 = 0`) zeigt nichts zu 150 oder 40 m². Der Befund entfaltet nur die Signatur.
* **3b. `WrGarG/Erfuellung`, VGW-111/077/32445/2014:** angeführt mit „ordentliche Revision zugelassen“, ohne den gespeicherten Folgesatz VwGH 21. 11. 2017, Ro 2015/05/0009 (J01): Ob eine Käuferin in die Sicherstellung eingetreten ist, „bildet eine zivilrechtliche Vorfrage“. Das LVwG hatte in erster Linie gemeint, die Behörde habe das nicht zu prüfen. Ausgang nachlesen und nennen, sonst „Ausgang nicht geprüft“.
* **3c. Befund „Die Aufrechnung ist ein Recht, keine Pflicht (`aufrechnung_nie_mehr`)“:** Der Satz sagt nur `aufrechnen e w p g ≤ p`. Die Wahl zeigt erst `aufrechnung_beispiel` (und auch dieses entfaltet nur die Definition).
* **3d. Docstring `zusatz_oder_guthaben`:** „und ihre Differenz ist der Unterschied“ ist nicht bewiesen; der Satz ist nur die Disjunktion.
* **3e. `Erfuellung.ausserhalb`:** § 51 verlangt, dass „die erforderliche Anzahl … in entsprechendem Ausmaß … errichtet wird“. Anzahl und Errichtung sind weder Eingabe noch genannte Annahme: ein Vertrag über einen Stellplatz gibt `.ja`, auch wenn vier verlangt sind.

## Klasse 4
* **4a.** `site/befunde.md`, „199 auf 201 m² löst einen zusätzlichen Stellplatz aus“: ohne „vor Zone und Ausgleich“ und ohne „nicht bei Wohnungsbestand“; in Zone 1 ist es offen. Die Frage sagt den Zonenvorbehalt richtig.
* **4b.** Reine Entfaltungen stehen ohne „ausgewiesen“ und teils als Schlüsselsatz oder Befund: `eigenes_fahrzeug_davor`, `kosten_grenze`, `ohne_vertrag_nie`, `hergestellt_erfuellt`, `regulativ_geht_vor`, `mittelwert_drei_zonen`, `kostenschwelle_grenze`.
* **4c.** `WrGarG/Gebaeudearten`, VGW-111/077/13686/2024: Die Zuordnung zur Beherbergungsstätte erging zu § 50 idF LGBl. 69/2018; das fehlt.
* **4d.** Docstring `kleingarten_gestundet`, „greift nur über den bebauten Anteil“: gemeint ist „nur bei überwiegend bebauten Kleingärten“.
* **4e.** Prüfblatt § 5 („no effect“): Die Regel „dreimal so viele Stellplätze“ wie durch Ein- und Ausfahrten untergehen ist eine Zahlenregel; sie wirkt nur über die Eingabe `moeglichUndZulaessig` (§ 52 Abs 2). § 1 und § 61a: ohne Wirkung, bestätigt.

## Geprüft ohne Fund
Grenzen 60/61 Monate, 500/940 m, Kosten gleich Abgabe, 10-vH-Schwelle, 25 %, 3,7 kW, 22 kW, § 6 Abs 3a bis 3e samt Fristtagen 2027/2033, Art. V beider Novellen, § 54, § 48 Abs 2, 3 und 5. Die neuen „…“-Zitate stehen im Gesetzestext. VGW-111/077/13686/2024 meint, die Aufrechnung sei erst 2023 eingeführt worden; VwGH 2004/05/0207 gibt sie schon als § 36a Abs 7a alt wieder. Das Modell stützt sich nicht darauf.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2a | `bedarf` als Pkw-Weg benannt; die Frage zum Hotel neu gefasst, sie behauptet nur, was der Satz zeigt. |
| 2b | ECLI auf J01 berichtigt. |
| 2c | Nur noch die Wendung zum Umkreis als gleich bezeichnet. |
| 3a, 3c, 3d | Befunde und Docstring auf das Bewiesene zurückgenommen. |
| 3b | VwGH Ro 2015/05/0009 genannt, Ausgang als nicht geprüft bezeichnet. |
| 3e | Annahme im Docstring genannt. |
| 4a bis 4d | Befundtext, Kennzeichnung „ausgewiesen“, Fassung und Docstring berichtigt. |
| 4e | Die Zahlenregel wirkt weiterhin nur über die Eingabe; offen. |
