import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Salzburg: Prüfintervalle und Erstprüfung von Hebeanlagen (Salzburger Hebeanlagenverordnung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Landesrecht, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Salzburger Hebeanlagenverordnung
(Gesetzesnummer 20001048): § 5 (`LSB40018856`, seit 20. Oktober 2016 unverändert), § 8 (`LSB40018859`, seit 20. Oktober 2016
unverändert), § 17 Abs 1 (Inkrafttreten: 20. Oktober 2016; Abs 2 betrifft §§ 1 Abs 3, 2 Abs 1, 9, 14 und 15, nicht hier).

Zitate:
* **§ 5 Abs 1:** „Bei Aufzügen, Hebeeinrichtungen für Personen, Treppenschrägaufzügen und Hubtischen für die Beförderung von
  Personen, betretbaren Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich
  durchzuführen.“
* **§ 5 Abs 2:** „Bei nichtbetretbaren Güteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich
  jedoch um einen Kleingüteraufzug handelt zumindest einmal alle drei Jahre durchzuführen.“
* **§ 5 Abs 3:** „Die in Abs 1 und 2 genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei jedoch der
  Stichtag für die regelmäßige Überprüfung, der sich nach der Abnahmeprüfung richtet, unberührt bleibt.“
* **§ 8 Abs 2 (Tabelle, Zeilen 1 bis 4):** „bis 1966“: „innerhalb eines Jahres ab Inkrafttreten dieser Verordnung“; „1967 bis 1983“:
  „innerhalb von zwei Jahren ab Inkrafttreten dieser Verordnung“; „1984 bis 1999“: „innerhalb von drei Jahren ab Inkrafttreten dieser
  Verordnung“; für Hebeanlagen, die nach den dort genannten ÖNORM-Positionen umgebaut wurden: „innerhalb von drei Jahren ab
  Inkrafttreten dieser Verordnung“.
* **§ 17 Abs 1** (`LSB40031532`, Fassung LGBl. Nr. 83/2026): „Diese Verordnung tritt mit 20. Oktober 2016 in Kraft.“

## Lesarten

* **Stichtag (Lesart).** Der Stichtag ist der Tag, an dem die regelmäßige Überprüfung fällig wird; das Gesetz sagt nur, dass er
  sich „nach der Abnahmeprüfung“ richtet. Das Modell nimmt ihn als Eingabe und rechnet die folgenden Stichtage vom ersten, nicht
  vom Tag der Überprüfung („unberührt bleibt“).
* **Dreimonatsfrist (§ 5 Abs 3).** Sie gilt für Abs 1 und Abs 2 gleichermaßen. Die Verschiebung eines Endes auf den nächsten Werktag
  ist die gemeinsame Regel der Aufzugsmodule (`Grundlagen/Pruefabstand`, `Grundlagen/Fristende`); der Text dieser Verordnung sagt
  dazu nichts, die Regel ist dort als Lesart begründet.
* **Kleingüteraufzug (§ 5 Abs 2).** Der Begriff steht nicht in dieser Verordnung, sondern im Bundesrecht (HebeAnlG), das hier nicht
  gelesen ist. Das Modell übernimmt die Einstufung als Eingabe (`kleingueter`).
* **Erstprüfung bei Umbau (§ 8 Abs 2).** Die Zeile für umgebaute Hebeanlagen gibt drei Jahre. Ob ein Umbau das Baujahr ersetzt,
  sagt der Text nicht; das Modell nimmt den Umbau dann an, wenn er nach den genannten ÖNORM-Positionen erfolgt ist, und gibt drei
  Jahre. Das ist eine Lesart.

## Geltungsbeginn

Die Verordnung gilt seit dem 20. Oktober 2016 (§ 17 Abs 1). Vor diesem Tag ist jedes Ergebnis `offen`. Ob sie schon vor ihrer
Kundmachung gilt, ist nicht geprüft (der Abruf nennt die LGBl. Nr. 84/2016, das Kundmachungsdatum wurde nicht gelesen).
Übergangsrecht: § 16 Abs 1 rechnet vorgezogene Überprüfungen, die den Anforderungen des 2. Abschnitts entsprechen, als
durchgeführt; die Funktionen beantworten nur die Frist, nicht ob eine frühere Prüfung zählt (nicht modelliert).
Frühjahr 2020: Die Überprüfungsfristen sind Pflichten des Betreibers, keine Verfahrens- oder Gerichtsfristen. Die Erstprüfungsfristen
enden 2017 bis 2019. Ob die COVID-19-Hemmungen auf Stichtage im März und April 2020 wirken, ist nicht geprüft; das Modell rechnet
ohne Hemmung, und das ist eine Lesart, die im Paket offen benannt ist.

## Rechtsprechung

Abfrage am 30. 12. 2026 (`ris.py judikatur`, „Hebeanlagenverordnung Salzburg § 5“, je Gericht Justiz, VwGH, LVwG, VfGH): je 0 Treffer;
die Titelsuche im Zwischenspeicher ergab ebenfalls nichts. Keine Rechtssätze zitiert. Für § 8 und § 17 nicht eigens abgefragt
(offen im Paketbericht).

## Befunde

* **Keine regelmäßige Überprüfung für Hubtische nur für Güter (`sbg_hubtisch_nur_gueter_ungeregelt`):** § 5 nennt Hubtische nur für
  die Beförderung von Personen. Ein Hubtisch nur für Güter hat keine Frist in dieser Verordnung; das Ergebnis ist `offen`, nicht
  „nein“.
* **Die Dreimonatsfrist gilt für beide Gruppen gleich (`sbg_drei_monate_fuer_abs1_und_abs2`):** Anders als im Steiermärkischen
  Hebeanlagengesetz (dort gilt § 9 Abs 4 nur für die Fristen in Abs 1 und 2, nicht für Abs 3) erfasst § 5 Abs 3 die
  nichtbetretbaren Güteraufzüge und die Kleingüteraufzüge ausdrücklich.

## Nicht modelliert

* § 4 und § 6 (Betriebskontrolle, Prüfumfang nach ÖNORM und HBV 2009), § 3 (wesentliche Änderung), § 7 und § 9 bis § 16 (sicherheitstechnische
  Prüfung, Prüfbereich, Abhilfemaßnahmen, Prüfstellen, Befreiung, Übergang, Strafen). Der Abhilfefristen (§ 10: sechs Monate nach Aushändigung
  des Prüfberichts, Nachfristen von zwei Monaten) sind nicht formalisiert; sie sind im Paket offen benannt.
* § 1 und § 2 (Stand der Technik, Brandschutz, Triebwerksräume): keine Fristen.
-/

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

/-- Abstand der regelmäßigen Überprüfung in Monaten nach § 5; `none`: keine Gruppe des Paragraphen. -/
def intervallMonate : Anlage → Option Nat
  | .jaehrlich => some 12
  | .nichtBetretbar => some 24
  | .kleingueter => some 36
  | .hubtischNurGueter => none

/-- Ist die regelmäßige Überprüfung am Tag `tag` zum Stichtag `stichtag` rechtzeitig? Vor dem Inkrafttreten `offen`; ohne Gruppe
    `offen`; sonst bis drei Monate nach dem Stichtag „ja“ (§ 5 Abs 3), nach dem auf den nächsten Werktag verschobenen Ende „nein“,
    dazwischen `offen`. -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else match intervallMonate anlage with
    | none => .offen
    | some _ => rechtzeitigZumStichtag stichtag tag

/-- Der nächste Stichtag nach dem `k`-ten Folgeabstand, vom ersten Stichtag an gerechnet (`unberührt bleibt`). -/
def folgeStichtag (anlage : Anlage) (erster : Datum) (k : Nat) : Option Datum :=
  (intervallMonate anlage).map fun m => naechsterStichtag erster m k

/-- Das Ende der Erstprüfungsfrist nach § 8 Abs 2 (Zeile nach Baujahr, ein Jahr, zwei Jahre oder drei Jahre ab dem Inkrafttreten).
    Baujahr ab 2000: der Text sieht keine Frist vor (`none`). Ein Umbau nach den genannten ÖNORM-Positionen gibt drei Jahre (Lesart). -/
def erstpruefungEnde (baujahr : Nat) (umgebaut : Bool) : Option Datum :=
  if umgebaut then some (fassungAb.plusJahre 3)
  else if baujahr ≤ 1966 then some (fassungAb.plusJahre 1)
  else if baujahr ≤ 1983 then some (fassungAb.plusJahre 2)
  else if baujahr ≤ 1999 then some (fassungAb.plusJahre 3)
  else none

/-- Ist die Erstprüfung am Tag `tag` rechtzeitig? Ohne Frist im Text `offen`, sonst nach dem Ende am Tag, das der Text ergibt
    (`Grundlagen/Fristende`, mit der dort begründeten Verschiebung). -/
def erstpruefungRechtzeitig (baujahr : Nat) (umgebaut : Bool) (tag : Datum) : Wertung :=
  match erstpruefungEnde baujahr umgebaut with
  | none => .offen
  | some ende => rechtzeitigMitOderOhneVerschiebung ende tag

/-! ## Sätze und Beispiele -/

/-- Ohne Frist im Text (Hubtisch nur für Güter) ist nie etwas „nein“. -/
theorem sbg_hubtisch_nur_gueter_offen (s t : Datum) : rechtzeitig .hubtischNurGueter s t = .offen := by
  unfold rechtzeitig
  split <;> simp [intervallMonate]

/-- Die Dreimonatsfrist gilt für jährliche und zweijährige Überprüfungen gleich: bis drei Monate nach dem Stichtag gibt es kein
    „nein“ (für jede Gruppe mit Abstand). -/
theorem dreimonatsfrist_nie_nein (a : Anlage) (s t : Datum) (hm : intervallMonate a ≠ none)
    (h : t.toTag ≤ (s.plusMonate toleranzMonate).toTag) (hs : s.lt fassungAb = false) :
    rechtzeitig a s t ≠ .nein := by
  unfold rechtzeitig
  rw [hs]
  cases hi : intervallMonate a with
  | none => exact absurd hi hm
  | some _ =>
    simp only [Bool.false_eq_true, ↓reduceIte]
    exact nie_nein_bis_zum_rechnerischen_ende s t h

/-- Beispiel jährliche Überprüfung: Stichtag 10. August 2026 (Montag); bis 10. November 2026 „ja“, danach „nein“. -/
example : rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel Verschiebung: Stichtag 20. November 2026 (Freitag), Ende am Samstag 20. Februar 2027, verschoben auf Montag 22. Februar.
    Am Samstag „ja“, am Montag `offen` (Lesart der Verschiebung), am Dienstag „nein“. -/
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 20⟩ = .ja := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .offen := by decide +kernel
example : rechtzeitig .jaehrlich ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Beispiel Zweijahresfrist: Die Dreimonatsfrist gilt auch hier (anders als bei § 9 Abs 4 StHebAG nur für Abs 1 und 2 dort). -/
example : rechtzeitig .nichtBetretbar ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig .kleingueter ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Vor dem Inkrafttreten ist nichts entschieden. -/
example : rechtzeitig .jaehrlich ⟨2016, 10, 19⟩ ⟨2016, 10, 19⟩ = .offen := by decide +kernel

/-- Erstprüfung: Baujahr 1966 bis 20. Oktober 2017 (Freitag) „ja“, am Montag danach „nein“. -/
example : erstpruefungRechtzeitig 1966 false ⟨2017, 10, 20⟩ = .ja := by decide +kernel
example : erstpruefungRechtzeitig 1966 false ⟨2017, 10, 23⟩ = .nein := by decide +kernel

/-- Erstprüfung: Baujahr 1983, Ende am Samstag 20. Oktober 2018, verschoben auf Montag 22. Oktober; am Samstag „ja“, am Sonntag und
    Montag `offen`, am Dienstag „nein“. -/
example : erstpruefungRechtzeitig 1983 false ⟨2018, 10, 20⟩ = .ja := by decide +kernel
example : erstpruefungRechtzeitig 1983 false ⟨2018, 10, 21⟩ = .offen := by decide +kernel
example : erstpruefungRechtzeitig 1983 false ⟨2018, 10, 23⟩ = .nein := by decide +kernel

/-- Baujahr 2000 oder später: der Text setzt keine Erstprüfungsfrist, also `offen`. -/
example : erstpruefungRechtzeitig 2005 false ⟨2026, 1, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgHebV.Pruefintervalle
