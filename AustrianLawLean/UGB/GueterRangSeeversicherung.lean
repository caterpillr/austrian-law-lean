import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.SchiffsglaeubigerRang

/-!
# Seehandel: Rang der Pfandrechte auf den Gütern und versicherbares Interesse (§§ 777, 778 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 777 (`NOR12022314`), § 778 (`NOR12022315`). Zum Verweis auf § 679: früherer § 679 (`NOR12022216`) und § 906 Abs 14.

Fünftes Buch ‚Seehandel‘, Neunter Abschnitt ‚Schiffsgläubiger‘ (§ 777) und Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Erster Titel (§ 778). Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘. Die Seeversicherung im Übrigen (§§ 779 ff.) ist hier nicht modelliert.

**Verweis auf die Bodmerei.** § 777 Abs 1 nennt Bodmereigelder und § 679; § 679 trat mit Ablauf des 31. Dezember 2006 außer Kraft (§ 906 Abs 14). Gesicherte Bodmereigelder werden für Sachverhalte ab 2007 nicht gerechnet. Die anderen Verweise (§§ 623, 725, 751) bestehen.

Zitate:
* **§ 777 UGB:**
  * § 777 Abs 1 Satz 1: „Von den auf den Gütern wegen der Fracht, der Bodmereigelder, der Beiträge zur großen Haverei und der Bergungs- und Hilfskosten (§§ 623, 679, 725, 751) haftenden Pfandrechten steht das wegen der Fracht allen übrigen nach; unter diesen übrigen hat das später entstandene vor dem früher entstandenen den Vorzug; die gleichzeitig entstandenen sind gleichberechtigt.“
  * § 777 Abs 1 Satz 2: „Die Forderungen aus den von dem Schiffer aus Anlaß desselben Notfalls abgeschlossenen Geschäften gelten als gleichzeitig entstanden.“
  * § 777 Abs 2: „In den Fällen der großen Haverei und des Verlustes oder der Beschädigung durch rechtswidrige Handlungen kommen die Vorschriften des § 775 und im Falle des von dem Schiffer zur Abwendung oder Verringerung eines Verlustes nach Maßgabe des § 535, Abs. 3, bewirkten Verkaufs die Vorschriften des § 764 und, wenn derjenige, für dessen Rechnung der Verkauf geschehen ist, das Kaufgeld einzieht, auch die Vorschrift des § 773 zur Anwendung.“
* **§ 778 UGB:**
  * § 778: „Jedes in Geld schätzbare Interesse, welches jemand daran hat, daß Schiff oder Ladung die Gefahren der Seeschiffahrt besteht, kann Gegenstand der Seeversicherung sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. Zu §§ 777 und 778 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 777 Abs 1 nennt keinen Rang mehrerer Frachtpfandrechte; sie sind gleich behandelt.
* § 777 Abs 2 nennt den Fall des Kaufgeldeinzugs (§ 773) als zusätzlich; § 764 gilt auch ohne ihn.
* § 778 sagt ‚kann‘ und nennt nur Schiff und Ladung; andere Interessen bleiben offen.

## Befunde

* **Bei den Gütern geht das spätere Pfandrecht vor, die Fracht zuletzt (`gueter_beispiele`, `gueter_nie_mehr_als_erloes`):** Aus demselben Notfall stammende Geschäfte gelten als gleichzeitig (`gueter_bodmerei_und_notfall`).
* **Versichern kann man jedes in Geld schätzbare Interesse an Schiff und Ladung (`seeversicherung_778_beispiele`);** zu anderen Interessen sagt der Satz nichts.

**Annahmen:** Die Verteilung benützt die Anteilsrechnung der Rangordnung des Schiffsrechts (`SchiffsglaeubigerRang.anteil`).

## Nicht modelliert

