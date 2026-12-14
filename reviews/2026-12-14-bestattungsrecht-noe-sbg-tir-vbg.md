# Semantische Prüfung: Landesbestattungsgesetze (NÖ BestG 2007, Sbg. LBG 1986, Vbg. BestG)

Geprüfte Dateien:
- `AustrianLawLean/NOeBestG/Fristen.lean`
- `AustrianLawLean/SbgLBG/Fristen.lean`
- `AustrianLawLean/VbgBestG/Fristen.lean`
- `AustrianLawLean/Fragen/BestattungRest.lean`
- `site/befunde.md`, `site/module.md`, `stand.json`

Geprüft gegen die gespeicherten RIS-Seiten der geltenden Fassungen (Stand 14. Dezember 2026) und die gespeicherten VwGH-Entscheidungen.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`≤`, `<`) in den Fristdefinitionen und Theoremen zeigen in die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/SbgLBG/Fristen.lean` — `erdbestattungGesamtW` (Z. 99–108)
- **Behauptung im Dateikopf (`## Lesarten`, Z. 31–32) und Rechtstext (§ 19 Abs 3 Satz 2, Abs 4 Sbg. LBG 1986):** Außerhalb der Regelfrist entscheidet die Ausnahmebewilligung der Bezirksverwaltungsbehörde (`ausnahme`); das Modell soll außerhalb der Regel nie „verboten“ ausgeben, wo das Gesetz eine Ausnahme vorsieht.
- **Tatsächlicher Lean-Code:**
  ```lean
  def erdbestattungGesamtW (stunden : Nat) (kuehlraumAufbewahrt : Bool) (geeignet : Wertung)
      (ausnahme : Wertung) : Wertung :=
    if stunden < 48 then ausnahme
    else if stunden < 96 then .ja
    else if decide (stunden ≤ 240) && kuehlraumAufbewahrt then geeignet
    else ausnahme
  ```
- **Warum das ein Fehler ist:** Im Zweig `96 ≤ stunden ≤ 240` und `kuehlraumAufbewahrt = true` gibt die Funktion unmittelbar `geeignet` zurück und schneidet den Parameter `ausnahme` vollständig ab. Ist der Kühlraum nicht als geeignet festgestellt (`geeignet = .nein`), entfällt lediglich der Aufschub nach § 19 Abs 4 Satz 1 — die allgemeine Ausnahmemöglichkeit des § 19 Abs 3 Satz 2 bleibt jedoch bestehen.
- **Gegenbeispiel:**
  - `erdbestattungGesamtW 120 true .nein .ja = .nein`, obwohl eine behördliche Ausnahme bewilligt ist (`ausnahme = .ja`). Ohne Kühlraum liefert dieselbe Stunde hingegen `erdbestattungGesamtW 120 false .nein .ja = .ja`.
  - `erdbestattungGesamtW 120 true .nein .offen = .nein`, obwohl die Ausnahme noch offen ist (`ausnahme = .offen`). Die Aufbewahrung in einem nicht festgestellten Kühlraum verschlechtert das Ergebnis also gegenüber gar keinem Kühlraum und erzeugt ein `.nein`, wo der Wortlaut eine Ausnahme zulässt.

### 2. `AustrianLawLean/VbgBestG/Fristen.lean` — `bestattungZulaessigW` (Z. 87–93), `## Befunde` (Z. 53–54), `ohne_genehmigung_bei_offener_klaerung` (Z. 116–121) sowie `AustrianLawLean/Fragen/BestattungRest.lean` — `frage_vbg_80_stunden_klaerung_offen` (Z. 56–62)
- **Behauptung in Prosa und Frage:**
  - `VbgBestG/Fristen.lean` (`## Befunde`, Z. 53–54): „Liegt eine offene Klärung vor, ist eine Bestattung nach der Frist ohne Genehmigung zulässig.“
  - `Fragen/BestattungRest.lean` (`frage_vbg_80_stunden_klaerung_offen`, Z. 56–59): „Wie vorige Frage, aber die Todesursache ist noch nicht geklärt und die Staatsanwaltschaft hat keine Einwände. Ist die Bestattung nach 80 Stunden auch ohne Genehmigung zulässig? **Antwort:** Ja, nach § 22 Abs 1 letzter Satz Vbg. BestG ist keine Genehmigung nötig, wenn die Klärung der Todesursache noch nicht abgeschlossen ist.“
