import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Inspektion von Heizungsanlagen (§ 29a)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20000208), § 29a `LOO40026798` (seit 1. Mai 2026).
Eine spätere Fassung `LOO40026805` ist im Verzeichnis ab 1. Mai 2032 angekündigt und nicht geprüft.

Zitate (wörtlich, gekürzt mit […]):
* **§ 29a Abs 1** (`LOO40026798`, gekürzt): „a) über 70 kW und bis zu 100 kW sind alle sechs Jahre,“ „b) ab 100 kW, die mit Gas betrieben werden, sind alle vier Jahre,“ „c) ab 100 kW, die mit festen oder flüssigen Brennstoffen betrieben werden, sind alle zwei Jahre“
* **§ 29a Abs 1b** (`LOO40026798`): „Eine Inspektion nach Abs. 1 ist bei Gebäuden, die mit Systemen für die Gebäudeautomatisierung nach § 7 Abs. 2 ausgestattet sind, nicht erforderlich.“
* **§ 29a Abs 3** (`LOO40026798`, gekürzt): „Ist die Heizungsanlage im Verhältnis zur Heizlast des Gebäudes um mehr als 50% überdimensioniert und besteht kein ausreichend dimensionierter Pufferspeicher, liegt ein hoher spezifischer Brennstoffverbrauch vor oder sind sonstige Mängel vorhanden, sind der verfügungsberechtigten Person über die Anlage Ratschläge für Verbesserungen am Heizungssystem und für Alternativlösungen zu geben.“
* **§ 29a Abs 7** (`LOO40026798`, gekürzt): „binnen vier Wochen nach der Berichterstellung auch der Landesregierung vorzulegen (Meldepflicht).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung vom 1. Mai 2026. Für frühere Tage (Vorfassung nicht geprüft) und für Tage ab dem 1. Mai 2032 (spätere Fassung nicht geprüft) liefern die Funktionen mit Stichtag `none`. Die Novelle LGBl. Nr. 30/2026 tritt nach ihrem Art II Abs 1 (Ende der Gesamtfassung) am zweitfolgenden Monatsersten nach der Kundmachung in Kraft, wirkt also nicht zurück; Art II Abs 3 bis 6 betreffen Datenblätter und das spätere Entfallen von Sätzen (Abs 5: § 29a Abs 7 nach sechs Jahren).

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

* **Genau 100 kW.** Lit a reicht „bis zu 100 kW“, lit b und c beginnen „ab 100 kW“: Bei genau 100 kW gelten beide. Das Modell gibt dort `offen`, wenn die Anlage mit Gas, festen oder flüssigen Brennstoffen läuft (`genau_100kW`).

## Rechtsprechung

Am 30. Dezember 2026 abgefragt mit `ris.py judikatur` (‚LuftREnTG OÖ 2002‘, Gerichte Vwgh und Lvwg, und Entscheidungstexte): 0 Treffer. Keine Rechtsprechungsaussage.

## Befunde

* **Bei genau 100 kW nennt das Gesetz zwei Intervalle** (sechs Jahre und vier bzw. zwei Jahre).

## Nicht modelliert

