# Zweitreview: MilStG §§ 10, 11, 13, 15, 16, 18–38 und Fragen (31. 12. 2026)

Keine Rechtsauskunft. Nichts gebaut, nichts im Repository geändert. Klasse 1 = falsches Ergebnis, 2 = irreführend oder Bedingung fehlt, 3 = klein.
Ohne Fund: alle Strafrahmen und Schwellen der §§ 10, 11, 13, 16, 18–27, 29–38 gegen den RIS-Text; `Einsatz.gruppe` (Abs 1/3/4); Zahl der anderen Soldaten; Subsidiaritätsklauseln. Die Rechtssatzzitate wurden nicht erneut abgeglichen.

## Klasse 1

1. `Fragen/MilStGBesondererTeil.lean`, `frage_einsatz_furcht`. Die Frage sagt nur „befolgen einen Befehl nicht“, die Antwort „schwerer Ungehorsam, ein bis fünf Jahre“.
   Bloße Nichtbefolgung ist kein Ungehorsam: § 12 verlangt Auflehnung, Verharren trotz Abmahnung oder eine Gefahr (Abs 2); hier ist `folge = .nein`. Ohne Z 1 oder Z 2 gibt es weder § 12 noch §§ 14, 38 (dazu § 17).
   Vorschlag: Frage: „… und verharren trotz Abmahnung im Ungehorsam, obwohl der Befehl rechtmäßig ist …“.

2. Dieselbe Datei, `frage_taeuschung_fuenf_tage`. Auf „strafbar nach dem Militärstrafgesetz?“ antwortet sie „Nein, nicht nach dieser Bestimmung“ und nennt nur das Disziplinarrecht.
   Wer fünf Tage der Truppe fernbleibt, erfüllt dem Wortlaut nach § 8 (mehr als 24 Stunden, bis sechs Monate); auch die Täuschung ändert am Wortlaut „fernbleibt“ nichts. (Das Verhältnis von § 8 zu § 11 habe ich nicht in der Judikatur geprüft.)
   Vorschlag: Frage auf § 11 beschränken und in der Antwort § 8 nennen; im Satz `abwesenheitRahmen ⟨2026,3,1⟩ true true false 120 = .bisZu 6` ergänzen.

## Klasse 2

3. `MilStG/Einsatz.lean`, `einsatzRahmen`: `folge` ist frei, obwohl sie bei manchen Delikten zum Tatbestand gehört.
   `.p24a2f1/.p24a2f2`, `.p29f1/.p29f2`, `.p13`, `.p25`, `.p27f2`, `.p32` setzen die Gefahr des § 38 Abs 1 Z 1 voraus. `einsatzRahmen t .litA .p24a2f2 .nein .nein false .nein false` gibt `keinTatbestand`; richtig sind 1–10 Jahre (`vonBis 12 120`). Ebenso `.p13 .nein .nein`: richtig `bisZu 36`.
   Vorschlag: für diese Delikte `folge` auf `.ja` setzen (Funktion `folgeImTatbestand : Delikt → Bool`), mit Beispiel; bei §§ 27 f2, 32 usw. genügt das, weil ihre Gefahr in Z 1 liegt.

4. Ebenda, Parameter `pflichtverletzt` (`Bool`) und Satz `abs2z2_jeder_einsatz`, zweiter Teil.
   Jede Tat eines Soldaten nach §§ 7–37 verletzt eine Dienstpflicht. Der Satz behauptet für `.andererEinsatz .p14 .ja .ja false` `keinTatbestand`; für eine echte Tat nach § 14 sind es nach Abs 2 Z 2 aber 1–5 Jahre. Gleiches gilt für `.litA .p35 .ja .ja false` (`bisZu 36` statt `vonBis 12 60`).
   Vorschlag: `pflichtverletzt || delikt ≠ .sonstige` rechnen (Ausnahme Taten vor Dienstantritt, `p10a3*`, `p11a3*`); zweiten Teil des Satzes ersetzen.

5. `MilStG/Entziehung.lean`, `taeuschung_nur_aufschub` und Befund 3. Der Docstring sagt „erfüllt Abs 2 nicht“, der Satz zeigt aber nur `keinTatbestand` bei fünf Tagen und `entzogen = false`, also dass Abs 1 nicht greift. Das hängt nicht an der Absicht.
   Vorschlag: mit 90 Tagen zeigen: `taeuschungRahmen ⟨2026,3,1⟩ false false true false .ja 90 = .bisZu 12` (nicht `vonBis 6 60`).

## Klasse 3

6. `MilStG/Vorgesetzte.lean`, Kopf: „Vorsatz ist nötig“ steht nach „alle fünf“; § 33 genügt Fahrlässigkeit. Vorschlag: „Bei §§ 34–37 ist Vorsatz nötig; § 33 genügt Fahrlässigkeit.“
7. `frage_kameradschaftsdiebstahl`: „eine Sache wegnehmen“ ist ohne Bereicherungsvorsatz kein Diebstahl (§ 127 StGB); strengere StGB-Qualifikationen (etwa Einbruch in den Spind) bleiben unerwähnt. Vorschlag: „stehlen“ und ein Halbsatz zum StGB.
8. `frage_wache_einsatz` und Befund 1 in `Dienstpflichten`: Die Antwort nennt als „strengen Rahmen“ bis fünf Jahre. Mit Gefahr im Einsatz nach lit a sind es nach § 38 Abs 1 ein bis zehn Jahre. Vorschlag: diesen Halbsatz ergänzen.
9. „Nicht modelliert“ der Module: Versuch und Beteiligung (§§ 12, 15 StGB) fehlen; etwa § 10 Abs 1 bei genau 24 Stunden gibt `keinTatbestand`, obwohl ein Versuch in Betracht kommt. Vorschlag: einen Punkt „Versuch nicht gerechnet“ ergänzen.

## Zum ersten Review
Die Erledigungen K1-1 bis K2-5 sind im Code vorhanden. Offen blieben die Voraussetzung des § 12 im Fragetext (Fund 1, in K1-1 schon angedeutet) und der schwache Satz zu RS0087351 (Fund 5, zu K2-3).

## Erledigung

* Klasse 1: beide Fragen berichtigt (Verharren trotz Abmahnung; § 8 neben § 11).
* Klasse 2: in `einsatzRahmen` folgen die Gefahr und die Pflichtverletzung aus dem Delikt, wo sie zum Tatbestand gehören; Beispiele dazu; Beispiel zu § 11 Abs 1 bei langer Entziehung ergänzt.
* Klasse 3: Kopf von `Vorgesetzte`, Antworten zu Diebstahl und Wache, Befund zu § 24 und „Nicht modelliert“ (Versuch, Beteiligung) ergänzt.
