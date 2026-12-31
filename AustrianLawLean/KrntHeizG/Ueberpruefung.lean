import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KrntHeizG.Begriffe
import AustrianLawLean.Grundlagen.Fristende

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
* **Z 1 ist eine Erstprüfung**, keine Wiederholung: „spätestens innerhalb von vier Wochen nach Inbetriebnahme“
  (`fristErstpruefung`: 28 Tage, Ende nach Art 5 EuFrÜb auf den nächsten Werktag, Lesart).
* **§ 2 Abs 3.** Der 6. Abschnitt (mit § 21) gilt nicht für Heizungsanlagen, die Betriebsvorschriften des Gewerbe-,
  Abfallwirtschafts-, Kessel- oder Elektrizitätsrechts des Bundes unterliegen (Eingabe `bundesrecht`, Tatsache): eigener Ausgang.
* **Nennwärme und Brennstoffwärme.** Z 1 spricht von der Nennwärmeleistung (über 400 kW), Z 2 und 3 von der Brennstoffwärmeleistung.
  Das Modell führt beide Größen getrennt und rechnet nicht um.

## Nicht modelliert

* Ob sich das Prüfintervall einer Kombination nach § 20a Abs 1 nach der Summe richtet: Die Funktionen nehmen die Leistung einer
  Anlage als Eingabe.
* Die Intervalle und Ausnahmen der Verordnung stehen in `KrntHeizG.Verordnung` (K-HeizVO §§ 14 bis 16), nicht hier.
* Prüfumfang und Prüfmethoden der Verordnung.
* Kleinfeuerungen mit nicht standardisierten biogenen Brennstoffen und Blockheizkraftwerke (Z 1) sind als Tatsachen-Eingaben
  erfasst, aber nicht weiter definiert.
* § 22 Abs 2 (Mängelbeseitigung, „ehestmöglich“), § 26 Abs 5 (Nachprüfung innerhalb von vier Wochen nach Mängelbehebung durch
  die Behörde) und § 26 Abs 7 (Mängelfristen durch Verordnung).

@nicht-modelliert 20000257/p21/abs1: Verordnungsermächtigung der Landesregierung; die Intervalle der K-HeizVO rechnet `AustrianLawLean.KrntHeizG.Verordnung`.
@nicht-modelliert 20000257/p21/abs1a: Abweichungen und Ausnahmen der Verordnung für mittelgroße Anlagen; nicht modelliert.
@nicht-modelliert 20000257/p21/abs2/lita: einfache Überprüfungen; kein Intervall im Gesetz, die der K-HeizVO rechnet `AustrianLawLean.KrntHeizG.Verordnung`.
@nicht-modelliert 20000257/p21/abs2/litb: Einleitungssatz („umfassende Überprüfungen“); die Fälle stehen in Z 1 bis 3.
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

-- Modultabelle: § 21 Abs 2 lit b K-HeizG (umfassende Überprüfung: Erstprüfung über 400 kW, dreijährlich 1 bis 20 MW, jährlich über 20 MW) | `intervall_schwellen`, `klein_nichts_geregelt`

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
  /-- § 2 Abs 3: Der 6. Abschnitt gilt für diese Anlage nicht. -/
  | abschnittGiltNicht
  deriving DecidableEq, Repr

/-- Ergebnis zu § 21 Abs 2 lit b Z 1. -/
inductive Erstpruefung where
  /-- Die Verordnung muss die umfassende Überprüfung vorsehen. -/
  | vorgeschrieben
  /-- Z 1 erfasst die Anlage nicht; was die Verordnung darüber hinaus verlangt, sagt das Gesetz nicht. -/
  | nichtGeregelt
  /-- § 2 Abs 3: Der 6. Abschnitt gilt für diese Anlage nicht. -/
  | abschnittGiltNicht
  deriving DecidableEq, Repr

