# Gegenprüfung Gesundheitsberufe, zweiter Durchgang (frische Prüfer)

Zwei frische Claude-Prüfer (Gesetzestext; nur Lean-Aussagen), getrennt beauftragt.


Gegenstand: die Dateien unter `AustrianLawLean/` dieses Beitrags. Offline, nur `.ris-cache/`. Keine Dateien geändert.

Ergebnis: Klasse 1: 0. Klasse 2: 0. Klasse 3: 3. Klasse 4: 5.

## Was geprüft wurde (und stimmt)

* **Wortlaut aller Zitate** gegen `NOR40243905`, `NOR40243911`, `NOR40264008`, `NOR40264062`, `NOR40261779`, `NOR40261826`, `NOR40155190`, `NOR40155191` und gegen die Gesamtfassungen (`GF_…_2026-12-20.html`): HebG § 1 Abs 1 und 3, § 54a Abs 1 Z 3; MTDG § 3 Abs 1 und 5, § 57 Abs 1 Z 3; PThG § 8 Abs 1, 4, 6, 7, § 55 Abs 4 und 5; PlG § 4 Abs 1 und 4, § 5. Alle „…“-Zitate sind wörtlich (Auslassungen mit […] richtig gesetzt). Die Normtexte der NOR-Dateien sind in den Gesamtfassungen unverändert.
* **Zahlen und Grenzen:** HebG 3 600 (`hoechststrafeEuro`, `strafrahmen_grenze` 3 600/3 601), MTDG 5 000, PThG 5 000 mit Mindeststrafe 250 (`imStrafrahmen` 250 ≤ b ≤ 5 000, Beispiele 249/250/5 000/5 001), PlG 15 000 ohne Mindeststrafe (richtig: § 5 PlG nennt keine). 300 ECTS: „mindestens“ ist `300 ≤ ects`, richtig (299/300 geprüft). PThG § 55 Abs 1 bis 3 (15 000/25 000) sind ausdrücklich nicht modelliert und gelten nicht für Abs 4 (die 25 000 des Abs 3 nur für Abs 1 und 2), also kein Fehler.
* **Und/oder:** HebG Z 3 und MTDG Z 3 sind „Tätigkeit … ausübt **oder** Bezeichnung führt“; das Modell führt nur die zweite Alternative und sagt das im Befund. PThG Abs 4 „1. oder 2. oder 3.“ (Fallgruppen) als eine Eingabe `fallgruppeAbs4`: richtig als Oder; Voraussetzungen Berufsangehörige UND Fallgruppe UND Hinweis UND kein Inlandsbezug: im Text „Berufsangehörige … dürfen … sofern kein Bezug … mit einem Hinweis“, richtig als Und. PlG Abs 1 bis 3 als Oder, Abs 1 innen als Und (Einrichtung, Erfolg, 300 ECTS): richtig.
* **Schweigen/Wertungen:** PThG und PlG haben `Wertung` mit `.offen` als einziger Voreinstellung; Tatsachen sind Pflichtfelder (HebG und MTDG ohne jede Voreinstellung); keine stille Projektion auf Bool. Feststehend vor offen: `titelVerstoss` (nein bei nicht geführter Bezeichnung) und `verstoss` (ja schlägt offen) rechnen richtig (Wertung.und/oder, Beispiele in PThG Z 216–218 und PlG Z 196–204). Nachgerechnet: `inlandsbezug_offen`, `inlandsbezug_ja_verstoss`, `ausnahme_nur_berufsangehoerige` stimmen mit den Definitionen überein.
* **Nicht-modelliert-Listen** nennen die übrigen Tatbestände richtig: HebG Z 1, 2, 4, 5, Abs 2, 3; MTDG Z 1, 2, 4, Abs 2 bis 4 (Logopädie-Ausnahme Abs 3 gibt es im Text); PThG Abs 2, 3, 5, 8, § 55 Abs 1 bis 3, 6, 7; PlG Subsidiarität zu gerichtlicher Strafbarkeit.
* **Fassungsangaben:** HebG „zuletzt BGBl. I Nr. 50/2025“, MTDG „BGBl. I Nr. 100/2024“, PThG „49/2024, zuletzt 50/2025“ stimmen mit den Gesamtfassungen überein (PlG: siehe Fund 6).
* **Nicht prüfbar offline:** die Angaben „0 Treffer“ der Rechtsprechungsabfragen (`.ris-cache/judikatur` enthält nichts zu diesen Gesetzen) und die drei Vwgh-Treffer zum MTDG 1992 (MTDG Z 130 bis 134).

