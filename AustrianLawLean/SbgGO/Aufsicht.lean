import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Gemeindeordnung 2019: Gemeindeaufsicht und genehmigungspflichtige Geschäfte

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeindeordnung 2019 (LGBl. Nr. 9/2020), Gesetzesnummer 20001240, Fassung vom 27. Dezember 2026,
CC BY 4.0. Die Gemeindeordnung gilt nicht für die Stadt Salzburg (§ 1 Abs 1). Die Bestimmungen (Dokumentnummern `LSB…`):

* **§ 22 Abs 2** (`LSB40023437`): die Zahl der Mitglieder der Gemeindevertretung nach der Einwohnerzahl (9, 13, 17, 19, 21,
  25).
* **§ 67 Abs 3 Z 2** (`LSB40023482`): Maßnahmen auf Grund einer Überprüfung sind „innerhalb von drei Monaten der
  Aufsichtsbehörde mitzuteilen“.
* **§ 68** (`LSB40032163`): Aufsichtsbeschwerde; Erledigung „spätestens aber sechs Monate nach dem Einlangen“; nicht weiter
  zu behandeln nach Z 5 lit a bis d.
* **§ 69** (`LSB40023484`): „Besondere Genehmigungen“ (Schwellen 7,5 %, 5 % und 30 %); ohne Genehmigung „keinerlei
  Rechtswirkung“; Entscheidung „längstens jedoch innerhalb von sechs Wochen ab Einlangen des Genehmigungsantrages“.
* **§ 70** (`LSB40023485`): Aufhebung gesetzwidriger Maßnahmen und Verordnungen.
* **§ 72 Abs 1 und 2** (`LSB40023487`): Auflösung der Gemeindevertretung unter der Hälfte der Mitglieder; Ausschreibung
  der Neuwahl „innerhalb einer Woche“, Wahltag „innerhalb von zehn Wochen“.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Jänner 2020 (§ 76 Abs 1); für einen früheren Stichtag antworten die Funktionen mit einem Datum `none`; Funktionen ohne Datum bilden nur den
Wortlaut der heutigen Fassung ab. Im Jahr
2020 gilt als letzter Rechnungsabschluss nach § 69 Abs 1 die Jahresrechnung 2019 (§ 76 Abs 3); welche Zahlen das sind, ist
Eingabe. § 68 Abs 1 Z 5 lit d gilt seit dem 23. Dezember 2026 (LGBl. Nr. 132/2026, § 76 Abs 10). Ob er auch Beschwerden
erfasst, die vorher eingebracht wurden, sagt keine Übergangsregel; das Modell nimmt den Tag der Behandlung (Lesart).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen: ‚GdO Slbg 2019‘ §§ 55 bis 61, 68, 70 und 72 (VwGH, LVwG; §§ 61 und 69
auch Justiz und VfGH) und § 69: kein Treffer; ‚GdO Slbg 1994‘ § 84: kein Treffer. ‚GdO Slbg 2019‘ ohne Paragraph: je ein
Treffer bei VwGH und LVwG, beide zu § 44. Die Entscheidungstexte wurden nicht durchsucht.

## Lesarten

* **§ 69 Abs 1 Z 2.** Genehmigungspflichtig ist das Geschäft, „wenn durch die damit verbundenen Nettobelastungen“ die
  freie Spitze unter 7,5 % sinkt. Liegt sie schon vorher darunter, lässt der Wortlaut offen, ob sie noch „unter 7,5 %“
  sinken kann: `offen`.
* **§ 69 Abs 1 Z 3.** Ob die 5 % für den einzelnen Vertrag oder für alle Barvorlagen und Kredite zusammen gelten, sagt der
  Text nicht. Überschreitet schon der neue Vertrag, ist es ja; überschreitet erst die Summe, `offen`.
* **§ 69 Abs 1 Z 3 neben Z 2.** Für Kontokorrent- und Kassenkredite wendet das Modell die Z 3 (und die Z 5) an, als
  besondere Regel vor den ‚sonstigen Fremdfinanzierungsverträgen‘ der Z 2. Dass die Z 3 die Z 2 verdrängt, sagt der Text
  nicht. Ein endfälliger Kassenkredit, der die Schwelle der Z 3 nicht übersteigt, kann nach dem letzten Halbsatz der Z 2
  (‚endfällige Kreditverhältnisse‘) genehmigungspflichtig sein: `offen` (`kassenkredit_endfaellig_offen`).
