# Semantisches Review vom 10. Dezember 2026: VersStG § 6, Grenzen, Monotonie, Fassungsvergleich, Z 3 lit b/c, Abs 4

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md` („Was du lieferst“,
„Häufige Fehler“). Gegenstand: `upstream/main..HEAD~1` (Commit a9ba7a3, Inhalt) und kurz der Integrationscommit HEAD (36bfee6:
`stand.json`, `site/module.md`, `site/befunde.md`). Geänderte Dateien:

* `AustrianLawLean/VersStG/Motorbezogen.lean` (Kopf; neue Abschnitte ab Zeile 542: Abzugsbeträge als Regel, Hybrid/Verbrenner nach
  Jahr, Grenzbeträge Elektro-Pkw, Mindestbeträge, Z 3 lit b und c, Abs 4, Abs 10 Satz 4)
* `AustrianLawLean/VersStG/Kraftraeder.lean` (Kopf; neuer Abschnitt ab Zeile 128: Sockel, Höchstbetrag, Fassungsvergleich,
  Monotonie, Ausnahme und Sprung, Abs 10 Satz 4 Z 2 und 3)
* `AustrianLawLean/Fragen/Kfzsteuern.lean` (fünf neue Fragen, Zeilen 67 bis 114)

Keine Dateien geändert außer diesem Bericht; keine Commits.

Funde: Klasse 1: 1, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5 (insgesamt 10), dazu ein Hinweis zum Ablauf (Issue).

## Werkzeuge und Quellen

* **RIS (über das Gate der Flotte):** `ris.py "Versicherungssteuergesetz 1953" § 6` (geltend, `NOR40268817`, Fassung vom
  10. 12. 2026), `§ 4` (geltend, `NOR40268815`) und `§ 4 --datum 2028-01-02` (`NOR40280862`), `judikatur "VersStG 1953 §6 Abs4"
  --gericht Vwgh` mit und ohne `--text`. Alle wörtlichen Zitate in den Köpfen beider Module wurden maschinell (Leerraum
  normalisiert, Auslassungen „[…]“ getrennt) gegen den RIS-Text gehalten: § 6 Abs 1 Satz 1 und 2, Z 2 lit a bis d, Z 2 lit c
  sublit cc, Z 3 lit a, **Z 3 lit b und c (neu)**, Abs 3, **Abs 4 (neu)**, Abs 5, 6, Abs 10 Satz 3, **Abs 10 Satz 4 Z 4 bis 8
  (neu)**, **Abs 10 Satz 4 Z 2 und 3 (neu, Kraftraeder)**, § 4 Abs 3 (Auszug) und **§ 4 Abs 3 Z 6 und 7 (neu, Kraftraeder)**: alle
  wörtlich im RIS. Die Angabe „in der Fassung ab 1. Jänner 2028 gleichlautend“ für § 4 Abs 3 Z 6 und 7 stimmt (Z 6 und 7 stehen
  wörtlich auch in `NOR40280862`). VwGH 20. 3. 1970, 583/68 (`ECLI:AT:VWGH:1970:1968000583.X01`) ist der einzige Treffer zu
  „§6 Abs4“; der Rechtssatz betrifft die Zuständigkeit für eine „Herabsetzung der Versicherungssteuer gemäß § 6 Abs 4 erster
  Satz“ (alte Fassung), wie im Kopf angegeben.
* **Lean:** Testdatei unter `/tmp` mit `tools/begrenzt.sh lake env lean -M 2048` (Gegenbeispiele unten mit `decide`/`#eval`).
* **Nachgerechnet (alle stimmen):** sämtliche Zahlen in den neuen Docstrings und Fragen, u. a. 71,37/72,12 Euro (133/134 kW,
  sublit bb), 75,86/76,65 Euro (134/135 kW, lit c; 126/127 kW, Z 3 lit a), 6,20/6,82 und 6,50/7,15 Euro (34/35 kW), 5,50/5,75/5,515
  Euro (Sockel), 7,92 Euro (= 8,64 − 0,72) samt den Schwellen 65 kW/29 g/km und 63 kW/41 g/km, 38,16/30,24/27,36 Euro,
  37,076/37,646/31,372 Euro (Abs 4), 27,00/16,12/38,88/44,64/15,60 Euro (Abs 10 Satz 4), 79,20 Euro, die Krad-Werte 9,00/2,50,
  6,40/7,50, 40/97,50, 39,60/40/40,40, 2,00/2,20 (CO2), 2,525/2,686, 4,60, 8,75/10,772 Euro; die Äquivalenzen in
  `krad_fassungsvergleich` (`2b ≤ 5a` aus `400a + 40b ≤ 500a`) und `krad_elektro_neu_deckel_genau` (`10a + b ≥ 1000`); die
  Schrittfunktionen `grenzKwElektroPkw`/`grenzKgElektroPkw` an allen sechs Stufengrenzen auf beiden Seiten.