## Funde

### Klasse 3 (Lesart/Präzision)

1. **PThG: `berechtigt = true` schließt die Titelverstoß-Prüfung auch bei Fallgruppe Z 3 (Beruf im Ausland) ohne Hinweis.** `AustrianLawLean/PsychThG/Berechtigung.lean` Z 109–110 (`titelVerstoss`), Z 82–83 (Feld `berechtigt`). § 8 Abs 4 lässt Berufsangehörige „die ihren Beruf im Ausland ausüben“ den Titel „samt Zusatzbezeichnung … mit einem Hinweis auf die Nichtausübung“ führen. Ob eine im Ausland tätige Person, die im Inland weiter berechtigt ist, den Hinweis braucht, sagt der Text nicht. Das Modell verdrahtet „nein“ (berechtigt, ohne Hinweis, mit Inlandsbezug: kein Verstoß). Das ist eine unausgewiesene Lesart (nur die Konvention „bei ruhender Berechtigung `false`“ für Z 2 steht in Z 82). Vorschlag: im Docstring und im Befund als Lesart nennen (für Z 3 ist `berechtigt` je nach Lesart `true` oder `false`), oder die Abs-4-Person mit Fallgruppe Z 3 und `berechtigt = true` als offen führen.
2. **PlG Abs 3 ohne ECTS-Prüfung: feste Lesart ohne zeigenden Satz.** `AustrianLawLean/PsychG/Berechtigung.lean` Z 41–46 (Befund), Z 96–101 (`berechtigt`). Der Wortlaut „Abschluss eines Studiums der Psychologie **gemäß Abs. 1**, das außerhalb der in Abs. 1 genannten Vertragsparteien erfolgreich absolviert wurde“ verweist auf das Studium nach Abs 1 (dessen Merkmal die 300 ECTS sind). Das Modell lässt `abschlussAbs3` ohne ECTS genügen. Der Befund nennt das selbst „Lesart … für die kein Satz einen Unterschied zeigt“. Nach der Regel zu offenen Lesarten ist eine fest verdrahtete Lesart nur mit einem Satz zulässig, der den Unterschied am Beispiel zeigt (etwa `berechtigt` mit `abschlussAbs3 = true`, `ects = 0` ist `true`), sonst `.offen`. Das Review vom 18. 12. hat das als Lesart ausgewiesen, aber den fehlenden Satz nicht ergänzt.
3. **`uebertretungTitel = false` darf nicht als „keine Übertretung“ gelesen werden.** `HebG/Berechtigung.lean` Z 78–80, 95–101; `MTDG/Berechtigung.lean` Z 193–195, 210–215; `Fragen/Gesundheitsberufe.lean` Z 24–29 (Antwort „keine Übertretung nach § 57 Abs 1 Z 3“: dort sauber auf Z 3 beschränkt). Das Ergebnis „false“ bedeutet nur „Z 3, zweite Alternative nicht erfüllt“; die Tätigkeit (Z 3 erste Alternative), Z 1, 2, 4 sind nicht modelliert. Die Docstrings der Beispiele (HebG Z 95 und 99: „keine Übertretung“; MTDG Z 210 und 214) sagen das ohne Einschränkung, der Befund (Modellgrenze) deckt es nur teilweise. Vorschlag: „keine Übertretung nach Z 3 durch Titelführung“. Zudem setzt eine Strafbarkeit Verschulden voraus (§ 5 VStG), was bei „Übertretung“ als objektiver Tatbestand nirgends steht (Fragen Z 19 und 44).

