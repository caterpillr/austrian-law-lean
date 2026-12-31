import AustrianLawLean.Grundlagen.Datum

/-!
# Online-Glücksspiel: das Einzahlungslimit (§ 13 Abs 4 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. GSpG § 13 (`NOR40282725`, neu durch BGBl. I Nr. 128/2026), § 60 (`NOR40282768`).

Zitate:
* **§ 13 Abs 1 Satz 1 GSpG:** „Online-Glücksspiele sind Ausspielungen, mit Ausnahme der Bestimmten Lotterien nach den §§ 6 bis 12a, bei denen die Spielteilnahme unmittelbar durch den
  Spieler über elektronische Medien erfolgt und die Entscheidung über das Spielergebnis zentralseitig herbeigeführt sowie über elektronische Medien zur Verfügung gestellt wird und
  die nicht an ortsfesten Betriebsstätten angeboten werden.“
* **§ 13 Abs 4 GSpG:** „Als Spielerschutz begleitende Rahmenbedingung ist zumindest die Beschränkung der Einzahlung von Spielguthaben mit höchstens 250 Euro pro Woche für
  Spielteilnehmer bis zum vollendeten 26. Lebensjahr (Einzahlungslimit) und für Spielteilnehmer ab dem vollendeten 26. Lebensjahr mit höchstens 1 680 Euro pro Monat
  (Einzahlungslimit) verpflichtend vorzusehen. Für Spielteilnehmer ab dem vollendeten 23. Lebensjahr kann auch ein abweichender Betrag festgelegt werden, wenn dadurch eine
  Gefährdung des Spielers im Sinne des § 25 Abs. 3 nicht anzunehmen ist und abgestuft nach der Höhe der Betragsbeschränkung zusätzliche Maßnahmen verpflichtend vorgesehen werden,
  wie das Monitoring des Spielverhaltens und der Einsatz von Feedbacktools; […] Einzahlungen im Rahmen der im selben Kalendermonat bzw. Kalenderwoche getätigten Auszahlungen
  sind beim Einzahlungslimit nicht zu berücksichtigen („Netto-Einzahlungslimit“).“
* **§ 60 Abs 63 Satz 4 GSpG:** „Konzessionen nach § 14 Abs. 1 zweiter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2026 können ab 1. Jänner 2027 mit einer Geltung der
  Konzessionen ab dem 1. Oktober 2027 erteilt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Unter 26 gilt eine Wochen-, ab 26 eine Monatsgrenze (`limit_beispiele`):** 250 Euro je Kalenderwoche bis zum 26. Geburtstag, danach 1 680 Euro je Kalendermonat.
* **Gewinnauszahlungen schaffen wieder Platz (`netto_beispiel`):** Gezählt werden die Einzahlungen abzüglich der Auszahlungen derselben Woche oder desselben Monats.
* **Ab 23 Jahren kann ein anderer Betrag festgelegt werden,** wenn keine Gefährdung anzunehmen ist und zusätzliche Maßnahmen vorgesehen werden.

**Annahmen:** (1) Das Limit gehört zur neuen Online-Konzession; die gibt es erst ab 1. Oktober 2027. Für die Zeit davor antwortet das Modell `none` („diese Regel noch nicht“), nicht
„ohne Grenze“: Elektronische Lotterien nach § 12a alter Fassung bleiben bis 30. September 2027 anzuwenden (§ 60 Abs 57) und haben eigene Spielerschutzregeln. (2) Ob bei einem
abweichenden Betrag keine Gefährdung anzunehmen ist und die Maßnahmen bestehen, ist Eingabe (`abweichungZulaessig`); unter 23 gilt der abweichende Betrag nie. (3) Für
Spieler, die unerlaubt anbietende Plattformen nutzen, gilt das Limit nicht als Schutz; es ist eine Konzessionsbedingung.

## Nicht modelliert

* Sperrregister und Limitregister (§§ 31g, 31h; Teilnahme ab einer Verordnung), die übrigen Spielerschutzregeln (§ 13 Abs 2 und 3 über § 5), die Konzession (§ 14) und
  die IP-Sperren (§§ 56a bis 56e).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 4 GSpG (Einzahlungslimit beim Online-Glücksspiel), § 60 Abs 63 | `limit_beispiele`, `netto_beispiel`

