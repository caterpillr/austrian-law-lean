import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Schulveranstaltungen: Ausflug, Skiwoche, Berufsorientierung (§§ 13, 13a, 13b SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 13 (`NOR40019399`), § 13a (`NOR40275505`), § 13b (`NOR40256597`).

* **Schulveranstaltungen ohne Übernachtung** sind Pflicht, auch außerhalb der Schule: Wandertag, Exkursion, Theaterbesuch.
* **Mit Übernachtung außerhalb des Wohnortes** ist niemand zur Teilnahme verpflichtet, etwa bei Skiwoche oder Sprachwoche. Wer nicht mitfährt, geht nach Möglichkeit in eine andere Klasse.
* **Auf die Beurteilung** wirkt es sich nicht aus, wenn das Kind aus diesem Grund nicht mitfährt oder ausgeschlossen ist.
* **Schulbezogene Veranstaltungen** sind freiwillig. Nach der Anmeldung sind sie Pflicht.
* **Berufsorientierung:** Ab dem achten Jahr der Schulpflicht kann die Schule bis zu fünf Tage im Unterrichtsjahr freigeben.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Zu § 13 beim VwGH 6 Treffer, meist zur Aufsicht der Lehrpersonen; sonst und zu §§ 13a und 13b: 0.

* **VwGH 93/10/0163, 15. 11. 1993** (`ECLI:AT:VWGH:1993:1993100163.X01`): Gegen Entscheidungen über die Teilnahme an einer Wintersportwoche ist eine »"Berufung" in dieser Angelegenheit« nicht vorgesehen. Die Entscheidung ist älter als die Verwaltungsgerichte; das Modell sagt zum Rechtsschutz nichts.

## Zweifel

* **Ersatzunterricht (§ 13 Abs 4):** Die andere Klasse gibt es „nach Möglichkeit“. Das Modell sagt nur, dass die Zuweisung vorgesehen ist, nicht, dass sie immer gelingt.
* **Schule am Tag der Veranstaltung:** Wer nicht mitfährt, hat nicht frei, wenn er einer anderen Klasse zugewiesen ist. Das folgt aus der Zuweisung zum „ersatzweisen Schulbesuch“; ausdrücklich steht es nicht im Gesetz.

## Nicht modelliert

* @nicht-modelliert 10009600/p13/abs1: Aufgabe der Schulveranstaltungen.
* @nicht-modelliert 10009600/p13/abs1a: Planung für Kinder mit Behinderung.
* @nicht-modelliert 10009600/p13/abs2: Verordnung über Zahl, Sicherheit und Kosten der Veranstaltungen.
* @nicht-modelliert 10009600/p13a/abs1: Wer eine Veranstaltung für schulbezogen erklärt.
* @nicht-modelliert 10009600/p13a/abs2/s1: Wer über die Teilnahme entscheidet.
* @nicht-modelliert 10009600/p13b/abs2: Inhalt der Berufsorientierung.
* @nicht-modelliert 10009600/p13b/abs3/satz1: Im Betrieb dürfen die Schüler nicht in den Arbeitsprozess eingegliedert werden.
* @nicht-modelliert 10009600/p13b/abs3/satz2: Hinweis auf Schutzvorschriften.
* @nicht-modelliert 10009600/p13b/abs4: Aufsicht während der Berufsorientierung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 13 bis 13b SchUG: Teilnahme an Schulveranstaltungen und schulbezogenen Veranstaltungen, Berufsorientierung | `uebernachtung_freiwillig`, `veranstaltung_ausschluss`, `schulbezogen_nach_anmeldung`, `berufsorientierung_fuenf_tage`

namespace AustrianLawLean.SchUG.Schulveranstaltungen

open Grundlagen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 13 Abs 3 und § 13a Abs 2 Z 2: Ist nach dem bisherigen Verhalten sehr wahrscheinlich, dass die Sicherheit des Schülers oder anderer gefährdet wird? Nur dann ist ein Ausschluss aus diesem Grund erlaubt. `klassenkonferenzAngehoert`: Der Schulleiter hat zuvor die Klassenkonferenz angehört.
    * @key 10009600/p13/abs3/z2
    * @key 10009600/p13/abs3/s1 -/
def ausschlussZulaessig (gefaehrdungSehrWahrscheinlich : Wertung) (klassenkonferenzAngehoert : Bool) : Wertung :=
  und (ofBool klassenkonferenzAngehoert) gefaehrdungSehrWahrscheinlich

/-- § 13 Abs 3: Muss der Schüler an der Schulveranstaltung teilnehmen? `fernbleibenErlaubt`: Es gibt einen Grund nach § 45, etwa Krankheit. `ausgeschlossen`: Der Schulleiter hat ihn ausgeschlossen.
    * @key 10009600/p13/abs3/satz1
    * @key 10009600/p13/abs3/z1
    * @key 10009600/p13/abs3/z3 -/
def teilnahmePflicht (fernbleibenErlaubt : Wertung) (ausgeschlossen naechtigungAusserhalbDesWohnortes : Bool) : Wertung :=
  und (nicht fernbleibenErlaubt) (ofBool (!ausgeschlossen && !naechtigungAusserhalbDesWohnortes))

/-- § 13 Abs 4: Ist der Schüler, der nicht teilnimmt, nach Möglichkeit einer anderen Klasse zuzuweisen? Wer nach § 45 fernbleiben darf, etwa krank ist, braucht das nicht.
    * @key 10009600/p13/abs4/satz1 -/
def andereKlasse (nimmtTeil ausgeschlossen naechtigungAusserhalbDesWohnortes : Bool) : Bool := !nimmtTeil && (ausgeschlossen || naechtigungAusserhalbDesWohnortes)

/-- § 13 Abs 4: Darf es für die Beurteilung zählen, dass der Schüler nicht teilgenommen hat? Nicht, wenn er ausgeschlossen war oder wegen der Übernachtung nicht mitgefahren ist. In anderen Fällen sagt § 13 dazu nichts.
    * @key 10009600/p13/abs4/satz2 -/
def nichtteilnahmeDarfZaehlen (ausgeschlossen naechtigungAusserhalbDesWohnortes : Bool) : Wertung :=
  if ausgeschlossen || naechtigungAusserhalbDesWohnortes then nein else offen

/-! ### Schulbezogene Veranstaltungen (§ 13a) -/

/-- § 13a Abs 2: Warum die Schule die Teilnahme untersagen muss.
    * @key 10009600/p13a/abs2/satz2 -/
structure Untersagung where
  /-- Der Schüler erfüllt nicht, was für die Teilnahme nötig ist.
      * @key 10009600/p13a/abs2/z1 -/
  voraussetzungenFehlen : Wertung
  /-- Seine Sicherheit oder die anderer ist nach dem bisherigen Verhalten sehr wahrscheinlich gefährdet.
      * @key 10009600/p13a/abs2/z2 -/
  gefaehrdungSehrWahrscheinlich : Wertung
  /-- Der Abschluss der Schulstufe erscheint durch die Teilnahme fraglich.
      * @key 10009600/p13a/abs2/z3 -/
  abschlussFraglich : Wertung
  deriving DecidableEq, Repr

/-- § 13a Abs 2: Ist die Teilnahme zu untersagen? -/
def Untersagung.geboten (u : Untersagung) : Wertung := oder u.voraussetzungenFehlen (oder u.gefaehrdungSehrWahrscheinlich u.abschlussFraglich)

/-- § 13a Abs 2 und 3: Muss der Schüler an der schulbezogenen Veranstaltung teilnehmen? Nur wer angemeldet ist.
    * @key 10009600/p13a/abs2/satz1
    * @key 10009600/p13a/abs3/satz1 -/
def schulbezogenPflicht (angemeldet untersagt : Bool) (fernbleibenErlaubt : Wertung) : Wertung := und (ofBool (angemeldet && !untersagt)) (nicht fernbleibenErlaubt)

/-- § 13a Abs 3: Darf man sich von einer Reihe von Veranstaltungen abmelden? Frühestens nach der ersten und spätestens vier Wochen vor einer weiteren.
    * @key 10009600/p13a/abs3/satz2 -/
def abmeldungVonReihe (ersteVeranstaltung abmeldung naechste : Datum) : Bool :=
  Datum.lt ersteVeranstaltung abmeldung && Datum.le (abmeldung.plusTage 28) naechste

/-! ### Berufsorientierung (§ 13b) -/

/-- § 13b Abs 1: Darf die Schule freigeben? `schuljahrDerSchulpflicht`: das wievielte Jahr der Schulpflicht. `tageBisher`: schon freigegebene Tage in diesem Unterrichtsjahr. Der Klassenvorstand wägt ab, das Ergebnis ist deshalb nie `ja`.
    * @key 10009600/p13b/abs1/satz1
    * @key 10009600/p13b/abs1/satz2 -/
def berufsorientierungFrei (ahsOderMittlereHoehereSchule ansuchen : Bool) (schuljahrDerSchulpflicht tageBisher tageNeu : Nat) : Wertung :=
  und (ofBool (ahsOderMittlereHoehereSchule && ansuchen && decide (8 ≤ schuljahrDerSchulpflicht) && decide (tageBisher + tageNeu ≤ 5))) offen

/-! ### Sätze -/

/-- Befund: Ein Ausflug ohne Übernachtung ist Pflicht, eine Skiwoche mit Übernachtung nicht. -/
theorem uebernachtung_freiwillig :
    teilnahmePflicht nein false false = ja ∧ teilnahmePflicht nein false true = nein ∧ teilnahmePflicht ja false false = nein ∧ teilnahmePflicht nein true false = nein ∧ teilnahmePflicht offen false false = offen := by
  decide

/-- Wer nicht mitfährt, kommt nach Möglichkeit in eine andere Klasse. Auf die Beurteilung wirkt es sich nicht aus. -/
theorem veranstaltung_ersatz :
    andereKlasse false false true = true ∧ andereKlasse false true false = true ∧ andereKlasse false false false = false ∧ andereKlasse true false true = false ∧
    nichtteilnahmeDarfZaehlen false true = nein ∧ nichtteilnahmeDarfZaehlen true false = nein ∧ nichtteilnahmeDarfZaehlen false false = offen := by
  decide

/-- Ausschließen darf der Schulleiter nur bei sehr wahrscheinlicher Gefahr und nach Anhörung der Klassenkonferenz. Schlechte Noten reichen nicht. -/
theorem veranstaltung_ausschluss :
    ausschlussZulaessig ja true = ja ∧ ausschlussZulaessig nein true = nein ∧ ausschlussZulaessig ja false = nein ∧ ausschlussZulaessig offen true = offen := by
  decide

/-- Befund: Schulbezogene Veranstaltungen sind freiwillig, nach der Anmeldung aber Pflicht. -/
theorem schulbezogen_nach_anmeldung :
    schulbezogenPflicht false false nein = nein ∧ schulbezogenPflicht true false nein = ja ∧ schulbezogenPflicht true true nein = nein ∧ schulbezogenPflicht true false ja = nein := by
  decide

/-- Bei schulbezogenen Veranstaltungen genügt ein Grund für die Untersagung, auch schlechte Noten. -/
theorem schulbezogen_untersagung :
    Untersagung.geboten ⟨nein, nein, nein⟩ = nein ∧ Untersagung.geboten ⟨ja, nein, nein⟩ = ja ∧ Untersagung.geboten ⟨nein, ja, nein⟩ = ja ∧ Untersagung.geboten ⟨nein, nein, ja⟩ = ja := by
  decide

/-- Von einer Reihe kann man sich erst nach der ersten Veranstaltung abmelden und nur vier Wochen vor der nächsten. -/
theorem schulbezogen_abmeldung :
    abmeldungVonReihe ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ ⟨2027, 2, 9⟩ = true ∧ abmeldungVonReihe ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ ⟨2027, 2, 8⟩ = false ∧ abmeldungVonReihe ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-- Für die Berufsorientierung kann die Schule bis zu fünf Tage freigeben, frühestens im achten Jahr der Schulpflicht. Ein Recht darauf besteht nicht. -/
theorem berufsorientierung_fuenf_tage :
    berufsorientierungFrei true true 8 0 5 = offen ∧ berufsorientierungFrei true true 8 3 3 = nein ∧ berufsorientierungFrei true true 7 0 1 = nein ∧ berufsorientierungFrei true false 8 0 1 = nein ∧
    berufsorientierungFrei false true 8 0 1 = nein ∧ berufsorientierungFrei true true 9 3 2 = offen := by
  decide

end AustrianLawLean.SchUG.Schulveranstaltungen
