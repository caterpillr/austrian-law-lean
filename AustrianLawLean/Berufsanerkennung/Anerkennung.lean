import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berufsanerkennung: Berufserfahrung und gemeinsame Ergebnisse (gemeinsame Bausteine)

Gemeinsame Bausteine der Landesgesetze zur Anerkennung von Berufsqualifikationen nach der Richtlinie 2005/36/EG: die Wege der
Anerkennung der Berufserfahrung (K-BQAG §§ 9, 10; Oö. BQAG § 9), die Anerkennung eines nicht reglementierten Berufs mit einem
Jahr Praxis (K-BQAG § 6 Abs 2; Oö. BQAG § 6 Abs 2), die Ergebnisse der Entscheidung über Ausgleichsmaßnahmen, das Alter von
Bescheinigungen (K-BQAG § 11 Abs 6; Oö. BQAG § 10 Abs 6) und die Geltung des Europäischen Berufsausweises als Anzeige.
Die Zitate stehen in den Modulen der Länder.

## Geltungsbeginn

Die Bausteine haben kein eigenes Inkrafttreten: Sie rechnen nur, was die Module der Länder ihnen geben. Diese prüfen den Stichtag
gegen den Beginn ihrer Fassung.

## Lesarten

* **Dauer in Monaten.** Die Tätigkeit wird in vollen Monaten Vollzeit (oder entsprechender Gesamtdauer in Teilzeit) eingegeben;
  „dreijährig“ sind 36, „zweijährig“ 24, „ein Jahr“ 12 Monate.
* **Zehn Jahre.** Der Jahrestag zählt noch: Eine Tätigkeit, die genau zehn Jahre vor dem Antrag endete, liegt nicht mehr als zehn
  Jahre zurück.
* **Drei Monate Alter.** Eine Bescheinigung ist am selben Tag des dritten Folgemonats (ohne solchen Tag: am letzten Tag des Monats)
  noch nicht älter als drei Monate. Kein Verschieben auf den Werktag: Es ist eine Eigenschaft der Urkunde, keine Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Bausteine der Anerkennung von Berufsqualifikationen (Berufserfahrung, Ausgleichsmaßnahmen) | `berufserfahrungGenuegt`, `zehnJahreBeginnUnschaedlich`

namespace AustrianLawLean.Berufsanerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Qualifikationsniveaus der Richtlinie (lit a bis e in K-BQAG § 3 Abs 1; Art. 11 lit. a bis e bei Oö. BQAG). -/
inductive Niveau where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Die Antwort der Anerkennungsbehörde zu Ausgleichsmaßnahmen (Anpassungslehrgang, Eignungsprüfung). -/
inductive Massnahme where
  /-- Keine Ausgleichsmaßnahme. -/
  | keine
  /-- Wird eine Maßnahme vorgeschrieben, wählt die antragstellende Person zwischen Lehrgang und Prüfung. -/
  | antragstellerWaehlt
  /-- Eine Eignungsprüfung ist abzulegen, ohne Wahl. -/
  | pruefungZwingend
  /-- Die Behörde bestimmt, ob Lehrgang oder Prüfung. -/
  | behoerdeBestimmt
  /-- Lehrgang und Prüfung sind beide vorzuschreiben. -/
  | beidesZwingend
  /-- Die Behörde kann Lehrgang und zusätzlich Prüfung vorschreiben. -/
  | beidesMoeglich
  /-- Die Anerkennung ist zu verweigern. -/
  | verweigerung
  /-- Aus den Angaben und dem Wortlaut nicht bestimmbar. -/
  | offen
  deriving DecidableEq, Repr

/-- Braucht es überhaupt eine Ausgleichsmaßnahme? Wesentliche Unterschiede, die nicht durch Berufspraxis oder lebenslanges Lernen
    ganz ausgeglichen sind, und keine Ausbildung nach gemeinsamen Ausbildungsgrundsätzen (Art. 49a, 49b). -/