* § 29a Abs 1 letzter Satz (keine Wiederholung der Dimensionierungsprüfung), Abs 2 (Prüfbericht), Abs 4 (Mängel, § 28 sinngemäß), Abs 5.
* § 29a Abs 1a ist nur als Vertrags- oder Versorgungsfall mit offener Gleichwertigkeit geführt; ‚andere‘ Brennstoffe ab 100 kW (etwa Fernwärme) nennt Abs 1 nicht.
* Annahme: Die Anlage unterliegt nicht der Industrieemissionsrichtlinie 2010/75/EU; für solche Anlagen gilt dieses Gesetz nicht (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 29a Oö. LuftEG 2002 (Inspektion, Intervalle) | `genau_100kW`, `ueberdimensioniert_grenze`

namespace AustrianLawLean.OoeLuftEG.Inspektion

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Brennstoff der Anlage, so weit § 29a Abs 1 unterscheidet. -/
inductive Brennstoff where
  | gas
  | festOderFluessig
  | andere
  deriving DecidableEq, Repr

/-- Die Inspektionspflicht. -/
inductive Intervall where
  | jahre (n : Nat)
  | nichtErforderlich
  | gleichwertigkeitOffen
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Beginn der geprüften Fassung und Beginn der späteren (nicht geprüften) Fassung. -/
def inkraftAb : Datum := ⟨2026, 5, 1⟩
/-- Beginn der angekündigten Fassung `LOO40026805`. -/
def fassungBis : Datum := ⟨2032, 5, 1⟩

/-- § 29a Abs 1: Intervall nach Nennwärmeleistung in Watt und Brennstoff. Genau 100 000 W fallen unter lit a und unter lit b bzw. c. -/
def intervallNachLeistung (nennW : Nat) (b : Brennstoff) : Intervall :=
  if nennW ≤ 70000 then .nichtGeregelt
  else if nennW < 100000 then .jahre 6
  else if nennW = 100000 then
    match b with
    | .andere => .jahre 6
    | _ => .offen
  else
    match b with
    | .gas => .jahre 4
    | .festOderFluessig => .jahre 2
    | .andere => .nichtGeregelt

/-- § 29a Abs 1, 1a und 1b: `gebaeudeautomation` ist die Ausstattung nach § 7 Abs 2 (feststehender Ausschluss), `vertragOderVersorger` ein Energieleistungsvertrag oder Betrieb durch ein Versorgungsunternehmen; dann hängt die Ausnahme an der Gleichwertigkeit. `none` außerhalb der geprüften Fassung. -/
def inspektion (tag : Datum) (nennW : Nat) (b : Brennstoff) (gebaeudeautomation vertragOderVersorger : Bool) : Option Intervall :=
  if Datum.lt tag inkraftAb ∨ Datum.le fassungBis tag then none
  else some (match intervallNachLeistung nennW b with
    | .nichtGeregelt => .nichtGeregelt
    | i => if gebaeudeautomation then .nichtErforderlich
           else if vertragOderVersorger then .gleichwertigkeitOffen else i)

/-- § 29a Abs 1: 70 kW sind nicht erfasst („über 70 kW“), darüber sechs Jahre bis unter 100 kW; über 100 kW vier Jahre für Gas, zwei für feste und flüssige Brennstoffe. -/
theorem intervall_grenzen :
    intervallNachLeistung 70000 .gas = .nichtGeregelt ∧ intervallNachLeistung 70001 .gas = .jahre 6 ∧
    intervallNachLeistung 99999 .gas = .jahre 6 ∧ intervallNachLeistung 100001 .gas = .jahre 4 ∧
    intervallNachLeistung 100001 .festOderFluessig = .jahre 2 ∧ intervallNachLeistung 100001 .andere = .nichtGeregelt := by
  decide

/-- Genau 100 kW: Der Wortlaut nennt zwei Intervalle. -/
theorem genau_100kW :
    intervallNachLeistung 100000 .gas = .offen ∧ intervallNachLeistung 100000 .festOderFluessig = .offen ∧
    intervallNachLeistung 100000 .andere = .jahre 6 := by
  decide

/-- § 29a Abs 1b: Mit Gebäudeautomatisierung ist eine sonst fällige Inspektion nicht erforderlich. -/
theorem automation_entfaellt (w : Nat) (h : 100000 < w) (v : Bool) :
    inspektion ⟨2026, 12, 30⟩ w .gas true v = some .nichtErforderlich := by
  have h1 : ¬ (w ≤ 70000) := by omega
  have h2 : ¬ (w < 100000) := by omega
  have h3 : ¬ (w = 100000) := by omega
  simp [inspektion, intervallNachLeistung, h1, h2, h3, inkraftAb, fassungBis, Datum.lt, Datum.le]

example : inspektion ⟨2026, 12, 30⟩ 120000 .gas true false = some .nichtErforderlich :=
  automation_entfaellt 120000 (by decide) false
example : inspektion ⟨2026, 4, 30⟩ 120000 .gas false false = none := by decide
example : inspektion ⟨2032, 5, 1⟩ 120000 .gas false false = none := by decide
example : inspektion ⟨2032, 4, 30⟩ 120000 .gas false false = some (.jahre 4) := by decide
example : inspektion ⟨2026, 5, 1⟩ 120000 .gas false true = some .gleichwertigkeitOffen := by decide

/-- § 29a Abs 3: Ratschläge sind zu geben, wenn die Anlage um mehr als 50 % über der Heizlast liegt (`erzeugerW`, `heizlastW` in Watt) und kein ausreichender Pufferspeicher besteht, oder der Verbrauch hoch ist, oder sonstige Mängel vorliegen. -/
def ratschlaegeNoetig (erzeugerW heizlastW : Nat) (pufferAusreichend hoherVerbrauch sonstigeMaengel : Bool) : Bool :=
  (decide (heizlastW * 150 < erzeugerW * 100) && !pufferAusreichend) || hoherVerbrauch || sonstigeMaengel

/-- § 29a Abs 3: Genau 150 % der Heizlast sind noch nicht „um mehr als 50%“; der Pufferspeicher hebt nur die Überdimensionierung auf. -/
theorem ueberdimensioniert_grenze :
    ratschlaegeNoetig 15000 10000 false false false = false ∧ ratschlaegeNoetig 15001 10000 false false false = true ∧
    ratschlaegeNoetig 30000 10000 true false false = false ∧ ratschlaegeNoetig 30000 10000 true true false = true ∧
    ratschlaegeNoetig 10000 10000 false false true = true := by
  decide

/-- Ergebnis zur Vorlage des Prüfberichts. -/
inductive Vorlage where
  | keinePflicht
  | rechtzeitig (w : Wertung)
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- § 29a Abs 7: Der Prüfbericht ist der Landesregierung binnen vier Wochen nach der Berichterstellung vorzulegen, außer die Ergebnisse müssen schon in der Datenbank stehen (letzter Satz). Außerhalb der geprüften Fassung (vor dem 1. Mai 2026 und ab dem 1. Mai 2032, wo Abs 7 nach Art II Abs 5 der Novelle entfällt) `nichtGeprueft`. -/
def vorlageRechtzeitig (bericht vorlage : Datum) (inDatenbank : Bool) : Vorlage :=
  if Datum.lt bericht inkraftAb ∨ Datum.le fassungBis bericht ∨ Datum.lt vorlage ⟨2000, 1, 1⟩ then .nichtGeprueft
  else if inDatenbank then .keinePflicht
  else .rechtzeitig ((endeMitOderOhne (Datum.plusTage bericht 28)).rechtzeitig vorlage.toTag)

/-- § 29a Abs 7: Der Prüfbericht ist bis zur jeweils nächsten Inspektion aufzubewahren, außer das Ergebnis muss schon in der Oö. Heizungs- und Klimaanlagendatenbank stehen (dritter Satz). `naechste`: Tag der nächsten Inspektion. Außerhalb der geprüften Fassung (vor dem 1. Mai 2026 und ab dem 1. Mai 2032) `offen`. -/
def berichtAufzubewahren (inDatenbank : Bool) (naechste heute : Datum) : Wertung :=
  if Datum.lt heute inkraftAb ∨ Datum.le fassungBis heute then .offen
  else if inDatenbank then .nein
  else Wertung.ofBool (Datum.le heute naechste)

theorem bericht_aufbewahren_grenze :
    berichtAufzubewahren false ⟨2030, 5, 1⟩ ⟨2030, 5, 1⟩ = .ja ∧ berichtAufzubewahren false ⟨2030, 5, 1⟩ ⟨2030, 5, 2⟩ = .nein ∧
    berichtAufzubewahren true ⟨2030, 5, 1⟩ ⟨2027, 5, 1⟩ = .nein ∧ berichtAufzubewahren false ⟨2035, 1, 1⟩ ⟨2032, 5, 1⟩ = .offen ∧
    berichtAufzubewahren false ⟨2030, 5, 1⟩ ⟨2026, 4, 30⟩ = .offen ∧ berichtAufzubewahren false ⟨2030, 5, 1⟩ ⟨2026, 5, 1⟩ = .ja := by
  decide +kernel

/-- § 29a Abs 7: Bericht am 1. 6. 2026 (Montag): am 29. 6. 2026 noch rechtzeitig, am 30. nicht. -/
theorem ooelufteg_vorlage_grenze :
    vorlageRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ false = .rechtzeitig .ja ∧
    vorlageRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ false = .rechtzeitig .nein ∧
    vorlageRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ true = .keinePflicht ∧
    vorlageRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 5, 1⟩ false = .nichtGeprueft := by
  decide +kernel

end AustrianLawLean.OoeLuftEG.Inspektion
