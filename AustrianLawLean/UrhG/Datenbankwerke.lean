import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Computerprogramme

/-!
# Urheberrecht: Datenbankwerke (§§ 40f bis 40h UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 40f (`NOR12040040`), § 40g (`NOR12040044`), § 40h (`NOR40041613`).

Zitate:
* **§ 40f UrhG:**
  * § 40f Abs 1 Satz 1: „Datenbanken im Sinn dieses Gesetzes sind Sammlungen von Werken, Daten oder anderen unabhängigen Elementen, die systematisch oder methodisch angeordnet und einzeln mit elektronischen Mitteln oder auf andere Weise zugänglich sind.“
  * § 40f Abs 1 Satz 2: „Ein Computerprogramm, das für die Herstellung oder den Betrieb einer elektronisch zugänglichen Datenbank verwendet wird, ist nicht Bestandteil der Datenbank.“
  * § 40f Abs 2: „Datenbanken werden als Sammelwerke (§ 6) urheberrechtlich geschützt, wenn sie infolge der Auswahl oder Anordnung des Stoffes eine eigentümliche geistige Schöpfung sind (Datenbankwerke).“
  * § 40f Abs 3: „Die §§ 40b und 40c gelten für Datenbankwerke entsprechend.“
* **§ 40g UrhG:**
  * § 40g: „Der Urheber hat das ausschließliche Recht, ein Datenbankwerk öffentlich wiederzugeben.“