* @nicht-modelliert 10001702/p777/abs2: bloßer Anwendungsbefehl auf §§ 775, 764 und 773; die Regeln selbst sind beim Schiff modelliert (`SchiffsglaeubigerErsatz.trittAnDieStelle`, `SchiffsglaeubigerErsatz.pfandrechtErlischt`, `SchiffsglaeubigerErsatz.reederHaftungKaufgeld`), die Übertragung auf die Güter wird nicht gerechnet.
* Die Seeversicherung über das versicherbare Interesse hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 777, 778 UGB (Rang der Pfandrechte auf den Gütern, versicherbares Interesse) | `gueter_beispiele`, `gueter_nie_mehr_als_erloes`, `seeversicherung_778_beispiele`

namespace AustrianLawLean.UGB.GueterRangSeeversicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SchiffsglaeubigerRang (Rang Posten anteil zahlungen summe NotfallZeit)

/-! ## § 777: Rang der Pfandrechte auf den Gütern -/

/-- Woraus das Pfandrecht auf den Gütern stammt (§§ 623, 679, 725, 751). -/
inductive Guetergrund where
  | fracht
  | bodmereigelder
  | havereiBeitrag
  | bergungsUndHilfskosten
  deriving DecidableEq, Repr

/-- Ein Pfandrecht auf den Gütern. -/
structure Guetepfandrecht where
  grund : Guetergrund
  betragCent : Nat
  /-- Zeitpunkt der Entstehung (größer heißt später). -/
  entstanden : Nat
  /-- Der Notfall, aus dessen Anlass der Schiffer das Geschäft geschlossen hat. -/
  notfall : Option Nat
  deriving DecidableEq, Repr

/-- § 777 Abs 1 Satz 2: Forderungen aus Geschäften des Schiffers aus Anlass desselben Notfalls gelten als gleichzeitig entstanden.
    @key 10001702/p777/abs1/satz2 -/
def zeit777 (nz : NotfallZeit) (alle : List Guetepfandrecht) (p : Guetepfandrecht) : Nat :=
  match p.notfall with
  | some n =>
    let gleiche := (alle.filter fun q => decide (q.notfall = some n)).map (·.entstanden)
    match nz with
    | .fruehestes => gleiche.foldl min p.entstanden
    | .spaetestes => gleiche.foldl max p.entstanden
  | none => p.entstanden

/-- § 777 Abs 1 Satz 1: Das Pfandrecht wegen der Fracht steht allen übrigen nach; unter den übrigen hat das später entstandene vor dem früher entstandenen den Vorzug; gleichzeitige sind gleichberechtigt. Die Frachtpfandrechte untereinander nennt der Satz nicht; sie werden gleich behandelt.
    @key 10001702/p777/abs1/satz1 -/
def rang777 (nz : NotfallZeit) (alle : List Guetepfandrecht) (p : Guetepfandrecht) : Rang :=
  match p.grund with
  | .fracht => ⟨1, 0, 0, 0⟩
  | _ => ⟨0, 0, 0, (alle.map (·.entstanden)).foldl max 0 - zeit777 nz alle p⟩

def posten777 (nz : NotfallZeit) (alle : List Guetepfandrecht) : List Posten :=
  alle.map fun p => ⟨rang777 nz alle p, p.betragCent⟩

/-- § 777 Abs 1: Verteilung eines Erlöses aus den Gütern. Vor 2007 konnten Bodmereigelder gesichert sein (§ 679); seit 1. 1. 2007 ist § 679 aufgehoben (§ 906 Abs 14), eine solche Eingabe wird dann nicht gerechnet. Hängt das Ergebnis am Zeitpunkt des Notfalls, gibt es keines.
    @key 10001702/p777/abs1/satz1 -/
def verteileGueter (sachverhalt : Datum) (nz : Option NotfallZeit) (erloesCent : Nat) (alle : List Guetepfandrecht) :
    Option (List Nat) :=
  if ¬ Datum.lt sachverhalt ⟨2007, 1, 1⟩ = true ∧ alle.any (fun p => decide (p.grund = .bodmereigelder)) = true then none
  else
    let ns := match nz with | some x => [x] | none => [NotfallZeit.fruehestes, NotfallZeit.spaetestes]
    let ergebnisse := ns.map fun x => (posten777 x alle).map (anteil erloesCent (posten777 x alle))
    match ergebnisse with
    | [] => none
    | r :: rs => if rs.all (fun s => decide (s = r)) then some r else none