- **Widerspruch zum Rechtstext:** § 22 Abs 1 letzter Satz Vbg. BestG lautet: „Eine solche Genehmigung ist nicht erforderlich, wenn die Leiche nicht rechtzeitig bestattet werden kann, weil die Maßnahmen zur Klärung der Todesursache (§ 9 Abs. 2) nicht abgeschlossen sind oder von der Staatsanwaltschaft Einwände gegen die Vornahme der Bestattung erhoben werden (§ 10 Abs. 2).“ Die Bestimmung befreit lediglich von der **Genehmigungspflicht des Bürgermeisters für die Fristüberschreitung**, weil die Leiche aus diesen Gründen nicht rechtzeitig bestattet werden *konnte*. Sie macht die Bestattung **während** noch offener Klärung der Todesursache (oder gar bei Einwänden der Staatsanwaltschaft) gerade **nicht** zulässig: Nach § 10 Abs 2 Vbg. BestG darf der Totenbeschauschein erst ausgestellt werden, wenn die Klärung abgeschlossen ist bzw. kein Einwand der Staatsanwaltschaft besteht, und nach § 24 Abs 3 und § 25 Abs 2 darf ohne Totenbeschauschein nicht bestattet werden.
- **Gegenbeispiel:** `bestattungZulaessigW false 80 true .nein = .ja` wird in `frage_vbg_80_stunden_klaerung_offen` als „Bestattung ist zulässig“ bei noch ungeklärter Todesursache ausgegeben — und laut `## Lesarten` (Z. 35–36) deckt `klaerungOffen = true` auch Einwände der Staatsanwaltschaft ab, sodass das Modell sogar bei staatsanwaltschaftlichem Einwand `bestattungZulaessigW = .ja` liefert.

### 3. `AustrianLawLean/NOeBestG/Fristen.lean` — `bestattungsfristW` (Z. 90–93) und Beispiel Z. 131
- **Tatsächlicher Lean-Code:**
  ```lean
  def bestattungsfristW (kuehl : Bool) (n : Nat) (aufschubGeeignet : Wertung) : Wertung :=
    if n ≤ bestattungsfristTage kuehl then .ja
    else if n ≤ 10 then .nein
    else aufschubGeeignet
  ```
- **Widerspruch zum Rechtstext / Nicht-Monotonie:** Nach § 11 Abs 1 NÖ BestG 2007 gilt ohne geeignete Kühl- oder Konservierungsmöglichkeiten eine Frist von 4 Tagen, mit solchen eine Frist von 10 Tagen; nach § 11 Abs 2 ist ein „Aufschub der Bestattung über zehn Tage“ zulässig, wenn durch geeignete Maßnahmen eine ausreichende Verzögerung der Verwesung gewährleistet ist. Im Modell führt `kuehl = false` (keine geeigneten Kühl- oder Konservierungsmöglichkeiten) dazu, dass eine Bestattung am 5. bis 10. Tag auch bei `aufschubGeeignet = .ja` als `.nein` gewertet wird, ab dem 11. Tag aber plötzlich wieder `.ja` wird.
- **Gegenbeispiel:** `bestattungsfristW false 10 .ja = .nein` (Z. 119), aber `bestattungsfristW false 12 .ja = .ja` (ausdrücklich als Beispiel in Z. 131). Ein bloßes Zuwarten von Tag 10 auf Tag 12 macht eine ohne Kühlung unzulässige Bestattung nach dem Gesetz nicht zulässig.