* **§ 69 Abs 3 Satz 2.** Kommt die Aufforderung später als vier Wochen nach dem Antrag, nennt der Satz keine Folge; das
  Modell lässt die Frist ab dem Einlangen des Antrags laufen.
* **§ 69 Abs 3 Satz 3** (Versagung „nur dann“): fehlen alle vier Gründe, ist die Versagung unzulässig (vorbehaltlich
  besonderer Vorschriften); liegt einer vor, gibt das Modell kein Ja, sondern `offen`.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Kassenkredit (`SbgGO.Aufsicht.kassenkredit_bis_fuenf_prozent`).** Bis 5 % der Einzahlungen für alle Kontokorrent- und
  Kassenkredite zusammen ist keine Genehmigung nach Z 3 nötig. Ist der Kredit endfällig, bleibt wegen der Z 2 offen, ob
  eine nötig ist (`SbgGO.Aufsicht.kassenkredit_endfaellig_offen`).
* **Ohne Genehmigung keine Rechtswirkung (`SbgGO.Aufsicht.ohne_genehmigung_keine_wirkung`).** Ein genehmigungspflichtiges
  Geschäft wirkt nicht, solange die Genehmigung nicht beurkundet ist.

## Nicht modelliert

* §§ 65 und 66 (Zweck der Aufsicht, Behörde), § 67 Abs 1, 2 und Abs 3 Satz 1 bis 3 Z 1 (Auskunft, Vorlage des Berichts),
  § 70 Abs 4 (Sistierung, ein Ermessen).
* § 68 Abs 1 Z 1 bis 3 (Schriftform, Stellungnahme, Information), Z 4 ‚ohne Verzug‘ (geprüft wird nur die Höchstfrist), Abs 2 Z 1 (Übermittlung).
* § 69 Abs 2 Satz 2 (Vollzugsverbot), § 70 Abs 2 im Einzelnen (Anhörung), Abs 3 (Parteistellung und Kosten im
  Gerichtsverfahren), § 71 (Ersatzvornahme: ‚angemessene Frist‘), § 72 Abs 3 und 4 (Gemeindeverwalter, Beirat), §§ 73
  und 74.

-/

-- Modultabelle: §§ 22, 67, 68, 69, 70 und 72 Sbg. GdO 2019 (Salzburg) | `kassenkredit_bis_fuenf_prozent`, `ohne_genehmigung_keine_wirkung`

namespace AustrianLawLean.SbgGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn des Gesetzes (§ 76 Abs 1). -/
def beginn : Datum := ⟨2020, 1, 1⟩

/-! ## § 67: Maßnahmen nach einer Überprüfung -/

/-- § 67 Abs 3 Z 2: Mitteilung der getroffenen Maßnahmen an die Aufsichtsbehörde innerhalb von drei Monaten. Ausgangstag ist
das Einlangen des Prüfungsberichtes als frühester Beginn: bis drei Monate danach ist sicher rechtzeitig. Einen Beginn nennt
Z 2 nicht, später ist die Antwort `offen`. -/
def massnahmenMitgeteilt (einlangen mitteilung : Datum) : Option Wertung :=
  seit beginn einlangen
    (match binnenMonaten einlangen mitteilung 3 with
     | .ja => .ja
     | _ => .offen)

/-- Beispiel. -/
example : massnahmenMitgeteilt ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some .ja ∧
    massnahmenMitgeteilt ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = some .offen ∧
    massnahmenMitgeteilt ⟨2019, 1, 15⟩ ⟨2019, 2, 1⟩ = none := by decide +kernel

/-! ## § 68: Aufsichtsbeschwerde -/

/-- § 68 Abs 1 Z 4: die Höchstfrist, sechs Monate nach dem Einlangen. Daneben ist „ohne Verzug“ zu erledigen; das prüft die
Funktion nicht. -/
def erledigungBinnenSechsMonaten (einlangen erledigung : Datum) : Option Wertung :=
  seit beginn einlangen (binnenMonaten einlangen erledigung 6)

