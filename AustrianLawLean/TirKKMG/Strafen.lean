import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Verwaltungsübertretungen und Kostenersatz (§ 28)

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20001011). § 28 in der Fassung LTI40052608
seit 1. September 2025 (frühere Fassung LTI40052141 vom 1. Mai bis 31. August 2025). Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 28 Abs 1 Eingangssatz und lit a, b, c** (`LTI40052608`, gekürzt): „Wer a) ohne hinreichenden Grund Maßnahmen zur Abwehr oder zur Bekämpfung von Katastrophen unmittelbar veranlasst, b) vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der Maßnahmen zur Abwehr oder zur Bekämpfung von Katastrophen zur Folge haben kann, insbesondere ein Zivilschutzsignal nach § 8 Abs. 4 unbefugt verwendet, c) vorsätzlich oder grob fahrlässig die Durchführung von Maßnahmen zur Abwehr oder zur Bekämpfung von Katastrophen behindert, […]“
* **§ 28 Abs 1 lit d bis n** (`LTI40052608`, gekürzt): „d) die ihm als Mitglied einer Einsatzleitung oder einer Lawinenkommission obliegenden Verpflichtungen nicht erfüllt, […] n) als Verwaltungsleiter oder Heimleiter der Verpflichtung nach § 24 Abs. 5 nicht oder nicht rechtzeitig nachkommt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 720,- Euro zu bestrafen.“
* **§ 28 Abs 2** (`LTI40052608`): „Wer als Betreiber eines Notfallplan-Betriebes der Verpflichtung nach § 12 Abs. 4 nicht oder nicht rechtzeitig nachkommt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 3.700,- Euro zu bestrafen.“
* **§ 28 Abs 4** (`LTI40052608`): „Wer, wenn auch mittelbar, durch die Herbeiführung einer Katastrophe Maßnahmen nach diesem Gesetz veranlasst, hat der Gemeinde bzw. dem Land Tirol die Kosten dieser Maßnahmen zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. 12. 2026 beim RIS nach der Norm ‚Krisen- und Katastrophenmanagementgesetz‘ (Rechtssätze bei VwGH und
Landesverwaltungsgerichten, Entscheidungstexte bei VwGH und Landesverwaltungsgerichten): keine Treffer. Das Modul stützt sich auf keine
Entscheidung.

## Befunde

* **Schweigen ist nicht Straflosigkeit (`vu_ohne_verhalten_nein`)**: Liegt das Verhalten keiner Ziffer des Abs 1 oder 2 vor, ist es `nein` für
  diese Ziffern. Das heißt nicht ‚erlaubt‘.
* **Verschulden, wo der Text es nennt (`vu_lit_a_ohne_grund_nein`, `vu_lit_b_ohne_verschulden_nein`)**: Lit a verlangt „ohne hinreichenden Grund“,
  lit b und c „vorsätzlich oder grob fahrlässig“. Fehlt das Merkmal, ist es für diese Buchstaben `nein`. Für lit d bis n nennt der Text kein
  Verschulden; dort genügt das Verhalten (VStG § 5 nicht geprüft).
* **Zwei Strafrahmen (`tir_hoechstbetrag_cent`)**: Abs 1 erlaubt bis 720 Euro, Abs 2 (Betreiber nach § 12 Abs 4) bis 3.700 Euro. Obergrenzen, keine Mindestbeträge.
* **Nicht jede Pflicht ist strafbewehrt (`haushalt_vorrat_ohne_strafe`, `lagebild_ohne_strafe`)**: Für die Vorratspflicht der Haushalte (§ 24 Abs 4) und die Datenübermittlung zum Lagebild (§ 25 Abs 2) nennt § 28 keinen Tatbestand; die Vorratspflicht der Anstalten (§ 24 Abs 5) ist strafbar.
* **Vor dem 1. September 2025 (`uebertretungAm`)**: Für Taten vor dem 1. September 2025 gilt die frühere Fassung von § 28, deren Inhalt das Modell nicht prüft; dort `offen`.

## Geltungsbeginn

§ 28 gilt in der Fassung LTI40052608, seit 1. September 2025 (RIS-Index, frühere Fassung LTI40052141 vom 1. Mai bis 31. August 2025). Für Taten davor antwortet das Modell `offen` (Stichtag in `uebertretungAm`). Gelesen: § 26, § 28, § 33 im RIS-Volltext.

## Nicht modelliert

