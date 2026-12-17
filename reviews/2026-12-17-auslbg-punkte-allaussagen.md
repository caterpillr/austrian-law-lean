Gemini nicht verfügbar; Review durch Claude-Subagent

# Review: AuslBG Punkte, Allaussagen (Anlagen A bis C, §§ 12, 12a, 12b, 12c)

Geprüft: `AustrianLawLean/AuslBG/PunkteAllaussagen.lean`, `AustrianLawLean/Fragen/AuslBGPunkte.lean` gegen
`AustrianLawLean/AuslBG/Punkte.lean` (unverändert) und die im Zwischenspeicher liegenden Anlagen
(`NOR40252044`, `NOR40252045`, `NOR40252046`, gelesen mit `tools/saetze.py --offline`). Kein Lean-Build, kein RIS-Zugriff.

## Ergebnis in Kürze

Keine Funde der Klasse 1. Die Tabellenwerte stimmen mit den Anlagen überein (Punktwerte, Höchstpunkte je Gruppe, Altersgrenzen,
Summen 100, 90 plus 5, 90 plus 20 plus 5, Mindestpunkte 70, 55, 55). Die Hilfsordnungen (`rang`, `besser`) folgen den Tabellen, jedes
Feld von `ProfilA`, `ProfilB`, `ProfilC` kommt in `besser` vor, und die Monotoniesätze tragen für alle Eingaben (kein Zahlenbeispiel
ersetzt den Allsatz). `entgelt_schluesselkraft_grenze` stimmt rechnerisch (`hbg ≤ 2b` gdw. `(hbg+1)/2 ≤ b`) und mit § 12b Z 1
(„mindestens 50 vH“). `blaueKarte_faktor_antiton` hat die richtige Richtung (zugelassen beim höheren Faktor, dann auch beim niedrigeren).
Die Funde unten betreffen Aussagen, die stärker sind als der Beweis, Lücken und Prosa.

## Klasse 2: Aussage stärker als Beweis

**F1. `englisch_a1_nur_anlage_a`** (`PunkteAllaussagen.lean`, Satz und Kopf „Englisch A1 zählt nur in Anlage A“).
Der Name und die Kopfzeile sagen „nur“ (ein Allsatz über Englisch A1). Bewiesen ist ein einzelnes Profil
`{ englisch := .a1 }` (Anlage A: 5, Anlagen B und C: 0) und daraus `¬ ∀ s, spracheA s ≤ spracheBC s`. Der Satz zeigt nicht, dass
Englisch A1 in B und C nie Punkte bringt (zum Beispiel `spracheBC { deutsch := d, englisch := .a1 } = spracheBC { deutsch := d }`).
Vorschlag: den Allsatz beweisen (`∀ s, spracheBC { s with englisch := .a1 } = spracheBC { s with englisch := .keine }`) oder Namen
und Kopf auf „Beispiel: Englisch A1 bringt in Anlage A Punkte, in B und C keine“ zurücknehmen.

**F2. `fachkraft_ausbildung_nicht_durch_punkte_ersetzbar`** (`PunkteAllaussagen.lean`, Zeilen 420 bis 426).
(a) Der Zeuge `hoechstB` hat `berufsausbildung := true` (30 Punkte für die „abgeschlossene Berufsausbildung im Mangelberuf“), die
Zulassung scheitert aber an `einschlaegigeAusbildung := false`. Beides gleichzeitig ist nach dem Text kaum denkbar: Die Eingaben des
Beispiels widersprechen sich. Ein Zeuge ohne Punkte für die Berufsausbildung erreicht die 55 Punkte ebenfalls (höchstens 65), wäre
also stimmig gewesen. (b) Der Name („nicht durch Punkte ersetzbar“) verspricht eine Allaussage (wer keine einschlägige Ausbildung hat,
wird nie zugelassen, gleich welche Punkte); bewiesen ist nur die Existenz eines Profils, und die folgt unmittelbar aus der Reihenfolge
in `ersterGrund`. Vorschlag: `∀ p m e mind ueber a, zulassungFachkraft p m false e mind ueber a ≠ .zugelassen` beweisen und ein
stimmiges Beispiel (ohne Ausbildungspunkte) hinzufügen.

## Klasse 3: Lücken

**F3. `alter_sperrt_nicht`** (`PunkteAllaussagen.lean`). Der Zeuge für Anlage B und C ist das Höchstprofil mit den Zusatzpunkten
(Englisch als Unternehmenssprache, Profisport). Die Aussage „zu jedem Alter gibt es ein Profil“ ist damit richtig, aber der Kopf
(„mit 99 Jahren ist 70 beziehungsweise 55 noch erreichbar“) sagt nicht, dass in Anlage A die Habilitation samt Höchstwerten, in C
sogar der Profisport nötig ist, um nicht an anderen Kriterien zu scheitern. Eine ehrliche Zusatzaussage wäre das Minimum, das bei
Alter 99 gebraucht wird (Anlage A: 70 aus 80 möglichen, also nur 10 Punkte Spielraum). Kein Fehler, aber „Alter allein“ im Kopf ist
nicht der Gegenstand des Satzes (er sagt Existenz eines Profils, nicht „Alter ist nie ausschlaggebend“).