* **Richtung der Ungleichungen in den Sätzen:** `verbrenner_spaeter_nie_billiger` (`j ≤ j' → verbrenner j ≤ verbrenner j'`: später nie
  billiger), `abs4_nacheinander_nie_niedriger` (zusammengezählt ≤ nacheinander), `uebrige_alt_wie_pkw`/`uebrige_neu_wie_pkw_lit_d`
  (übrige ≤ Pkw), `krad_*_monoton`: alle Sätze sagen, was Docstring und Befund sagen. Der einzige Richtungsfehler steht in einer
  Begründung (Fund 1).
* **Bezeichner in Backticks:** alle in beiden Köpfen und in `site/befunde.md` genannten Namen existieren.
* **Fragen:** alle fünf beginnen mit „Nein“ bzw. „Offen“; die Zahlen stimmen mit den Sätzen überein.

## Funde nach Klasse

### Klasse 1 (verdrehte Ungleichung / falsche Richtung)

1. **`Motorbezogen.lean:577-579`, `verbrenner_spaeter_nie_billiger`, Begründung im Docstring verkehrt herum.**
   Behauptung: „… zahlt dasselbe Fahrzeug … bei späterer Erstzulassung nie weniger, für alle Jahre und alle Werte: **Beide
   Abzugsbeträge sinken nie.**“
   Tatsächlich sinken beide Abzugsbeträge jedes Jahr (65, 64, … kW; 115, 112, … g/km; `abzugKw_formel`, `abzugCo2_formel`). Weil
   sie nie *steigen*, wird die verringerte Bemessungsgrundlage nie kleiner und die Steuer nie niedriger. Gegenbeispiel (in Lean
   geprüft): `abzugKw 2021 < abzugKw 2020 ∧ abzugCo2 2021 < abzugCo2 2020` geht mit `decide` durch (64 < 65, 112 < 115).
   Der Satz selbst ist richtig; nur die Begründung ist verdreht. Vorschlag: „Beide Abzugsbeträge steigen nie (sie sinken jedes
   Jahr), also wird der verringerte Wert nie kleiner.“

### Klasse 2 (direkter sachlicher Widerspruch)

2. **`Kraftraeder.lean:30`, Befund „Der Deckel 40 Euro und die Mindestwerte gelten nur ab 2027“, widerspricht dem neuen Befund in
   Zeile 36 und dem Wortlaut.** (Die Zeile ist älter als dieser Commit, steht aber jetzt im Widerspruch zum neuen Inhalt desselben
   Kopfs.)
   Die Fassung bis 2026 (Zitat Zeile 11, im RIS `NOR40268817` bestätigt) sagt: „es sind aber mindestens 4 Kilowatt anzusetzen“;
   `elektroAlt` setzt das um (`max (kw - 5) 4`), und der neue Befund „Sockel bis 9 kW (`krad_elektro_alt_sockel`)“ beruht gerade
   auf diesem Mindestwert („der Mindestwert von 4 kW über 5 kW greift“). Beispiel: `elektroAlt 5 = 2000` (2,00 Euro, nur wegen des
   Mindestwerts). Neu ab 2027 sind nur der Deckel und der Mindestwert von 10 kg. Vorschlag: „Der Deckel 40 Euro und der
   Mindestwert von 10 Kilogramm gelten nur ab 2027; den Mindestwert von 4 Kilowatt haben beide Fassungen.“

### Klasse 3 (überzogene Behauptung / nicht mitbewiesene Teile / übersehene Ausnahme)

