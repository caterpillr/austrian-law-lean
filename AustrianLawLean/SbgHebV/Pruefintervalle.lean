import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Salzburg: Prüfintervalle, Erstprüfung und Abhilfefristen bei Hebeanlagen (Salzburger Hebeanlagenverordnung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Landesrecht, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Salzburger Hebeanlagenverordnung
(Gesetzesnummer 20001048): § 5 (`LSB40018856`, seit 20. Oktober 2016 unverändert), § 8 (`LSB40018859`, seit 20. Oktober 2016
unverändert), § 10 (`LSB40018861`), § 7 (`LSB40018858`), § 17 Abs 1 (`LSB40031532`; Inkrafttreten: 20. Oktober 2016; Abs 2 betrifft §§ 1 Abs 3, 2 Abs 1, 9, 14 und 15, nicht hier).

Zitate:
* **§ 5 Abs 1:** „Bei Aufzügen, Hebeeinrichtungen für Personen, Treppenschrägaufzügen und Hubtischen für die Beförderung von
  Personen, betretbaren Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich
  durchzuführen.“
* **§ 5 Abs 2:** „Bei nichtbetretbaren Güteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich
  jedoch um einen Kleingüteraufzug handelt zumindest einmal alle drei Jahre durchzuführen.“
* **§ 5 Abs 3:** „Die in Abs 1 und 2 genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei jedoch der
  Stichtag für die regelmäßige Überprüfung, der sich nach der Abnahmeprüfung richtet, unberührt bleibt.“
* **§ 7** (Ziele des 2. Abschnitts, `erfasst`): Prüfung und Nachrüstung „von bestehenden Aufzügen und Hebeeinrichtungen für Personen“.
* **§ 8 Abs 1:** Erfasst sind die Hebeanlagen, die „nicht nach den Bestimmungen der Aufzüge-Sicherheitsverordnung 1996 – ASV 1996,
  der ASV 2008 oder der ASV 2015 in Verkehr gebracht worden sind“.
* **§ 8 Abs 2 (Tabelle, Zeilen 1 bis 4):** „bis 1966“: „innerhalb eines Jahres ab Inkrafttreten dieser Verordnung“; „1967 bis 1983“:
  „innerhalb von zwei Jahren ab Inkrafttreten dieser Verordnung“; „1984 bis 1999“: „innerhalb von drei Jahren ab Inkrafttreten dieser
  Verordnung“; für Hebeanlagen, die nach den dort genannten ÖNORM-Positionen umgebaut wurden: „innerhalb von drei Jahren ab
  Inkrafttreten dieser Verordnung“.
* **§ 10 Abs 1 Z 3 (Auszug):** „… innerhalb eines den Maßnahmen entsprechenden und im Prüfbericht angeführten Zeitrahmens, jedenfalls aber
  innerhalb von sechs Monaten nach Aushändigung des Prüfberichts, zu planen und die Inspektionsstelle … nachweislich zu informieren.“
* **§ 10 Abs 1 Z 4 (Auszug):** Der Betreiber kann „innerhalb von zwei Monaten nach Verweigerung der Ergänzung des Prüfberichtes durch die
  Prüfstelle für Aufzüge die Behörde zur Entscheidung befassen, welche Abhilfemaßnahmen durchgeführt werden müssen.“
* **§ 10 Abs 3 Satz 1:** „Sofern der Betreiber die Planung der Abhilfemaßnahmen nicht rechtzeitig einleitet (Abs. 1 Z 3) oder die
  Abhilfemaßnahmen nicht rechtzeitig durchführt (Abs. 1 Z 5), hat die Inspektionsstelle nach Setzung einer Nachfrist von zwei Monaten
  die Behörde zu befassen.“
* **§ 17 Abs 1** (`LSB40031532`, Fassung LGBl. Nr. 83/2026): „Diese Verordnung tritt mit 20. Oktober 2016 in Kraft.“

## Geltungsbeginn

Die Verordnung gilt seit dem 20. Oktober 2016 (§ 17 Abs 1). Vor diesem Tag ist jedes Ergebnis `offen`. Ob sie schon vor ihrer
Kundmachung gilt, ist nicht geprüft (der Abruf nennt die LGBl. Nr. 84/2016, das Kundmachungsdatum wurde nicht gelesen).
Übergangsrecht: § 16 Abs 1 rechnet vorgezogene Überprüfungen, die den Anforderungen des 2. Abschnitts entsprechen, als
durchgeführt; die Funktionen beantworten nur die Frist, nicht ob eine frühere Prüfung zählt (nicht modelliert).
Frühjahr 2020: Die Überprüfungsfristen sind Pflichten des Betreibers, keine Verfahrens- oder Gerichtsfristen. Die Erstprüfungsfristen
enden 2017 bis 2019. Ob die COVID-19-Hemmungen auf Stichtage im März und April 2020 wirken, ist nicht geprüft; das Modell rechnet
ohne Hemmung, und das ist eine Lesart, die im Paket offen benannt ist.

## Lesarten

* **Stichtag (Lesart).** Der Stichtag ist der Tag, an dem die regelmäßige Überprüfung fällig wird; das Gesetz sagt nur, dass er
  sich „nach der Abnahmeprüfung“ richtet. Das Modell nimmt ihn als Eingabe und rechnet die folgenden Stichtage vom ersten, nicht
  vom Tag der Überprüfung („unberührt bleibt“).
* **Dreimonatsfrist (§ 5 Abs 3).** Sie gilt für Abs 1 und Abs 2 gleichermaßen. Das rechnerische Ende ist der Stichtag plus drei
  Monate. Ob es auf den nächsten Werktag verschoben wird, sagt der Text nicht: Die gemeinsame Regel der Aufzugsmodule
  (`Grundlagen/Fristende`, mit § 33 Abs 2 AVG als Maßstab) verschiebt es. Zwischen rechnerischem und verschobenem Ende ist das
  Ergebnis `offen`.
* **Kleingüteraufzug (§ 5 Abs 2).** Der Begriff steht in dieser Verordnung nicht; das Bundesrecht (HebeAnlG) ist hier nicht gelesen.
  Die Einstufung ist eine Eingabe (`kleingueter`).
* **Erfassung durch §§ 7 und 8 Abs 1 (Eingabe `erfasst`).** Der 2. Abschnitt gilt für Aufzüge und Hebeeinrichtungen für Personen
  (§ 7), und die Erstprüfung nur für Anlagen, die nicht nach ASV 1996, ASV 2008 oder ASV 2015 in Verkehr gebracht worden sind
  (§ 8 Abs 1). `erfasst` ist wahr, wenn beides feststeht. Ob ein Güteraufzug zu den „Aufzügen“ des § 7 gehört oder das „für
  Personen“ auch sie einschränkt, lässt der Satz offen; dann ist `erfasst` nicht zu setzen. Ohne `erfasst` gibt das Modell `offen`.
* **Umbau (§ 8 Abs 2, Eingabe `umgebaut`).** Ein Umbau nach den ÖNORM-Positionen fällt in die Umbau-Zeile (drei Jahre); ob er auch
  die Baujahr-Zeile ersetzt, sagt der Text nicht. Das Modell rechnet beide Lesarten. Stimmen sie überein, gilt das Ergebnis; sonst
  ist es `offen`.

## Rechtsprechung

Abfrage am 29. 12. 2026 (`ris.py judikatur`, ‚Hebeanlagenverordnung Salzburg § 5‘, je Gericht Justiz, VwGH, LVwG, VfGH): je 0 Treffer;
die Titelsuche im Zwischenspeicher ergab ebenfalls nichts. Keine Rechtssätze zitiert. Für § 8 und § 17 nicht eigens abgefragt
(offen im Paketbericht).

## Befunde

* **Keine Frist für Hubtische nur für Güter:** § 5 nennt Hubtische nur für die Beförderung von Personen. Ein Hubtisch nur für
  Güter hat keine Frist in dieser Verordnung; das Ergebnis ist `offen`, nicht „nein“.
* **Die Dreimonatsfrist gilt für beide Gruppen gleich:** Anders als im Steiermärkischen Hebeanlagengesetz (dort gilt § 9 Abs 4 nur
  für die Fristen in Abs 1 und 2, nicht für Abs 3) erfasst § 5 Abs 3 die nichtbetretbaren Güteraufzüge und die Kleingüteraufzüge
  ausdrücklich.

## Nicht modelliert

* § 4 und § 6 (Betriebskontrolle nach § 7 HBV 2009, nicht gelesen; Befreiung von Personen mit der Frist von 30 Minuten nach dem Notruf),
  § 3 (wesentliche Änderung), § 9 bis § 16 (sicherheitstechnische Prüfung, Prüfbereich, Abhilfemaßnahmen, Prüfstellen,
  Übergang). Die Vorschriften für CE-gekennzeichnete Aufzüge (§ 8 Abs 1) sind nicht modelliert.
* @nicht-modelliert 20001048/p10/abs1/satz1: Einleitung der Aufzählung der Schritte
* @nicht-modelliert 20001048/p10/abs2/satz2: Bescheid der Behörde nach weiterer Nachfrist
* @nicht-modelliert 20001048/p10/abs3/satz2: Entscheidung der Behörde über die Abhilfemaßnahmen
* @nicht-modelliert 20001048/p5/abs4: Prüfumfang nach ÖNORM B 2476-1
* @nicht-modelliert 20001048/p17/abs1-2: Inkrafttreten (`fassungAb`) und spätere Novellen
* @nicht-modelliert 20001048/p10/abs1/z1: Betrauung der Prüfstelle (Frist siehe `erstpruefungRechtzeitig`)
* @nicht-modelliert 20001048/p10/abs1/z2: Inhalt des Prüfberichts
* @nicht-modelliert 20001048/p10/abs1/z4/satz1-5: Prüfung der Maßnahmen durch Inspektionsstelle und Prüfstelle
* @nicht-modelliert 20001048/p10/abs1/z5: Kontrolle der Durchführung durch die Inspektionsstelle
* § 1 und § 2 (Stand der Technik, Brandschutz, Triebwerksräume): keine Fristen.
-/
-- Modultabelle: §§ 5, 8, 10, 17 Salzburger Hebeanlagenverordnung (Prüfintervalle, Erstprüfung, Abhilfefristen) | `dreimonatsfrist_nie_nein`, `sbg_hubtisch_nur_gueter_offen`, `abhilfe_planung_sechs_monate`

namespace AustrianLawLean.SbgHebV.Pruefintervalle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand
open AustrianLawLean.Grundlagen.Fristende

/-- Die Anlagengruppen nach § 5 Abs 1 und 2 (und die Lücke bei Hubtischen nur für Güter). -/
inductive Anlage where
  /-- Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für Personen, betretbare Güteraufzüge, Fahrtreppen
      und Fahrsteige (§ 5 Abs 1): jährlich. -/
  | jaehrlich
  /-- Nichtbetretbare Güteraufzüge, die kein Kleingüteraufzug sind (§ 5 Abs 2, erster Halbsatz): alle zwei Jahre. -/
  | nichtBetretbar
  /-- Nichtbetretbare Kleingüteraufzüge (§ 5 Abs 2, zweiter Halbsatz): alle drei Jahre. Die Einstufung ist eine Eingabe. -/
  | kleingueter
  /-- Hubtische nur für die Beförderung von Gütern: keine Gruppe des § 5. -/
  | hubtischNurGueter
  deriving DecidableEq, Repr

/-- Fassung ab dem Inkrafttreten (§ 17 Abs 1). -/
def fassungAb : Datum := ⟨2016, 10, 20⟩

/-- Abstand der regelmäßigen Überprüfung in Monaten nach § 5; `none`: keine Gruppe des Paragraphen.
    @key 20001048/p5/abs1
    @key 20001048/p5/abs2 -/
def intervallMonate : Anlage → Option Nat
  | .jaehrlich => some 12
  | .nichtBetretbar => some 24
  | .kleingueter => some 36
  | .hubtischNurGueter => none

/-- Ist die regelmäßige Überprüfung am Tag `tag` zum Stichtag `stichtag` rechtzeitig? Vor dem Inkrafttreten `offen`; ohne Gruppe
    `offen`; sonst bis drei Monate nach dem Stichtag „ja“ (§ 5 Abs 3), nach dem rechnerischen Ende „nein“ und dazwischen `offen`,
    wenn die Verschiebung auf den Werktag eine Lesart ist (`Grundlagen/Fristende`).
    @key 20001048/p5/abs3 -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb || tag.lt fassungAb then .offen
  else match intervallMonate anlage with
    | none => .offen
    | some _ => rechtzeitigZumStichtag stichtag tag

/-- Der nächste Stichtag nach dem `k`-ten Folgeabstand, vom ersten Stichtag an gerechnet (`unberührt bleibt`). -/
def folgeStichtag (anlage : Anlage) (erster : Datum) (k : Nat) : Option Datum :=
  (intervallMonate anlage).map fun m => naechsterStichtag erster m k

/-- Frist der Baujahr-Zeile von § 8 Abs 2 (ein, zwei oder drei Jahre ab dem Inkrafttreten); `none` bei Baujahr ab 2000. -/
def fristBaujahr (baujahr : Nat) : Option Datum :=
  if baujahr ≤ 1966 then some (fassungAb.plusJahre 1)
  else if baujahr ≤ 1983 then some (fassungAb.plusJahre 2)
  else if baujahr ≤ 1999 then some (fassungAb.plusJahre 3)
  else none

/-- Frist der Umbau-Zeile von § 8 Abs 2 (drei Jahre ab dem Inkrafttreten). -/
def fristUmbau : Datum := fassungAb.plusJahre 3

/-- Ist die Erstprüfung nach § 8 Abs 2 am Tag `tag` rechtzeitig? `erfasst` sind §§ 7 und 8 Abs 1 (Aufzug oder Hebeeinrichtung für Personen ohne CE-Inverkehrbringen nach ASV; sonst `offen`),
    `umgebaut` der Umbau nach den ÖNORM-Positionen. Gibt es zwei Lesarten mit verschiedenem Ergebnis, ist es `offen`. Vor dem
    Inkrafttreten `offen`; ohne Frist im Text (Baujahr ab 2000 ohne Umbau) `offen`.
    @key 20001048/p8/abs1
    @key 20001048/p8/abs2 -/
def erstpruefungRechtzeitig (baujahr : Nat) (umgebaut erfasst : Bool) (tag : Datum) : Wertung :=
  if !erfasst || tag.lt fassungAb then .offen
  else if umgebaut then
    let b := rechtzeitigMitOderOhneVerschiebung fristUmbau tag
    match fristBaujahr baujahr with
    | none => b
    | some f =>
      let a := rechtzeitigMitOderOhneVerschiebung f tag
      if a = b then a else .offen
  else match fristBaujahr baujahr with
    | none => .offen
    | some f => rechtzeitigMitOderOhneVerschiebung f tag

/-! ## § 10: Abhilfemaßnahmen -/

/-- **§ 10 Abs 1 Z 3**: Ist am Tag `tag` die Planung der Abhilfemaßnahmen samt Information der Inspektionsstelle rechtzeitig?
    `ausgehaendigt`: Aushändigung des Prüfberichts; `rahmenEnde`: Ende des im Bericht angeführten Zeitrahmens. Es gilt das frühere von
    Rahmen und sechs Monaten; das rechnerische Ende wird auf den Werktag verschoben (dazwischen `offen`).
    @key 20001048/p10/abs1/z3 -/
def planungRechtzeitig (ausgehaendigt rahmenEnde tag : Datum) : Wertung :=
  if ausgehaendigt.lt fassungAb || tag.lt ausgehaendigt then .offen
  else
    let sechs := ausgehaendigt.plusMonate 6
    rechtzeitigMitOderOhneVerschiebung (if rahmenEnde.lt sechs then rahmenEnde else sechs) tag

/-- **§ 10 Abs 1 Z 4**: Kann der Betreiber die Behörde noch befassen (zwei Monate nach Verweigerung der Ergänzung des Prüfberichts)?
    @key 20001048/p10/abs1/z4/satz6 -/
def behoerdeBefassenRechtzeitig (verweigert befasst : Datum) : Wertung :=
  if verweigert.lt fassungAb || befasst.lt verweigert then .offen
  else rechtzeitigMitOderOhneVerschiebung (verweigert.plusMonate 2) befasst

/-- **§ 10 Abs 2 und 3**: Muss die Inspektionsstelle die Behörde befassen? Nach einer Nachfrist von zwei Monaten ab `gesetzt`, wenn
    die Pflicht (Betrauung, Planung oder Durchführung) nicht erfüllt ist. Vor dem Ablauf `nein`.
    @key 20001048/p10/abs2/satz1
    @key 20001048/p10/abs3/satz1 -/
def inspektionsstelleMussBefassen (gesetzt tag : Datum) (erfuellt : Bool) : Wertung :=
  if gesetzt.lt fassungAb || tag.lt gesetzt then .offen
  else if erfuellt then .nein
  else match rechtzeitigMitOderOhneVerschiebung (gesetzt.plusMonate 2) tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja

/-! ## Sätze und Beispiele -/

/-- Aushändigung 2. März 2026: Planung bis 2. September 2026, auch wenn der Zeitrahmen länger ist; ein kürzerer Rahmen geht vor. -/
theorem abhilfe_planung_sechs_monate :
    planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 2⟩ = .ja ∧
      planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 3⟩ = .nein ∧
      planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ ⟨2026, 4, 3⟩ = .nein := by decide +kernel

example : planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ ⟨2026, 3, 1⟩ = .offen := by decide +kernel
example : behoerdeBefassenRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧ behoerdeBefassenRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    behoerdeBefassenRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ = .offen := by decide +kernel
example : inspektionsstelleMussBefassen ⟨2026, 4, 2⟩ ⟨2026, 6, 2⟩ false = .nein ∧
    inspektionsstelleMussBefassen ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ false = .ja ∧
    inspektionsstelleMussBefassen ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ true = .nein ∧
    inspektionsstelleMussBefassen ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ false = .offen := by decide +kernel


/-- Ohne Frist im Text (Hubtisch nur für Güter) ist nie etwas „nein“. -/
theorem sbg_hubtisch_nur_gueter_offen (s t : Datum) : rechtzeitig .hubtischNurGueter s t = .offen := by
  unfold rechtzeitig
  split <;> simp [intervallMonate]

/-- Die Dreimonatsfrist gilt für jede Gruppe mit Abstand: bis drei Monate nach dem Stichtag gibt es kein „nein“. -/
theorem dreimonatsfrist_nie_nein (a : Anlage) (s t : Datum) (hm : intervallMonate a ≠ none)
    (h : t.toTag ≤ (s.plusMonate toleranzMonate).toTag) (hs : s.lt fassungAb = false)
    (ht : t.lt fassungAb = false) : rechtzeitig a s t ≠ .nein := by
  unfold rechtzeitig
  rw [hs, ht]
  cases hi : intervallMonate a with
  | none => exact absurd hi hm
  | some _ =>
    simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
    exact nie_nein_bis_zum_rechnerischen_ende s t h

/-- Beispiel jährliche Überprüfung: Stichtag 10. August 2026 (Montag); bis 10. November 2026 „ja“, danach „nein“. -/
example : rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel Verschiebung: Stichtag 20. November 2026 (Freitag), rechnerisches Ende Samstag 20. Februar 2027, verschoben auf Montag
    22. Februar. Am Samstag „ja“, am Montag `offen` (Lesart der Verschiebung), am Dienstag „nein“. -/
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 20⟩ = .ja := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .offen := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Die Dreimonatsfrist gilt auch für die Zweijahres- und die Dreijahresgruppe. -/
example : rechtzeitig .nichtBetretbar ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig .kleingueter ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Vor dem Inkrafttreten ist nichts entschieden. -/
example : rechtzeitig .jaehrlich ⟨2016, 10, 19⟩ ⟨2016, 10, 19⟩ = .offen := by decide +kernel

/-- Ein Prüftag vor dem Inkrafttreten ist nicht entschieden, auch bei späterem Stichtag. -/
example : rechtzeitig .jaehrlich ⟨2016, 11, 1⟩ ⟨2016, 10, 1⟩ = .offen := by decide +kernel

/-- Folgestichtage: Der zweite jährliche Stichtag liegt zwei Jahre nach dem ersten. -/
example : folgeStichtag .jaehrlich ⟨2026, 8, 10⟩ 2 = some ⟨2028, 8, 10⟩ := by decide +kernel

/-- Zeilengrenzen der Tabelle: Baujahr 1967 (zwei Jahre), 1984 und 1999 (drei Jahre; Ende Sonntag, 20. Oktober 2019). -/
example : erstpruefungRechtzeitig 1967 false true ⟨2018, 10, 20⟩ = .ja ∧
    erstpruefungRechtzeitig 1967 false true ⟨2018, 10, 23⟩ = .nein := by decide +kernel
example : erstpruefungRechtzeitig 1984 false true ⟨2019, 10, 20⟩ = .ja ∧
    erstpruefungRechtzeitig 1999 false true ⟨2019, 10, 21⟩ = .offen ∧
    erstpruefungRechtzeitig 1999 false true ⟨2019, 10, 22⟩ = .nein ∧
    erstpruefungRechtzeitig 2000 false true ⟨2019, 10, 22⟩ = .offen := by decide +kernel

/-- Erstprüfung, Baujahr 1966, kein Umbau, erfasst: bis 20. Oktober 2017 (Freitag) „ja“, am Montag danach „nein“. -/
example : erstpruefungRechtzeitig 1966 false true ⟨2017, 10, 20⟩ = .ja := by decide +kernel
example : erstpruefungRechtzeitig 1966 false true ⟨2017, 10, 23⟩ = .nein := by decide +kernel

/-- Erstprüfung, Baujahr 1983: Ende Samstag 20. Oktober 2018, verschoben auf Montag 22. Oktober; am Samstag „ja“, am Sonntag
    `offen`. Heute ist sie längst verstrichen. -/
example : erstpruefungRechtzeitig 1983 false true ⟨2018, 10, 20⟩ = .ja := by decide +kernel
example : erstpruefungRechtzeitig 1983 false true ⟨2018, 10, 21⟩ = .offen := by decide +kernel
example : erstpruefungRechtzeitig 1983 false true ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Umbau-Lesart: Baujahr 1966 mit Umbau. Am 21. Oktober 2018 ist die Baujahr-Frist verstrichen, die Umbau-Frist (2019) nicht:
    das Ergebnis ist `offen`. -/
example : erstpruefungRechtzeitig 1966 true true ⟨2018, 10, 21⟩ = .offen := by decide +kernel

/-- Keine Erstprüfung nach § 8 für eine CE-Anlage (`erfasst` falsch): `offen`. Baujahr ab 2000 ohne Umbau: `offen`. -/
example : erstpruefungRechtzeitig 1966 false false ⟨2017, 10, 20⟩ = .offen := by decide +kernel
example : erstpruefungRechtzeitig 2005 false true ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- Fristen kurz nach dem Inkrafttreten und ein Ende am Sonntag (`offen` am Montag). -/
example : planungRechtzeitig ⟨2016, 11, 2⟩ ⟨2018, 1, 2⟩ ⟨2017, 1, 2⟩ = .ja ∧
    behoerdeBefassenRechtzeitig ⟨2017, 1, 2⟩ ⟨2017, 2, 2⟩ = .ja ∧
    inspektionsstelleMussBefassen ⟨2017, 1, 2⟩ ⟨2017, 1, 9⟩ false = .nein ∧
    inspektionsstelleMussBefassen ⟨2026, 7, 13⟩ ⟨2026, 9, 14⟩ false = .offen := by decide +kernel

end AustrianLawLean.SbgHebV.Pruefintervalle
