import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärnten: Ausspielbewilligung für Glücksspielautomaten (§ 9 K-SGAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248, § 9 (`LKT40019965`), in Kraft seit 10. Dezember 2024, geltende
Fassung am 29. Dezember 2026.

Zitate (wörtlich, gekürzt mit …):
* **§ 9 Abs 2** (LKT40019965): „Die Ausspielbewilligung zur Durchführung von Landesausspielungen mit Glücksspielautomaten darf nur einer Kapitalgesellschaft mit Aufsichtsrat erteilt werden, …“
* **§ 9 Abs 2 lit a** (LKT40019965): „der Sitz der Kapitalgesellschaft muss in einem Mitgliedstaat der Europäischen Union, in einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum oder in einem den Mitgliedstaaten der Europäischen Union gleichgestellten Staat liegen;“
* **§ 9 Abs 2 lit e Z 3 und 4** (LKT40019965): „sie über ein aus rechtmäßiger Mittelherkunft stammendes eingezahltes Stamm- oder Grundkapital von mindestens 8000 Euro je betriebsberechtigtem Glücksspielautomaten verfügt,“ und „sie eine Sicherstellung in der Höhe von zumindest 20 % des Mindeststamm- oder Mindestgrundkapitals erbringt,“
* **§ 9 Abs 5 lit a** (LKT40019965): „die Dauer der Ausspielbewilligung, wobei diese zehn Jahre nicht übersteigen darf;“
* **§ 9 Abs 7** (LKT40019965): „… so hat die Behörde in nachstehender Reihenfolge folgende Maßnahmen zu setzen:“ (lit a bis d).

## Geltungsbeginn

Die Funktionen mit einem Tag antworten für Tage bis einschließlich 9. Dezember 2024 mit `none`. Frühere Fassungen (seit 6. Dezember 2012)
sind nicht modelliert.

## Lesarten

* **„darf nur … erteilt werden“** (Abs 2): notwendige Bedingungen. `ja` heißt, dass die geprüften nicht entgegenstehen.
* **Sicherstellung 20 %** bezieht sich auf das **Mindest**kapital (8 000 Euro je Automat), nicht auf das tatsächlich eingezahlte.
  Zehn Automaten verlangen 80 000 Euro Kapital und 16 000 Euro Sicherstellung, auch wenn die Gesellschaft mehr Kapital hat.
* **Höchstdauer „zehn Jahre nicht übersteigen“** (Abs 5 lit a): in Monaten, 120 genügt.
* **Geld in Cent.**
* **Abs 7, Reihenfolge:** Der erste Verstoß führt zum Auftrag (lit a), der Wiederholungsfall zur Untersagung der Geschäftsleitung
  (lit b), wird trotz dieser Untersagung der Zustand nicht hergestellt, wird der Betrieb an der Betriebsstätte untersagt
  (lit c), der Entzug nur, wenn andere Maßnahmen nicht reichen (lit d). Ob mehrere Stufen zugleich gesetzt werden dürfen, sagt
  der Text nicht; das Modell nennt die höchste Stufe, die die Eingaben tragen. Ob der Entzug ohne die früheren Stufen
  zulässig ist, wenn andere Maßnahmen nicht reichen („in nachstehender Reihenfolge“ gegenüber lit d), ist offen. Die Eingabe zum Entzug ist eine Wertung
  (`andereReichenNicht`).

## Befunde

* **Die Sicherstellung hängt an der Zahl der Automaten, nicht am Kapital** (`krnt_sicherstellung_vom_mindestkapital`).
* **Zehn Jahre sind das Höchstmaß der Bewilligung** (`krnt_dauer_hoechstens_zehn_jahre`).
* **Der Entzug ist das letzte Mittel** (`krnt_entzug_nur_wenn_andere_nicht_reichen`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026: RIS-Normsuche „K-SGAG“ bei OGH, VwGH und VfGH (je kein Treffer), Wortsuche nach dem Gesetzestitel
bei VwGH (14 Treffer, die zehn neuesten gelesen oder durchsucht) und nach „K-SGAG“ beim LVwG (5 Treffer).

* **VwGH 31. 7. 2014, Ro 2014/02/0026** (ECLI:AT:VWGH:2014:RO2014020026.L00), zur Stammfassung LGBl. Nr. 110/2012: Die Nachweise
  nach § 9 Abs 2 lit e müssen mit den in § 9 Abs 3 vorgesehenen Ausnahmen (Konzepte für Z 6 bis 12 bei erstmaliger Erteilung) vor
  der Erteilung vorliegen; wer die Anforderungen des Abs 2 nicht erfüllt, kommt nicht in die
  Auswahl nach Abs 4. Zur Sicherstellung (Z 4) genügt bei der Bewerbung der Nachweis, sie leisten zu können; Art und Höhe
  setzt erst der Bewilligungsbescheid fest. Die Eingabe `sicherstellungCent` ist deshalb der nachgewiesene Betrag, keine schon
  geleistete Sicherheit. Ein eigener Satz folgt daraus nicht.

## Nicht modelliert

* § 9 Abs 1 (Betriebsstätten, Automaten nach Bundesrecht), Abs 1a (Interessentensuche), Abs 3 (Konzepte bei Erstbewerbung),
  Abs 4 (Vorrang unter Bewerbern), Abs 6 (Erlöschen, eine Aufzählung), Abs 8 und 9 (Bundesminister für Finanzen).
* § 9 Abs 2 lit b bis d und lit e Z 1, 2 und 5 bis 12, lit f bis h: als eine Wertung (`uebrige`).
* § 9 Abs 2 lit e Z 3: die rechtmäßige Mittelherkunft ist Teil von `uebrige`.
* § 9 Abs 5 lit c bis g (weitere Festsetzungen in der Bewilligung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 2, 5 und 7 K-SGAG: Kapital, Sicherstellung, Dauer, Maßnahmen | `krnt_sicherstellung_vom_mindestkapital`, `krnt_entzug_nur_wenn_andere_nicht_reichen`

namespace AustrianLawLean.KrntSpAG.Ausspielbewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gilt § 9 in der modellierten Fassung. -/
def giltAb : Datum := ⟨2024, 12, 10⟩

/-- Antwort für einen Tag nur ab `giltAb`, sonst `none`. -/
def abGiltAb {α : Type} (tag : Datum) (a : α) : Option α :=
  if Datum.le giltAb tag then some a else none

/-- § 9 Abs 2 lit e Z 3: Mindestkapital in Cent für `n` betriebsberechtigte Glücksspielautomaten (8 000 Euro je Automat). -/
def mindestkapitalCent (n : Nat) : Nat := n * 800000

/-- § 9 Abs 2 lit e Z 4: Mindestsicherstellung in Cent, 20 % des Mindestkapitals. Die Teilung geht immer auf. -/
def mindestsicherstellungCent (n : Nat) : Nat := mindestkapitalCent n * 20 / 100

/-- Die Sicherstellung beträgt 1 600 Euro je Automat. -/
theorem krnt_sicherstellung_vom_mindestkapital (n : Nat) : mindestsicherstellungCent n = n * 160000 := by
  unfold mindestsicherstellungCent mindestkapitalCent
  omega

example : mindestsicherstellungCent 10 = 1600000 ∧ mindestkapitalCent 10 = 8000000 ∧ mindestsicherstellungCent 0 = 0 := by
  decide

/-- Ein Bewerber um die Ausspielbewilligung. -/
structure Bewerber where
  /-- Kapitalgesellschaft mit Aufsichtsrat (Abs 2 Einleitung). -/
  kapitalgesellschaftMitAufsichtsrat : Wertung
  /-- Sitz in einem EU-Staat, EWR-Staat oder gleichgestellten Staat (lit a). -/
  sitzZulaessig : Wertung
  /-- Eingezahltes Stamm- oder Grundkapital in Cent. -/
  kapitalCent : Nat
  /-- Nachgewiesene Sicherstellung: der Betrag, den die Gesellschaft bei Erteilung leisten kann (VwGH Ro 2014/02/0026). -/
  sicherstellungCent : Nat
  /-- Zahl der betriebsberechtigten Glücksspielautomaten. -/
  automaten : Nat
  /-- Alle übrigen Anforderungen des Abs 2 (lit b bis h). -/
  uebrige : Wertung

/-- § 9 Abs 2: Steht Abs 2 der Erteilung am Tag `tag` nicht entgegen? Ein fehlendes Kapital oder eine fehlende Sicherstellung
gibt `nein`, auch wenn andere Anforderungen offen sind. -/
def Bewerber.nichtEntgegen (b : Bewerber) (tag : Datum) : Option Wertung :=
  abGiltAb tag
    (Wertung.und b.kapitalgesellschaftMitAufsichtsrat (Wertung.und b.sitzZulaessig
      (Wertung.und (Wertung.ofBool (decide (mindestkapitalCent b.automaten ≤ b.kapitalCent)))
        (Wertung.und (Wertung.ofBool (decide (mindestsicherstellungCent b.automaten ≤ b.sicherstellungCent))) b.uebrige))))

/-- Grenzfälle: genau 80 000 Euro Kapital und 16 000 Euro Sicherstellung für zehn Automaten genügen, ein Cent weniger nicht. -/
example :
    let b (k s : Nat) : Bewerber := ⟨.ja, .ja, k, s, 10, .ja⟩
    (b 8000000 1600000).nichtEntgegen ⟨2025, 1, 1⟩ = some .ja ∧
    (b 7999999 1600000).nichtEntgegen ⟨2025, 1, 1⟩ = some .nein ∧
    (b 8000000 1599999).nichtEntgegen ⟨2025, 1, 1⟩ = some .nein ∧
    (b 8000000 1600000).nichtEntgegen ⟨2024, 12, 9⟩ = none ∧
    (Bewerber.mk .nein .offen 8000000 1600000 10 .offen).nichtEntgegen ⟨2025, 1, 1⟩ = some .nein ∧
    (Bewerber.mk .ja .offen 8000000 1600000 10 .ja).nichtEntgegen ⟨2025, 1, 1⟩ = some .offen := by
  decide +kernel

/-! ## Abs 5 lit a: Dauer -/

/-- Höchstdauer der Ausspielbewilligung in Monaten. -/
def hoechstdauerMonate : Nat := 120

/-- Ist die in der Bewilligung festgesetzte Dauer zulässig? -/
def dauerZulaessig (tag : Datum) (monate : Nat) : Option Bool :=
  abGiltAb tag (decide (monate ≤ hoechstdauerMonate))

/-- Zehn Jahre sind zulässig, mehr nicht. -/
theorem krnt_dauer_hoechstens_zehn_jahre (tag : Datum) (ht : Datum.le giltAb tag = true) (monate : Nat) :
    dauerZulaessig tag monate = some true ↔ monate ≤ 120 := by
  simp [dauerZulaessig, abGiltAb, ht, hoechstdauerMonate]
  exact decide_eq_true_iff

example : dauerZulaessig ⟨2025, 6, 1⟩ 120 = some true ∧ dauerZulaessig ⟨2025, 6, 1⟩ 121 = some false ∧
    dauerZulaessig ⟨2020, 6, 1⟩ 120 = none := by
  decide +kernel

/-! ## Abs 7: Maßnahmen in fester Reihenfolge -/

/-- Die Stufen des Abs 7. -/
inductive Massnahme where
  | keine
  | auftragMitZwangsstrafe
  | geschaeftsleitungUntersagen
  | betriebsstaetteUntersagen
  | entzug
  deriving DecidableEq, Repr

/-- Stand des Verfahrens. -/
structure Verstoss where
  /-- Voraussetzungen des Abs 2 bis 4 fehlen oder Bestimmungen oder Bewilligung werden verletzt. -/
  vorhanden : Bool
  /-- Wiederholungsfall (nach einem Auftrag nach lit a). -/
  wiederholt : Bool
  /-- Trotz Untersagung nach lit b wird der gesetzmäßige Zustand nicht hergestellt. -/
  trotzUntersagungNichtHergestellt : Bool
  /-- Andere Maßnahmen können die Einhaltung nicht sicherstellen. -/
  andereReichenNicht : Wertung

/-- § 9 Abs 7: Die höchste Stufe, die die Eingaben tragen; `none`, wenn offen ist, ob entzogen werden darf. -/
def Verstoss.massnahme (v : Verstoss) : Option Massnahme :=
  if ¬ v.vorhanden then some .keine
  else match v.andereReichenNicht with
    | .ja => if v.wiederholt ∧ v.trotzUntersagungNichtHergestellt then some .entzug else none
    | .offen => none
    | .nein =>
      if v.trotzUntersagungNichtHergestellt then some .betriebsstaetteUntersagen
      else if v.wiederholt then some .geschaeftsleitungUntersagen
      else some .auftragMitZwangsstrafe

/-- Entzogen wird nur, wenn andere Maßnahmen nicht reichen. -/
theorem krnt_entzug_nur_wenn_andere_nicht_reichen (v : Verstoss) (h : v.massnahme = some .entzug) :
    v.andereReichenNicht = .ja := by
  unfold Verstoss.massnahme at h
  cases hv : v.vorhanden <;> cases ha : v.andereReichenNicht <;>
    cases ht : v.trotzUntersagungNichtHergestellt <;> cases hw : v.wiederholt <;> simp_all

example : (Verstoss.mk true true true .ja).massnahme = some .entzug ∧
    (Verstoss.mk true false false .ja).massnahme = none ∧
    (Verstoss.mk true false false .nein).massnahme = some .auftragMitZwangsstrafe ∧
    (Verstoss.mk true true false .nein).massnahme = some .geschaeftsleitungUntersagen ∧
    (Verstoss.mk true true true .nein).massnahme = some .betriebsstaetteUntersagen ∧
    (Verstoss.mk true true true .offen).massnahme = none ∧ (Verstoss.mk false true true .ja).massnahme = some .keine := by
  decide

example : (Verstoss.mk true true true .ja).andereReichenNicht = .ja :=
  krnt_entzug_nur_wenn_andere_nicht_reichen _ rfl

end AustrianLawLean.KrntSpAG.Ausspielbewilligung