### Klasse 4 (Prosa)

4. **Fragen nennen Strafbeträge, die kein Satz beweist.** `Fragen/Gesundheitsberufe.lean` Z 19 („bis zu 3 600 Euro“) und Z 44 („bis zu 15 000 Euro“): die Theoreme beweisen nur `uebertretungTitel = true` bzw. `verstoss = .ja`; die Beträge stehen in den Modulen (`strafrahmen_grenze`). Verweis auf diese Sätze ergänzen. Die Frage Z 44 fügt zudem § 5 „soweit keine gerichtliche Straftat vorliegt“ richtig an.
5. **PThG-Befund verschweigt eine Hypothese.** `PsychThG/Berechtigung.lean` Z 44–48: „Wer nie Berufsangehörige war, entgeht dem Verstoß auch mit Hinweis nicht“; `ausnahme_nur_berufsangehoerige` (Z 128–130) gilt nur mit `taeuschend = .nein`. In Z 44–48 nennen („ohne Täuschung“; der Docstring Z 126–127 nennt es).
6. **PlG-Kopf: „zuletzt geändert durch BGBl. I Nr. 49/2024“ ist veraltet.** `PsychG/Berechtigung.lean` Z 7–9. Die Gesamtfassung (20008552) führt zusätzlich BGBl. I Nr. 50/2025 (ändert nur § 43 Abs 2, § 4 und § 5 unberührt). Der Text von § 4 und § 5 ist gleich, daher nur Prosa.
7. **PlG-Kopf, Auszug Abs 3 verkürzt.** `PsychG/Berechtigung.lean` Z 17–19 und Feldbeschreibung Z 81: das Merkmal „das außerhalb der in Abs. 1 genannten Vertragsparteien erfolgreich absolviert wurde“ fehlt. Kein Zitat in „…“, also kein Zitatfehler, aber `abschlussAbs3` wird ohne dieses Merkmal beschrieben.
8. **PThG „Nicht modelliert“ unvollständig zu Abs 6.** `PsychThG/Berechtigung.lean` Z 58–70: Abs 6 behält auch Zusatz-, Methoden- und Weiterbildungsbezeichnungen den Berechtigten vor (Zitat Z 21–22); Z 61 nennt nur deren Führung nach Abs 2 und 3, nicht die Vorbehaltsseite. Eine Zeile ergänzen. Kleinigkeit im Befund Z 52: „Führt die Person …“ mitten im Satz groß.

## Fazit

Wortlaut, Zahlen, Grenzen und Strafrahmen stimmen mit dem RIS-Text überein; kein Schweigen wird als „nein“ ausgegeben (außer der Vorbehalt in Fund 1 und 3, beide an der Grenze der ausgewiesenen Modellgrenze). Keine falsche Rechtsaussage, kein Widerspruch zum Wortlaut.


---

# Review Lean-Aussagen: HebG, MTDG, PsychThG, PsychG Berechtigung und Fragen/Gesundheitsberufe

Nur Lean gelesen (kein Build, kein RIS). Keine Klasse-1-Funde: Jede Aussage trägt, was Name und Docstring sagen;
alle Hypothesen sind erfüllbar (Beispiele vorhanden); kein Parameter bleibt ungelesen; kein `Bool := …` Default,
keine Wertung als Bool; Voreinstellung nur `.offen`.

## Klasse 2 (Regelverstoß)
* HebG 75, MTDG 87, PsychThG 195, PsychG 112: `strafrahmen_grenze(n)` ist reines `decide` auf der Konstante
  (`imStrafrahmen` liest nur `hoechststrafeEuro`), Docstring nennt es nicht „ausgewiesen“, steht aber in der
  Modultabelle (HebG 50, MTDG 62, PsychThG 74) und in den Befunden (HebG 36, MTDG 39, PsychThG 55) als Satz mit Befundwert.
  Regel 3: Definition entfaltende Sätze nicht als Schlüsselsatz. Kennzeichnen oder aus Tabelle/Befund nehmen.
  `imStrafrahmen` hängt zudem an keiner Verstoß-Funktion (im Kopf gesagt, aber der Satz prüft nichts am Recht).