* Die einzelnen Pflichten, auf die die Buchstaben verweisen (§ 8 Abs 4, § 12 Abs 4, § 13 Abs 1, 4, 5, § 14 Abs 1, § 17 Abs 3 und 5, § 18 Abs 2, § 24 Abs 1 bis 3 und 5) und die Befehle der Einsatzleitung; die Ziffern sind Tatsachen, keine Tatbestände.
* Die Frage, ob eine Verpflichtung „rechtzeitig“ erfüllt wurde (Wertung).
* Das Verschulden für lit d bis n nach VStG § 5 (Fahrlässigkeit genügt, sofern das Gesetz nichts anderes sagt), Verjährung nach VStG § 31, die Strafbemessung nach VStG § 19.
* Der Versuch (Abs 3): nur der Satz, dass er strafbar ist; eine eigene Strafe ist nicht berechnet.
* Das Verhältnis zu gerichtlich strafbaren Handlungen (nicht im Text, nicht modelliert).
* Die Beträge der früheren Fassung (vor 1. September 2025).
* Der Kostenersatz nach Abs 4 (wer, wenn auch mittelbar, durch die Herbeiführung einer Katastrophe Maßnahmen veranlasst).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 28 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `vu_lit_a_ohne_grund_nein`, `tir_hoechstbetrag_cent`, `haushalt_vorrat_ohne_strafe`

namespace AustrianLawLean.TirKKMG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Die Gruppen der Strafnorm: das Merkmal, das der Buchstabe verlangt, und die Strafrahmen. -/
inductive Art where
  /-- § 28 Abs 1 lit a: „ohne hinreichenden Grund“ Maßnahmen veranlasst. -/
  | ohneGrund
  /-- § 28 Abs 1 lit b und c: „vorsätzlich oder grob fahrlässig“. -/
  | vorsatzOderGrob
  /-- § 28 Abs 1 lit d bis n: kein Merkmal genannt (Verhalten genügt). -/
  | sonst
  /-- § 28 Abs 2: Betreiber eines Notfallplan-Betriebes nach § 12 Abs 4. -/
  | betreiberNotfallplan
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Verhalten nach § 28. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Tat where
  art : Art
  /-- Das Verhalten der Ziffer liegt vor (Tatbestand: nicht oder nicht rechtzeitig nachgekommen, veranlasst, behindert usw.). -/
  verhaltenLiegtVor : Bool
  /-- Das Merkmal des Buchstabens liegt vor: „ohne hinreichenden Grund“ (lit a) bzw. „vorsätzlich oder grob fahrlässig“ (lit b, c).
      Ohne Wirkung bei `sonst` und `betreiberNotfallplan`. -/
  merkmal : Wertung

/-- Ob eine Verwaltungsübertretung nach § 28 Abs 1 oder 2 vorliegt. Fehlt das Verhalten, ist es `nein`. Verlangt der Buchstabe ein Merkmal,
    fehlt es: `nein`. Sonst `ja` (VStG § 5 nicht geprüft). `nein` heißt nicht ‚erlaubt‘. -/
def Tat.uebertretung (t : Tat) : Wertung :=
  if !t.verhaltenLiegtVor then .nein
  else match t.art with
    | .sonst => .ja
    | .betreiberNotfallplan => .ja
    | _ => t.merkmal

/-- Ohne das Verhalten gibt es keine Verwaltungsübertretung nach § 28 (`nein`, für jede Gruppe). -/
theorem vu_ohne_verhalten_nein (a : Art) (m : Wertung) :
    (Tat.mk a false m).uebertretung = .nein := by
  cases a <;> cases m <;> decide

/-- Lit a ohne „ohne hinreichenden Grund“ ist keine Übertretung nach diesem Buchstaben. -/
theorem vu_lit_a_ohne_grund_nein :
    (Tat.mk .ohneGrund true .nein).uebertretung = .nein ∧ (Tat.mk .ohneGrund true .ja).uebertretung = .ja := by decide

/-- Lit b und c: ohne „vorsätzlich oder grob fahrlässig“ ist es `nein`, auch wenn die Behinderung vorliegt. -/
theorem vu_lit_b_ohne_verschulden_nein :
    (Tat.mk .vorsatzOderGrob true .nein).uebertretung = .nein ∧ (Tat.mk .vorsatzOderGrob true .ja).uebertretung = .ja := by decide

/-- Stichtag: Fassung LTI40052608 seit 1. September 2025. -/
def stichtag : Datum := ⟨2025, 9, 1⟩

/-- Die Verwaltungsübertretung zu einem Tatzeitpunkt. Stichtag 1. September 2025: die Fassung LTI40052608 gilt seit dann; für Taten davor (frühere Fassung
    LTI40052141) antwortet das Modell `offen`. -/
def uebertretungAm (tatzeit : Datum) (t : Tat) : Wertung :=
  if Datum.lt tatzeit stichtag then .offen else t.uebertretung