def ausgleichsbedarf (wesentlich ausgeglichen gemeinsameGrundsaetze : Wertung) : Wertung :=
  wesentlich.und (ausgeglichen.nicht.und gemeinsameGrundsaetze.nicht)

/-- Eine zusammenhängende Tätigkeit: ihre Dauer in vollen Monaten und ob sie die Zehn-Jahre-Grenze wahrt. -/
structure Taetigkeit where
  monate : Nat
  zehnJahre : Wertung

/-- Die Nachweise zur Berufserfahrung: als selbständige Person oder Betriebsleitung, als abhängig beschäftigte Person, und ob
    eine vorherige Ausbildung für die Tätigkeit nachgewiesen ist. -/
structure Erfahrung where
  selbstaendig : Taetigkeit
  unselbstaendig : Taetigkeit
  ausbildung : Wertung
  /-- Sind die drei Jahre abhängiger Beschäftigung ununterbrochen? Nur der Weg ohne selbständige Zeit verlangt das
      („ununterbrochene dreijährige Tätigkeit“); neben zwei Jahren selbständig nicht. -/
  dreiJahreUnunterbrochen : Wertung

/-- Die Zehn-Jahre-Grenze, gemessen an der Beendigung: Liegt das Ende der Tätigkeit nicht mehr als zehn Jahre vor dem Antrag?
    `ende = none` heißt: die Tätigkeit dauert an. -/
def beendigungInnerhalb (antrag : Datum) : Option Datum → Wertung
  | none => .ja
  | some ende => Wertung.ofBool (Datum.le antrag (ende.plusJahre 10))

/-- Die Zehn-Jahre-Grenze beim Wortlaut „darf nicht mehr als zehn Jahre vor Einreichung … ausgeübt worden sein“: Endete die
    Tätigkeit vorher, ist sie verletzt; liegt sie ganz in den zehn Jahren, ist sie gewahrt; begann sie früher und endete sie
    innerhalb, ist es zwischen zwei Lesarten (Beendigung oder ganze Ausübung) `offen`. -/
def ausuebungInnerhalb (antrag beginn : Datum) (ende : Option Datum) : Wertung :=
  match ende with
  | none => .ja
  | some _ =>
    match beendigungInnerhalb antrag ende with
    | .ja => if Datum.le antrag (beginn.plusJahre 10) then .ja else .offen
    | w => w

/-- Die vier Wege der Anerkennung der Berufserfahrung (Richtlinie Art. 19, so in K-BQAG § 10 Abs 1 und 3 und Oö. BQAG § 9):
    drei Jahre selbständig (Zehn-Jahre-Grenze); zwei Jahre selbständig mit Ausbildung; zwei Jahre selbständig und drei Jahre
    abhängig beschäftigt (Grenze für die abhängige Tätigkeit); drei Jahre abhängig mit Ausbildung. -/
def berufserfahrungGenuegt (e : Erfahrung) : Wertung :=
  let drei := (Wertung.ofBool (decide (36 ≤ e.selbstaendig.monate))).und e.selbstaendig.zehnJahre
  let zweiAusbildung := (Wertung.ofBool (decide (24 ≤ e.selbstaendig.monate))).und e.ausbildung
  let zweiUndDrei := (Wertung.ofBool (decide (24 ≤ e.selbstaendig.monate))).und
    ((Wertung.ofBool (decide (36 ≤ e.unselbstaendig.monate))).und e.unselbstaendig.zehnJahre)
  let abhaengig := (Wertung.ofBool (decide (36 ≤ e.unselbstaendig.monate))).und (e.dreiJahreUnunterbrochen.und e.ausbildung)
  drei.oder (zweiAusbildung.oder (zweiUndDrei.oder abhaengig))

/-- Anerkennung für eine Tätigkeit, die im Herkunftsstaat keinen Nachweis verlangt: ein Nachweis, der auf den Beruf vorbereitet,
    und ein Jahr Ausübung in den letzten zehn Jahren; das Jahr entfällt bei einem reglementierten Ausbildungsgang. -/
