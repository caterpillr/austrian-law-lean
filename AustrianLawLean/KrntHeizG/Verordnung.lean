import AustrianLawLean.KrntHeizG.Ueberpruefung

/-!
# Kärntner Heizungsanlagenverordnung (K-HeizVO): Wiederkehrende Überprüfung (§§ 14 bis 16)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagenverordnung – K-HeizVO (Gesetzesnummer 20000402), Fassung vom
31. Dezember 2026: § 14 (`LKT40016449`), § 15 (`LKT40016450`), § 16 (`LKT40016451`), alle seit 1. Dezember 2019. Abgerufen am
31. Dezember 2026.

Zitate (wörtlich, Auszug):
* § 14 Abs 1: „Feuerungsanlagen und Blockheizkraftwerke sind nach Inbetriebnahme und danach wiederkehrend einer Überprüfung dahin zu unterziehen, ob sie die Anforderungen der Abschnitte 3 und 4 erfüllen.“
* § 15 Abs 1: „Soweit für Feuerungsanlagen und Blockheizkraftwerke keine umfassende Überprüfung durchzuführen ist (§ 16), sind diese spätestens innerhalb von vier Wochen nach der Inbetriebnahme und danach wiederkehrend einer einfachen Überprüfung zu unterziehen.“
* § 16 Abs 1: „In den Jahren, in denen eine umfassende Überprüfung durchgeführt wird, ist eine einfache Überprüfung nach § 15 nicht erforderlich.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 14 bis 16 gelten in der gelesenen Fassung seit 1. Dezember 2019. Davor antwortet das Modell `none` (ältere Fassungen sind nicht
gelesen).

## Lesarten

* **Vier Jahre für kleine Gasanlagen (§ 15 Abs 1 Z 1):** Eine Gasfeuerungsanlage unter 26 kW fällt auch unter Z 2 („unter 50 kW“);
  das Modell wendet die besondere Regel Z 1 an.
* **Warmwasserbereiter:** § 15 Abs 1 nennt sie ab 26 kW eigens (Z 2, Z 3); darunter sind sie nach § 14 Abs 1 Z 5 ausgenommen.
* **Umfassend und einfach:** In Jahren mit umfassender Überprüfung entfällt die einfache (§ 16 Abs 1); die übrigen Jahre bleiben nach § 15.
* **Betriebsvorschriften des Bundes:** § 5a nimmt Gewerbe-, Abfallwirtschafts- und Elektrizitätsrecht aus, § 2 Abs 3 K-HeizG auch Kesselrecht.
  Die Eingabe `bundesrecht` erfasst beide.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Ein Holzkessel mit 300 kW wird jährlich gemessen** (`vo_holzkessel_300`): Für Feuerungsanlagen ab 50 kW verlangt § 15 Abs 1 eine
  jährliche einfache Überprüfung.
* **Kaminöfen sind ausgenommen** (`vo_ausnahmen`): Einzelraumheizgeräte brauchen keine Überprüfung nach § 14.

## Nicht modelliert

* § 14 Abs 2 bis 4: Prüfumfang, Veranlassung durch Betreiber und Übermittlung der Berichte.
* § 15 Abs 2 bis 4 und § 16 Abs 2 bis 4: Messverfahren, Einhaltung der Grenzwerte und Prüfberichte. Die Grenzwerte selbst stehen im
  Modul `KrntHeizG.Grenzwerte`, die Sanierungsfristen in `KrntHeizG.Sanierung`.
* § 14 Abs 1 Satz 2: kontinuierliche Überwachung über 10 MW (§ 17).
* §§ 17, 18, 20 und 23 Abs 2 und 3 (Übergang für vor 2015 errichtete Anlagen); § 19 steht in `KrntHeizG.Entgelt`.
* Ob eine Anlage unter die Ausnahme der §§ 14 Abs 1 Z 1 bis 5 fällt, ist Tatsache und Eingabe.

@nicht-modelliert 20000402/p14/abs2: Prüfumfang bei erstmaliger und wiederkehrender Überprüfung; keine Rechtsfolge mit Zahl außer der Kontrolle alle zwei Jahre bei höchstens 250 Stunden.
@nicht-modelliert 20000402/p14/abs3: Veranlassung durch die Betreiber und Fachunternehmen; keine Rechenregel.
@nicht-modelliert 20000402/p14/abs4: Übermittlung der Prüfberichte; keine Rechenregel.
@nicht-modelliert 20000402/p15/abs2: Messverfahren der einfachen Überprüfung.
@nicht-modelliert 20000402/p15/abs3: Grenzwerteinhaltung; Messwerte sind nicht Teil des Modells.
@nicht-modelliert 20000402/p15/abs4: Prüfbericht und Aufbewahrung.
@nicht-modelliert 20000402/p15/abs5: entfallen.
@nicht-modelliert 20000402/p16/abs2: Emissionsmessungen der umfassenden Überprüfung.
@nicht-modelliert 20000402/p16/abs3: Grenzwerteinhaltung; Messwerte sind nicht Teil des Modells.
@nicht-modelliert 20000402/p16/abs4: Prüfbericht und Aufbewahrung.
-/