3. **`Motorbezogen.lean:141-145`, Befund „Höchstbeträge nur bei den übrigen Kraftfahrzeugen (Z 3)“.**
   Der alte Titel war eingeschränkt („Unter den modellierten Fällen nur ein Deckel (Transporter)“), der neue sagt allgemein „nur
   bei … Z 3“. Das stimmt für § 6 Abs 1 nicht: Für elektrische Krafträder gilt nach der Fassung ab 1. Jänner 2027 (Z 1 lit a,
   `NOR40273612`) „höchstens aber 40 Euro“, im selben Paket zitiert (`Kraftraeder.lean:12`) und bewiesen
   (`krad_elektro_neu_deckel`). Vorschlag: „Kein Höchstbetrag für Pkw (Z 2); Höchstbeträge bei Z 3 (72 bzw. 76 Euro) und ab 2027
   bei elektrischen Krafträdern (40 Euro, `VersStG.Kraftraeder`).“

4. **`Motorbezogen.lean:204-212` und `steuerMonat` (Zeile 380) / `Pkw.monatlichMitZuschlag` (Zeile 346): Abs 4 ist aus „Nicht
   modelliert“ verschwunden, wird aber in der Steuerfunktion nicht angewandt.**
   Vorher stand dort „Zuschlag für Altfahrzeuge vor 1987 (Abs 4)“; jetzt nur noch „Ob ein Fahrzeug die Schadstoffgrenzwerte nach
   Abs 4 einhält (nur als Eingabe von `abs4Zuschlag`)“. `abs4Zuschlag` und `mitZuschlaegen` stehen aber für sich; `steuerMonat`
   kennt weder sie noch eine Lesart. Der Docstring von `steuerMonat` nennt das Ergebnis „Die motorbezogene Versicherungssteuer je
   Monat … eines Pkw“. Gegenbeispiel (in Lean ausgewertet): Benziner nach lit b, 70 kW, Erstzulassung 1985, ohne Nachweis,
   monatliche Zahlung: `steuerMonat {} (.verbrennerVor2020 70) .monatlich = 31372` (31,372 Euro), nach Abs 4 aber 37,076 oder
   37,646 Euro (`abs4_lesarten_verschieden`). Das Ergebnis liegt um 20 bzw. 22 Prozentpunkte der Steuer nach Abs 1 zu niedrig
   (110 % statt 130 % bzw. 132 %), ohne dass das irgendwo steht. Vorschlag: in „Nicht modelliert“ ausdrücklich aufnehmen, dass `steuerMonat` den Zuschlag nach Abs 4 nicht
   enthält (oder `steuerMonat` um Abs 4 und `Abs4Lesart` erweitern, mit Ergebnis „offen“, solange die Lesart nicht gewählt ist).

5. **`Motorbezogen.lean:741-750`, `uebrige_zuschlag`: Lesart (5) steht in keiner Definition, „höchstens 79,20 Euro“ ist nicht
   bewiesen, und der Satz ist nicht ausgewiesen.**
   * Es gibt keine Funktion, die Abs 3 auf `Uebrige` anwendet (kein `Uebrige.monatlichMitZuschlag`). Der Satz schreibt die Formel
     selbst hin: `(Uebrige.uebrigeVor2020 200).monatlich * (100 + Zahlweise.monatlich.zuschlag) / 100 = 79200`. Damit ist die
     Lesart „Zuschlag auch auf den Höchstbetrag“ (Kopf, Annahme (5)) nur in der Aussage des Satzes enthalten, nicht im Modell;
     der Satz kann sie nicht stützen.
   * Docstring: „bei monatlicher Zahlung sind das **höchstens** 79,20 Euro“. Bewiesen ist nur der Wert bei 200 kW, keine Schranke
     für alle Leistungen und Zahlweisen.
   * Alle fünf Teile folgen per `decide` unmittelbar aus den Definitionen; der Satz heißt „Befund“, steht aber nicht in der Liste
     „Definitionssätze (ausgewiesen)“ (Zeilen 199-202).
   Vorschlag: `Uebrige.monatlichMitZuschlag` analog zu `Pkw.monatlichMitZuschlag` definieren und
   `∀ u z, u.monatlichMitZuschlag z ≤ …` für `uebrigeVor2020` beweisen (`uebrigeAlt kw ≤ 72000`, Zuschlag höchstens 10 %), sonst
   „höchstens“ streichen und den Satz ausweisen.