/-- Die Tatsachen des § 68 Abs 1 Z 5. `mutwillig` ist eine Wertung, `verwaltungsverfahren` heißt: die Angelegenheit ist
Gegenstand eines anhängigen Verwaltungsverfahrens oder kann dazu gemacht werden, `partei` heißt: die Person ist Partei oder
kann die Einleitung bewirken. -/
structure Beschwerde where
  anonym : Bool
  schonErledigt : Bool
  mutwillig : Wertung
  verwaltungsverfahren : Bool
  partei : Bool

/-- § 68 Abs 1 Z 5: Ist die Beschwerde nicht weiter zu behandeln? `behandlung` ist der Tag, an dem darüber entschieden wird;
lit d gilt ab dem 23. Dezember 2026. -/
def nichtWeiterZuBehandeln (b : Beschwerde) (behandlung : Datum) : Option Wertung :=
  seit beginn behandlung
    (Wertung.oder (if b.anonym || b.schonErledigt then .ja else .nein)
      (Wertung.oder b.mutwillig
        (if Datum.le ⟨2026, 12, 23⟩ behandlung && b.verwaltungsverfahren && b.partei then .ja else .nein)))

/-- Anonyme Beschwerden werden nie weiter behandelt. -/
theorem anonym_nie (b : Beschwerde) (t : Datum) (h : b.anonym = true) (ht : Datum.le beginn t = true) :
    nichtWeiterZuBehandeln b t = some .ja := by
  have o : ∀ x y : Wertung, Wertung.oder .ja (Wertung.oder x y) = .ja := by
    intro x y; cases x <;> cases y <;> rfl
  simp [nichtWeiterZuBehandeln, seit, ht, h, o]

/-- § 68 Abs 2 Z 2: Ein Mitglied der Gemeindevertretung kann sich binnen zwei Wochen ab Zustellung zur Stellungnahme
äußern. `none` für andere Beschwerdeführer: dieses Recht gibt ihnen der Absatz nicht. -/
def aeusserungRechtzeitig (mitgliedDerVertretung : Bool) (zustellung aeusserung : Datum) : Option Wertung :=
  if !mitgliedDerVertretung then none else seit beginn zustellung (binnenTagen zustellung aeusserung 14)

/-- Beispiel: die neue lit d (Partei im anhängigen Verfahren). -/
example : nichtWeiterZuBehandeln ⟨false, false, .nein, true, true⟩ ⟨2026, 12, 22⟩ = some .nein ∧
    nichtWeiterZuBehandeln ⟨false, false, .nein, true, true⟩ ⟨2026, 12, 23⟩ = some .ja ∧
    nichtWeiterZuBehandeln ⟨false, false, .nein, true, false⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    nichtWeiterZuBehandeln ⟨false, false, .offen, false, false⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    nichtWeiterZuBehandeln ⟨false, true, .offen, false, false⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    nichtWeiterZuBehandeln ⟨true, false, .nein, false, false⟩ ⟨2019, 1, 4⟩ = none ∧
    erledigungBinnenSechsMonaten ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = some .ja ∧
    erledigungBinnenSechsMonaten ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = some .nein ∧
    aeusserungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    aeusserungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    aeusserungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none := by decide +kernel

/-! ## § 69 Abs 1: genehmigungspflichtige Geschäfte -/

/-- § 69 Abs 1 Z 2: Darlehen, Leasing, sonstige Fremdfinanzierung oder Haftung. `spitzeVorher` und `spitzeNachher` sind der
Geldfluss der operativen Gebarung abzüglich Interessentenbeiträge, Tilgungen und Haftungsbelastungen ohne und mit den
Nettobelastungen des Geschäfts, `basis` die Einzahlungen der operativen Gebarung abzüglich der Interessentenbeiträge nach
dem letzten Rechnungsabschluss, `endfaellig` ein endfälliges Kreditverhältnis. -/
def genehmigungZ2 (endfaellig : Bool) (spitzeVorher spitzeNachher : Int) (basis : Nat) : Wertung :=
  if endfaellig then .ja
  else if (basis : Int) * 75 ≤ spitzeNachher * 1000 then .nein
  else if (basis : Int) * 75 ≤ spitzeVorher * 1000 then .ja
  else .offen