/-- § 21 Abs 2 lit b Z 2 und 3 (Brennstoffwärmeleistung in Kilowatt): wiederkehrendes Intervall der umfassenden Überprüfung.
Vor dem 21. Dezember 2018 `none` (frühere Fassung nicht modelliert). Ausnahmen nach Abs 3a in der Verordnung sind nicht gerechnet. Die Grenzen 1 MW und 20 MW sind eingeschlossen: 1 000 kW
und 20 000 kW fallen in Z 2, erst mehr als 20 000 kW in Z 3.
@key 20000257/p21/abs2/satz1
@key 20000257/p21/abs2/z2
@key 20000257/p21/abs2/z3 -/
def wiederkehrend (tag : Datum) (bundesrecht : Bool) (brennstoffwaerme : Nat) : Option Intervall :=
  if Datum.lt tag giltAb then none else
  some (if bundesrecht then .abschnittGiltNicht
        else if brennstoffwaerme < 1000 then .nichtGeregelt
        else if brennstoffwaerme ≤ 20000 then .alleDreiJahre
        else .jaehrlich)

/-- § 21 Abs 2 lit b Z 1: Die Verordnung muss eine umfassende Überprüfung spätestens vier Wochen nach Inbetriebnahme für Feuerungsanlagen mit
Nennwärmeleistung über 400 kW, für Kleinfeuerungen mit nicht standardisierten biogenen Brennstoffen und für Blockheizkraftwerke vorsehen
(„jedenfalls“, Abs 2; die Betreiberpflicht folgt aus § 22 Abs 1 und der Verordnung). Die Frist rechnet `fristErstpruefung`. Vor dem 21. Dezember 2018 `none`
(Modellgrenze, siehe Kopf). Eingaben sind Tatsachen (kein Vorgabewert); `zweckDerKleinfeuerung` sagt, ob die Einrichtung außer der
Leistungsgrenze auch die übrigen Merkmale des § 3 Z 33 erfüllt (Raumheizung oder Warmwasser).
@key 20000257/p21/abs2/z1 -/
def ersteUeberpruefung (tag : Datum) (bundesrecht : Bool) (nennwaerme : Nat)
    (zweckDerKleinfeuerung nichtStandardisiertBiogen blockheizkraftwerk : Bool) : Option Erstpruefung :=
  if Datum.lt tag giltAb then none else
  some (if bundesrecht then .abschnittGiltNicht
        else if decide (400 < nennwaerme) || (kleinfeuerung nennwaerme && zweckDerKleinfeuerung && nichtStandardisiertBiogen) ||
          blockheizkraftwerk then .vorgeschrieben
        else .nichtGeregelt)

/-- § 21 Abs 2 lit b Z 1 (ebenso § 15 Abs 1 und § 16 Abs 1 Z 1 K-HeizVO): Ende der Frist „innerhalb von vier Wochen nach
Inbetriebnahme“: 28 Tage, auf einem Samstag, Sonntag oder Feiertag nach Art 5 EuFrÜb auf den nächsten Werktag (Lesart).
@key 20000257/p21/abs2/z1 -/
def fristErstpruefung (inbetriebnahme : Datum) : AustrianLawLean.Grundlagen.Fristende.Ende :=
  let d := Datum.plusTage inbetriebnahme 28
  AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht.ende (AustrianLawLean.Grundlagen.Fristende.argKalender .offen)
    (AustrianLawLean.AVG.Fristen.tagNr d.jahr d.monat d.tag)

/-- Inbetriebnahme Montag, 4. Jänner 2027: Ende Montag, 1. Februar. Inbetriebnahme Samstag, 2. Jänner 2027: rechnerisch
Samstag, 30. Jänner, verschoben auf Montag, 1. Februar. Inbetriebnahme Sonntag, 3. Jänner: ebenfalls 1. Februar. Am 2. Oktober 2026
(Freitag) fällt das Ende auf Freitag, 30. Oktober. -/
theorem frist_erstpruefung_beispiele :
    fristErstpruefung ⟨2027, 1, 4⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2027 2 1) ∧
      fristErstpruefung ⟨2027, 1, 2⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2027 2 1) ∧
      fristErstpruefung ⟨2027, 1, 3⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2027 2 1) ∧
      fristErstpruefung ⟨2026, 10, 2⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2026 10 30) := by
  decide +kernel