**F4. Abschnitt „Blaue Karte EU (§ 12c Abs 1) und Fachkraft: Entgelt und Faktor“** (Überschrift in `PunkteAllaussagen.lean`).
Unter der Überschrift steht nichts zur Fachkraft (kein Satz zu `zulassungFachkraft` und Entgelt, Mindestentgelt oder Überzahlung);
`blaueKarte_gehalt_mono` fehlt im Dateikopf. Entweder den Satz „mehr Entgelt, nie schwerer“ für § 12a Abs 1 Z 3 ergänzen oder
die Überschrift kürzen und `blaueKarte_gehalt_mono` im Kopf nennen.

**F5. Neue Datei `Fragen/AuslBGPunkte.lean` und `AustrianLawLean.lean`.** `AustrianLawLean.lean` und `site/module.md` kennen weder
`AuslBG.PunkteAllaussagen` noch die Fragen-Datei (kein Treffer außer `AuslBG.Punkte`); `python3 tools/module_erzeugen.py` ist
noch zu laufen (sonst scheitert `--pruefen`). Die Fragen-Datei hat keine Modultabelle-Zeile (das ist nach Abschnitt 3d zulässig).

## Klasse 4: Prosa

**F6. `PunkteAllaussagen.lean`, Beispiel zu `punkteB_mono`** (Zeilen 566 bis 571). Der Docstring sagt, `facharbeiter` „gewinnt mit drei Jahren
weniger Lebensalter nichts“. Das Beispiel zeigt das Gegenteil (68 gegen 73 Punkte, 15 statt 10 für Alter). Satz im Docstring
umformulieren („gewinnt 5 Punkte, weil …“).

**F7. Docstring „Beispiele der Grenzen“** (Zeilen 247 bis 252). Er nennt „35 und 36 Jahre (Anlage A), 30 und 31 (B), 40 und 41 (C)“,
das `example` prüft aber auch 45/46 (A) und 50/51 (B), dagegen nicht 40/41 (A), 40/41 (B) und 30/31 (C). Die Allsätze
`alter*_stufen` decken alles ab, der Docstring sollte aber stimmen.

**F8. Kopf, Aufzählung der Sätze:** `hoechstpunkte_scharf_a`, `_b`, `_c` stehen in Code-Schrift als `_b` und `_c`. Das sind
keine Namen; der Webseitenbau (`verify/check_links.sh`) löst sie auf und meldet sie oder verlangt einen Eintrag in
`site/code-ohne-api.txt`. Besser alle drei Namen ausschreiben.

**F9. `entgelt_schluesselkraft_grenze`, Beispiel (Zeilen 474 bis 479) und Kopf.** Der Fall der ungeraden Höchstbeitragsgrundlage
kommt mit dem Modell von Annahme 2 (`30 mal` tägliche Grundlage in Cent) nie vor, denn `30 * x` ist gerade. Der Satz ist für
beliebige `hbg : Nat` richtig; der Kopf sollte sagen, dass die Abrundungsfrage für die modellierte Grundlage nicht eintritt (der Satz
ist dann im Modell für `hbg = 30 * t` die Hälfte `15 * t`). Das Beispiel 693 001 ist als Rechenbeispiel zu kennzeichnen, nicht als Fall
des Modells.

**F10. `Fragen/AuslBGPunkte.lean`, `frage_phd_ueber_45`.** (a) „Ein Punkt weniger genügte nicht“: Der dritte Teil des Satzes ersetzt
Forschung und PhD durch ein MINT-Studium und kommt auf 60, also zehn Punkte weniger; „ein Punkt weniger“ folgt trivial aus „genau 70“
und ist nicht das, was der Satz zeigt. (b) Die Antwort stützt sich auf zwei Lesarten aus `AuslBG.Punkte` (zwei Halbjahre in Österreich
zu je 10 Punkten, Berufserfahrung „ausbildungsadäquat“; Forschungstätigkeit nachgewiesen), die in der Antwort nicht genannt werden;
„arbeite seit einem Jahr in Österreich“ sagt auch nichts über ausbildungsadäquate Erfahrung. Annahmen in der Antwort nennen.

**F11. `Fragen/AuslBGPunkte.lean`, `frage_ohne_qualifikation_anlage_a`.** Die Frage nennt „kein Studium“ und zugleich „ein ganzes Studium in
Österreich absolviert“; ein abgeschlossenes Diplom- oder Bachelor- und Masterstudium führt in der Regel zu einem Abschluss mit mindestens
vierjähriger Dauer (20 Punkte Qualifikation). Das Profil ist als Alltagsfall wenig stimmig. Besser: „ein Studium in Österreich begonnen,
aber (noch) keinen Abschluss“ oder das Studium in Österreich weglassen (dann 50 Punkte). Der Allsatz bleibt richtig. Der Anspruch „das
gilt für jede Eingabe“ stimmt nur im Modell mit `qualifikationA p = 0`.