/-- Mehr freier Geldfluss macht aus einem genehmigungsfreien Geschäft kein genehmigungspflichtiges. -/
theorem genehmigungZ2_mono (e : Bool) (v n n' : Int) (b : Nat) (h : n ≤ n') (hn : genehmigungZ2 e v n b = .nein) :
    genehmigungZ2 e v n' b = .nein := by
  unfold genehmigungZ2 at hn ⊢
  by_cases he : e = true
  · simp [he] at hn
  · by_cases h1 : (b : Int) * 75 ≤ n * 1000
    · have h2 : (b : Int) * 75 ≤ n' * 1000 := by omega
      simp [he, h2]
    · by_cases h3 : (b : Int) * 75 ≤ v * 1000
      · simp [he, h1, h3] at hn
      · simp [he, h1, h3] at hn

/-- Beispiel: genau 7,5 % ist noch nicht „unter“. -/
example : genehmigungZ2 false 100000 75000 1000000 = .nein ∧ genehmigungZ2 false 100000 74999 1000000 = .ja ∧
    genehmigungZ2 false 74999 70000 1000000 = .offen ∧ genehmigungZ2 true 200000 200000 1000000 = .ja ∧
    genehmigungZ2 false 75000 (-1) 1000000 = .ja := by decide

/-- § 69 Abs 1 Z 3: Kontokorrent- und Kassenkreditverträge. `neu` ist die Höhe des neuen Vertrages, `summe` alle Barvorlagen
und Kredite samt dem neuen, `basis` die Einzahlungen wie bei Z 2. -/
def genehmigungZ3 (neu summe basis : Nat) : Wertung :=
  if !imAnteil neu basis 5 100 then .ja
  else if imAnteil summe basis 5 100 then .nein
  else .offen

/-- Liegen alle Barvorlagen und Kredite zusammen nicht über 5 %, ist nach Z 3 keine Genehmigung nötig. -/
theorem kassenkredit_bis_fuenf_prozent (neu summe basis : Nat) (h : neu ≤ summe) (hs : summe * 100 ≤ basis * 5) :
    genehmigungZ3 neu summe basis = .nein := by
  have h1 : imAnteil neu basis 5 100 = true := by
    unfold imAnteil; simp; omega
  have h2 : imAnteil summe basis 5 100 = true := by
    unfold imAnteil; simpa using hs
  simp [genehmigungZ3, h1, h2]

/-- Beispiel: 5 % von 1 000 000 sind 50 000. -/
example : genehmigungZ3 50000 50000 1000000 = .nein ∧ genehmigungZ3 50001 50001 1000000 = .ja ∧
    genehmigungZ3 30000 60000 1000000 = .offen := by decide

/-- § 69 Abs 1 Z 5: ein Schuldverhältnis in fremder Währung, wenn damit der Anteil der Fremdwährungsschulden 30 % der
Summe der Schuldverhältnisse der Z 2 übersteigt. `fremdNachher` und `summeNachher` enthalten das neue. -/
def genehmigungZ5 (inFremderWaehrung : Bool) (fremdNachher summeNachher : Nat) : Wertung :=
  if inFremderWaehrung && !imAnteil fremdNachher summeNachher 30 100 then .ja else .nein

/-- Beispiel. -/
example : genehmigungZ5 true 30 100 = .nein ∧ genehmigungZ5 true 31 100 = .ja ∧ genehmigungZ5 false 100 100 = .nein := by
  decide

/-- § 69 Abs 1: Art des Geschäfts. -/
inductive Geschaeft where
  /-- Z 1: Baurechtsvertrag und damit verbundener Generalmietvertrag. -/
  | baurecht
  /-- Z 2: `genehmigungZ2`. -/
  | fremdfinanzierung (endfaellig : Bool) (spitzeVorher spitzeNachher : Int) (basis : Nat)
  /-- Z 3: `genehmigungZ3`; `endfaellig`: Kredit mit Tilgung zur Endfälligkeit (auch Z 2). -/
  | kassenkredit (endfaellig : Bool) (neu summe basis : Nat)
  /-- Z 4: Errichtung oder wesentliche Änderung eines wirtschaftlichen Unternehmens. -/
  | unternehmen (wesentlichOderNeu : Wertung)
  /-- Z 4: Beteiligung an einem wirtschaftlichen Unternehmen. -/
  | beteiligung
  /-- Z 6: Derivatvertrag; `zusatzschuldenMoeglich` ist die Bedingung der Ziffer. -/
  | derivat (zusatzschuldenMoeglich : Wertung)