### Klasse 4 (kleinere Unschärfen)

6. **Befunde und Fragen hängen an Lesart (1)/(4), ohne sie zu nennen.** `Motorbezogen.lean:184-187` und `Kraftraeder.lean:40`
   sagen selbst, der Wortlaut „lässt das offen“, ob „mindestens 10 (bzw. 4) Kilowatt anzusetzen“ die Untergrenze des
   *verringerten* Werts ist. Auf genau dieser Lesart beruhen die Befunde „Elektro-Pkw: Sockel“ (`Motorbezogen.lean:168-171`),
   „Sockel bis 9 kW“ und „Nach der Ausnahme ein Sprung“ (`Kraftraeder.lean:36-37`) sowie die Antworten von
   `frage_elektromoped_4_oder_5_kw` (`Fragen/Kfzsteuern.lean:67-75`) und `frage_elektroauto_sockel` (Zeilen 96-102), die die Lesart
   als Gesetzesinhalt wiedergeben („mindestens 10 Kilowatt über 45 … anzusetzen“). Unter der anderen Lesart (Mindestwert auf die
   Leistung vor dem Abzug) zahlte das 5-kW-Kraftrad nach der Fassung 2026 0 Euro (kein Sprung), und der Elektro-Pkw mit 50 kW und
   1 050 kg zahlte 5 × 0,25 + 150 × 0,015 = 3,50 Euro statt 5,50 Euro; die Antwort der Frage würde „Ja“. Allerdings wäre die
   Klausel unter dieser anderen Lesart wirkungslos (jede Leistung unter 45 bzw. 5 kW ergibt ohnehin null), was stark für die
   Lesart des Modells spricht. Vorschlag: dieses Argument in Annahme (1) bzw. (4) aufnehmen und die Lesart dort nicht mehr „offen“
   nennen; andernfalls die Lesart in den genannten Befunden und Antworten nennen.

7. **`Motorbezogen.lean:46-47` und `abzugKw_formel` (Zeilen 550-555): Einheitenfehler im Wortlaut nicht ausgewiesen.**
   Der RIS-Text (wörtlich im Kopf zitiert) sagt beim kW-Abzug: „ausgehend von einem Abzugsbetrag von 53 **Gramm pro Kilometer**
   wird der Abzugsbetrag ab 1. Jänner 2033 weiter jährlich um den Wert 1 abgesenkt“. Das Modell liest stillschweigend 53 Kilowatt.
   Das ist wohl ein Redaktionsversehen, aber eine Lesart; der neue Befund „Die Fortschreibung setzt die Tabelle ohne Sprung fort“
   (`abzugKw_formel`, Zeilen 158-161) hängt daran. Vorschlag: als Annahme (8) aufnehmen (Wortlaut „Gramm pro Kilometer“, Modell
   liest Kilowatt, weil der Teilstrich den Abzug von der Leistung regelt und die Tabelle in Kilowatt mit 53 endet).

8. **`Motorbezogen.lean:174-179`, Befund „Kastenwagen und Pkw rechnen gleich bis zum Höchstbetrag“: „nie mehr als der Pkw mit
   gleicher Leistung“ gilt nur gegenüber Z 2 lit d.**
   Der Satz `uebrige_neu_wie_pkw_lit_d` vergleicht mit `verbrennerOhneCo2` (Pkw ohne WLTP-Wert). Ein nach dem 30. September 2020
   zugelassener Pkw fällt in der Regel unter lit c (mit CO2-Wert). Gegenbeispiel (in Lean ausgewertet): 100 kW,
   `verbrenner 2026 100 100 = 33120` (Pkw lit c sublit bb, 100 g/km: 33,12 Euro) gegen `uebrigeNeu 100 = 49900` (Z 3 lit c:
   49,90 Euro). Der Satz davor nennt „die Sätze von Z 2 lit b bzw. lit d“, daher nur Unschärfe. Vorschlag: „nie mehr als der Pkw
   nach lit b bzw. lit d (ohne WLTP-Wert) mit gleicher Leistung“.