def einJahrPraxisGenuegt (nachweisVorbereitung : Wertung) (monateInZehnJahren : Nat) (reglementierterAusbildungsgang : Wertung) :
    Wertung :=
  nachweisVorbereitung.und
    ((Wertung.ofBool (decide (12 ≤ monateInZehnJahren))).oder reglementierterAusbildungsgang)

/-- Ist die Bescheinigung bei der Vorlage nicht älter als drei Monate? `none`, wenn die Vorlage vor der Ausstellung liegt
    (unmögliche Eingabe). -/
def bescheinigungNichtZuAlt (ausgestellt vorgelegt : Datum) : Option Bool :=
  if Datum.lt vorgelegt ausgestellt then none else some (Datum.le vorgelegt (ausgestellt.plusMonate 3))

/-- Gilt der übermittelte Europäische Berufsausweis am Tag `tag` noch als Anzeige (18 Monate)? Am Tag mit derselben Zahl im
    achtzehnten Folgemonat ist es `offen` (letzter Tag oder erster danach). -/
def ausweisAlsAnzeige (uebermittelt tag : Datum) : Option Wertung :=
  if Datum.lt tag uebermittelt then none
  else
    let ende := uebermittelt.plusMonate 18
    some (if Datum.lt tag ende then .ja else if tag = ende then .offen else .nein)

/-! ## Sätze -/

/-- Drei Jahre ununterbrochen selbständig und innerhalb der Grenze genügen, ohne Ausbildung und ohne Zeit als abhängig
    beschäftigte Person. -/
theorem drei_jahre_genuegen (e : Erfahrung) (h : 36 ≤ e.selbstaendig.monate) (hz : e.selbstaendig.zehnJahre = .ja) :
    berufserfahrungGenuegt e = .ja := by
  unfold berufserfahrungGenuegt
  simp only [hz, decide_eq_true h]
  generalize (Wertung.ofBool (decide (24 ≤ e.selbstaendig.monate))) = a
  generalize (Wertung.ofBool (decide (36 ≤ e.unselbstaendig.monate))) = b
  cases e.ausbildung <;> cases e.dreiJahreUnunterbrochen <;> cases e.unselbstaendig.zehnJahre <;> cases a <;> cases b <;> rfl

/-- Unter zwei Jahren selbständig und unter drei Jahren abhängig genügt nichts, auch mit Ausbildung. -/
theorem zu_kurz_nie (e : Erfahrung) (hs : e.selbstaendig.monate < 24) (hu : e.unselbstaendig.monate < 36) :
    berufserfahrungGenuegt e = .nein := by
  have h1 : decide (36 ≤ e.selbstaendig.monate) = false := decide_eq_false (by omega)
  have h2 : decide (24 ≤ e.selbstaendig.monate) = false := decide_eq_false (by omega)
  have h3 : decide (36 ≤ e.unselbstaendig.monate) = false := decide_eq_false (by omega)
  unfold berufserfahrungGenuegt
  simp only [h1, h2, h3]
  cases e.ausbildung <;> cases e.dreiJahreUnunterbrochen <;> cases e.selbstaendig.zehnJahre <;> cases e.unselbstaendig.zehnJahre <;> rfl

/-- Die Zehn-Jahre-Grenze trifft den Weg über zwei Jahre mit Ausbildung nicht: Auch eine alte Tätigkeit genügt dort. -/
theorem zehnJahreBeginnUnschaedlich (u : Taetigkeit) (m : Nat) (z d : Wertung) (h : 24 ≤ m) :
    berufserfahrungGenuegt ⟨⟨m, z⟩, u, .ja, d⟩ = .ja := by
  unfold berufserfahrungGenuegt
  simp only [decide_eq_true h]
  generalize (Wertung.ofBool (decide (36 ≤ m))) = a
  generalize (Wertung.ofBool (decide (36 ≤ u.monate))) = b
  cases z <;> cases d <;> cases u.zehnJahre <;> cases a <;> cases b <;> rfl