* Satznamen nicht projektweit eindeutig (nur durch Namensraum getrennt): `strafrahmen_grenze` (HebG/MTDG/PsychG),
  `verboten_genau_ohne_berechtigung` und `fuehrung_ohne_berechtigung_uebertretung` (HebG/MTDG),
  `taeuschend_ja_verstoss`, `taeuschend_offen_offen`, `verstoss_monoton` (PsychThG/PsychG).
* PsychThG 124 und 250/5000: Strafgrenzen als Literale in `imStrafrahmen` statt benannter Konstanten (PsychG/HebG/MTDG haben `hoechststrafeEuro`); Präzision, siehe auch Klasse 3.

## Klasse 3 (Präzision)
* PsychThG 173 und PsychG 149 `taeuschend_offen_offen`, PsychThG 139/150 u. a.: entfalten ebenfalls nur die Definition,
  tragen aber (anders als `taeuschend_ja_verstoss`) keinen Vermerk „ausgewiesen“. Dort Vermerk ergänzen.
* PsychThG 128 `ausnahme_nur_berufsangehoerige`: Name klingt nach „Ausnahme gilt nur für Berufsangehörige“, bewiesen
  ist es nur unter `taeuschend = .nein` (Hypothese in Docstring genannt, im Satznamen nicht); die Ausnahme-Funktion selbst
  hat keinen eigenen Satz. Ausreichend, aber `…_ohne_taeuschung` wäre genauer.
* PsychG 123 `grenze_300_ects` und 112 u. a.: „Schwelle scharf“ (Befund) belegen zwei Einzelwerte, kein Allsatz
  über `ects`; Prosa sagt „scharf“, besser „Nachbarwerte 299/300“. Ein Satz `∀ n, berechtigtAbs1 … ↔ 300 ≤ n` fehlt.
* Bool-Eingaben mit Rechtsbegriff: `anerkannteEinrichtung`/`erfolgreichAbsolviert` (PsychG 87-88), `berufsangehoerig`, `fallgruppeAbs4`
  (drei Fallgruppen in einer Eingabe, PsychThG 93-96), `hinweisNichtausuebung`, `berechtigt` (überall) sind als Bool-Tatsache gesetzt;
  „anerkannt“ ist eine Rechtswertung, `fallgruppeAbs4` eine Sammeleingabe (Regel: Wertung je Merkmal). Im Kopf als Tatsache
  ausgewiesen, aber ohne offenen Ausgang; `berechtigt = false` bei „Berufstätigkeit beendet“ (Z 1) ist eine Annahme, die nur
  für Z 2 genannt ist (PsychThG 82).
* Fragen 33-39: Antwort „Ja“ setzt `berechtigt := false` voraus, ohne es unter den Annahmen zu nennen (bei beendeter Berufstätigkeit
  kann die Berechtigung noch bestehen). Antwort nennt Annahmen sonst vollständig.
* Fragen 18-19: HebG-Frage verweist für die Tätigkeit auf „§ 54a Abs 1 Z 1“, das Modul (HebG 45) ordnet die Tätigkeit der
  ersten Alternative der Z 3 zu und Z 1 den Anordnungen nach §§ 4 bis 6. Widerspruch zwischen Frage und Modul; gegen RIS prüfen.

## Klasse 4 (Prosa)
* HebG 82-83/MTDG 94-95 „Verboten genau dann …“: `↔` stimmt, ist aber das Ausrollen von `fuehrungVerboten`; im Docstring
  ausgewiesen, im Befund richtig als „kein Befund“ geführt. OK.