/-- Ausgewiesen (folgt aus der Definition): Am 20. Dezember 2018, dem Tag vor dem Geltungsbeginn, gibt es kein Ergebnis. -/
theorem vor_giltab_none (b : Nat) : wiederkehrend ⟨2018, 12, 20⟩ false b = none := by
  have h : Datum.lt ⟨2018, 12, 20⟩ giltAb = true := by decide
  simp [wiederkehrend, h]

/-- Grenzen: 999 kW ohne Intervall, 1 000 kW alle drei Jahre, 20 000 kW alle drei Jahre, 20 001 kW jährlich; mit
Betriebsvorschriften des Bundes gilt der Abschnitt nicht. -/
theorem intervall_schwellen :
    wiederkehrend ⟨2026, 1, 1⟩ false 999 = some .nichtGeregelt ∧ wiederkehrend ⟨2026, 1, 1⟩ false 1000 = some .alleDreiJahre ∧
      wiederkehrend ⟨2026, 1, 1⟩ false 20000 = some .alleDreiJahre ∧ wiederkehrend ⟨2026, 1, 1⟩ false 20001 = some .jaehrlich ∧
      wiederkehrend ⟨2026, 1, 1⟩ true 5000 = some .abschnittGiltNicht := by
  decide

/-- Am Tag des Inkrafttretens (21. Dezember 2018) gilt die neue Fassung schon. -/
theorem tag_des_inkrafttretens :
    wiederkehrend ⟨2018, 12, 21⟩ false 5000 = some .alleDreiJahre := by
  decide

/-- Zwischen 1 MW und 20 MW ist nie jährlich: Die Grenze der Z 3 beginnt erst bei mehr als 20 MW. -/
theorem bis_20mw_nicht_jaehrlich (tag : Datum) (bundesrecht : Bool) (b : Nat) (h1 : 1000 ≤ b) (h2 : b ≤ 20000) :
    wiederkehrend tag bundesrecht b ≠ some .jaehrlich := by
  unfold wiederkehrend
  split
  · simp
  · have hn : ¬ b < 1000 := by omega
    cases bundesrecht <;> simp [hn]

/-- Ein Kessel mit 300 kW ohne nicht standardisierten Brennstoff: Z 1 und Z 2, 3 regeln nichts (`nichtGeregelt`, kein „nein“).
Mit solchem Brennstoff ist die Erstprüfung vorgeschrieben, als Prozesswärme (keine Kleinfeuerung) nicht geregelt. -/
theorem klein_nichts_geregelt :
    ersteUeberpruefung ⟨2026, 1, 1⟩ false 300 true false false = some .nichtGeregelt ∧
      ersteUeberpruefung ⟨2026, 1, 1⟩ false 300 true true false = some .vorgeschrieben ∧
      ersteUeberpruefung ⟨2026, 1, 1⟩ false 300 false true false = some .nichtGeregelt ∧
      wiederkehrend ⟨2026, 1, 1⟩ false 300 = some .nichtGeregelt := by
  decide

/-- Fällt das Ende auf den Karfreitag (26. März 2027), ist offen, ob es auf Dienstag, 30. März, rückt. -/
theorem frist_erstpruefung_karfreitag :
    fristErstpruefung ⟨2027, 2, 26⟩ = .offen (AustrianLawLean.AVG.Fristen.tagNr 2027 3 26) (AustrianLawLean.AVG.Fristen.tagNr 2027 3 30) := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Ueberpruefung