/-- Beispiel zu `drei_jahre_genuegen`, `zu_kurz_nie` und `zehnJahreBeginnUnschaedlich`: 36 Monate, 23 Monate neben 35 Monaten,
    24 Monate mit Ausbildung trotz verletzter Grenze. -/
example : berufserfahrungGenuegt ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = .ja ∧
    berufserfahrungGenuegt ⟨⟨23, .ja⟩, ⟨35, .ja⟩, .ja, .ja⟩ = .nein ∧
    berufserfahrungGenuegt ⟨⟨24, .nein⟩, ⟨0, .nein⟩, .ja, .ja⟩ = .ja ∧
    berufserfahrungGenuegt ⟨⟨36, .nein⟩, ⟨0, .nein⟩, .nein, .ja⟩ = .nein ∧
    berufserfahrungGenuegt ⟨⟨24, .nein⟩, ⟨36, .ja⟩, .nein, .ja⟩ = .ja ∧
    berufserfahrungGenuegt ⟨⟨0, .nein⟩, ⟨36, .nein⟩, .ja, .ja⟩ = .ja ∧
    berufserfahrungGenuegt ⟨⟨0, .nein⟩, ⟨36, .ja⟩, .ja, .nein⟩ = .nein ∧
    berufserfahrungGenuegt ⟨⟨24, .nein⟩, ⟨36, .ja⟩, .nein, .nein⟩ = .ja := by decide

/-- Zehn Jahre, beide Seiten: Ende am 1. März 2016 und Antrag am 1. März 2026 wahrt die Grenze, ein Tag später nicht. -/
theorem berufsanerkennung_zehn_jahre_grenze : beendigungInnerhalb ⟨2026, 3, 1⟩ (some ⟨2016, 3, 1⟩) = .ja ∧
    beendigungInnerhalb ⟨2026, 3, 2⟩ (some ⟨2016, 3, 1⟩) = .nein := by decide +kernel

/-- Die beiden Lesarten trennen sich bei einer Tätigkeit, die vor den zehn Jahren begann und in ihnen endete. -/
theorem ausuebung_offen_beispiel :
    ausuebungInnerhalb ⟨2026, 3, 1⟩ ⟨2014, 1, 1⟩ (some ⟨2017, 1, 1⟩) = .offen ∧
    beendigungInnerhalb ⟨2026, 3, 1⟩ (some ⟨2017, 1, 1⟩) = .ja ∧
    ausuebungInnerhalb ⟨2026, 3, 1⟩ ⟨2017, 1, 1⟩ (some ⟨2020, 1, 1⟩) = .ja ∧
    ausuebungInnerhalb ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ (some ⟨2015, 1, 1⟩) = .nein ∧
    ausuebungInnerhalb ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ none = .ja := by decide +kernel

/-- Drei Monate, beide Seiten: ausgestellt am 15. Jänner 2026, vorgelegt am 15. April ja, am 16. April nein. -/
theorem berufsanerkennung_bescheinigung_grenze :
    bescheinigungNichtZuAlt ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = some true ∧
    bescheinigungNichtZuAlt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = some false ∧
    bescheinigungNichtZuAlt ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = none := by decide +kernel

/-- 18 Monate: am Vortag ja, am Jahrestag offen, danach nein. -/
theorem ausweis_anzeige_grenze :
    ausweisAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 14⟩ = some .ja ∧
    ausweisAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 15⟩ = some .offen ∧
    ausweisAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 16⟩ = some .nein := by decide +kernel

/-- Ein Jahr Praxis, beide Seiten; ein reglementierter Ausbildungsgang ersetzt es. -/
theorem berufsanerkennung_ein_jahr_grenze :
    einJahrPraxisGenuegt .ja 12 .nein = .ja ∧ einJahrPraxisGenuegt .ja 11 .nein = .nein ∧
    einJahrPraxisGenuegt .ja 0 .ja = .ja ∧ einJahrPraxisGenuegt .nein 120 .ja = .nein := by decide

end AustrianLawLean.Berufsanerkennung
