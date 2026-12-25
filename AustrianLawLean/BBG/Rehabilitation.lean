import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Koordinierung der Rehabilitation: Zustimmung, Zuständigkeit, Kostentragung (§§ 4, 6 und 7 BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 4 (`NOR12104684`), § 6 (`NOR12104686`), § 7 (`NOR40035664`).

Zitate:
* **§ 4 Abs 1 BBG:** „Maßnahmen zur Rehabilitation bedürfen der Zustimmung und Mitwirkung des behinderten Menschen.“
* **§ 4 Abs 2 BBG:** „Anträge auf Einleitung der Maßnahmen sind unverzüglich an den zuständigen Rehabilitationsträger
  weiterzuleiten; der bei einem unzuständigen Rehabilitationsträger eingebrachte Antrag gilt als bei dem zuständigen
  Rehabilitationsträger eingebracht. Maßnahmen zur Rehabilitation, die keinen Aufschub dulden, sind vom unzuständigen
  Rehabilitationsträger durchzuführen, dem der zuständige Rehabilitationsträger die Kosten nachträglich zu ersetzen hat.“
* **§ 6 BBG:** „Ist ungeklärt, welcher der im § 3 genannten Rehabilitationsträger zuständig ist, hat jener Rehabilitationsträger,
  der mit der Durchführung der Rehabilitation zuerst befaßt ist, den zuständigen Rehabilitationsträger zu ermitteln.“
* **§ 7 Abs 1 BBG:** „Zur Kostentragung ist jener Rehabilitationsträger vor den übrigen Leistungsträgern verpflichtet,
  demgegenüber ein Rechtsanspruch auf eine Maßnahme oder Leistung zur Rehabilitation besteht. Besteht gegenüber zwei oder
  mehreren Rehabilitationsträgern ein Rechtsanspruch auf eine gleichartige Maßnahme oder Leistung zur Rehabilitation, so sind die
  Kosten von den betroffenen Rehabilitationsträgern nach Maßgabe der gesetzlichen Verpflichtungen einvernehmlich zu tragen.“
* **§ 7 Abs 2 BBG:** „Einem Rechtsanspruch ist hinsichtlich der Leistungs- und Kostentragungspflicht die Gewährung von Maßnahmen
  der Rehabilitation nach pflichtgemäßem Ermessen im Sinne des § 301 Abs. 1 des Allgemeinen Sozialversicherungsgesetzes,
  BGBl. Nr. 189/1955, gleichzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §7"` und `"BBG §4"`, Justiz, je 0 Treffer; `"BBG §7" --gericht Vwgh`, 0 Treffer.

## Befunde

* **Wer beim falschen Träger beantragt, verliert den Antrag nicht:** Er gilt als beim zuständigen eingebracht (Lesart: mit
  dem Tag der Einbringung; der Text nennt keinen Tag).
* **Eine Ermessensleistung nach § 301 Abs 1 ASVG reiht bei der Kostentragung wie ein Anspruch (`ermessen_wie_anspruch`).**

## Geltungsbeginn

§§ 4 und 6 seit 1. 7. 1990, § 7 in dieser Fassung seit 1. 1. 2003; die Funktionen ohne Datum geben nur diese Fassungen wieder und
beantworten keinen Fall vor dem 1. 1. 2003 (§ 7).

## Nicht modelliert

* @nicht-modelliert p4/abs1/satz2: umfassende Information des behinderten Menschen.
* @nicht-modelliert p4/abs1/satz3: Vorbehalt anderer Vorschriften, die Leistungen bei Weigerung versagen.
* @nicht-modelliert p4/abs2/satz1: Vorsorge für unverzügliche Einleitung.
* @nicht-modelliert p4/abs2/satz2: Mitteilungspflicht des unzuständigen Trägers.
* @nicht-modelliert p4/abs3: Prüfpflichten des zuständigen Trägers (berufliche und soziale Rehabilitation).
* @nicht-modelliert p6/t1/satz2: „Im übrigen ist nach § 4 Abs. 2 vorzugehen.“ (Verweis; § 4 Abs 2 steht in `giltAls` und `dringlich`).
* @nicht-modelliert p7/abs3: Zusammenwirken von Sozialversicherung, Bundesamt und AMS; das Ausmaß folgt aus Vereinbarungen.
* §§ 2, 3 und 5 (Koordinierungspflicht, Liste der Träger, Gesamtplan und Teamberatung).

## Annahmen

Die Zuständigkeit selbst richtet sich nach den Fachgesetzen (§ 3 Abs 2) und ist Eingabe. Die Einträge einer Liste von Trägern
betreffen dieselbe, also gleichartige Maßnahme oder Leistung (§ 7 Abs 1 Satz 2). Erfasst ist Ermessen nach § 301 Abs 1 ASVG
(Pensionsversicherung); ob anderes Ermessen (etwa § 154a ASVG) ebenso zählt, ist offen und nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6 und 7 BBG: Rehabilitationsträger, Zuständigkeit und Kostentragung | `mit_anspruch_dabei`

namespace AustrianLawLean.BBG.Rehabilitation

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 4 Abs 1 Satz 1: Liegen Zustimmung und Mitwirkung vor? Ohne sie gibt es keine Maßnahme; mit ihnen ist nur diese
    Voraussetzung erfüllt. @key p4/abs1/satz1 -/
def massnahmeVoraussetzung (zustimmung mitwirkung : Bool) : Bool := zustimmung && mitwirkung

example : massnahmeVoraussetzung true true = true ∧ massnahmeVoraussetzung true false = false ∧
    massnahmeVoraussetzung false true = false := by
  decide

/-- Ein Antrag beim Träger `eingebracht` an `tag`; `zustaendig` ist der zuständige Träger. -/
structure Antrag where
  /-- Bei welchem Träger eingebracht. -/
  eingebracht : Nat
  /-- Zuständiger Träger. -/
  zustaendig : Nat
  /-- Tag der Einbringung. -/
  tag : Datum
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Satz 3: Der Antrag gilt als beim zuständigen Träger eingebracht. Dass dafür der Tag der ursprünglichen
    Einbringung zählt, ist eine Lesart (der Text nennt keinen Tag). @key p4/abs2/satz3 -/
def giltAls (a : Antrag) : Nat × Datum := (a.zustaendig, a.tag)

/-- Entfaltet die Definition. (Ausgewiesen: folgt aus der Definition.) -/
theorem antrag_beim_falschen_traeger (e z : Nat) (t : Datum) : giltAls ⟨e, z, t⟩ = giltAls ⟨z, z, t⟩ := rfl

example : giltAls ⟨3, 1, ⟨2026, 2, 2⟩⟩ = (1, ⟨2026, 2, 2⟩) := by decide

/-- § 4 Abs 2 Satz 4: Wer eine dringliche Maßnahme durchführt und ob Kosten nachträglich zu ersetzen sind. Für nicht dringliche
    Maßnahmen ordnet der Satz nichts an. @key p4/abs2/satz4 -/
def dringlich (unzustaendig : Bool) (keinenAufschub : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool unzustaendig) keinenAufschub

/-- § 6 Satz 1: Ist die Zuständigkeit ungeklärt, ermittelt der zuerst befasste Träger. `none` bei geklärter Zuständigkeit.
    @key p6/t1/satz1 -/
def ermittelt (ungeklaert : Bool) (zuerstBefasst : Nat) : Option Nat := if ungeklaert then some zuerstBefasst else none

example : ermittelt true 4 = some 4 ∧ ermittelt false 4 = none := by decide

/-- § 7 Abs 1 und 2: Lage eines Trägers gegenüber der behinderten Person. -/
structure Traeger where
  /-- Kennung. -/
  id : Nat
  /-- Rechtsanspruch auf die Maßnahme. -/
  anspruch : Bool
  /-- Gewährung nach pflichtgemäßem Ermessen (§ 301 Abs 1 ASVG). -/
  ermessen : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Ermessensleistung nach § 301 Abs 1 ASVG steht dem Anspruch gleich. @key p7/abs2 -/
def gleichAnspruch (t : Traeger) : Bool := t.anspruch || t.ermessen

/-- § 7 Abs 1 Satz 1 und 2: Die zur Kostentragung vorrangigen Träger; mehrere tragen die Kosten einvernehmlich. Eine leere Liste
    heißt: § 7 Abs 1 bestimmt keinen. Alle Einträge betreffen dieselbe Maßnahme (Annahme). Maßnahmen nach § 7 Abs 3 (etwa berufliche, gemeinsam nach
    Vereinbarungen zu erbringen) sind nicht erfasst. @key p7/abs1/satz1 p7/abs1/satz2 -/
def kostentraeger (ts : List Traeger) : List Nat := (ts.filter gleichAnspruch).map (·.id)

theorem ermessen_wie_anspruch : kostentraeger [⟨1, false, false⟩, ⟨2, false, true⟩] = [2] := by decide

theorem mit_anspruch_dabei (ts : List Traeger) (t : Traeger) (h : t ∈ ts) (ha : t.anspruch = true) : t.id ∈ kostentraeger ts := by
  unfold kostentraeger
  exact List.mem_map.mpr ⟨t, List.mem_filter.mpr ⟨h, by simp [gleichAnspruch, ha]⟩, rfl⟩

example : (1 : Nat) ∈ kostentraeger [⟨1, true, false⟩, ⟨2, false, false⟩] :=
  mit_anspruch_dabei _ ⟨1, true, false⟩ (by decide) rfl

example : kostentraeger [⟨1, true, false⟩, ⟨2, true, false⟩] = [1, 2] ∧ kostentraeger [⟨1, false, false⟩] = [] := by decide

/-- § 7 Abs 1 Satz 2: „einvernehmlich zu tragen“, wenn mindestens zwei Träger vorrangig sind. @key p7/abs1/satz2 -/
def einvernehmlich (ts : List Traeger) : Bool := decide (2 ≤ (kostentraeger ts).length)

example : einvernehmlich [⟨1, true, false⟩, ⟨2, false, true⟩] = true ∧ einvernehmlich [⟨1, true, false⟩] = false := by decide
example : dringlich true .ja = .ja ∧ dringlich false .ja = .nein ∧ dringlich true .offen = .offen := by decide

end AustrianLawLean.BBG.Rehabilitation