### 4. `AustrianLawLean/VbgBestG/Fristen.lean` — `## Rechtsprechung` (Z. 40–42)
- **Behauptung im Dateikopf:** „Keine Entscheidung nennt die 72-Stunden-Frist des § 22 Abs 1. Der VwGH 2001/11/0286 (18. März 2003) zitiert eine ältere Fassung von § 7 Abs 1 (Angehörige ‚berechtigt und verpflichtet‘), die nicht mehr gilt; er ist deshalb nicht als Rechtssatz zum geltenden Recht gezählt.“
- **Widerspruch zu den Quellen:**
  1. Das Erkenntnis VwGH 2001/11/0286 (18. März 2003) nennt und zitiert **sehr wohl** die 72-Stunden-Frist des § 22 Abs 1 Vbg. BestG — sowohl in der Wiedergabe des Vorstellungsbescheids der BH Bludenz als auch in den eigenen Erwägungen unter Punkt 1.2 („§ 22 Bestattungspflicht (1) Jede Leiche muss spätestens 72 Stunden nach Eintritt des Todes oder nach ihrer Auffindung oder Enterdigung bestattet werden. ...“).
  2. Die Passage „Angehörige ‚berechtigt und verpflichtet‘“ stammt **nicht** aus § 7 Abs 1 (§ 7 regelt die Durchführung der Totenbeschau), sondern aus **§ 3 Abs 1** Vbg. BestG („Die Angehörigen eines Verstorbenen sind berechtigt und verpflichtet, für die Bestattung (§ 22) der Leiche … zu sorgen.“) — und dieser Wortlaut gilt im geltenden Vbg. BestG unverändert fort.

### 5. `AustrianLawLean/VbgBestG/Fristen.lean` — `## Nicht modelliert` (Z. 58–62)
- **Behauptung im Dateikopf:**
  - „Die Pflicht zur Anzeige nach § 7 und § 6 (Todesfallanzeige an den Bürgermeister, Todesbescheinigung)“
  - „und die Bestattungsanlage (§§ 23 ff).“
  - „Die Aufbahrung nach § 26 (48-Stunden-Grenze außerhalb eines Raumes)“
- **Widerspruch zum Gesetzestext:**
  - Die Todfallsanzeige an den Bürgermeister steht in **§ 5**, nicht in § 7 (§ 7 ist Durchführung der Totenbeschau).
  - Bestattungsanlagen sind erst ab **§ 28** geregelt (III. Hauptstück); §§ 23–26 betreffen Bestattungsart, Erdbestattung, Feuerbestattung und Enterdigung.
  - Die Aufbahrung mit der 48-Stunden-Grenze außerhalb eines Raumes steht in **§ 16 Abs 3**, nicht in § 26; **§ 26** regelt die **Enterdigung**.

### 6. `AustrianLawLean/SbgLBG/Fristen.lean` — `## Nicht modelliert` (Z. 59)
- **Behauptung im Dateikopf:** „Bestimmung der Bestattungsart und des Bestattungsortes (§ 18 Abs 1 bis 3), Vorsorge für die Bestattung (§ 17), Kosten.“
- **Widerspruch zum Gesetzestext:**
  - Bestimmung der Bestattungsart und des Bestattungsortes steht im Sbg. LBG 1986 in **§ 15 Abs 1 bis 3** (nicht § 18; § 18 hat keine Absätze und regelt „Aufbahrung der Leiche“).
  - Vorsorge für die Bestattung steht in **§ 16** (nicht § 17; § 17 regelt „Leichenhalle (Leichenkammer)“).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 7. `site/befunde.md` — Z. 331 („Drei Landesgesetze, drei Zeitpunkte“)
- **Behauptung:** „Die Kühlung verlängert die Frist in allen drei Ländern; in Salzburg ist die Regel nur eine Regel, die die Bezirksverwaltungsbehörde durchbrechen kann.“
- **Was tatsächlich bewiesen ist:**
  - Es gibt keinen länderübergreifenden Lean-Satz, und der Befund nennt im Gegensatz zu den übrigen Einträgen in `site/befunde.md` keinen einzigen Satznamen in Backticks.
  - In `NOeBestG/Fristen.lean` (`kuehlung_verlaengert`, Z. 96–99) und `VbgBestG/Fristen.lean` (`kuehlung_verlaengert`, Z. 96–99) beweisen die Sätze jeweils nur schwache Monotonie (`bestattungRechtzeitig false x = true → bestattungRechtzeitig true x = true`, also lediglich, dass Kühlung die Frist nicht verkürzt — nicht, dass sie sie strikt verlängert).
  - In `SbgLBG/Fristen.lean` (`kuehlraum_verlaengert`, Z. 125–130) bewirkt die Aufbewahrung im Kühlraum für `96 ≤ h ≤ 240` nur das Ergebnis `geeignet` — die Frist verlängert sich in Salzburg also nicht durch bloße Kühlung, sondern nur bei behördlich festgestellter Eignung des Kühlraums (§ 19 Abs 4 Satz 3).