namespace AustrianLawLean.GSpG.OnlineSpielerschutz

open AustrianLawLean.Grundlagen

/-- Der Zeitraum, für den das Limit gilt. -/
inductive Zeitraum where
  /-- Je Kalenderwoche. -/
  | woche
  /-- Je Kalendermonat. -/
  | monat
  deriving DecidableEq, Repr

/-- Die Grenze eines Zeitraums in Cent. -/
structure Limit where
  zeitraum : Zeitraum
  hoechstCent : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 4: Das Einzahlungslimit nach dem vollendeten Lebensjahr. `abweichend` ist ein vom Konzessionär festgelegter anderer Betrag; er wirkt nur ab 23 Jahren und wenn
    `abweichungZulaessig` (keine Gefährdung anzunehmen, zusätzliche Maßnahmen). `none` vor dem 1. Oktober 2027 (Annahme 1). -/
def einzahlungslimit (tag : Datum) (vollendeteJahre : Nat) (abweichend : Option Nat) (abweichungZulaessig : Bool) : Option Limit :=
  if Datum.lt tag ⟨2027, 10, 1⟩ then none
  else
    let regel : Limit := if vollendeteJahre < 26 then ⟨.woche, 25000⟩ else ⟨.monat, 168000⟩
    match abweichend with
    | some c => if 23 ≤ vollendeteJahre && abweichungZulaessig then some ⟨regel.zeitraum, c⟩ else some regel
    | none => some regel

/-- § 13 Abs 4 letzter Satz: Der anzurechnende Betrag sind die Einzahlungen abzüglich der Auszahlungen derselben Woche oder desselben Monats. -/
def angerechnetCent (einzahlungenCent auszahlungenCent : Nat) : Nat := einzahlungenCent - auszahlungenCent

/-- Darf im Zeitraum noch `neuCent` eingezahlt werden? `none` heißt: Die Regel gilt an diesem Tag noch nicht. -/
def einzahlungErlaubt (tag : Datum) (vollendeteJahre : Nat) (abweichend : Option Nat) (abweichungZulaessig : Bool)
    (bisherEinzahlungenCent auszahlungenCent neuCent : Nat) : Option Bool :=
  (einzahlungslimit tag vollendeteJahre abweichend abweichungZulaessig).map
    fun l => decide (angerechnetCent (bisherEinzahlungenCent + neuCent) auszahlungenCent ≤ l.hoechstCent)

theorem limit_beispiele :
    einzahlungslimit ⟨2027, 9, 30⟩ 20 none false = none ∧
    einzahlungslimit ⟨2027, 10, 1⟩ 25 none false = some ⟨.woche, 25000⟩ ∧
    einzahlungslimit ⟨2027, 10, 1⟩ 26 none false = some ⟨.monat, 168000⟩ ∧
    einzahlungslimit ⟨2027, 10, 1⟩ 22 (some 50000) true = some ⟨.woche, 25000⟩ ∧
    einzahlungslimit ⟨2027, 10, 1⟩ 23 (some 50000) true = some ⟨.woche, 50000⟩ ∧
    einzahlungslimit ⟨2027, 10, 1⟩ 23 (some 50000) false = some ⟨.woche, 25000⟩ := by
  decide

theorem netto_beispiel :
    einzahlungErlaubt ⟨2027, 10, 1⟩ 20 none false 25000 0 1 = some false ∧
    einzahlungErlaubt ⟨2027, 10, 1⟩ 20 none false 25000 10000 10000 = some true ∧
    einzahlungErlaubt ⟨2027, 10, 1⟩ 20 none false 25000 10000 10001 = some false := by
  decide

/-- Die zulässige Abweichung erhöht auch den Rahmen für die nächste Einzahlung. -/
theorem abweichung_einzahlung :
    einzahlungErlaubt ⟨2027, 10, 1⟩ 23 (some 50000) true 25000 0 25000 = some true ∧
    einzahlungErlaubt ⟨2027, 10, 1⟩ 23 (some 50000) false 25000 0 25000 = some false := by
  decide

end AustrianLawLean.GSpG.OnlineSpielerschutz
