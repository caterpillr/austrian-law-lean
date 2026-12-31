import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KrntHeizG.Begriffe

/-!
# Kärntner Heizungsanlagengesetz (K-HeizG): Umfassende Überprüfung von Feuerungsanlagen (§ 21 Abs 2 lit b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagengesetz – K-HeizG (Gesetzesnummer 20000257), Fassung vom 31. Dezember 2026: § 21 (`LKT40014794`) seit 7. Juli 2020. Abgerufen am 30. Dezember 2026. Anl. 4 Art II Abs 1 Z 1 (LGBl. Nr. 21/2018): Z 2 und 3 des § 21 Abs 2 lit b in Kraft seit 21. Dezember 2018.

## Geltungsbeginn

Die Funktionen geben für Tage vor dem 21. Dezember 2018 `none`. Für Z 2 und 3 belegt Anl. 4 Art II Abs 1 Z 1 diesen Tag. Für Z 1
nennt der Text keinen eigenen Tag; das Modell gibt sie vor dem 21. Dezember 2018 trotzdem `none`, weil die Fassung vor diesem Datum nicht
modelliert ist (Modellgrenze, kein Befund). Ob Z 2 und 3 nach 2018 noch geändert wurden, geht aus dem Gesetzestext nicht hervor;
geprüft ist die Fassung in Kraft am 31. Dezember 2026.

## Lesarten

* **§ 21 Abs 2 lit b setzt Mindestinhalte für die Verordnung (Abs 1 lit c).** Der Text sagt „sind jedenfalls … vorzusehen“. Das
  Modell gibt daher nur an, was der Gesetzestext selbst vorschreibt. Liegt eine Anlage unter der untersten Grenze (unter 1 MW
  Brennstoffwärmeleistung, Z 2 und 3), so sagt das Gesetz nichts über ein Intervall: `nichtGeregelt`, nicht „keine
  Überprüfung nötig“. Welches Intervall die Verordnung setzt, ist nicht modelliert.
* **Z 1 ist eine Erstprüfung**, keine Wiederholung: „spätestens innerhalb von vier Wochen nach Inbetriebnahme“. Die Frist von vier
  Wochen wird hier nicht berechnet (Fristende offen, siehe Abschnitt „Nicht modelliert“).
* **Nennwärme und Brennstoffwärme.** Z 1 spricht von der Nennwärmeleistung (über 400 kW), Z 2 und 3 von der Brennstoffwärmeleistung.
  Das Modell führt beide Größen getrennt und rechnet nicht um.

## Nicht modelliert

* Die Verordnung nach § 21 Abs 1 lit c (Prüfintervalle, Prüfumfang, Prüfmethoden) und die Verordnung über Ausnahmen (§ 21 Abs 3a).
* Die einfachen Überprüfungen nach § 21 Abs 2 lit a und Abs 3 (Emissionsmessungen).
* Die Frist von vier Wochen nach Inbetriebnahme (Z 1): Ihr Ende ist nicht berechnet.
* Kleinfeuerungen mit nicht standardisierten biogenen Brennstoffen und Blockheizkraftwerke (Z 1) sind als Tatsachen-Eingaben
  erfasst, aber nicht weiter definiert.
* § 22 Abs 2 (Mängelbeseitigung, „ehestmöglich“), § 26 Abs 5 (Nachprüfung innerhalb von vier Wochen nach Mängelbehebung durch
  die Behörde) und § 26 Abs 7 (Mängelfristen durch Verordnung).

@nicht-modelliert 20000257/p21/abs1: Verordnungsermächtigung der Landesregierung (Brennstoffe, Emissionsgrenzwerte, Prüfintervalle, Prüfmethoden); die Verordnung ist nicht modelliert.
@nicht-modelliert 20000257/p21/abs1a: Abweichungen und Ausnahmen der Verordnung für mittelgroße Anlagen; nicht modelliert.
@nicht-modelliert 20000257/p21/abs2/lita: einfache Überprüfungen und vereinfachte Emissionsmessungen; kein Intervall im Gesetz.
@nicht-modelliert 20000257/p21/abs2/litc: regelmäßige Inspektionen nach der Gebäude-Richtlinie; nicht modelliert.
@nicht-modelliert 20000257/p21/abs3: Ersatz der einfachen durch umfassende Überprüfung und Messregeln; nicht modelliert.
@nicht-modelliert 20000257/p21/abs3a: Ausnahmen von den Überprüfungen durch Verordnung und Kenntnisnachweis der Prüforgane; nicht modelliert.
@nicht-modelliert 20000257/p21/abs4: Prüfung von Wirkungsgrad und Dimensionierung, Empfehlungen im Prüfbericht; nicht modelliert.
@nicht-modelliert 20000257/p21/abs5: Datenübermittlung an die Landesregierung und Stichprobe; nicht modelliert.
@nicht-modelliert 20000257/p21/abs6: Entgelt für die Überprüfung durch Verordnung; nicht modelliert.
@nicht-modelliert 20000257/p21/abs7: Information der Eigentümer und Nutzer über die Prüfberichte; nicht modelliert.

## Rechtsprechung

Abfrage ‚Kärntner Heizungsanlagengesetz‘ im RIS am 30. Dezember 2026 (Vwgh, Lvwg, Vfgh): kein Rechtssatz zu diesem Gesetz gefunden.
Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: § 21 Abs 2 lit b K-HeizG (umfassende Überprüfung: Erstprüfung über 400 kW, dreijährlich 1 bis 20 MW, jährlich über 20 MW) | `bis_20mw_nicht_jaehrlich`, `vor_giltab_none`