### 8. `AustrianLawLean/NOeBestG/Fristen.lean` — `nein_zwischen_fuenf_und_zehn` (Z. 116–120) und `## Befunde` (Z. 49–50)
- **Behauptung:** „Zwischen dem fünften und dem zehnten Tag ohne Kühlung ist die Bestattung nicht rechtzeitig, und die Wertung des Aufschubs kommt gar nicht zum Zug: Das Ergebnis ist `nein`, auch wenn der Aufschub geeignet wäre.“
- **Was der Satz tatsächlich beweist:** `bestattungsfristW false 7 .ja = .nein ∧ bestattungsfristW false 10 .ja = .nein`. Es werden nur zwei Einzelwerte (`n = 7` und `n = 10`) für `aufschubGeeignet = .ja` geprüft, nicht die allgemeine Aussage `∀ n w, 5 ≤ n → n ≤ 10 → bestattungsfristW false n w = .nein`.

### 9. `AustrianLawLean/NOeBestG/Fristen.lean` — `offen_nur_nach_zehn` (Z. 122–125) und `## Befunde` (Z. 51–52)
- **Behauptung in `## Befunde`:** „Vor dem elften Tag entscheidet das Gesetz selbst; ab dem elften Tag ist es die Wertung des Aufschubs.“
- **Was der Satz tatsächlich beweist:** `∀ kuehl : Bool, ∀ n : Nat, n < 11 → bestattungsfristW kuehl n .offen ≠ .offen`. Der zweite Teil („ab dem elften Tag ist es die Wertung des Aufschubs“, also `∀ kuehl n w, 11 ≤ n → bestattungsfristW kuehl n w = w`) wird im Satz nicht mitbewiesen (nur zwei Einzelbeispiele in Z. 131–132).

### 10. `AustrianLawLean/SbgLBG/Fristen.lean` — `kuehlraum_verlaengert` (Z. 124–130) und `## Befunde` (Z. 50–51)
- **Behauptung:** Docstring: „Der Kühlraum verlängert die Beerdigung bis zur 240. Stunde, nur bei Aufbewahrung im Kühlraum.“ `## Befunde`: „Der Kühlraum verlängert die Beerdigung bis zur 240. Stunde, aber nur bei Aufbewahrung in geeigneter Einrichtung (`kuehlraum_verlaengert`): Ohne Aufbewahrung im Kühlraum bleibt die 96-Stunden-Grenze.“
- **Was der Satz tatsächlich beweist:** `erdbestattungGesamtW h true g a = g` (für `96 ≤ h ∧ h ≤ 240`). Der „nur“-Teil (Fall `kuehlraumAufbewahrt = false`, also `erdbestattungGesamtW h false g a = a`) fehlt im Satz und ist nur durch ein Einzelbeispiel für `h = 120` (Z. 145) belegt.

### 11. `AustrianLawLean/SbgLBG/Fristen.lean` — `nach_zehn_tagen_nur_ausnahme` (Z. 132–136) und `## Befunde` (Z. 52)
- **Behauptung:** Docstring: „Nach zehn Tagen (240 Stunden) ist eine Erdbestattung nur mit Ausnahme zulässig, auch im Kühlraum.“ `## Befunde`: „Ein Fall über zehn Tage ist nie `ja` ohne Ausnahme (`nach_zehn_tagen_nur_ausnahme`).“
- **Was der Satz tatsächlich beweist:** `erdbestattungGesamtW 241 k g a = a` — nur den einzelnen Zeitpunkt `h = 241`, nicht allquantifiziert für alle `h > 240` (`∀ h, 240 < h → erdbestattungGesamtW h k g a = a`).