/-! ## § 778: Versicherbares Interesse -/

/-- Das Gut, an dessen Bestehen das Interesse hängt. -/
inductive Versicherungsgegenstand where
  | schiff
  | ladung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 778: Jedes in Geld schätzbare Interesse daran, dass Schiff oder Ladung die Gefahren der Seeschifffahrt besteht, kann Gegenstand der Seeversicherung sein. Über andere Interessen und über nicht in Geld schätzbare sagt der Satz nichts.
    @key 10001702/p778/t1 -/
def versicherbar (gegenstand : Versicherungsgegenstand) (inGeldSchaetzbar interesseAmBestehen : Wertung) : Wertung :=
  match gegenstand with
  | .sonstiges => .offen
  | _ => if Wertung.und inGeldSchaetzbar interesseAmBestehen = .ja then .ja else .offen

/-! ## Sätze -/

/-- **Befund (§ 777 Abs 1):** Zuerst das spätere der übrigen Pfandrechte, dann das frühere, zuletzt die Fracht. -/
theorem gueter_beispiele :
    verteileGueter ⟨2026, 1, 1⟩ none 1000 [⟨.fracht, 600, 9, none⟩, ⟨.bergungsUndHilfskosten, 700, 1, none⟩,
      ⟨.havereiBeitrag, 500, 2, none⟩] = some [0, 500, 500] ∧
    verteileGueter ⟨2026, 1, 1⟩ none 1000 [⟨.havereiBeitrag, 800, 3, none⟩, ⟨.bergungsUndHilfskosten, 800, 3, none⟩] =
      some [500, 500] ∧
    verteileGueter ⟨2026, 1, 1⟩ none 1000 [⟨.fracht, 600, 1, none⟩, ⟨.havereiBeitrag, 500, 2, none⟩] = some [500, 500] := by
  decide +kernel

theorem gueter_bodmerei_und_notfall :
    verteileGueter ⟨2026, 1, 1⟩ none 1000 [⟨.bodmereigelder, 500, 1, none⟩] = none ∧
    verteileGueter ⟨2006, 12, 31⟩ none 1000 [⟨.bodmereigelder, 500, 1, none⟩] = some [500] ∧
    verteileGueter ⟨2007, 1, 1⟩ none 1000 [⟨.bodmereigelder, 500, 1, none⟩] = none ∧
    verteileGueter ⟨2006, 1, 1⟩ none 500 [⟨.bodmereigelder, 500, 1, some 1⟩, ⟨.bodmereigelder, 500, 3, some 1⟩] = some [250, 250] ∧
    verteileGueter ⟨2006, 1, 1⟩ none 500 [⟨.bodmereigelder, 500, 1, some 1⟩, ⟨.bodmereigelder, 500, 3, some 1⟩,
      ⟨.havereiBeitrag, 500, 2, none⟩] = none := by decide +kernel

/-- **Befund (§ 777 Abs 1):** Die Zahlungen übersteigen den Erlös nicht. -/
theorem gueter_nie_mehr_als_erloes (nz : NotfallZeit) (e : Nat) (alle : List Guetepfandrecht) :
    summe (zahlungen e (posten777 nz alle) (posten777 nz alle)) ≤ e :=
  AustrianLawLean.UGB.SchiffsglaeubigerRang.summe_zahlungen_le_erloes _ _

/-- **Befund (§ 778):** Versicherbar ist, was in Geld schätzbar ist und am Bestehen von Schiff oder Ladung hängt; für andere Gegenstände sagt der Satz nichts. -/
theorem seeversicherung_778_beispiele :
    versicherbar .schiff .ja .ja = .ja ∧ versicherbar .ladung .ja .ja = .ja ∧
    versicherbar .ladung .nein .ja = .offen ∧ versicherbar .schiff .ja .nein = .offen ∧ versicherbar .sonstiges .ja .ja = .offen := by
  decide

end AustrianLawLean.UGB.GueterRangSeeversicherung