**F12. `Fragen/AuslBGPunkte.lean`, `frage_sprachen_deckel`.** Die Antwort beruft sich auf `spracheBC_gedeckelt` (Allsatz), der Satz beweist
nur die Zahlenbeispiele per `decide`; Verweis stimmt mit dem Inhalt überein, aber der Lean-Satz verwendet den Allsatz nicht. Ferner
fehlt die Annahme, dass Französisch B1 und Spanisch B1 mit „B1“ nachgewiesen sind. Kleinigkeit.

**F13. Beispiel zu `zulassungHochqualifiziert_mono`** (Zeilen 546 bis 554): `forscherin` mit zusätzlicher Auszeichnung hat wegen des
Deckels von 40 Qualifikationspunkten dieselben Punkte (85); als Beispiel zu „Jede Verbesserung hilft“ zeigt es keinen Zuwachs, sondern
nur, dass `besser` gilt und die Zulassung bleibt. Der Docstring sollte den Deckel nennen.

## Geprüft und in Ordnung

* Tabellen: Anlage A (Studium 20/30/40, Gehalt 20/25/30, Forschung 20, Auszeichnung 20, Qualifikation höchstens 40; Erfahrung 1 und 10, höchstens 20;
  Sprache Deutsch oder Englisch A1 5, A2 10, weitere B1 je 5, höchstens 10; Alter 20/15/10; Studium in Österreich 5/10; Summe 100; Mindestpunkte 70).
  Anlage B (30; 1 und 2, höchstens 20; Deutsch 5/10/15, Englisch A2 5, B1 10, weitere je 5, höchstens 25; Alter 15/10/5; Summe 90, Zusatz 5; 55).
  Anlage C (20/25/30; Erfahrung wie B; Sprachen wie B; Alter 15/10; Summe 90, Zusatz 20 und 5; 55). Die Anlage-A-Zeile zur Erfahrung ist im
  Text mehrdeutig gesetzt („pro Halbjahr“ und „sechsmonatige Berufserfahrung in Österreich 1 10“); die Lesart steht als Annahme 4 in
  `AuslBG.Punkte`, im neuen Kopf aber nicht wiederholt (siehe F10b).
* `alter*_stufen`, `alter_antiton`, `punkte*_mono`, `zulassung*_mono*`: Richtung und Quantoren stimmen; Hilfsordnungen sind für die Sätze
  nötig und werden im Kopf als Ordnung des Moduls, nicht als Wertung des Gesetzes, ausgewiesen.
* `hoechstpunkte_scharf_*`: 100, 95 und 115 nachgerechnet.
* Zitate in „…“ stimmen mit dem Wortlaut in `AuslBG.Punkte` überein; ‚…‘ für eigene Begriffe; keine Aussage über Rechtsprechung über den
  Wortlaut hinaus.
* Wegen fehlendem Build nicht geprüft: Beweisskripte (`simp_all`, `omega` mit `min`/`max`, `decide` über Strukturen).

## Zahl der Funde

Klasse 1: 0. Klasse 2: 2 (F1, F2). Klasse 3: 3 (F3, F4, F5). Klasse 4: 8 (F6 bis F13).

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 `englisch_a1_nur_anlage_a` | umbenannt in `englisch_a1_beispiel_anlage_a`, Docstring nennt Beispiel und Gegenbeispiel, Kopf angepasst |
| F2 `fachkraft_ausbildung_nicht_durch_punkte_ersetzbar` | ersetzt durch `fachkraft_ohne_ausbildung_nie_zugelassen`: Allaussage über alle Profile (≠ zugelassen) plus Zeuge mit 95 Punkten; Verhältnis Parameter/Punktekriterium im Docstring |
| F3 `alter_sperrt_nicht` | Kopf und Docstring: Zeuge ist das Höchstprofil mit diesem Alter, nicht „Alter allein“ |
| F4 Überschrift Blaue Karte | Überschrift „Gehalt und Faktor“, `blaueKarte_gehalt_mono` im Kopf |
| F5 erzeugte Dateien | durch `python3 tools/module_erzeugen.py` im Integrationscommit |
| F6, F7 | Docstrings der Beispiele korrigiert (5 Punkte Gewinn; Grenzen 35/36, 45/46, 30/31, 50/51, 40/41) |
| F8 `_b`/`_c` | Namen ausgeschrieben |
| F9 ungerade Grundlage | Docstring: im Modell stets gerade, Beispiel zeigt nur die Rundungsrichtung |
| F10 bis F12 | Fragentexte angepasst (60 Punkte mit MINT, Lesart der Erfahrung, Profil ohne Abschluss, Zahlen als Beispiele) |
| F13 | Docstring: Qualifikation ist gedeckelt, der Satz sagt nur „nie sinkt“ |

Mutationstest (`tools/mutiere.py`, vor den Korrekturen): 88 Mutanten, 13 überlebt, alle gleichwertig: Ränge der obersten Stufe (Ordnung unverändert) sowie Zeugenprofile, deren Zahlen (Halbjahre, Alter) durch Deckel und Altersstufe dieselbe Punktzahl ergeben.
