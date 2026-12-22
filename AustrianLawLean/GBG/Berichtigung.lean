import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berichtigung des Grundbuches (GBG § 136)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 136 (`NOR12025651`).

Zitate:
* **§ 136 GBG:**
  * § 136 Abs 1 Satz 1: „Gibt das Grundbuch die wirkliche Rechtslage nicht richtig wieder, so ist auf Ansuchen die zur Berichtigung erforderliche Eintragung vorzunehmen, ohne daß die sonst für eine solche Eintragung von diesem Bundesgesetz geforderten Voraussetzungen erfüllt sein müssen, wenn die Unrichtigkeit offenkundig oder durch öffentliche Urkunden nachgewiesen ist.“
  * § 136 Abs 1 Satz 2: „Soweit dieser Nachweis durch die Erklärung eines Beteiligten erbracht werden kann, genügt eine gerichtlich oder notariell beglaubigte Privaturkunde.“
  * § 136 Abs 2: „Würden durch die Berichtigung nach Abs. 1 bestehende bücherliche Rechte Dritter betroffen, so kann die Berichtigung nur unter Wahrung dieser Rechte (zum Beispiel nach § 51) bewilligt werden.“
  * § 136 Abs 3: „Die Löschung eines Rechtes auf wiederkehrende Leistungen kann nach Abs. 1 nur bewilligt werden, wenn seit dem Erlöschen des Bezugsrechtes (§ 18) drei Jahre verstrichen sind und keine Klage auf Zahlung von Rückständen im Grundbuch angemerkt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 136 72 Treffer, zehn gelesen. VwGH (Rechtssätze): fünf Treffer; VfGH: keine.

* § 136, OGH **RS0060992** (`ECLI:AT:OGH0002:1969:RS0060992`): Voraussetzung: nachträgliche außerbücherliche Rechtsänderung, nicht eine Änderung der Rechtsprechung (in `berichtigung136`). »Die Anwendung des § 136 GBG setzt voraus, dass nachträglich eine Rechtsänderung außerbücherlich eingetreten und grundbücherlich noch nicht durchgeführt ist. Eine Änderung der Rechtsprechung stellt keine derartige Rechtsänderung dar.«
* § 136, OGH **RS0079847** (`ECLI:AT:OGH0002:1995:RS0079847`): Ebenso (in `berichtigung136`). »Eine Berichtigung des Grundbuches nach § 136 GBG hat zur Voraussetzung, dass nachträglich eine Rechtsänderung außerbücherlich eingetreten ist. Daraus folgt, dass auch eine Einverleibung im Sinne des § 136 GBG eine Eintragung in das Grundbuch darstellt, die einen Rechtserwerb im Sinne des § 3 Abs 1 TirGVG 1983 zum Gegenstand hat. Damit darf auch eine solche Eintragung nur bei Vorliegen der in § 2 Abs 3 TirGVG 1983 normierten Voraussetzungen erfolgen.«
* § 136, OGH **RS0061010** (`ECLI:AT:OGH0002:1973:RS0061010`): Ebenso (in `berichtigung136`). »Voraussetzung für eine Grundbuchsberichtigung nach § 136 GBG ist die mangelnde Übereinstimmung des Grundbuches mit der wirklichen Rechtslage; sie kommt dann zur Anwendung, wenn nachträglich eine Rechtsänderung außerbücherlich eingetreten, grundbücherlich aber noch nicht durchgeführt worden ist, die begehrte Eintragung also nur deklarative Bedeutung hat.«
* § 136, OGH **RS0045887** (`ECLI:AT:OGH0002:1973:RS0045887`): Sonst Einwilligung der betroffenen Person, nur zitiert. »Lässt sich der Nachweis der Unrichtigkeit im Sinne des § 136 GBG sonst nicht erweisen, bedarf es zur Antragstellung zusätzlich einer Erklärung derjenigen Person, in deren bücherliche Rechte eingegriffen werden soll, dahin, dass sie in eine Richtigstellung einwilligt. Wird eine solche Erklärung nicht außergerichtlich abgegeben, ist deren Abgabe nur im Rechtswege zu erzwingen.«
* § 136, OGH **RS0040040** (`ECLI:AT:OGH0002:1994:RS0040040`): Offenkundigkeit nur eingeschränkt, nur zitiert. »Der in § 269 ZPO niedergelegte Grundsatz, bei Gericht offenkundige Tatsachen bedürften keines Beweises, ist im Grundbuchsverfahren nicht oder nur in sehr eingeschränktem Umfang anzuwenden.«
* § 136, OGH **RS0016154** (`ECLI:AT:OGH0002:1994:RS0016154`): Deklarative Eintragung bleibt Einverleibung, nur zitiert. »Auch im Falle der deklarativen Eintragung nach außerbücherlichem Hypothekenübergang gemäß § 1422 ABGB hat es bei der Eintragungsart der Einverleibung zu bleiben; eine "Anmerkung des Gläubigerwechsels" ist abzulehnen.«
* § 136, OGH **RS0061070** (`ECLI:AT:OGH0002:1994:RS0061070`): Anforderungen an Urkunden, nur zitiert. »Grundbuchsurkunden im Sinne dieser Bestimmung sind solche, die in materieller und formeller Hinsicht die konstitutiven Voraussetzungen der vorzunehmenden Grundbuchshandlung enthalten. So muss zB der Privaturkunde, auf Grund der die Einverleibung eines Rechtes begehrt wird, ein gültiger Rechtsgrund für das einzutragende Recht zu entnehmen sein.«
* § 136, OGH **RS0011276** (`ECLI:AT:OGH0002:1975:RS0011276`): Außerbücherlicher Hypothekenübergang, nur zitiert. »Eine Hypothek geht ohne bücherliche Übertragung gem den §§ 1358 und 1422 ABGB auf den Zahler über, der die Forderung einlöst; einer besonderen Traditionshandlung iS der §§ 445, 451 ABGB bedarf es in diesem Falle nicht.«
* § 136, OGH **RS0033420** (`ECLI:AT:OGH0002:1932:RS0033420`): Ebenso, nur zitiert. »Bei der Einlösung einer Hypothekarschuld geht die Hypothek ohne bücherliche Eintragung auf den Zessionar über.«

