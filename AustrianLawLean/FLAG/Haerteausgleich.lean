import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Familienhärteausgleich und Hospizkarenz-Härteausgleich (§§ 38a bis 38c, 38j FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 38a (`NOR40231913`), § 38b (`NOR12095431`), § 38c (`NOR12095432`), § 38j (`NOR40260615`), § 39 (`NOR40176589`), § 39a (`NOR40262520`), § 39b (`NOR12095435`), § 39c (`NOR40012068`), § 39d (`NOR40013680`), § 39f (`NOR40055681`), § 39g (`NOR40280954`), § 39i (`NOR40073547`), § 39j (`NOR40215163`), § 39k (`NOR40274989`), § 39l (`NOR40232221`), § 39m (`NOR40073548`), § 39n (`NOR40154142`), § 39o (`NOR40182461`), § 40 (`NOR12117660`), § 40b (`NOR40019321`), § 46a (`NOR40272264`), § 46b (`NOR12095448`), § 47 (`NOR12095449`), § 48 (`NOR12095450`), § 49 (`NOR12095451`), § 50 (`NOR12095452`), § 51 (`NOR40143528`), § 52 (`NOR12111672`), § 54 (`NOR40013690`).

* **Unverschuldet in Not?** Familien und Schwangere können Geld aus dem Familienhärteausgleich bekommen, wenn ein besonderes Ereignis sie getroffen hat.
* **Hospizkarenz ohne Gehalt oder als Arbeitsloser:** Wer Angehörige beim Sterben oder ein schwerst krankes Kind begleitet, kann in besonderen Härtefällen ebenfalls Geld bekommen.
* **Kein Anspruch:** In beiden Fällen kann der Bund helfen, muss aber nicht. Einklagen lässt sich das nicht.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §38a`, `§38b`, `§38j`) und des VfGH (`FamilienlastenausgleichsG`, dieselben Paragraphen): keine Treffer.

## Zweifel

* **Ergebnis nie `ja`:** Fehlt eine Voraussetzung, sagt das Modell `nein`. Sind alle erfüllt, sagt es `offen`, weil auf die Zuwendung kein Rechtsanspruch besteht und Richtlinien das Nähere bestimmen. Die Richtlinien sind hier nicht gelesen.
* **Andere Staatsangehörige (§ 38a Abs 3):** Das Gesetz zählt Gruppen auf und nennt am Ende allgemein Drittstaatsangehörige. Ausgeschlossen bleiben danach nur Staatenlose ohne ausschließlichen Wohnsitz in Österreich. Ob Flüchtlinge ohne Aussicht auf dauerhaften Aufenthalt als Drittstaatsangehörige zählen, ist unklar (`offen`).

## Nicht modelliert

* @nicht-modelliert 10008220/p38a/abs2/satz2: Gemeinsame Zuwendung an beide Elternteile.
* @nicht-modelliert 10008220/p38a/abs5: Mittel aus der COVID-19-Zeit.
* @nicht-modelliert 10008220/p38a/abs6: Richtlinie für die COVID-19-Hilfe, Anträge bis 30. Juni 2021.
* @nicht-modelliert 10008220/p38a/abs7: Subsidiär Schutzberechtigte in der COVID-19-Hilfe.
* @nicht-modelliert 10008220/p38a/abs8: Betrauung der Länder.
* @nicht-modelliert 10008220/p38a/abs9: Einmalzahlung für Arbeitslose in der COVID-19-Zeit.
* @nicht-modelliert 10008220/p38a/abs10: Richtlinie dazu.
* @nicht-modelliert 10008220/p38a/abs11: Restmittel für Bezieher von Sozialhilfe in der COVID-19-Zeit.
* @nicht-modelliert 10008220/p38a/abs12: Richtlinie dazu.
* @nicht-modelliert 10008220/p38a/abs13: Betrauung der Länder.
* @nicht-modelliert 10008220/p38a/abs14: Keine doppelte COVID-19-Hilfe.
* @nicht-modelliert 10008220/p38c: Richtlinien des Bundesministers.
* @nicht-modelliert 10008220/p38j/abs3: Richtlinien des Bundesministers.

Verwaltung, Fonds und Übergangsrecht, ohne Folge für Familien:

* @nicht-modelliert 10008220/p39: Woher das Geld des Fonds kommt; den Beitrag der Arbeitgeber rechnet `FLAG.Dienstgeberbeitrag`, den der Landwirtschaft `FLAG.BeitragLandwirtschaft`.
* @nicht-modelliert 10008220/p39a: Zahlungen des Fonds an die Sozialversicherung.
* @nicht-modelliert 10008220/p39b: Geld des Fonds für Familienberatungsstellen.
* @nicht-modelliert 10008220/p39c: Förderung von Elternbildung und Mediation, ohne Rechtsanspruch.
* @nicht-modelliert 10008220/p39d: Geld des Fonds für den IVF-Fonds.
* @nicht-modelliert 10008220/p39f: Verträge über Freifahrten in Verkehrsverbünden.
* @nicht-modelliert 10008220/p39g: Verwaltungskosten.
* @nicht-modelliert 10008220/p39i: Familienforschung.
* @nicht-modelliert 10008220/p39j: Geld des Fonds für Kinderbetreuungsgeld und Familienzeitbonus.
* @nicht-modelliert 10008220/p39k: Geld des Fonds für die Eltern-Kind-Pass-Untersuchungen.
* @nicht-modelliert 10008220/p39l: Abfertigungsbeiträge während des Kinderbetreuungsgeldes.
* @nicht-modelliert 10008220/p39m: Förderung der Vereinbarkeit von Familie und Beruf.
* @nicht-modelliert 10008220/p39n: Überweisung für das Pflegekarenzgeld.
* @nicht-modelliert 10008220/p39o: Pensionsbeiträge für Zeiten der Kindererziehung.
* @nicht-modelliert 10008220/p40: Reservefonds.
* @nicht-modelliert 10008220/p40b: Überweisung des Fonds an die Pensionsversicherung im Jahr 2002.
* @nicht-modelliert 10008220/p46a: Datenverarbeitung durch das Finanzamt.
* @nicht-modelliert 10008220/p46b: Versicherungsnummern im Antrag.
* @nicht-modelliert 10008220/p47: Übergangsrecht von 1968.
* @nicht-modelliert 10008220/p48: Abfertigung für die Ernährungsbeihilfe, 1968.
* @nicht-modelliert 10008220/p49: Aufgehobene Vorgängergesetze.
* @nicht-modelliert 10008220/p50: Inkrafttreten 1968.
* @nicht-modelliert 10008220/p51: Zuständigkeit der Ministerien.
* @nicht-modelliert 10008220/p52: Verweise gelten in der jeweiligen Fassung.
* @nicht-modelliert 10008220/p54: Männliche Bezeichnungen gelten für alle.

Die §§ 50a bis 50z sagen nur, ab wann frühere Novellen galten, und sind nicht aufgezählt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 38a bis 38c, 38j FLAG 1967: Familienhärteausgleich und Hospizkarenz-Härteausgleich, kein Rechtsanspruch | `haerte_nie_sicher`, `haerte_familie`

namespace AustrianLawLean.FLAG.Haerteausgleich

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wer um Hilfe ansucht. -/
inductive Person where
  /-- Eltern, Großeltern, Adoptiv- oder Pflegeeltern mit einem Kind, für das sie Familienbeihilfe bekommen. -/
  | mitKind (familienbeihilfe : Bool)
  | schwanger
  /-- Kind, das für sich selbst Anspruch auf Familienbeihilfe hat. -/
  | kindMitEigenerBeihilfe
  deriving DecidableEq, Repr

/-- § 38a Abs 1 und 2: Gehört die Person zum Kreis der Familien?
    * @key 10008220/p38a/abs2/satz1
    * @key 10008220/p38a/abs2/satz3 -/
def Person.erfasst : Person → Bool
  | .mitKind familienbeihilfe => familienbeihilfe
  | .schwanger | .kindMitEigenerBeihilfe => true

/-- Staatsangehörigkeit der Person. -/
inductive Herkunft where
  | oesterreich
  | eu
  /-- Staatsangehörige eines Staats außerhalb der EU. -/
  | drittstaat
  /-- Flüchtling. `dauerhaft`: Er wird voraussichtlich in Österreich bleiben. -/
  | fluechtling (dauerhaft : Wertung)
  | staatenlos (nurInOesterreich : Bool)
  deriving DecidableEq, Repr

/-- § 38a Abs 3: Kann diese Person eine Zuwendung bekommen?
    * @key 10008220/p38a/abs3 -/
def Herkunft.zulaessig : Herkunft → Wertung
  | .oesterreich | .eu | .drittstaat => ja
  | .fluechtling dauerhaft => oder dauerhaft offen
  | .staatenlos nurInOesterreich => ofBool nurInOesterreich

/-- § 38a Abs 1 und 4: Gibt es Geld aus dem Familienhärteausgleich? `inNot`: Ein besonderes Ereignis hat die Person unverschuldet in Not gebracht. Nie `ja`, weil es keinen Rechtsanspruch gibt.
    * @key 10008220/p38a/abs1
    * @key 10008220/p38a/abs4 -/
def familie (p : Person) (h : Herkunft) (inNot : Wertung) : Wertung :=
  und (und (ofBool p.erfasst) (und h.zulaessig inNot)) offen

/-- Was der Familienhärteausgleich zahlen kann. -/
inductive Zuwendung where
  /-- Darlehen: Laufzeit und tilgungsfreie Zeit in Jahren, Zinsen in Hundertstel Prozent. -/
  | darlehen (laufzeit tilgungsfrei zinsen : Nat)
  /-- Zuschuss zu Zinsen oder Raten, in Prozent davon. -/
  | zuschuss (prozent : Nat)
  | geld
  deriving DecidableEq, Repr

/-- § 38b: Hält sich die Zuwendung an die Grenzen, die eingehalten werden sollen?
    * @key 10008220/p38b/t1/satz1
    * @key 10008220/p38b/lita
    * @key 10008220/p38b/litb
    * @key 10008220/p38b/litc -/
def Zuwendung.imRahmen : Zuwendung → Bool
  | .darlehen laufzeit tilgungsfrei zinsen => decide (laufzeit ≤ 10) && decide (tilgungsfrei ≤ 3) && decide (zinsen ≤ 400)
  | .zuschuss prozent => decide (prozent ≤ 50)
  | .geld => true

/-- Karenz, um Angehörige beim Sterben oder ein schwerst krankes Kind zu begleiten. -/
inductive Karenz where
  /-- §§ 14a oder 14b AVRAG (Z 1). -/
  | arbeitsvertrag (entgeltEntfaelltGanz : Bool)
  /-- § 32 AlVG, für Arbeitslose (Z 2). Einen Entfall des Entgelts verlangt das Gesetz hier nicht. -/
  | arbeitslos
  /-- Gleichartige Regelung des Bundes oder eines Landes, etwa für Beamte (Z 3). -/
  | gleichartig (bezuegeEntfallenGanz : Bool)
  | keine
  deriving DecidableEq, Repr

/-- § 38j Abs 1 Z 1 bis 3: Zählt diese Karenz? -/
def Karenz.erfasst : Karenz → Bool
  | .arbeitsvertrag entfaellt | .gleichartig entfaellt => entfaellt
  | .arbeitslos => true
  | .keine => false

/-- § 38j Abs 1 und 2: Gibt es Geld aus dem Härteausgleich bei Familienhospizkarenz? Auch hier gibt es keinen Rechtsanspruch.
    * @key 10008220/p38j/abs1
    * @key 10008220/p38j/abs2 -/
def hospizkarenz (k : Karenz) (haertefall : Wertung) : Wertung :=
  und (und (ofBool k.erfasst) haertefall) offen

/-! ### Sätze -/

/-- Befund: Sicher ist das Geld nie, weder für Familien noch in der Hospizkarenz. -/
theorem haerte_nie_sicher (p : Person) (h : Herkunft) (n : Wertung) (k : Karenz) : familie p h n ≠ ja ∧ hospizkarenz k n ≠ ja := by
  constructor
  · simp only [familie]
    cases und (ofBool p.erfasst) (und h.zulaessig n) <;> decide
  · simp only [hospizkarenz]
    cases und (ofBool k.erfasst) n <;> decide

/-- Hilfe kommt in Frage, wenn die Familie unverschuldet in Not ist und Familienbeihilfe bekommt. Schwangere brauchen keine Familienbeihilfe. -/
theorem haerte_familie :
    familie (.mitKind true) .oesterreich ja = offen ∧ familie (.mitKind false) .oesterreich ja = nein ∧ familie .schwanger .drittstaat ja = offen ∧ familie .kindMitEigenerBeihilfe .eu ja = offen ∧ familie (.mitKind true) .oesterreich nein = nein := by
  decide

/-- Ausgeschlossen sind nach dem Text nur Staatenlose, die nicht ausschließlich in Österreich wohnen. -/
theorem haerte_herkunft :
    [Herkunft.oesterreich, .eu, .drittstaat, .fluechtling ja, .fluechtling nein, .staatenlos true, .staatenlos false].map (·.zulaessig) = [ja, ja, ja, ja, offen, ja, nein] := by
  decide

/-- Darlehen sollen nicht länger als zehn Jahre laufen, davon bis zu drei ohne Raten, und nicht mehr als vier Prozent Zinsen kosten. Zuschüsse sollen die Hälfte nicht übersteigen. -/
theorem haerte_rahmen :
    [Zuwendung.darlehen 10 3 400, .darlehen 11 3 400, .darlehen 10 4 400, .darlehen 10 3 401, .zuschuss 50, .zuschuss 51, .geld].map (·.imRahmen) = [true, false, false, false, true, false, true] := by
  decide

/-- In der Hospizkarenz kommt Hilfe nur in Frage, wenn ein besonderer Härtefall vorliegt und das Gehalt ganz wegfällt. Bei Arbeitslosen kommt es auf ein Gehalt nicht an. -/
theorem haerte_hospizkarenz :
    [Karenz.arbeitsvertrag true, .arbeitsvertrag false, .arbeitslos, .gleichartig true, .gleichartig false, .keine].map (hospizkarenz · ja) = [offen, nein, offen, offen, nein, nein] ∧
    hospizkarenz (.arbeitsvertrag true) nein = nein ∧ hospizkarenz .arbeitslos nein = nein := by
  decide

end AustrianLawLean.FLAG.Haerteausgleich