* `uebertretungTitel … = false` heißt nur „keine Titelübertretung im Modell“ (keine Tätigkeit, kein Z 1/2/4); die Frage zur
  Logopädin (Fragen 25-29) beantwortet „Ja, darf ich“ und sagt das mit „Geprüft wird nur …“. Knapp, aber ehrlich.
* PsychThG 52-53: Befundzeile ist grammatisch verschachtelt (Klammern, „Führt“ groß nach Semikolon); inhaltlich ok.

## Erledigung

* Strafrahmen-Sätze (`strafrahmen_grenze`, `strafrahmen_grenzen`): im Docstring und Befund als Auswertung der Konstante ausgewiesen, aus der Modultabelle genommen (HebG, MTDG: Eintrag `uebertretungTitel`; PsychThG ohne den Satz). Behoben.
* `abs3_ohne_ects` (PlG) ergänzt: zeigt die Lesart zu § 4 Abs 3 am Beispiel. Behoben.
* PThG: Lesart zur Fallgruppe Z 3 (Auslandstätigkeit, `berechtigt = true`) im Befund genannt; Hypothese `taeuschend = .nein` im Befund genannt; Abs 6 unter „Nicht modelliert“ ergänzt. Behoben.
* HebG und MTDG: Beispiele sagen „keine Übertretung durch Titelführung“ (Tätigkeit, übrige Ziffern, Verschulden nicht modelliert). Fragen verweisen auf die Rahmen-Sätze. Behoben.
* PlG-Kopf: letzte Änderung BGBl. I Nr. 50/2025; Abs 3 mit dem Merkmal der Vertragsparteien. Behoben.
* Satznamen sind nur durch den Namensraum getrennt (`strafrahmen_grenze` in drei Modulen): bewusst belassen, die Namen sind qualifiziert eindeutig und das Gate meldet nichts.
* Offen, Klasse 3: Rechtsbegriffe (`anerkannteEinrichtung`, `berufsangehoerig`, `berechtigt`) sind Tatsachen-Eingaben, nicht Wertungen; so im Kopf ausgewiesen. Der Hinweis auf „§ 54a Abs 1 Z 1“ in der HebG-Frage nennt eine nicht modellierte Alternative und behauptet nichts. Die „Ja“-Antworten nennen `berechtigt` als vorgegebene Tatsache.

---

# Review und Fix (Bericht `reviews/2026-12-20-gesundheitsberufe-review.md`: 0 × K1, 3 × K2, 8 × K3, 7 × K4)

Alle acht Normen, die Schlussbestimmungen (MTDG §§ 59, 60; PThG §§ 59, 63, 67, 68), der alte § 13 PThG 1990 (Fassung vom 9. 11. 2022) und die
drei Rechtssätze zu Ra 2021/11/0091 wurden am 20. 12. 2026 aus dem RIS geholt und gegen die Zitate, Zahlen und Köpfe gelesen
(`tools/saetze.py --holen`, `tools/rechtsprechung.py`). Ergebnis der Lektüre: alle Zahlen und Zitate stimmen (3 600, 5 000, 250 bis 5 000, 15 000;
`tools/hinweise.py` 3 Rechtssatz-Zitate geprüft, 0 Fehler; `tools/zitate.py` OK). Die Auslassung in § 8 Abs 4 PThG war „sowie die erlernte Methode“.

**Klasse 2**
* 2.1 Inkrafttreten, Außerkrafttreten, Übergang: MTDG-Kopf und PThG-Kopf haben je einen Abschnitt „Zeitlicher Geltungsbereich“ (MTDG: 1. 9. 2024,
  MTD-Gesetz 1992 außer Kraft mit Ablauf 31. 8. 2024, nur dessen § 3 Abs 5 bis 31. 8. 2027 und ohne Bezug zum Titel, § 59 Abs 1 Berechtigungen bleiben;
  PThG: 1. 1. 2025, §§ 9 bis 19 erst 1. 10. 2026, § 68 PThG 1990 außer Kraft, § 59 Abs 1 Altberechtigte, § 63 Abs 3 Strafen nur für spätere Sachverhalte)
  mit Modellgrenze und Grund (kein Bezugstag: Vorgängerrecht nicht modelliert). Neue Dokumentnummern im Stand (`stand/`), auch der alte § 13 (neue Datei `stand/PsychotherapieG-10010620.json`).