namespace AustrianLawLean.KrntHeizG.Ueberpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.KrntHeizG.Begriffe

/-- Fassung der Z 2 und 3 des § 21 Abs 2 lit b seit 21. Dezember 2018 (Anl. 4 Art II Abs 1 Z 1, LGBl. Nr. 21/2018). -/
def giltAb : Datum := ⟨2018, 12, 21⟩

/-- Das Intervall der wiederkehrenden umfassenden Überprüfung nach § 21 Abs 2 lit b Z 2 und 3. `nichtGeregelt`: das Gesetz nennt
keines (Verordnung nach § 21 Abs 1 lit c). -/
inductive Intervall where
  /-- Z 2: alle drei Jahre, für Brennstoffwärmeleistung von 1 MW bis 20 MW. -/
  | alleDreiJahre
  /-- Z 3: jährlich, für Brennstoffwärmeleistung von mehr als 20 MW. -/
  | jaehrlich
  /-- Kein Intervall im Gesetz (unter 1 MW Brennstoffwärmeleistung). Das ist kein „nein“. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 21 Abs 2 lit b Z 2 und 3 (Brennstoffwärmeleistung in Kilowatt): wiederkehrendes Intervall der umfassenden Überprüfung.
Vor dem 21. Dezember 2018 `none` (frühere Fassung nicht modelliert). Ausnahmen nach Abs 3a in der Verordnung sind nicht gerechnet. Die Grenzen 1 MW und 20 MW sind eingeschlossen: 1 000 kW
und 20 000 kW fallen in Z 2, erst mehr als 20 000 kW in Z 3.
@key 20000257/p21/abs2/satz1
@key 20000257/p21/abs2/z2
@key 20000257/p21/abs2/z3 -/
def wiederkehrend (tag : Datum) (brennstoffwaerme : Nat) : Option Intervall :=
  if Datum.lt tag giltAb then none else
  some (if brennstoffwaerme < 1000 then .nichtGeregelt
        else if brennstoffwaerme ≤ 20000 then .alleDreiJahre
        else .jaehrlich)

/-- § 21 Abs 2 lit b Z 1: Die Verordnung muss eine umfassende Überprüfung spätestens vier Wochen nach Inbetriebnahme für Feuerungsanlagen mit
Nennwärmeleistung über 400 kW, für Kleinfeuerungen mit nicht standardisierten biogenen Brennstoffen und für Blockheizkraftwerke vorsehen
(„jedenfalls“, Abs 2; die Betreiberpflicht folgt aus § 22 Abs 1 und der Verordnung). Die Frist wird nicht berechnet. Vor dem 21. Dezember 2018 `none`
(Modellgrenze, siehe Kopf). Eingaben sind Tatsachen (kein Vorgabewert).
@key 20000257/p21/abs2/z1 -/
def ersteUeberpruefung (tag : Datum) (nennwaerme : Nat) (nichtStandardisiertBiogen blockheizkraftwerk : Bool) : Option Bool :=
  if Datum.lt tag giltAb then none else
  some (decide (400 < nennwaerme) || nichtStandardisiertBiogen || blockheizkraftwerk)

/-- Vor dem 20. Dezember 2018 gibt es kein Ergebnis (`none`), unabhängig von der Leistung. -/
theorem vor_giltab_none (b : Nat) : wiederkehrend ⟨2018, 12, 20⟩ b = none := by
  have h : Datum.lt ⟨2018, 12, 20⟩ giltAb = true := by decide
  simp [wiederkehrend, h]

/-- Grenzen: 999 kW ohne Intervall, 1 000 kW alle drei Jahre, 20 000 kW alle drei Jahre, 20 001 kW jährlich. -/
theorem intervall_schwellen :
    wiederkehrend ⟨2026, 1, 1⟩ 999 = some .nichtGeregelt ∧ wiederkehrend ⟨2026, 1, 1⟩ 1000 = some .alleDreiJahre ∧
      wiederkehrend ⟨2026, 1, 1⟩ 20000 = some .alleDreiJahre ∧ wiederkehrend ⟨2026, 1, 1⟩ 20001 = some .jaehrlich := by
  decide

/-- Am Tag des Inkrafttretens (21. Dezember 2018) gilt die neue Fassung schon. -/
theorem tag_des_inkrafttretens :
    wiederkehrend ⟨2018, 12, 21⟩ 5000 = some .alleDreiJahre := by
  decide

/-- Zwischen 1 MW und 20 MW ist nie jährlich: Die Grenze der Z 3 beginnt erst bei mehr als 20 MW. -/
theorem bis_20mw_nicht_jaehrlich (tag : Datum) (b : Nat) (h1 : 1000 ≤ b) (h2 : b ≤ 20000) :
    wiederkehrend tag b ≠ some .jaehrlich := by
  unfold wiederkehrend
  split
  · simp
  · have hn : ¬ b < 1000 := by omega
    simp [hn]

/-- Ein Kessel mit 300 kW Nennwärme und 300 kW Brennstoffwärme ist für die Erstprüfung nicht erfasst, nach § 21 Abs 2 lit b
gibt es für ihn kein Intervall: `nichtGeregelt` (Lücke des Gesetzes, kein Befund „nein“). -/
theorem klein_nichts_geregelt :
    ersteUeberpruefung ⟨2026, 1, 1⟩ 300 false false = some false ∧
      wiederkehrend ⟨2026, 1, 1⟩ 300 = some .nichtGeregelt := by
  decide

end AustrianLawLean.KrntHeizG.Ueberpruefung