* **§ 40h UrhG:**
  * § 40h Abs 1 Satz 1: „§ 42 Abs. 1, 3 und 4 ist auf Datenbankwerke nicht anzuwenden.“
  * § 40h Abs 1 Satz 2: „Jedoch darf jede natürliche Person von einem Datenbankwerk, dessen Elemente nicht einzeln mit Hilfe elektronischer Mittel zugänglich sind, einzelne Vervielfältigungsstücke zum privaten Gebrauch und weder für unmittelbare noch mittelbare kommerzielle Zwecke herstellen.“
  * § 40h Abs 2: „§ 42 Abs. 2 gilt für Datenbankwerke mit der Maßgabe, dass die Vervielfältigung auch auf Papier oder einem ähnlichen Träger zulässig ist.“
  * § 40h Abs 3 Satz 1: „Die zur Benutzung eines Datenbankwerks oder eines Teiles desselben berechtigte Person darf die dem Urheber sonst vorbehaltenen Verwertungshandlungen vornehmen, wenn sie für den Zugang zum Inhalt des Datenbankwerks oder des Teiles derselben oder für deren bestimmungsgemäße Benutzung notwendig sind.“
  * § 40h Abs 3 Satz 2: „Auf dieses Recht kann wirksam nicht verzichtet werden; dies schließt Vereinbarungen über den Umfang der bestimmungsgemäßen Benutzung nicht aus.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur`: § 40f (1), §§ 40g und 40h keine. **RS0115523** (4 Ob 155/01z): Verlinkte unabhängige Webseiten in systematischem Auftritt können ein Datenbankwerk sein.

## Zeitliche Geltung

§§ 40f bis 40h seit 1. Jänner 1998, auch für früher geschaffene Datenbankwerke (Art IV Abs 1 BGBl. I Nr. 25/1998). § 40h Abs 1 in der heutigen Form seit 1. Juli 2003; Kopien davor sind nach altem Recht zu
beurteilen (Art IV BGBl. I Nr. 32/2003).

## Zweifel

* Art IV Abs 3 der Novelle 1998 nimmt Verträge vor 1998 von »§ 40h Abs 2« aus; nach der Fassung 1998 war Abs 2 die Regel zur Tagesberichterstattung und nicht vertraglich. Offen, ob Abs 3 gemeint war.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40f–40h UrhG, OGH RS0115523 | `urhg_datenbank_beispiele_40f`, `urhg_datenbank_kopie_beispiele`

namespace AustrianLawLean.UrhG.Datenbankwerke

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- § 40f Abs 1: Ist das eine Datenbank? Sammlung von Werken, Daten oder unabhängigen Elementen, systematisch oder methodisch angeordnet und einzeln zugänglich. Ein Programm, das die Datenbank
    herstellt oder betreibt, gehört nicht dazu.
    @key 10001848/p40f/abs1/satz1
    @key 10001848/p40f/abs1/satz2 -/
def istDatenbank (betriebsprogramm sammlungUnabhaengigerElemente systematischOderMethodisch einzelnZugaenglich : Wertung) : Wertung :=
  und (nicht betriebsprogramm) (und sammlungUnabhaengigerElemente (und systematischOderMethodisch einzelnZugaenglich))

/-- § 40f Abs 2: Datenbankwerk (als Sammelwerk geschützt), wenn die Datenbank durch Auswahl oder Anordnung eine eigentümliche geistige Schöpfung ist. Ohne diese bleibt der Leistungsschutz
    (`UrhG.Datenbank`).
    @key 10001848/p40f/abs2 -/
def istDatenbankwerk (datenbank auswahlOderAnordnungEigentuemlich : Wertung) : Wertung := und datenbank auswahlOderAnordnungEigentuemlich

/-- § 40f Abs 3: Für Datenbankwerke gelten die §§ 40b und 40c entsprechend. Für Werke von vor dem 1. Jänner 1998 ist offen, wie weit (`UrhG.Computerprogramme.dienstgeberRecht` rechnet mit
    dem Stichtag für Programme).
    @key 10001848/p40f/abs3 -/
def dienstgeberRechtDatenbankwerk (geschaffen : Datum) (dienstnehmer inErfuellung anderesVereinbart : Wertung) : Anspruchsfolge :=
  if (Datum.mk 1998 1 1).toTag ≤ geschaffen.toTag then AustrianLawLean.UrhG.Computerprogramme.dienstgeberRecht geschaffen dienstnehmer inErfuellung anderesVereinbart
  else .offen

/-- § 40g: Ist die öffentliche Wiedergabe eines Datenbankwerks dem Urheber vorbehalten? Ja, ausschließlich.
    @key 10001848/p40g/t1 -/
def wiedergabeVorbehalten (datenbankwerk oeffentlich : Wertung) : Wertung := und datenbankwerk oeffentlich

theorem urhg_datenbank_beispiele_40f :
    istDatenbank nein ja ja ja = ja ∧ istDatenbank ja ja ja ja = nein ∧ istDatenbank nein nein ja ja = nein ∧ istDatenbank nein ja nein ja = nein ∧ istDatenbank nein ja ja nein = nein ∧
    istDatenbankwerk ja ja = ja ∧ istDatenbankwerk ja nein = nein ∧ istDatenbankwerk nein ja = nein ∧
    dienstgeberRechtDatenbankwerk ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ dienstgeberRechtDatenbankwerk ⟨1998, 1, 1⟩ ja ja nein = .besteht ∧
    dienstgeberRechtDatenbankwerk ⟨1997, 12, 31⟩ ja ja nein = .offen ∧ wiedergabeVorbehalten ja ja = ja ∧ wiedergabeVorbehalten ja nein = nein ∧ wiedergabeVorbehalten nein ja = nein := by decide

/-! ## Freie Werknutzungen (§ 40h) -/

/-- Die private Kopie eines Datenbankwerks. -/
structure Kopie where
  elementeEinzelnElektronischZugaenglich : Wertung
  natuerlichePerson : Wertung
  einzelneStuecke : Wertung
  privaterGebrauch : Wertung
  kommerziellerZweck : Wertung
  deriving DecidableEq, Repr

/-- § 40h Abs 1: Darf man sich eine private Kopie machen? § 42 Abs 1, 3 und 4 gilt für Datenbankwerke nicht; erlaubt sind nur einzelne Stücke eines nicht elektronisch einzeln zugänglichen
    Werks durch natürliche Personen zum privaten, nicht kommerziellen Gebrauch. Vervielfältigungen vor dem 1. Juli 2003 sind nach altem Recht zu beurteilen.
    @key 10001848/p40h/abs1/satz1
    @key 10001848/p40h/abs1/satz2 -/
def privatkopie (kopiertAm : Datum) (k : Kopie) : Anspruchsfolge :=
  if (Datum.mk 2003 7 1).toTag ≤ kopiertAm.toTag then
    match k.elementeEinzelnElektronischZugaenglich with
    | .ja => .ausgeschlossen
    | e => folgtWenn (und (nicht e) (und k.natuerlichePerson (und k.einzelneStuecke (und k.privaterGebrauch (nicht k.kommerziellerZweck)))))
  else .offen

/-- § 40h Abs 2: Darf eine einzelne Kopie zur Forschung auf Papier oder anderem Träger hergestellt werden? § 42 Abs 2 gilt, auch auf Papier: Forschung, einzelne Stücke, nicht kommerziell
    gerechtfertigt. Die Schranken des § 42 Abs 5 und 8 rechnet `UrhG.Vervielfaeltigung`.
    @key 10001848/p40h/abs2 -/
def forschungskopie (forschung einzelneStuecke nichtKommerziellGerechtfertigt : Wertung) : Anspruchsfolge := folgtWenn (und forschung (und einzelneStuecke nichtKommerziellGerechtfertigt))

/-- § 40h Abs 3 Satz 1: Darf der zur Benutzung Berechtigte Handlungen vornehmen, die sonst dem Urheber vorbehalten sind? Wenn sie für den Zugang zum Inhalt oder die bestimmungsgemäße
    Benutzung nötig sind. Satz 2: darauf kann nicht wirksam verzichtet werden, der Umfang der bestimmungsgemäßen Benutzung darf vereinbart werden.
    @key 10001848/p40h/abs3/satz1
    @key 10001848/p40h/abs3/satz2 -/
def notwendigeNutzung (berechtigt notwendigFuerZugangOderBenutzung _verzichtet : Wertung) : Anspruchsfolge := folgtWenn (und berechtigt notwendigFuerZugangOderBenutzung)

theorem urhg_datenbank_verzicht_unbeachtlich (b n x y : Wertung) : notwendigeNutzung b n x = notwendigeNutzung b n y := rfl

def papierKopie : Kopie := ⟨nein, ja, ja, ja, nein⟩

theorem urhg_datenbank_kopie_beispiele :
    privatkopie ⟨2027, 1, 1⟩ papierKopie = .besteht ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with elementeEinzelnElektronischZugaenglich := ja } = .ausgeschlossen ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with natuerlichePerson := nein } = .nichtAusDieser ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with einzelneStuecke := nein } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with privaterGebrauch := nein } = .nichtAusDieser ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with kommerziellerZweck := ja } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with elementeEinzelnElektronischZugaenglich := offen } = .offen ∧ privatkopie ⟨2003, 7, 1⟩ papierKopie = .besteht ∧
    privatkopie ⟨2003, 6, 30⟩ papierKopie = .offen ∧ forschungskopie ja ja ja = .besteht ∧ forschungskopie nein ja ja = .nichtAusDieser ∧ forschungskopie ja nein ja = .nichtAusDieser ∧
    forschungskopie ja ja nein = .nichtAusDieser ∧ notwendigeNutzung ja ja nein = .besteht ∧ notwendigeNutzung ja nein nein = .nichtAusDieser ∧ notwendigeNutzung nein ja nein = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Datenbankwerke