* 2.2 Wiederholungsrahmen: HebG (§ 54a) und MTDG (§ 57) gelesen, kein höherer Rahmen; im Kopf vermerkt, Funktionen heißen jetzt `…HebG`, `…MTDG`, `…PlG` (Rahmen ist der volle).
  PThG § 55 Abs 3 (zwei frühere Bestrafungen wegen unbefugter Ausübung: bis 25 000 Euro) wird gerechnet: `imStrafrahmenPThG` liefert eine Wertung, ob Abs 3 auch den Bezeichnungsverstoß erfasst, ist offene Lesart; Sätze `strafrahmen_ohne_vorstrafen_pthg`, `wiederholung_hebt_obergrenze_an_pthg`.
* 2.3 Auslassung § 8 Abs 4: Zitat vollständig („sowie die erlernte Methode“); Methode und Zusatzbezeichnung stehen unter „Nicht modelliert“.

**Klasse 3**
* 3.1 Mutationsüberlebende: zwei Negativ-Sätze `ohne_hinweis_verstoss_pthg`, `ohne_fallgruppe_verstoss_pthg` (für jeden Inlandsbezug); Hand-Mutanten (Faktor Fallgruppe bzw. Hinweis aus `ausnahmeAbs4` gelöscht) werden von genau diesen Sätzen getötet. In der Modultabelle.
* 3.2 Textgrundlage Abs 4: Kopf und Befund nennen § 8 Abs 6 („den dort genannten Personen vorbehalten“) als Grundlage; kein „nur“ in Abs 4; Hinweis und Inlandsbezug als Bedingungen sind die Lesart des Modells. Befund in `site/befunde.md` angepasst.
* 3.3 PlG § 4 Abs 4 und PThG § 8 Abs 7 gleich: Wertung zur Reichweite (`abs4AuchBerechtigte`, Voreinstellung offen) im PlG, neue Sätze `berechtigte_taeuschung_haengt_an_lesart_plg`, `taeuschend_ja_verstoss_plg`, `taeuschend_offen_offen_plg`; Beispiel zeigt offen, ja und nein.
* 3.4 `uebertretungTitel` war nur `fuehrungVerboten`: beide entfallen, ein Ergebnistyp `Titelbefund` (HebG: `hebammenTitelbefund`, MTDG: `mtdTitelbefund`). Modultabelle HebG „keine Schlüsselsätze“ (alle Sätze entfalten die Definition), MTDG mit zwei echten Sätzen.
* 3.5 Satznamen eindeutig: `verstoss_monoton_pthg`, `verstoss_monoton_plg`, `strafrahmen_grenze_hebg`, `strafrahmen_grenze_mtdg`, `strafrahmen_grenze_plg`, `strafrahmen_grenzen_pthg` (ersetzt durch zwei Sätze), `taeuschend_ja_verstoss_pthg/plg`, `taeuschend_offen_offen_pthg/plg`, `titelbefund_hebg_gdw`, `titelbefund_mtdg_gdw`, `ohne_berechtigung_uebertretung_hebg/mtdg`; vorher grep über `AustrianLawLean`. Köpfe, Fragen, `site/befunde.md` nachgezogen.
* 3.6 Unmögliche Eingabe: PThG hat den Typ `Stellung` (nicht Berufsangehörige, Berufsangehörige ohne Berechtigung, berechtigt); „berechtigt, aber nicht berufsangehörig“ ist nicht ausdrückbar.
* 3.7 MTDG je Beruf: Typ `Beruf` (sieben Berufe des § 1 Abs 1), Eingaben „berechtigt für“ und „führt“ als Listen; Sätze `anderer_beruf_genuegt_nicht_mtdg`, `eigener_beruf_nicht_erfasst_mtdg`; Lesart des Wortes „hiezu“ im Kopf. Frage Logopädin sagt, dass die Berechtigung nicht für andere Berufe trägt.
* 3.8 `Bool` für „keine Übertretung“: Ergebnis `uebertretung` oder `nichtErfasst` (HebG, MTDG), im Kopf und in Beispielen „nicht erfasst, nicht straflos“; Frage 1 und 2 angepasst.