/-- § 69 Abs 1: Braucht das Geschäft nach dieser Vorschrift eine Genehmigung? `z5` ist das Ergebnis der Z 5
(`genehmigungZ5`; `.nein`, wenn kein Schuldverhältnis in fremder Währung eingegangen wird), es kommt neben die Art hinzu.
„unbeschadet weitergehender Genehmigungsvorbehalte“: ein Nein heißt nur, dass § 69 nicht greift. -/
def genehmigungNoetig (g : Geschaeft) (z5 : Wertung) (stichtag : Datum) : Option Wertung :=
  seit beginn stichtag
    (Wertung.oder z5 (match g with
     | .baurecht => .ja
     | .fremdfinanzierung e v n b => genehmigungZ2 e v n b
     | .kassenkredit e n s b =>
       match genehmigungZ3 n s b with
       | .nein => if e then .offen else .nein
       | w => w
     | .unternehmen w => w
     | .beteiligung => .ja
     | .derivat m => m))

/-- Beispiel. -/
example : genehmigungNoetig .baurecht .nein ⟨2027, 1, 1⟩ = some .ja ∧
    genehmigungNoetig .beteiligung .nein ⟨2027, 1, 1⟩ = some .ja ∧
    genehmigungNoetig (.unternehmen .nein) .nein ⟨2027, 1, 1⟩ = some .nein ∧
    genehmigungNoetig (.derivat .offen) .nein ⟨2027, 1, 1⟩ = some .offen ∧
    genehmigungNoetig (.kassenkredit false 1 1 100) .nein ⟨2027, 1, 1⟩ = some .nein ∧
    genehmigungNoetig (.fremdfinanzierung false 100 0 1000) .nein ⟨2027, 1, 1⟩ = some .ja ∧
    genehmigungNoetig (.fremdfinanzierung false 200000 200000 1000000) (genehmigungZ5 true 31 100) ⟨2027, 1, 1⟩ = some .ja ∧
    genehmigungNoetig (.fremdfinanzierung false 200000 200000 1000000) (genehmigungZ5 true 30 100) ⟨2027, 1, 1⟩ = some .nein ∧
    genehmigungNoetig .baurecht .nein ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- Ein endfälliger Kassenkredit unter der Schwelle der Z 3 ist offen, ein nicht endfälliger gleicher Höhe nicht
genehmigungspflichtig; über der Schwelle ist es in beiden Fällen ja. -/
theorem kassenkredit_endfaellig_offen :
    genehmigungNoetig (.kassenkredit true 50000 50000 1000000) .nein ⟨2027, 1, 1⟩ = some .offen ∧
    genehmigungNoetig (.kassenkredit false 50000 50000 1000000) .nein ⟨2027, 1, 1⟩ = some .nein ∧
    genehmigungNoetig (.kassenkredit true 50001 50001 1000000) .nein ⟨2027, 1, 1⟩ = some .ja := by decide +kernel

/-! ## § 69 Abs 2 und 3: Wirkung und Frist -/

/-- § 69 Abs 2: Rechtswirkung. `genehmigungNoetig` ist das Ergebnis des Abs 1, `beurkundet` die Beurkundung der
Genehmigung. Ohne Genehmigungspflicht sagt Abs 2 nichts (`offen`). -/
def rechtswirksam (noetig : Wertung) (beurkundet : Bool) : Wertung :=
  match noetig, beurkundet with
  | .ja, false => .nein
  | _, _ => .offen

/-- Ein genehmigungspflichtiges Geschäft ohne beurkundete Genehmigung hat keine Rechtswirkung. Ausgewiesen: Der Satz entfaltet
nur `rechtswirksam`. -/
theorem ohne_genehmigung_keine_wirkung (g : Geschaeft) (z : Wertung) (t : Datum) (h : genehmigungNoetig g z t = some .ja) :
    (genehmigungNoetig g z t).map (fun n => rechtswirksam n false) = some .nein := by
  rw [h]; rfl