### 12. `AustrianLawLean/VbgBestG/Fristen.lean` — `## Befunde` zu `kuehlung_verlaengert` (Z. 46–47) und `totenbeschau_grenze` (Z. 50–52)
- **Behauptung zu `kuehlung_verlaengert`:** „Die Frist ist mit Kühlung mehr als dreimal so lang (`kuehlung_verlaengert`): 72 gegen 240 Stunden.“ Der Satz `kuehlung_verlaengert` (Z. 96–99) beweist jedoch nur `bestattungRechtzeitig false h = true → bestattungRechtzeitig true h = true`, also weder die Fristlänge `240` noch das Verhältnis `> 3×` (`3 * 72 < 240`).
- **Behauptung zu `totenbeschau_grenze`:** „Die Totenbeschau hat eine eigene, kürzere Frist (`totenbeschau_grenze`): 12 Stunden nach Kenntnis des Todfalles; die Bestattungsfrist des § 22 Abs 1 läuft dagegen ab Eintritt, Auffindung oder Enterdigung.“ Der Satz `totenbeschau_grenze` (Z. 112–114) beweist nur `totenbeschauRechtzeitig 12 = true ∧ totenbeschauRechtzeitig 13 = false`, keinen Vergleich mit der Bestattungsfrist.

---

## Klasse 4 — Kleinere Unschärfen

### 13. `AustrianLawLean/SbgLBG/Fristen.lean` — `## Befunde` (Z. 48–49) und Zitat § 20 Abs 2 (Z. 26–27)
- **Off-by-one im Befundtext (Z. 48–49):** „Ein Fall vor der 48. und einer **nach der 96. Stunde** hängen nur an der Wertung der Ausnahme.“ Im Modell (`erdbestattungLage`, Z. 87–90; `inRegel_iff`, Z. 111) liegt bereits `h = 96` außerhalb der Regel (`48 ≤ h < 96`, `erdbestattungLage 96 = .nachRegel`), also *ab* 96 Stunden, nicht erst *nach* 96 Stunden.
- **Nicht gekennzeichnete Auslassung im Zitat § 20 Abs 2 (Z. 26–27):** Im Dateikopf steht `Für die Feuerbestattung sind „die Bestimmungen des § 19 Abs 3 bis 5 sinngemäß anzuwenden“`. Der RIS-Wortlaut lautet: „Die Bestimmungen des § 19 Abs 3 bis 5 **sind auf die Feuerbestattung** sinngemäß anzuwenden.“ Die Auslassung innerhalb der Anführungszeichen ist nicht durch `[…]` kenntlich gemacht.

### 14. `AustrianLawLean/NOeBestG/Fristen.lean` (Z. 32), `AustrianLawLean/SbgLBG/Fristen.lean` (Z. 33–34, 71, 147), `AustrianLawLean/VbgBestG/Fristen.lean` (Z. 31–32, 49, 72, 101, 106, 111) — Ordinalzahl-Formulierung bei Stundengrenzen
- Die Modelle zählen abgelaufene volle Stunden `h` (`3 ≤ h`, `h ≤ 12`, `h ≤ 24`, `48 ≤ h < 96`, `h ≤ 72`, `h ≤ 240`), was zu den Grenzbeispielen (`2/3`, `12/13`, `24/25`, `47/48`, `95/96`, `72/73`, `240/241`) passt. In den Lesarten und Docstrings wird `h = N` jedoch wiederholt als „die dritte Stunde“, „am 24. Stunde“, „in der 48. Stunde“, „in der 72. Stunde“ bezeichnet. Streng genommen liegt z. B. die 3. Stunde zwischen Stunde 2 und 3 (also *vor* Ablauf von 3 Stunden) und die 48. Stunde zwischen Stunde 47 und 48 (also *vor* Ablauf von 48 Stunden); gemeint ist jeweils „nach Ablauf von N Stunden“.

---

## Geprüft und ohne Befund

- **Dokumentnummern, Gesetzesnummern und Inkrafttretensdaten** in allen drei Modulen und in `stand.json` (`LNO40014719`, `LNO40014724`, `LSB12005867`, `LSB12005880`, `LSB40020418`, `LVB40005454`, `LVB40033028`) stimmen mit den gespeicherten RIS-Seiten überein.
- **Wörtliche Gesetzeszitate** der sieben Normstellen (§ 6 Abs 1 und § 11 Abs 1–2 NÖ BestG 2007; § 6 Abs 1 und § 19 Abs 3–4 Sbg. LBG 1986; § 7 Abs 1 und § 22 Abs 1 Vbg. BestG) stimmen mit den RIS-Seiten überein (bis auf die unter Fund 13 genannte Auslassung in § 20 Abs 2 Sbg. LBG 1986).
- **Tageszählung und Grenzpaare** für NÖ (`4/5` und `10/11` Tage, `24/25` Stunden), Salzburg (`2/3`, `47/48`, `95/96` Stunden) und Vorarlberg (`12/13`, `72/73`, `240/241` Stunden) stimmen mit den jeweils dokumentierten Lesarten überein.
- **Bezeichner in `site/module.md`** existieren sämtlich unter exakt diesen Namen.