9. **Zweite Satzhälften ohne Beweis: `elektro_pkw_sockel` (`Motorbezogen.lean:637-641`) und `krad_elektro_alt_sockel`
   (`Kraftraeder.lean:130-134`).**
   Docstrings: „wer mehr Leistung oder Gewicht hat, zahlt mehr“ bzw. „erst ab 10 kW zahlt man mehr“. Bewiesen ist jeweils nur der
   Sockel für `kw ≤ 55 ∧ kg ≤ 1100` bzw. `kw ≤ 9`; die Gegenseite nur an einem Punkt (`elektro_pkw_sockel_grenze`: 56 kW, 1 101 kg;
   `krad_elektro_alt_sockel_grenze`: 10 kW). Für den Pkw folgt die Aussage aus `kwTeil_schritt`, `kgTeil_schritt` und
   `elektro_pkw_monoton`, steht aber nirgends als Satz; für `elektroAlt` gibt es keinen Monotoniesatz. Vorschlag:
   `55 < kw ∨ 1100 < kg → 5500 < elektroPkw kw kg` und `10 ≤ kw → 2000 < elektroAlt kw` (beide mit `omega` nach `unfold`).

10. **`Fragen/Kfzsteuern.lean:86-95`, `frage_plugin_hybrid_2028`: allgemeine Aussage nur an einem Wert gezeigt.**
    Die Antwort sagt: „Bei einem Benziner ohne externe Aufladung … wird [dasselbe Fahrzeug] bei späterer Erstzulassung **nie**
    billiger.“ Der Satz prüft nur `verbrenner 2027 90 130 ≤ verbrenner 2028 90 130`. Der allgemeine Satz
    `verbrenner_spaeter_nie_billiger` existiert; Vorschlag: ihn in die Konjunktion aufnehmen
    (`… ∧ ∀ kw co2, verbrenner 2027 kw co2 ≤ verbrenner 2028 kw co2`).

## Hinweis zum Ablauf (kein semantischer Fund)

* **Offene Lesart ohne Issue.** Die Reihenfolge der Zuschläge nach Abs 3 und Abs 4 ist im Modul als offen markiert (`Abs4Lesart`,
  Annahme (4)), und `frage_oldtimer_zuschlag` antwortet „Offen“. Nach `AGENTS.md` Abschnitt 4 Punkt 6 bekommt eine solche Frage ein
  öffentliches Issue. `gh issue list --state all --search "Versicherungssteuer"` bzw. `"VersStG"` findet keins. Dasselbe gilt
  für Annahme (5) (Zuschlag nach Abs 3 auch auf den Höchstbetrag von 72 Euro). Fundstellen, die helfen würden: Erlass oder
  Richtlinie des BMF zur motorbezogenen Versicherungssteuer (Findok) oder die Materialien zur Einführung von Abs 4.

## Ohne Fund geprüft

* Wörtlichkeit aller Zitate (siehe oben), Dokumentnummern, Abfragevermerke zur Rechtsprechung.
* `abzugKw_formel`, `abzugCo2_formel`, `abzugCo2_null_grenze` (2058: 1 g/km, 2059: 0; Annahme (7) ausgewiesen);
  `hybrid_spaeter_billiger` (Hypothesen sind genau die Schwellen, ab denen kein Mindestwert greift; bei 64 kW bzw. 28 g/km
  ergeben sich 8,64 bzw. 7,20 Euro statt 7,92, also richtig ausgeschlossen); `hybrid_spaeter_billiger_beispiel`.
* `verbrenner_alt_mindest`, `verbrenner_ohne_co2_mindest` (genau bis 34 kW, bei 34 kW deckt die Stufe den Mindestbetrag
  selbst), `uebrige_alt_wie_pkw` (gleich genau bis 133 kW), `uebrige_neu_wie_pkw_lit_d` (bis 134 kW), `wohnmobil_wie_pkw_alt`
  (ausgewiesen; Z 3 lit b sublit aa hat im Wortlaut keinen Höchstbetrag).
* Abs 4: `abs4Zuschlag` (Z 2 lit b und Z 3 lit b sublit aa, Fremdzündung, vor 1. 1. 1987, ohne Nachweis; alle Ausgänge im
  Beispiel), `abs4_jaehrlich_gleich`, `abs4_nacheinander_nie_niedriger` (Richtung stimmt auch mit Abrunden:
  `b·(100+z)·120/10000 ≥ b·(120+z)/100`), `abs4_lesarten_verschieden`; die Lesart ist ausgewiesen und als Parameter modelliert.