/-- § 69 Abs 3 Satz 1 und 2: Tag, mit dem die Sechswochenfrist beginnt. Wird binnen vier Wochen ab Einlangen die Behebung
fehlender Unterlagen verlangt, beginnt sie erst, wenn alle vorliegen (`some none`: noch nicht begonnen). Liegt die
Aufforderung am Ende der Vierwochenfrist an oder nach einem freien Tag und ist offen, ob sie rechtzeitig kam, ist die ganze
Antwort `none`. -/
def fristBeginn (einlangen : Datum) (aufforderung vollstaendig : Option Datum) : Option (Option Datum) :=
  match aufforderung with
  | none => some (some einlangen)
  | some a =>
    match binnenTagen einlangen a 28 with
    | .ja => some vollstaendig
    | .nein => some (some einlangen)
    | .offen => none

/-- § 69 Abs 3 Satz 1: Entscheidung längstens binnen sechs Wochen ab dem Beginn. -/
def entscheidungRechtzeitig (fristbeginn entscheidung : Datum) : Option Wertung :=
  seit beginn fristbeginn (binnenTagen fristbeginn entscheidung 42)

/-- Beispiel. -/
example : fristBeginn ⟨2027, 3, 1⟩ none none = some (some ⟨2027, 3, 1⟩) ∧
    fristBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 3, 31⟩) (some ⟨2027, 5, 3⟩) = some (some ⟨2027, 3, 1⟩) ∧
    fristBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 3, 26⟩) none = some none ∧
    fristBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 3, 26⟩) (some ⟨2027, 5, 3⟩) = some (some ⟨2027, 5, 3⟩) ∧
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some .nein := by decide +kernel

/-- § 69 Abs 3 Satz 3: Versagungsgründe; `besondereVorschrift` steht für eine besondere gesetzliche Vorschrift, die
weitere Versagung erlaubt. Liegt kein Grund vor, ist die Versagung unzulässig; liegt einer vor, ergibt „nur dann“ allein
kein Ja. -/
def versagungZulaessig (gesetzwidrigOderRisiko haushaltsgleichgewicht aufgabenGefaehrdet ueberoertlich
    besondereVorschrift : Wertung) : Wertung :=
  match Wertung.oder gesetzwidrigOderRisiko
    (Wertung.oder haushaltsgleichgewicht (Wertung.oder aufgabenGefaehrdet (Wertung.oder ueberoertlich besondereVorschrift))) with
  | .nein => .nein
  | _ => .offen

/-- Ohne einen Grund keine Versagung. -/
theorem keine_versagung_ohne_grund : versagungZulaessig .nein .nein .nein .nein .nein = .nein := by decide

/-- Beispiel. -/
example : versagungZulaessig .ja .nein .nein .nein .nein = .offen ∧ versagungZulaessig .nein .nein .nein .offen .nein = .offen := by
  decide

/-! ## § 70: Eingreifen bei Gesetzwidrigkeit -/

/-- Art der gesetzwidrigen Maßnahme. -/
inductive Massnahme where
  | verordnung
  | bescheid (erheblichFuerHaushalt : Wertung)
  | sonstige

/-- Ergebnis des § 70 Abs 1 und 2. -/
inductive Eingriff where
  | aufhebungDurchVerordnung
  | aufhebungDurchBescheid
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 70 Abs 1, 2 und 5: Was kann die Aufsichtsbehörde mit einer gesetzwidrigen Maßnahme eines Gemeindeorgans im eigenen
Wirkungsbereich (Landesvollziehung) tun? `genehmigt`: für ihre Durchführung wurde eine aufsichtsbehördliche Genehmigung
erteilt (Abs 5 schließt dann Abs 1 und 4 aus; Abs 2 nennt Abs 5 nicht). -/
def eingriff (m : Massnahme) (genehmigt : Bool) : Eingriff :=
  match m with
  | .verordnung => .aufhebungDurchVerordnung
  | .bescheid e =>
    if genehmigt then .keine
    else
      match e with
      | .ja => .aufhebungDurchBescheid
      | .nein => .keine
      | .offen => .offen
  | .sonstige => if genehmigt then .keine else .aufhebungDurchBescheid

