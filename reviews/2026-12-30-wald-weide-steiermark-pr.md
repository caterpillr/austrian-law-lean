# Review: Steiermärkisches Einforstungs-Landesgesetz 1983 (PR-Stand, 2026-12-30)

Gegenstand: `AustrianLawLean/StmkEinfG/Ablosung.lean`, `AustrianLawLean/Einforstung/Gemeinsam.lean`,
`AustrianLawLean/Fragen/WaldWeideSbgStmk.lean`. Grundlage: nur gespeicherte Texte und Trefferlisten; keine RIS-Abfrage, kein Build.
Klassen: 1 falsches Ergebnis, 2 erheblich, 3 geringfügig. Keine Rechtsauskunft.

## Eigene Antworten vor dem Lesen des Modells

1. Preis, vier Jahre, 10 %: Nein (§ 16 Satz 3). Modell gleich.
2. Fünf Kreuzer, vier Prozent, 250 Cent: **Offen** (§ 37 verlangt die Berücksichtigung der Geldentwertung seit 1914). Modell: Ja.
3. 25 Jahre Dachholz, feuersicheres Dach: Nein nach § 11 Abs 1 Satz 1; Urkunde bleibt vorbehalten. Modell gleich.

Die wörtlichen Zitate zu §§ 7, 11, 16, 22, 27, 30, 34 und 37 im Kopf von `Ablosung.lean` stimmen mit den Texten überein. Die Grenzwerte
(120 Monate, 150 Zehntel, 240 Monate, Zehntel, Hälfte, Zweifaches) sind richtig herum.

## Funde

### Klasse 1

**F1. `Fragen/WaldWeideSbgStmk.lean`, `frage_stmk_gegenleistung`: „Ja“ trägt nicht.** Die Ablösung von Gegenleistungen erfolgt nach § 37
„unter Berücksichtigung der Geldentwertung seit dem Jahre 1914“. Das Modell rechnet sie nicht und sagt trotzdem „Ja“, 250 Cent; die Antwort
nennt im selben Absatz selbst offen, ob die Entwertung enthalten ist. Wer das liest, hält 250 Cent für das Ablösekapital. Ebenso liefern
`gegenleistungKapitalStmk` (Docstring: „§ 22 Abs 2 mit § 37“) und `kapitalStmk` eine feste Zahl, obwohl eine Voraussetzung des § 37 fehlt
(auch `gegenleistung_vier_prozent_stmk` und der Befund „Gegenleistung“). Vorschlag: Antwort „Offen“ (250 Cent nur als Kapital ohne
Geldentwertung); Funktion so benennen oder die Entwertung als Eingabe mit offenem Ausgang führen.

### Klasse 2

**F2. `Ablosung.lean`, Kopf „Rechtsprechung“: die Angaben zur Suche stimmen nicht.** Der Kopf sagt, ungelesen seien Treffer zu §§ 7, 11, 16,
22, 27 und 37. Nach der Trefferliste derselben Suche gibt es auch ungelesene Rechtssätze zu **§ 34**: VwGH Ra 2025/07/0012 (L01, L02, Z 2),
Ro 2018/07/0046 (J02 bis J04, Z 2), Ra 2019/07/0065 (L09 Z 1, L13, L14) und Ra 2017/07/0140 (L03, Z 2). Ihr Text liegt nicht vor; ob sie
einer Lesart widersprechen, ist ungeprüft. Sie gehören als ungelesen benannt (oder gelesen).

**F3. `Ablosung.lean`, Kopf „Rechtsprechung“ und „Annahmen“ (§ 34): Ra 2015/07/0034 betrifft den Punkt doch.** Der gelesene Rechtssatz sagt,
Einforstungsrechte könnten in Geld abgelöst werden, „wenn sie nicht mehr erforderlich sind, oder - für den Fall weiterhin bestehender
Erforderlichkeit -, wenn für sie ein dauernder Ersatz gefunden wurde“. Das stützt die Lesart „Z 2 oder Z 3“ für die Steiermark. Der Kopf
sagt dagegen „keine Entscheidung über die modellierten Sätze“ und „betrifft nicht diesen Punkt“.

**F4. `Ablosung.lean`, „Befunde“, zweiter Punkt: widersprüchlich.** „Vorausbezug über den Urkundszeitraum hinaus steht einem neuen Eigentümer
nur entgegen, wenn er im Urkundszeitraum bleibt oder …“. Ein Bezug über den Zeitraum hinaus kann nicht darin bleiben. Richtig: Er kann dem
neuen Eigentümer nur entgegengehalten werden, wenn er im Grundbuch ersichtlich ist (§ 11 Abs 2 Satz 1). Die Funktion rechnet richtig.