/-- Nicht-Leerheit: eine Tat am 31. August 2025 bleibt `offen`, am 1. September 2025 gilt die Fassung. -/
example : uebertretungAm ⟨2025, 8, 31⟩ (Tat.mk .sonst true .ja) = .offen ∧
    uebertretungAm ⟨2025, 9, 1⟩ (Tat.mk .sonst true .ja) = .ja := by decide

/-- Strafrahmen in Cent: 720 Euro (Abs 1), 3.700 Euro (Abs 2, Betreiber). -/
def hoechstbetragCent (a : Art) : Nat :=
  match a with
  | .betreiberNotfallplan => 370000
  | _ => 72000

/-- Ausgewiesen (Konstanten). Die Grenzen der beiden Strafrahmen: 720 Euro und 3.700 Euro. -/
theorem tir_hoechstbetrag_cent :
    hoechstbetragCent .sonst = 72000 ∧ hoechstbetragCent .betreiberNotfallplan = 370000 := by decide

/-- Grenze: 720 Euro sind der Höchstbetrag nach Abs 1, 721 Euro nicht. -/
theorem tir_hoechstbetrag_grenze :
    72000 ≤ hoechstbetragCent .ohneGrund ∧ ¬ (72001 ≤ hoechstbetragCent .ohneGrund) := by decide

/-! ## Welche Pflicht ist strafbewehrt? -/

/-- Pflichten des Gesetzes, die die Module dieses Verzeichnisses behandeln. -/
inductive Pflicht where
  /-- § 12 Abs 4: Informationen des Betreibers für den externen Notfallplan. -/
  | externePlanInformation
  /-- § 13 Abs 1 und 5: Vorlage des internen Notfallplanes. -/
  | interneVorlage
  /-- § 13 Abs 4: Überprüfung des internen Notfallplanes. -/
  | interneUeberpruefung
  /-- § 14 Abs 1: Notfallplan für Krankenanstalt, Heim, Schule, Kindergarten, Hort. -/
  | gebaeudePlan
  /-- § 17 Abs 3: unentgeltliche Hilfeleistung. -/
  | hilfeleistung
  /-- § 24 Abs 1 bis 3: Verständigung, Weiterleitung, Auskunft. -/
  | meldenWeiterleitenAuskunft
  /-- § 24 Abs 4: Vorräte und Sofortmaßnahmen der Haushalte. -/
  | haushaltsvorrat
  /-- § 24 Abs 5: dieselbe Vorratspflicht für Krankenanstalten und Heime. -/
  | vorratAnstalt
  /-- § 25 Abs 2: Übermittlung der Lagebild-Daten. -/
  | lagebildDaten
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Unter welche Gruppe fällt die Verletzung der Pflicht? `none`: § 28 nennt keinen Tatbestand (das heißt nicht ‚erlaubt‘
    und sagt nichts über andere Gesetze). -/
def tatbestand : Pflicht → Option Art
  | .externePlanInformation => some .betreiberNotfallplan
  | .interneVorlage => some .sonst
  | .interneUeberpruefung => some .sonst
  | .gebaeudePlan => some .sonst
  | .hilfeleistung => some .sonst
  | .meldenWeiterleitenAuskunft => some .sonst
  | .vorratAnstalt => some .sonst
  | .haushaltsvorrat => none
  | .lagebildDaten => none

/-- § 28 nennt für die Vorratspflicht der Haushalte (§ 24 Abs 4) keine Strafe, für dieselbe Pflicht der Anstalten (§ 24 Abs 5) schon
    (Abs 1 lit n). -/
theorem haushalt_vorrat_ohne_strafe : tatbestand .haushaltsvorrat = none ∧ tatbestand .vorratAnstalt = some .sonst := by decide

/-- Die Pflicht zur Übermittlung der Lagebild-Daten (§ 25 Abs 2) kommt in § 28 nicht vor. -/
theorem lagebild_ohne_strafe : tatbestand .lagebildDaten = none := rfl

/-- Die Informationspflicht nach § 12 Abs 4 ist die einzige mit dem höheren Strafrahmen. -/
theorem hoher_rahmen_nur_betreiberinformation (p : Pflicht) (h : tatbestand p = some .betreiberNotfallplan) :
    p = .externePlanInformation := by
  cases p <;> simp [tatbestand] at h ⊢

/-- Anwendung: Wer die Informationen nach § 12 Abs 4 nicht übermittelt, riskiert bis zu 3.700 Euro, wer den internen Plan nicht vorlegt,
    bis zu 720 Euro. -/
example : (tatbestand .externePlanInformation).map hoechstbetragCent = some 370000 ∧
    (tatbestand .interneVorlage).map hoechstbetragCent = some 72000 := by decide

example : Pflicht.externePlanInformation = .externePlanInformation :=
  hoher_rahmen_nur_betreiberinformation .externePlanInformation rfl

end AustrianLawLean.TirKKMG.Strafen