-- Modultabelle: §§ 14 bis 16 K-HeizVO (Überprüfung von Feuerungsanlagen: Erstprüfung, Intervalle, Ausnahmen) | `vo_holzkessel_300`, `vo_ausnahmen`, `vo_intervalle`

namespace AustrianLawLean.KrntHeizG.Verordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.KrntHeizG.Ueberpruefung

/-- Die §§ 14 bis 16 K-HeizVO gelten in dieser Fassung seit 1. Dezember 2019. -/
def giltAb : Datum := ⟨2019, 12, 1⟩

/-- Art der Anlage. -/
inductive Geraet where
  /-- Feuerungsanlage (Heizkessel). -/
  | feuerungsanlage
  /-- Warmwasserbereiter. -/
  | warmwasserbereiter
  /-- Blockheizkraftwerk (einschließlich Motoren und Gasturbinen). -/
  | blockheizkraftwerk
  /-- Einzelraumheizgerät: Kaminofen, Kachelofen, Öl- oder Gasraumheizgerät, Küchenherd. -/
  | einzelraumheizgeraet
  deriving DecidableEq, Repr

/-- Brennstoff. -/
inductive Brennstoff where
  | gas
  | fluessig
  /-- Fester standardisierter biogener oder fossiler Brennstoff. -/
  | fest
  /-- Nicht standardisierter biogener Brennstoff. -/
  | nichtStandardisiertBiogen
  deriving DecidableEq, Repr

/-- Ergebnis der §§ 14 bis 16. -/
inductive Ergebnis where
  /-- Betriebsvorschriften des Bundes: Der Abschnitt gilt nicht (§ 5a; § 2 Abs 3 K-HeizG). -/
  | abschnittGiltNicht
  /-- § 14 Abs 1: von Überprüfung und Überwachung ausgenommen. -/
  | ausgenommen
  /-- Überprüfungspflicht: erste Prüfung umfassend oder einfach, dann einfach alle `einfachJahre` Jahre und, wenn vorgesehen,
      umfassend alle `umfassendJahre` Jahre (in diesen Jahren entfällt die einfache). -/
  | pflicht (erstUmfassend : Bool) (einfachJahre : Nat) (umfassendJahre : Option Nat)
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Z 1 bis 5: Ausnahmen. `ausfallreserve`: nur Ausfallreserve mit höchstens 250 Betriebsstunden im Jahr (Z 1,
unter 1 MW, flüssig oder gasförmig). `isoliert`: ohne öffentliche Stromversorgung und nur mit
unverhältnismäßig hohem Aufwand anschließbar (Z 2). `messoeffnungZuAufwendig`: bestehende
Anlage, Messöffnung nur mit unverhältnismäßigem Aufwand (Z 4).
@key 20000402/p14/abs1 -/
def ausgenommen (g : Geraet) (nennwaerme brennstoffwaerme : Nat) (b : Brennstoff)
    (ausfallreserve isoliert messoeffnungZuAufwendig : Bool) : Bool :=
  (decide (brennstoffwaerme < 1000) && (b == .gas || b == .fluessig) && ausfallreserve) || isoliert ||
    g == .einzelraumheizgeraet || messoeffnungZuAufwendig ||
    (g == .warmwasserbereiter && decide (nennwaerme < 26))

/-- § 15 Abs 1: Intervall der einfachen Überprüfung in Jahren.
@key 20000402/p15/abs1 -/
def einfachJahre (g : Geraet) (nennwaerme : Nat) (b : Brennstoff) : Nat :=
  if g == .feuerungsanlage && b == .gas && decide (nennwaerme < 26) then 4
  else if g == .blockheizkraftwerk || (g == .feuerungsanlage && decide (50 ≤ nennwaerme)) then 1
  else if b == .nichtStandardisiertBiogen then 1
  else 2

/-- § 16 Abs 1 Z 2 und 3: Intervall der umfassenden Überprüfung in Jahren (`none`: nicht vorgesehen).
@key 20000402/p16/abs1 -/
def umfassendJahre (brennstoffwaerme : Nat) : Option Nat :=
  if brennstoffwaerme < 1000 then none else if brennstoffwaerme ≤ 20000 then some 3 else some 1