* Abs 10 Satz 4: `eintragung_fehlt_beispiele`, `verbrennerAltKradMitEintragung`, `verbrennerNeuKradMitEintragung`; Lesart
  „jeder fehlende Wert für sich“ ausgewiesen.
* Kraftraeder: `krad_elektro_neu_deckel_genau`, `krad_elektro_neu_deckel_grenze`, `krad_fassungsvergleich`,
  `krad_fassungen_beide_richtungen`, `krad_elektro_neu_monoton`, `krad_verbrenner_neu_monoton`, `krad_verbrenner_neu_co2_grenze`,
  `krad_elektro_ausnahme_sprung` (für jeden Abschlusstag und jedes Gewicht), `krad_verbrenner_ausnahme_sprung` (für jeden
  CO2-Wert und beide Zeiträume); § 4 Abs 3 Z 6 und 7 „nicht übersteigt“ als `≤`.
* Fragen `frage_elektromotorrad_schwer_2027` („Billiger … nur, wenn …“ ist als notwendige Bedingung richtig) und
  `frage_oldtimer_zuschlag`.
* Integrationscommit: `site/befunde.md` gibt die Bedingung „solange kein Mindestwert greift“ wieder; `site/module.md` und
  `stand.json` (Notiz zu § 6, neue Judikatur-Abfrage „VersStG 1953 §6 Abs4“, § 4 mit `Kraftraeder.lean`) passen zum Inhalt.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Docstring von `verbrenner_spaeter_nie_billiger` berichtigt: Die Abzugsbeträge werden nie größer, der Rest nach dem Abzug also nie kleiner. |
| 2 | Befund in `Kraftraeder.lean` berichtigt: Deckel und 10-kg-Mindestwert nur ab 2027, der Mindestwert von 4 kW gilt in beiden Fassungen. |
| 3 | Befund „Höchstbeträge“ nennt jetzt den Deckel von 40 Euro für elektrische Krafträder ab 2027 (`VersStG.Kraftraeder.krad_elektro_neu_deckel`). |
| 4 | Unter „Nicht modelliert“ steht jetzt, dass `steuerMonat` und `Pkw.monatlichMitZuschlag` ohne Abs 4 rechnen, mit dem Zahlenbeispiel. Eine Verdrahtung hätte die Signatur von `steuerMonat` geändert, die Fälle in `Faelle/` verwenden; sie bleibt offen. |
| 5 | Lesart 5 ist jetzt eine Definition (`Uebrige.monatlichMitZuschlag`); allgemeiner Satz `uebrige_alt_mit_zuschlag_hoechstens` (für jede Leistung und Zahlweise höchstens 79,20 Euro) und Grenze beidseitig (`uebrige_alt_mit_zuschlag_grenze`); `uebrige_zuschlag` ist als ausgewiesen gekennzeichnet. |
| 6 | Annahme (1) in `Motorbezogen.lean` nennt das Argument (unter der anderen Lesart wäre der Mindestwert wirkungslos) und die Folge für `elektro_pkw_sockel`; die Befunde zu Sockel und Sprung in `Kraftraeder.lean` nennen Lesart 4; die Fragen `frage_elektromoped_4_oder_5_kw` und `frage_elektroauto_sockel` nennen die Lesart. |
| 7 | Neue Annahme (8): „53 Gramm pro Kilometer“ beim kW-Abzug als 53 Kilowatt gelesen. |
| 8 | Befund „Kastenwagen und Pkw“ auf dieselbe Tarifzeile (lit b bzw. lit d) beschränkt, mit dem Hinweis, dass ein Pkw nach lit c weniger zahlen kann. |
| 9 | Neue Sätze `elektro_pkw_ueber_sockel` und `krad_elektro_alt_ueber_sockel` (für alle Werte). |
| 10 | `frage_plugin_hybrid_2028` enthält jetzt die allgemeine Aussage über `verbrenner_spaeter_nie_billiger`. |
| Hinweis Issue | Die Fork-Flotte legt keine Issues an; die offenen Lesarten zu Abs 4 und Annahme (5) stehen im PR-Text unter den offenen Punkten. |