Nicht übernommen: RS0025655 (Gütergemeinschaft, 1954).

VwGH: 2007/16/0230 (`ECLI:AT:VWGH:2008:2007160230.X03`) zum mangelhaften Rechtstitel, nur zitiert; Ro 2020/16/0012, Ra 2017/06/0155, 2001/16/0566, 2057/77
(Gebühren und Dienstbarkeit), nur zitiert.

## Spannungen

* **§ 136 Abs 1 und RS0060992:** Der Wortlaut verlangt nur, dass das Grundbuch die wirkliche Rechtslage nicht richtig wiedergibt. Die ständige Rechtsprechung verlangt
  zusätzlich eine nachträgliche außerbücherliche Rechtsänderung (nicht: ein von Anfang an fehlerhafter Titel, VwGH 2007/16/0230). Die Funktion folgt der
  Rechtsprechung; der Wortlaut allein wäre weiter (`rechtsaenderung136_entscheidet`).

## Befunde

* **Nur nachträgliche Änderungen (`rechtsaenderung136_entscheidet`).**
* **Wiederkehrende Leistungen (`wiederkehrende136_beispiele`):** Drei Jahre nach dem Erlöschen des Bezugsrechtes müssen verstrichen sein und es darf keine Klage auf
  Rückstände angemerkt sein.

## Annahmen

* „Verstrichen“ heißt: der Tag nach Ablauf der drei Jahre (strikt).

## Nicht modelliert

Die Ausgestaltung der Wahrung von Drittrechten (§ 136 Abs 2 nennt § 51 nur als Beispiel).


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 136 GBG, OGH RS0060992, RS0079847, RS0061010, VwGH 2007/16/0230 | `rechtsaenderung136_entscheidet`, `wiederkehrende136_beispiele`

namespace AustrianLawLean.GBG.Berichtigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 136 Abs 1 -/

/-- Womit die Unrichtigkeit nachgewiesen ist. -/
inductive Nachweis136 where
  | offenkundig
  | oeffentlicheUrkunde
  /-- Erklärung eines Beteiligten in gerichtlich oder notariell beglaubigter Privaturkunde. -/
  | beglaubigteErklaerung
  | unbeglaubigteErklaerung
  | keiner
  deriving DecidableEq, Repr

/-- § 136 Abs 1 Satz 1 und 2: Genügt der Nachweis? Offenkundigkeit, öffentliche Urkunde oder, soweit die Erklärung eines Beteiligten den Nachweis erbringen kann, die
    beglaubigte Privaturkunde.
    @key 10001941/p136/abs1/satz1
    @key 10001941/p136/abs1/satz2 -/
def nachweisGenuegt136 (nachweis : Nachweis136) (erklaerungKannNachweisErbringen : Bool) : Bool :=
  match nachweis with
  | .offenkundig | .oeffentlicheUrkunde => true
  | .beglaubigteErklaerung => erklaerungKannNachweisErbringen
  | .unbeglaubigteErklaerung | .keiner => false

/-- § 136 Abs 1: Ist auf Ansuchen zu berichtigen, ohne die sonst geforderten Voraussetzungen? Wenn das Grundbuch die wirkliche Rechtslage nicht richtig wiedergibt, die
    Rechtsänderung nachträglich außerbücherlich eingetreten ist (RS0060992) und die Unrichtigkeit nachgewiesen ist; ohne Ansuchen nicht.
    @key 10001941/p136/abs1/satz1 -/