**F5. `Ablosung.lean`, „Rechtsprechung“: interne Verweise im veröffentlichten Kopf.** „siehe `RIS-WANT.md`“, „`Stmk-20000917-cases.txt`“ und
„Nachtabfrage“ gibt es im Projekt nicht; ein Leser kann damit nichts nachprüfen.

### Klasse 3

- **F6** `brennholzStmk`: `urkundeAbweichend` wird vor `ausdruecklich` geprüft; steht die ausdrückliche Klausel fest, entscheiden Satz 3 und 4
  (1 zu 1), das Ergebnis ist aber `offen`, wenn jemand die Klausel zugleich als Abweichung einträgt. „Satz 4: 1 zu 1 in Festmetern“ ist
  Wortlaut, keine unbelegte Lesart.
- **F7** `brennholz_stmk_schluessel` und Befund „Brennholz“: Vergleich zweier Konstanten mit dem nicht modellierten, außer Kraft tretenden
  Salzburger Gesetz; steht als Schlüsselsatz in der Modultabelle. 1,79 gilt dort nur für lang ausgeformtes, im Festmaß gemessenes Holz.
- **F8** `dachholzVorausbezug`: „ähnliche Fälle ohne Grenze“ ist zweifelhaft; „Gleiches kann … bewilligt werden“ verweist eher auf den
  Vorausbezug samt den 20 Jahren. Das Ergebnis `offen` ist unschädlich, die Behauptung im Docstring und unter „Nicht modelliert“ nicht.
- **F9** „Rechtsprechung“, Ra 2022/07/0004: Der Rechtssatz beantwortet die Reihenfolge widerstreitender Anträge (Ermessen der Behörde); er
  macht daraus keine offene Frage zu § 34.
- **F10** `modellBeginnVorausbezug`: „§ 11 Abs 1 und 2 gelten seit 28. August 2008“. Nach § 68 Abs 6 wurde 2008 nur Abs 1a eingefügt; 2008
  ist der Beginn der geprüften Fassung, nicht der Regel.
- **F11** `Gemeinsam.lean`, Kopf: „mit dem … geltenden Zinsfuß“ steht so nicht im steirischen § 37 (Salzburger Wortlaut, für beide
  angeführt). `ab` wird nirgends verwendet.
- **F12** Tags: `p11/abs1/satz5` bezeichnet in Wahrheit Abs 1a; `p22/abs3/satz4`, `p27/abs4/satz2`, `p30/abs4/satz4` sind Anmerkungen zur
  Fassung (Zerlegungsartefakt). `@key p34/z1/satz2` wird nicht gerechnet, sondern dem Aufrufer überlassen.
- **F13** Kein Rechtsprechungssatz mit ECLI im Modul (AGENTS.md, Mindestumfang).

## Nachgelesen: als wirkungslos bzw. nicht modelliert geführte Abschnitte

§ 17 (Nutzholz-Vorausbezug bis 20 Jahre, Urkunde geht vor): berührt `dachholzVorausbezug` nicht zwingend, die Antwort der Frage 3 nennt nur
§ 11. § 26 (Ablösung unzulässig bei Gefährdung oder übereinstimmender Ablehnung): kein falsches Ergebnis, da die Ablösung in Geld nie „ja“
ist und die Zustimmungsfunktionen nur `nichtGeregelt` sagen. § 28 Satz 2 (Zustimmung des Verpflichteten bei Streubezugsrechten): ebenso durch
`nichtGeregelt` gedeckt. RS0126194 (Rechtsweg) und RS0128638 (Salzburg, Bindung der Rechtsnachfolger) widersprechen keiner Lesart.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Antwort ist „offen“; Funktionen heißen `gegenleistungKapitalOhneEntwertungStmk` und `kapitalOhneEntwertungStmk`, Befund angepasst. |
| F2 | Ungelesene Rechtssätze zu § 34 genannt. |
| F3 | Ra 2015/07/0034 als Stütze der Lesart „oder“ angeführt. |
| F4 | Befund neu gefasst. |
| F5 | Interne Verweise entfernt. |
| F6 | Die ausdrückliche Klausel geht vor; Satz 4 als Wortlaut bezeichnet. |
| F7 | Satz `brennholz_stmk_schluessel` und der Vergleich mit Salzburg entfernt. |
| F8 | Docstring zurückgenommen. |
| F9 | Beschreibung von Ra 2022/07/0004 berichtigt. |
| F10 | Docstring berichtigt. |
| F11 | Zitatzeichen entfernt; `ab` bleibt als Muster. |
| F12 | Nicht geändert (Schlüssel folgen der Zerlegung des Werkzeugs). |
| F13 | Nicht geändert: kein gelesener Rechtssatz entscheidet einen modellierten Satz. |
