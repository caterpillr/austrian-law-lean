import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oldtimer: historische Fahrzeuge und Ausnahmegenehmigung (§ 2 Z 43, § 34 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 34 (`NOR40277017`), § 2 Z 43 (`NOR40277000`). Die Umstellung eines schon genehmigten Autos auf „historisch“ steht in § 33 Abs 3a, siehe `KFG.Tuning`.

* **Was ein Oldtimer ist:** Das Fahrzeug ist erhaltungswürdig und nicht für den ständigen Gebrauch bestimmt. Es hat Baujahr 1955 oder früher, oder es ist älter als 30 Jahre und steht in der Liste des Ministeriums.
* **120 oder 60 Tage:** Ein historisches Auto dürfen Sie an höchstens 120 Tagen im Jahr verwenden, ein historisches Motorrad an höchstens 60.
* **Fahrtenbuch:** Sie müssen die Tage aufschreiben, der Behörde auf Verlangen zeigen und drei Jahre ab dem letzten Eintrag aufheben.
* **Pickerl:** Ein historisches Fahrzeug ist alle zwei Jahre zu begutachten (§ 57a Abs 3 Z 4), siehe `KFG.Begutachtung`.
* **Ausnahmegenehmigung:** Der Landeshauptmann kann ein einzelnes Fahrzeug genehmigen, das die heutigen Vorschriften nicht erfüllt. Einen Anspruch darauf gibt der Satz nicht.
* **Seit wann:** Die Fassung des § 34 gilt seit 24. April 2026. Die Regeln für historische Fahrzeuge galten auch am 23. April 2026 schon. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §34` 10 Treffer, OGH 0, VfGH 0, alle gelesen. Zu § 2 siehe `KFG.Geltung`.

* **VwGH Ra 2024/15/0047, 24. 6. 2025** (`ECLI:AT:VWGH:2025:RA2024150047.L01`): Von der Normverbrauchsabgabe (NoVA) befreit ist ein Oldtimer nur, wenn er »an maximal 120 Tagen pro Jahr verwendet wird« und ein Fahrtenbuch geführt wird.
* **VwGH Ra 2017/11/0302, 4. 4. 2019** (`ECLI:AT:VWGH:2019:RA2017110302.L04`): Wenigstens die Hauptbaugruppen müssen im Originalzustand sein. Dazu gehören auch die Radaufhängungen.

## Zweifel

* **Älter als 30 Jahre:** Das Gesetz sagt nicht, ob ab der Herstellung oder ab der ersten Zulassung gezählt wird. Das Modell nimmt den Tag, den Sie eingeben. Am 30. Jahrestag selbst bleibt das Ergebnis `offen`.
* **Pro Jahr:** Das Gesetz sagt nicht, ob das Kalenderjahr gemeint ist. Eingabe ist die Zahl der Tage im maßgeblichen Jahr.
* **Erhaltungswürdig** und „nicht zur ständigen Verwendung bestimmt“ sind Eingaben.
* **Empfehlung des Beirats:** Sie ist einzuholen, wenn das Fahrzeug nicht in der Liste steht. Ob der Landeshauptmann von ihr abweichen darf, sagt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p34/abs1: Ausnahmegenehmigung für ganze Typen durch den Minister auf Antrag des Erzeugers.
* @nicht-modelliert 10011384/p34/abs2/satz2: Ausnahme, wenn Nachweise nach EU-Recht nicht möglich sind.
* @nicht-modelliert 10011384/p34/abs2/satz3: Solche Ausnahmen gelten nur für eine bestimmte Anzahl von Fahrzeugen.
* @nicht-modelliert 10011384/p34/abs2/satz4: Vorgaben der EU-Kommission für diese Anzahl.
* @nicht-modelliert 10011384/p34/abs3: Welche Auflagen und Fristen die Behörde vorschreibt.
* @nicht-modelliert 10011384/p34/abs5: Verweis auf § 28 Abs 8 und 9, wenn die Voraussetzungen wegfallen.
* @nicht-modelliert 10011384/p34/abs6: Ausnahmen für ganze Kategorien durch Verordnung.
* @nicht-modelliert 10011384/p34/abs7: Einträge in der Genehmigungsdatenbank.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2 Z 43, 34 KFG: Oldtimer (Baujahr bis 1955 oder über 30 Jahre und in der Liste), 120 oder 60 Tage im Jahr, Fahrtenbuch drei Jahre, Ausnahmegenehmigung | `oldtimer_alter`, `oldtimer_liste`, `oldtimer_tage`, `oldtimer_fahrtenbuch`

namespace AustrianLawLean.KFG.HistorischeFahrzeuge

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)

/-- Ein altes Fahrzeug. -/
structure Altfahrzeug where
  /-- Tag der Herstellung (oder der ersten Zulassung, siehe Zweifel im Dateikopf). -/
  herstellung : Datum
  /-- In der Liste der historischen Fahrzeuge eingetragen. -/
  inListe : Bool
  erhaltungswuerdig : Wertung
  /-- Nicht zur ständigen Verwendung bestimmt. -/
  nichtStaendig : Wertung
  deriving DecidableEq, Repr

/-- § 2 Z 43 lit b: Ist das Fahrzeug älter als 30 Jahre? Am Jahrestag selbst offen. -/
def aelterAls30 (herstellung heute : Datum) : Wertung :=
  let tag30 := herstellung.plusJahre 30
  if tag30.lt heute then .ja else if tag30 == heute then .offen else .nein

/-- § 2 Z 43: Reicht das Alter? Baujahr bis 1955 ohne Liste, sonst älter als 30 Jahre und in der Liste.
    * @key 10011384/p2/z43/lita
    * @key 10011384/p2/z43/litb -/
def altGenugFuerHistorisch (f : Altfahrzeug) (heute : Datum) : Wertung :=
  if f.herstellung.jahr ≤ 1955 then .ja else Wertung.und (Wertung.ofBool f.inListe) (aelterAls30 f.herstellung heute)

/-- § 2 Z 43: Ist es ein historisches Fahrzeug?
    * @key 10011384/p2/z43/satz1 -/
def istHistorisch (f : Altfahrzeug) (heute : Datum) : Wertung := Wertung.und (altGenugFuerHistorisch f heute) (Wertung.und f.erhaltungswuerdig f.nichtStaendig)

/-! ### Ausnahmegenehmigung -/

/-- § 34 Abs 4 Satz 1 und 2: Ist für die Ausnahmegenehmigung alles beisammen? Erhaltungswürdigkeit und Zustand sind nachgewiesen. Steht das Fahrzeug nicht in der Liste, liegt die Empfehlung des Beirats vor.
    * @key 10011384/p34/abs4/satz1
    * @key 10011384/p34/abs4/satz2 -/
def unterlagenVollstaendig (wuerdigNachgewiesen zustandNachgewiesen inListe empfehlungBeirat : Bool) : Bool := wuerdigNachgewiesen && zustandNachgewiesen && (inListe || empfehlungBeirat)

/-- Warum das Fahrzeug eine Ausnahme braucht. -/
inductive Grund where
  | erprobung
  | unteilbareGueter
  /-- Andere besondere Umstände der Verwendung, etwa als historisches Fahrzeug. -/
  | besondereGegebenheiten
  | keiner
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Satz 1: Darf der Landeshauptmann eine Ausnahme genehmigen? Er kann, muss aber nicht. Nötig sind ein Antrag des Besitzers, ein Grund aus dem Gesetz und keine Bedenken für Sicherheit und Umwelt.
    * @key 10011384/p34/abs2/satz1 -/
def ausnahmeMoeglich (antragDesBesitzers : Bool) (g : Grund) (bedenken : Wertung) : Wertung := Wertung.und (Wertung.ofBool (antragDesBesitzers && g != .keiner)) (Wertung.nicht bedenken)

/-! ### Verwendung und Fahrtenbuch -/

/-- Art des historischen Fahrzeugs. -/
inductive Art where
  | kraftwagen
  | kraftrad
  deriving DecidableEq, Repr

/-- § 34 Abs 4 Satz 3: An wie vielen Tagen im Jahr darf es verwendet werden? -/
def hoechsteTage : Art → Nat
  | .kraftwagen => 120
  | .kraftrad => 60

/-- § 34 Abs 4 Satz 3: Bleibt die Verwendung innerhalb der erlaubten Tage? `true` heißt nur, dass diese Grenze eingehalten ist. Zulassung, Begutachtung und Fahrtenbuch braucht es außerdem.
    * @key 10011384/p34/abs4/satz3 -/
def verwendungErlaubt (a : Art) (tageImJahr : Nat) : Bool := decide (tageImJahr ≤ hoechsteTage a)

/-- § 34 Abs 4 Satz 4: Ist die Pflicht zum Fahrtenbuch erfüllt? Es wird geführt und der Behörde gezeigt, wenn sie es verlangt.
    * @key 10011384/p34/abs4/satz4 -/
def fahrtenbuchRichtig (gefuehrt verlangt vorgelegt : Bool) : Bool := gefuehrt && (!verlangt || vorgelegt)

/-- § 34 Abs 4 Satz 5: Bis wann ist das Fahrtenbuch aufzuheben? Drei Jahre ab dem letzten Eintrag.
    * @key 10011384/p34/abs4/satz5 -/
def aufbewahrenBis (letzterEintrag : Datum) : Datum := letzterEintrag.plusJahre 3

/-- Gepflegtes Auto in der Liste, gebaut am 1. Juni 1996. -/
def youngtimer : Altfahrzeug := { herstellung := ⟨1996, 6, 1⟩, inListe := true, erhaltungswuerdig := .ja, nichtStaendig := .ja }

/-! ### Sätze -/

/-- **Alter:** Ab dem Tag nach dem 30. Jahrestag ist ein Auto in der Liste historisch. Der Jahrestag selbst ist offen. -/
theorem oldtimer_alter :
    istHistorisch youngtimer ⟨2026, 5, 31⟩ = .nein ∧ istHistorisch youngtimer ⟨2026, 6, 1⟩ = .offen ∧ istHistorisch youngtimer ⟨2026, 6, 2⟩ = .ja ∧
    istHistorisch { youngtimer with erhaltungswuerdig := .nein } ⟨2026, 12, 28⟩ = .nein ∧ istHistorisch { youngtimer with nichtStaendig := .nein } ⟨2026, 12, 28⟩ = .nein ∧ istHistorisch { youngtimer with erhaltungswuerdig := .offen } ⟨2026, 12, 28⟩ = .offen := by decide +kernel

/-- **Liste:** Baujahr 1955 genügt ohne Eintrag. Ab Baujahr 1956 ist ein Fahrzeug ohne Eintrag nie historisch, wie alt es auch ist. -/
theorem oldtimer_liste (f : Altfahrzeug) (heute : Datum) (hj : 1955 < f.herstellung.jahr) (hl : f.inListe = false) :
    istHistorisch f heute = .nein ∧ istHistorisch { youngtimer with herstellung := ⟨1955, 12, 31⟩, inListe := false } ⟨2026, 12, 28⟩ = .ja ∧ istHistorisch { youngtimer with herstellung := ⟨1956, 1, 1⟩, inListe := false } ⟨2026, 12, 28⟩ = .nein := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  have h : ¬ f.herstellung.jahr ≤ 1955 := Nat.not_le.mpr hj
  simp only [istHistorisch, altGenugFuerHistorisch, h, hl, ite_false]
  cases aelterAls30 f.herstellung heute <;> cases f.erhaltungswuerdig <;> cases f.nichtStaendig <;> rfl

/-- **Tage:** Auto 120, Motorrad 60 Tage im Jahr. Ein Tag mehr ist zu viel. -/
theorem oldtimer_tage :
    verwendungErlaubt .kraftwagen 120 = true ∧ verwendungErlaubt .kraftwagen 121 = false ∧ verwendungErlaubt .kraftrad 60 = true ∧ verwendungErlaubt .kraftrad 61 = false := by decide

/-- **Fahrtenbuch:** führen, auf Verlangen zeigen, drei Jahre ab dem letzten Eintrag aufheben. -/
theorem oldtimer_fahrtenbuch :
    fahrtenbuchRichtig true false false = true ∧ fahrtenbuchRichtig true true true = true ∧ fahrtenbuchRichtig true true false = false ∧ fahrtenbuchRichtig false false false = false ∧ aufbewahrenBis ⟨2026, 10, 4⟩ = ⟨2029, 10, 4⟩ := by decide +kernel

/-- **Ausnahmegenehmigung:** möglich auf Antrag, mit Grund und ohne Bedenken. Ohne Eintrag in der Liste braucht es die Empfehlung des Beirats. -/
theorem oldtimer_ausnahme :
    ausnahmeMoeglich true .besondereGegebenheiten .nein = .ja ∧ ausnahmeMoeglich true .erprobung .nein = .ja ∧ ausnahmeMoeglich true .unteilbareGueter .nein = .ja ∧ ausnahmeMoeglich true .keiner .nein = .nein ∧ ausnahmeMoeglich false .besondereGegebenheiten .nein = .nein ∧ ausnahmeMoeglich true .besondereGegebenheiten .ja = .nein ∧ ausnahmeMoeglich true .besondereGegebenheiten .offen = .offen ∧
    unterlagenVollstaendig true true true false = true ∧ unterlagenVollstaendig true true false true = true ∧ unterlagenVollstaendig true true false false = false ∧ unterlagenVollstaendig false true true true = false ∧ unterlagenVollstaendig true false true true = false := by decide

end AustrianLawLean.KFG.HistorischeFahrzeuge