**Klasse 4**
* 4.1 Code-Schrift: keine Backticks mehr um Parameter- und Feldnamen in Köpfen und Docstrings (nur Satznamen, NOR, Modulnamen); `hoechststrafeEuro`, `imStrafrahmen` je Gesetz umbenannt (eindeutig); statische Zählung: jeder Satzname in Code-Schrift ist projektweit genau einmal deklariert. Die Auflösung in `site/build.py` und `check_links.sh` ist nicht gelaufen (kein Vollbau).
* 4.2 Label `negativkontrollen`: GitHub-Sache, nicht bearbeitet.
* 4.3 PThG-Kopf: der Hinweis zur Übertragung der Verwechslungsfähigkeit steht jetzt im Docstring des Beispiels, der Kopf ist gekürzt.
* 4.4 PlG `verstoss`: Docstring gestrafft.
* 4.5 Zitatformen: „gemäß Abs. 1“ und „anderer verwechselbarer Berufs- und Zusatzbezeichnungen“ in „…“ (geprüft), eigene Wörter ohne Anführungszeichen.
* 4.6 `stand/`: PThG und PlG liegen jetzt wie HebG und MTDG im Stand ihres Gesetzes (`JUDIKATUR_ALIAS` in `tools/stand_daten.py` um „PsychotherapieG 2024“ und „PsychologenG 2013“ ergänzt); Justiz-Abfragen aus den Köpfen stehen als Einträge (HebG §§ 1, 54a; MTDG 2024 §§ 3, 57 und MTDG § 3 alt mit den drei gelesenen Rechtssätzen; PThG §§ 8, 55; PlG § 4).
* 4.7 PlG-Kopf: der Klammersatz zum Fassungsdatum ist gestrichen.

**Mutation (`tools/mutiere.py --mut ~/scratch/mut/p1216f -j 2`), Endstände:** HebG 8 Mutanten, 8 getötet, 0 überlebt (Sätze ohne brechenden Mutanten 0/3);
MTDG 7, 7 getötet, 0 überlebt (0/5); PlG 23, 20 gültig, 20 getötet, 0 überlebt, 3 ungültig (0/10); PThG 38, 36 gültig, 36 getötet, 0 überlebt, 2 ungültig (die beiden Hilfsdefinitionen);
Sätze ohne brechenden Mutanten bei PThG 2/13 (`ohne_fallgruppe_verstoss_pthg`, `inlandsbezug_ja_titelverstoss`; die Standard-Mutanten löschen keinen einzelnen Faktor der Ausnahme, die beiden Hand-Mutanten zu Hinweis und Fallgruppe werden getötet).
Geprüft: Bau der vier Module und von `Fragen.Gesundheitsberufe`, `tools/stellen.py --streng` (keine Module mit Stellen-Tags), `tools/hinweise.py` 0/0, `tools/zitate.py` OK, `tools/module_erzeugen.py` und `--pruefen`, `verify/check_sources.sh`, `verify/kernlogik.py`. Nicht gelaufen: Gate, Vollbau, `site/build.py`.

## Gate (20. Dezember 2026, PR #1216)

Gate auf dem Stand nach dem Fix (74595d99, mit main 52031534): build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0. Danach main mit #1215 hineingemergt (nur `site/befunde.md` mit Konflikt, beide Einträge behalten); `module_erzeugen --pruefen` OK, die Fragen-Module bauen.