def berichtigung136 (angesucht : Bool) (unrichtig nachtraeglicheAusserbuecherlicheAenderung : Wertung) (nachweis : Nachweis136)
    (erklaerungKannNachweisErbringen : Bool) : Wertung :=
  if !angesucht then .nein
  else Wertung.und (Wertung.und unrichtig nachtraeglicheAusserbuecherlicheAenderung) (.ofBool (nachweisGenuegt136 nachweis erklaerungKannNachweisErbringen))

/-! ## § 136 Abs 2 und 3 -/

/-- § 136 Abs 2: Kann die Berichtigung wegen der Rechte Dritter bewilligt werden? Berührt sie sie nicht, ja; sonst nur unter Wahrung dieser Rechte.
    @key 10001941/p136/abs2 -/
def drittrechteGewahrt136 (beruehrtRechteDritter wahrtSie : Bool) : Wertung := if beruehrtRechteDritter then .ofBool wahrtSie else .ja

/-- § 136 Abs 3: Darf ein Recht auf wiederkehrende Leistungen nach Abs 1 gelöscht werden? Nur wenn seit dem Erlöschen des Bezugsrechtes drei Jahre verstrichen sind
    und keine Klage auf Zahlung von Rückständen angemerkt ist.
    @key 10001941/p136/abs3 -/
def loeschungWiederkehrend136 (erloschen heute : Datum) (klageAufRueckstaendeAngemerkt : Bool) : Wertung :=
  .ofBool (Datum.lt (Datum.plusJahre erloschen 3) heute && !klageAufRueckstaendeAngemerkt)

/-- § 136 Abs 1 bis 3 zusammen: Berichtigung nach Abs 1, Drittrechte nach Abs 2 und, bei wiederkehrenden Leistungen (`wiederkehrend` mit Erlöschen, Tag, Klage), Abs 3.
    @key 10001941/p136/abs2 -/
def berichtigungBewilligen136 (abs1 drittrechte : Wertung) (wiederkehrend : Option (Datum × Datum × Bool)) : Wertung :=
  Wertung.und (Wertung.und abs1 drittrechte) (match wiederkehrend with
    | some (e, h, k) => loeschungWiederkehrend136 e h k
    | none => .ja)

/-! ## Sätze -/

/-- § 136 Abs 1: Nachweiswege. -/
theorem nachweis136_beispiele :
    nachweisGenuegt136 .offenkundig false = true ∧ nachweisGenuegt136 .oeffentlicheUrkunde false = true ∧ nachweisGenuegt136 .beglaubigteErklaerung true = true ∧
      nachweisGenuegt136 .beglaubigteErklaerung false = false ∧ nachweisGenuegt136 .unbeglaubigteErklaerung true = false ∧
      nachweisGenuegt136 .keiner true = false := by decide

/-- RS0060992: Ohne nachträgliche außerbücherliche Änderung keine Berichtigung, auch bei unrichtigem Grundbuch und bestem Nachweis. -/
theorem rechtsaenderung136_entscheidet :
    berichtigung136 true .ja .nein .offenkundig false = .nein ∧ berichtigung136 true .ja .ja .offenkundig false = .ja ∧
      berichtigung136 true .ja .offen .offenkundig false = .offen ∧ berichtigung136 false .ja .ja .offenkundig false = .nein ∧
      berichtigung136 true .nein .ja .offenkundig false = .nein ∧ berichtigung136 true .ja .ja .keiner false = .nein ∧
      berichtigung136 true .ja .ja .beglaubigteErklaerung true = .ja ∧ berichtigung136 true .ja .ja .beglaubigteErklaerung false = .nein := by decide

/-- § 136 Abs 2. -/
theorem drittrechte136_beispiele :
    drittrechteGewahrt136 false false = .ja ∧ drittrechteGewahrt136 true true = .ja ∧ drittrechteGewahrt136 true false = .nein := by decide

/-- § 136 Abs 3: Erlöschen am 1. März 2020: am 1. März 2023 sind die drei Jahre noch nicht verstrichen, am 2. März 2023 schon. -/
theorem wiederkehrende136_beispiele :
    loeschungWiederkehrend136 ⟨2020, 3, 1⟩ ⟨2023, 3, 1⟩ false = .nein ∧ loeschungWiederkehrend136 ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ false = .ja ∧
      loeschungWiederkehrend136 ⟨2020, 3, 1⟩ ⟨2023, 3, 2⟩ true = .nein := by decide

/-- § 136: Zusammen. -/
theorem berichtigungBewilligen136_beispiele :
    berichtigungBewilligen136 .ja .ja none = .ja ∧ berichtigungBewilligen136 .ja .nein none = .nein ∧ berichtigungBewilligen136 .offen .ja none = .offen ∧
      berichtigungBewilligen136 .ja .ja (some (⟨2020, 3, 1⟩, ⟨2023, 3, 1⟩, false)) = .nein ∧
      berichtigungBewilligen136 .ja .ja (some (⟨2020, 3, 1⟩, ⟨2023, 3, 2⟩, false)) = .ja := by decide

end AustrianLawLean.GBG.Berichtigung