Funde: Klasse 1: 0, Klasse 2: 6, Klasse 3: 6, Klasse 4: 2

---

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Sbg, `erdbestattungGesamtW`) | Berechtigt. Kühlraum-Zweig ist jetzt `Wertung.oder geeignet ausnahme`; Satz `ohne_kuehlraum_nur_ausnahme` und `kuehlraum_verlaengert` (mit `oder`) ergänzt. |
| 2 (Vbg, `bestattungZulaessigW`, Klärung) | Berechtigt. Bei offener Klärung und überschrittener Frist ist das Ergebnis `offen` (`klaerung_offen_offen`); die Zulässigkeit hängt an § 10 Abs 2, das nicht modelliert ist. Frage `frage_vbg_80_stunden_klaerung_offen` auf `offen` umgestellt. |
| 3 (NÖ, `bestattungsfristW` nicht monoton) | Teilweise. Der Befund „ein bloßes Zuwarten … ist nicht zulässig“ war nicht Teil des Gesetzes, sondern Lesart: § 11 Abs 2 gilt ab dem elften Tag mit geeigneten Maßnahmen. Die Nicht-Monotonie ist jetzt ausdrücklich im Dateikopf beschrieben (`ab_elftem_tag_wertung`). Kein Modellwechsel. |
| 4 (Vbg, Rechtsprechung) | Berechtigt. Der Kopf nennt den VwGH 2001/11/0286 nur als Wortlautquelle; die Aussage „keine Entscheidung nennt die Frist“ ist auf „keine gefundene Entscheidung legt die Frist aus“ eingeschränkt. |
| 5 (Vbg, Nicht modelliert) | Berechtigt. § 5 (Todfallsanzeige), § 16 Abs 3 (Aufbahrung, 48 Stunden), III. Hauptstück (Bestattungsanlagen) statt der falschen Nummern. |
| 6 (Sbg, Nicht modelliert) | Berechtigt. Bestattungsart § 15 Abs 1 bis 3, Vorsorge § 16. |
| 7 (`befunde.md`, „allen drei Ländern“) | Berechtigt. Befund umformuliert: Kühlung verlängert in NÖ und Vbg, in Salzburg nur als zweiter Weg neben der Ausnahme. |
| 8 (NÖ, Fünf-bis-zehn-Tage-Satz nur zwei Werte) | Berechtigt. `nein_zwischen_fuenf_und_zehn` ist jetzt allquantifiziert über `Wertung` und `n`. |
| 9 (NÖ, „ab dem elften Tag Wertung“) | Berechtigt. Eigener Satz `ab_elftem_tag_wertung` für alle `kuehl` und `w`. |
| 10 (Sbg, `kuehlraum_verlaengert` nur „true“) | Berechtigt. `ohne_kuehlraum_nur_ausnahme` ergänzt. |
| 11 (Sbg, `nach_zehn_tagen_nur_ausnahme` nur 241) | Berechtigt. Jetzt für alle `h` mit `240 < h`. |
| 12 (Vbg, „dreimal so lang“, Totenbeschau-Befund) | Berechtigt. Strikte Aussage `kuehlung_verlaengert_strikt` (200 Stunden) ergänzt; Befund zur Totenbeschau beschreibt nur, was der Satz beweist. |
| 13 (Sbg, „nach der 96. Stunde“; Zitat § 20 Abs 2) | Berechtigt. Befund auf „ab 96 Stunden“ korrigiert; Zitat wörtlich mit „Die Bestimmungen des § 19 Abs 3 bis 5 sind auf die Feuerbestattung sinngemäß anzuwenden.“ |
| 14 (Ordinalzahlen bei Stundengrenzen) | Teilweise. Die Lesarten sind auf „nach Ablauf von N Stunden“ umgestellt; die Ordinalzahlen in den Befunden bleiben nur dort, wo sie wörtlich als Beispiel stehen. |

Gate nach den Korrekturen: `GATE OK`.