/-- Beispiel: alle Fälle. -/
example : eingriff .verordnung true = .aufhebungDurchVerordnung ∧ eingriff (.bescheid .ja) false = .aufhebungDurchBescheid ∧
    eingriff (.bescheid .nein) false = .keine ∧ eingriff (.bescheid .offen) false = .offen ∧
    eingriff (.bescheid .ja) true = .keine ∧ eingriff .sonstige false = .aufhebungDurchBescheid ∧
    eingriff .sonstige true = .keine := by decide

/-! ## §§ 22 und 72: Mitgliederzahl und Auflösung -/

/-- § 22 Abs 2: Zahl der Mitglieder der Gemeindevertretung nach der Einwohnerzahl am Ende des Wahlstichtages. -/
def mitgliederzahl (einwohner : Nat) : Nat :=
  if einwohner ≤ 800 then 9
  else if einwohner ≤ 1500 then 13
  else if einwohner ≤ 2500 then 17
  else if einwohner ≤ 3500 then 19
  else if einwohner ≤ 5000 then 21
  else 25

/-- Mehr Einwohner, nie weniger Mitglieder. -/
theorem sbg_mitgliederzahl_mono (a b : Nat) (h : a ≤ b) : mitgliederzahl a ≤ mitgliederzahl b := by
  unfold mitgliederzahl
  repeat' split
  all_goals omega

/-- Ergebnis des § 72 Abs 1. -/
inductive Aufloesung where
  | muss
  | kann
  | nein
  | offen
  deriving DecidableEq, Repr

/-- § 72 Abs 1 Satz 1: Auflösung, wenn die verbleibenden Mitglieder unter die Hälfte der Zahl des § 22 Abs 2 sinken; sie
„kann“ erfolgen, wenn aus anderen Gründen dauernde Arbeits- und Beschlussunfähigkeit zu erwarten ist. -/
def aufloesung (verbleibend einwohner : Nat) (dauerndUnfaehig : Wertung) : Aufloesung :=
  if verbleibend * 2 < mitgliederzahl einwohner then .muss
  else
    match dauerndUnfaehig with
    | .ja => .kann
    | .nein => .nein
    | .offen => .offen

/-- Ab der Hälfte gibt es keine Pflicht zur Auflösung. -/
theorem ab_haelfte_keine_pflicht (v e : Nat) (u : Wertung) (h : mitgliederzahl e ≤ v * 2) : aufloesung v e u ≠ .muss := by
  unfold aufloesung
  have h' : ¬ v * 2 < mitgliederzahl e := by omega
  cases u <;> simp [h']

/-- § 72 Abs 2: Ausschreibung der Neuwahl innerhalb einer Woche nach Erlassung des Auflösungsbescheides. -/
def neuwahlAusgeschrieben (bescheid ausschreibung : Datum) : Option Wertung :=
  seit beginn bescheid (binnenTagen bescheid ausschreibung 7)

/-- § 72 Abs 2: Wahltag innerhalb von zehn Wochen nach dem Tag der Wahlausschreibung. -/
def wahltagInFrist (ausschreibung wahltag : Datum) : Option Wertung :=
  seit beginn ausschreibung (binnenTagen ausschreibung wahltag 70)

/-- Beispiel: 1 200 Einwohner haben 13 Mitglieder. -/
example : mitgliederzahl 800 = 9 ∧ mitgliederzahl 801 = 13 ∧ mitgliederzahl 1501 = 17 ∧ mitgliederzahl 2501 = 19 ∧
    mitgliederzahl 3501 = 21 ∧ mitgliederzahl 5000 = 21 ∧ mitgliederzahl 5001 = 25 ∧
    aufloesung 6 1200 .nein = .muss ∧ aufloesung 7 1200 .nein = .nein ∧ aufloesung 7 1200 .ja = .kann ∧
    aufloesung 7 1200 .offen = .offen ∧
    neuwahlAusgeschrieben ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    neuwahlAusgeschrieben ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    wahltagInFrist ⟨2027, 3, 8⟩ ⟨2027, 5, 17⟩ = some .ja ∧ wahltagInFrist ⟨2027, 3, 8⟩ ⟨2027, 5, 19⟩ = some .nein ∧
    wahltagInFrist ⟨2019, 3, 8⟩ ⟨2019, 3, 9⟩ = none := by decide +kernel

end AustrianLawLean.SbgGO.Aufsicht
