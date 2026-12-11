import AustrianLawLean.FreiwG.Dienste

/-!
# Familienbeihilfe während eines Freiwilligendienstes (§ 2 Abs 1 lit a und l FLAG)

Familienlastenausgleichsgesetz 1967 (FLAG 1967), BGBl. Nr. 376/1967. Fassung: RIS, geltende Fassung am 11. Dezember
2026, CC BY 4.0. § 2 (`NOR40280887`).

Zitat:
* **§ 2 Abs 1 FLAG** (Einleitung, lit a und lit l): „Anspruch auf Familienbeihilfe haben Personen, die im
  Bundesgebiet einen Wohnsitz oder ihren gewöhnlichen Aufenthalt haben, a) für minderjährige Kinder, […] l) für
  volljährige Kinder, die das 24. Lebensjahr noch nicht vollendet haben und die teilnehmen am aa) Freiwilligen
  Sozialjahr nach Abschnitt 2 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, bb) Freiwilligen Umweltschutzjahr nach
  Abschnitt 3 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, cc) Gedenkdienst, Friedens- und Sozialdienst im Ausland
  nach Abschnitt 4 des Freiwilligengesetzes, BGBl. I Nr. 17/2012, dd) Europäischen Solidaritätskorps nach der
  Verordnung (EU) 2021/888 des Europäischen Parlaments und des Rates vom 20. Mai 2021 zur Aufstellung des Programms
  für das Europäische Solidaritätskorps und zur Aufhebung der Verordnungen (EU) 2018/1475 und (EU) Nr. 375/2014.“

## Lesarten

* **Alter** in vollendeten Lebensjahren im Anspruchsmonat, volljährig ab 18 (wie `FLAG.Familienbeihilfe`); in welchem
  Monat der Anspruch mit dem 24. Geburtstag endet (§ 10 Abs 2 FLAG), ist hier nicht modelliert.
* **Gedenkdienst im Inland:** lit l sub cc nennt „Gedenkdienst, Friedens- und Sozialdienst im Ausland nach Abschnitt 4“.
  Das Modell liest das als Verweis auf alle Dienste des Abschnitts 4, auch den Gedenkdienst im Inland (§ 27 Z 1
  FreiwG); ob „im Ausland“ auch den Gedenkdienst einschränkt, ist dem Wortlaut nicht eindeutig zu entnehmen
  (**Lesart**, keine Entscheidung gefunden).

## Rechtsprechung

Abgefragt: Volltextsuche „Freiwilliges Sozialjahr“ beim VwGH (0 Treffer) und bei der Justiz (1 Treffer, nicht
einschlägig). Entscheidungen des Bundesfinanzgerichts sind über `ris.py` nicht abfragbar. Keine Rechtsprechung
verwendet.

## Befunde

* **Lit l ist weiter als die Dienste des FreiwG und als § 12c Abs 1 Z 1 ZDG (`litL_weiter_als_besondere_form`).** Jeder Dienst
  des FreiwG gibt zwischen 18 und 23 Jahren einen Grund für Familienbeihilfe, dazu das Europäische Solidaritätskorps,
  das weder zu den Diensten nach § 1 Abs 2 Z 2 FreiwG noch zu § 12c Abs 1 Z 1 ZDG gehört. Ein sonstiges Ehrenamt gibt
  keinen.
* **Kein Loch zwischen lit a und lit l (`kein_loch_bis_24`).** Für ein Kind in einem Freiwilligendienst besteht von
  der Geburt bis zum Tag vor dem 24. Geburtstag (im Modell: bis 23 vollendete Jahre) ein Grund nach lit a oder
  lit l, mit 24 keiner mehr.

## Nicht modelliert

* Wohnsitz oder gewöhnlicher Aufenthalt, Haushaltszugehörigkeit (§ 2 Abs 2), Einkommen des Kindes (§ 5), Beginn und
  Ende des Anspruchs (§ 10) und Höhe (§ 8, siehe `FLAG.Familienbeihilfe`); die anderen Tatbestände des § 2 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FLAG.Freiwilligendienst

open FreiwG.Dienste

/-- § 2 Abs 1 lit l sub aa bis dd: Ist die Tätigkeit eine der genannten? Alle Dienste des FreiwG (Abschnitte 2 bis
    4) und das Europäische Solidaritätskorps. -/
def taetigkeitLitL : Taetigkeit → Bool
  | .dienst _ => true
  | .solidaritaetskorps => true
  | .sonstigesEngagement => false

/-- § 2 Abs 1 lit l: volljährig (ab 18), das 24. Lebensjahr nicht vollendet, und Teilnahme an einer genannten
    Tätigkeit. -/
def litL (alter : Nat) (t : Taetigkeit) : Bool := 18 ≤ alter && alter < 24 && taetigkeitLitL t

/-- § 2 Abs 1 lit a oder lit l: Grund für Familienbeihilfe (nur Alter und Tätigkeit). -/
def grund (alter : Nat) (t : Taetigkeit) : Bool := alter < 18 || litL alter t

/-- **Grenzen (beidseitig):** Mit 18 gilt lit l, mit 17 (noch minderjährig) nicht; mit 23 gilt lit l, mit 24 nicht
    mehr. Ein Ehrenamt gibt mit 20 keinen Grund. -/
theorem litL_grenzen :
    litL 18 (.dienst .sozialjahr) = true ∧ litL 17 (.dienst .sozialjahr) = false ∧
    litL 23 (.dienst .gedenkdienst) = true ∧ litL 24 (.dienst .gedenkdienst) = false ∧
    litL 20 .solidaritaetskorps = true ∧ litL 20 .sonstigesEngagement = false := by decide

/-- **Satz (lit l weiter):** Jede besondere Form nach § 1 Abs 2 Z 2 FreiwG fällt unter lit l; das Europäische
    Solidaritätskorps fällt unter lit l, ist aber keine besondere Form. -/
theorem litL_weiter_als_besondere_form :
    (∀ t, besondereForm t = true → taetigkeitLitL t = true) ∧
    taetigkeitLitL .solidaritaetskorps = true ∧ besondereForm .solidaritaetskorps = false := by
  refine ⟨fun t h => ?_, rfl, rfl⟩
  cases t <;> simp_all [besondereForm, taetigkeitLitL]

/-- **Satz (kein Loch):** Für ein Kind in einem Dienst des FreiwG besteht ein Grund nach lit a oder lit l genau dann,
    wenn es das 24. Lebensjahr noch nicht vollendet hat. -/
theorem kein_loch_bis_24 (alter : Nat) (d : Dienst) : grund alter (.dienst d) = true ↔ alter < 24 := by
  unfold grund litL taetigkeitLitL
  by_cases h : alter < 18 <;> simp [h] <;> omega

end AustrianLawLean.FLAG.Freiwilligendienst