/-- §§ 14 bis 16: Überprüfungspflicht am Tag `tag`. Ob die erste Prüfung (binnen vier Wochen) umfassend ist, folgt aus
§ 16 Abs 1 Z 1 (gerechnet wie § 21 Abs 2 lit b Z 1 K-HeizG); sonst ist sie einfach (§ 15 Abs 1). `none` vor dem 1. Dezember 2019.
@key 20000402/p14/abs1
@key 20000402/p15/abs1
@key 20000402/p16/abs1 -/
def ueberpruefung (tag : Datum) (bundesrecht : Bool) (g : Geraet) (nennwaerme brennstoffwaerme : Nat) (b : Brennstoff)
    (zweckDerKleinfeuerung ausfallreserve isoliert messoeffnungZuAufwendig : Bool) : Option Ergebnis :=
  if Datum.lt tag giltAb then none else
  some (if bundesrecht then .abschnittGiltNicht
        else if ausgenommen g nennwaerme brennstoffwaerme b ausfallreserve isoliert messoeffnungZuAufwendig then .ausgenommen
        else .pflicht
          (ersteUeberpruefung tag false nennwaerme zweckDerKleinfeuerung (b == .nichtStandardisiertBiogen)
            (g == .blockheizkraftwerk) == some .vorgeschrieben)
          (einfachJahre g nennwaerme b) (umfassendJahre brennstoffwaerme))

/-! ## Sätze -/

/-- Ein Holzkessel mit 300 kW (fester Brennstoff, keine Ausnahme): erste Prüfung einfach, dann jährlich; mit nicht standardisiertem
Brennstoff ist die erste Prüfung umfassend. -/
theorem vo_holzkessel_300 :
    ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 300 330 .fest true false false false = some (.pflicht false 1 none) ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 300 330 .nichtStandardisiertBiogen true false false false
        = some (.pflicht true 1 none) := by
  decide +kernel

/-- Intervalle an den Grenzen: Gas 25 kW vier Jahre, 26 kW zwei; unter 50 kW fest zwei, nicht standardisiert ein Jahr; ab 50 kW
jährlich; Warmwasserbereiter ab 26 kW zwei Jahre (auch mit 60 kW), mit nicht standardisiertem Brennstoff ein Jahr; BHKW jährlich;
umfassend ab 1 MW alle drei Jahre, über 20 MW jährlich. -/
theorem vo_intervalle :
    einfachJahre .feuerungsanlage 25 .gas = 4 ∧ einfachJahre .feuerungsanlage 26 .gas = 2 ∧
      einfachJahre .feuerungsanlage 49 .fest = 2 ∧ einfachJahre .feuerungsanlage 49 .nichtStandardisiertBiogen = 1 ∧
      einfachJahre .feuerungsanlage 50 .fest = 1 ∧ einfachJahre .warmwasserbereiter 26 .fest = 2 ∧
      einfachJahre .warmwasserbereiter 60 .fluessig = 2 ∧ einfachJahre .warmwasserbereiter 26 .nichtStandardisiertBiogen = 1 ∧
      einfachJahre .blockheizkraftwerk 10 .gas = 1 ∧ einfachJahre .warmwasserbereiter 10 .gas = 2 ∧
      umfassendJahre 999 = none ∧ umfassendJahre 1000 = some 3 ∧ umfassendJahre 20000 = some 3 ∧ umfassendJahre 20001 = some 1 := by
  decide

/-- Ausnahmen (§ 14 Abs 1): Kaminofen, Warmwasserbereiter unter 26 kW, isolierte Lage, zu aufwendige Messöffnung, Ausfallreserve
(nur flüssig oder gasförmig und unter 1 MW); ein fester Brennstoff oder 1 MW als Ausfallreserve ist nicht ausgenommen. -/
theorem vo_ausnahmen :
    ueberpruefung ⟨2027, 3, 1⟩ false .einzelraumheizgeraet 10 12 .fest true false false false = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .warmwasserbereiter 25 28 .gas true false false false = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .warmwasserbereiter 26 29 .gas true false false false = some (.pflicht false 2 none) ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 100 110 .fest true false true false = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 100 110 .fest true false false true = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 900 999 .gas true true false false = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 900 999 .fluessig true true false false = some .ausgenommen ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 900 1000 .gas true true false false = some (.pflicht true 1 (some 3)) ∧
      ueberpruefung ⟨2027, 3, 1⟩ false .feuerungsanlage 900 999 .fest true true false false = some (.pflicht true 1 none) := by
  decide +kernel

/-- Betriebsvorschriften des Bundes: Der Abschnitt gilt nicht. Vor dem 1. Dezember 2019 keine Antwort. -/
theorem vo_grenzen :
    ueberpruefung ⟨2027, 3, 1⟩ true .feuerungsanlage 300 330 .fest true false false false = some .abschnittGiltNicht ∧
      ueberpruefung ⟨2019, 11, 30⟩ false .feuerungsanlage 300 330 .fest true false false false = none ∧
      ueberpruefung ⟨2019, 12, 1⟩ false .feuerungsanlage 300 330 .fest true false false false = some (.pflicht false 1 none) := by
  decide +kernel

/-- Ein Blockheizkraftwerk mit 100 kW wird zuerst umfassend geprüft. -/
theorem vo_blockheizkraftwerk_erstpruefung :
    ueberpruefung ⟨2027, 3, 1⟩ false .blockheizkraftwerk 100 330 .fest true false false false = some (.pflicht true 1 none) := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Verordnung
