import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Computerprogramme
import AustrianLawLean.UrhG.Vervielfaeltigung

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

§§ 40f bis 40h seit 1. Jänner 1998, auch für früher geschaffene Datenbankwerke (Art IV Abs 1 BGBl. I Nr. 25/1998). § 40f Abs 3 verweist auf §§ 40b und 40c, die nicht für vor dem 1. März 1993
geschaffene Programme gelten (Art II Abs 5 BGBl. Nr. 93/1993): Ab diesem Tag geschaffene Datenbankwerke werden gerechnet, für ältere ist offen, wie weit der Stichtag mitwandert (Lesart). § 40h Abs 1 in der heutigen Form seit 1. Juli 2003; Kopien davor sind nach altem Recht zu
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

/-- § 40f Abs 3 mit § 40b: Hat der Dienstgeber das Recht an einem Datenbankwerk? Wie bei Programmen (`UrhG.Computerprogramme.dienstgeberRecht`) für ab dem 1. März 1993 geschaffene; für ältere
    offen (Lesart). Für die zwischen 1. März 1993 und 31. Dezember 1997 geschaffenen beruht das Ergebnis auf Art 4 Abs 1 der Novelle 1998 (§§ 40f bis 40h auch für früher geschaffene Datenbankwerke; Beispiel 1. März 1993).
    @key 10001848/p40f/abs3
    * @key 10001848/art4@NOR12160367/abs1 -/
def dienstgeberRechtDatenbankwerk (geschaffen : Datum) (dienstnehmer inErfuellung anderesVereinbart : Wertung) : Anspruchsfolge :=
  if AustrianLawLean.UrhG.Computerprogramme.seit1993 geschaffen then AustrianLawLean.UrhG.Computerprogramme.dienstgeberRecht geschaffen dienstnehmer inErfuellung anderesVereinbart
  else .offen

/-- § 40f Abs 3 mit § 40c Satz 1: Darf ein Werknutzungsrecht an einem Datenbankwerk ohne Einwilligung des Urhebers weitergegeben werden? Wie bei Programmen; für ältere als 1. März 1993 offen.
    @key 10001848/p40f/abs3 -/
def uebertragungOhneEinwilligung (geschaffen : Datum) (anderesVereinbart : Wertung) : Anspruchsfolge :=
  if AustrianLawLean.UrhG.Computerprogramme.seit1993 geschaffen then AustrianLawLean.UrhG.Computerprogramme.programmRechtOhneEinwilligung geschaffen anderesVereinbart
  else .offen

/-- § 40g: Ist die öffentliche Wiedergabe eines Datenbankwerks dem Urheber nach dieser Bestimmung vorbehalten? Über andere Werke und nicht öffentliche Wiedergaben sagt sie nichts.
    @key 10001848/p40g/t1 -/
def wiedergabeVorbehalten (datenbankwerk oeffentlich : Wertung) : Anspruchsfolge := folgtWenn (und datenbankwerk oeffentlich)

theorem urhg_datenbank_beispiele_40f :
    istDatenbank nein ja ja ja = ja ∧ istDatenbank ja ja ja ja = nein ∧ istDatenbank nein nein ja ja = nein ∧ istDatenbank nein ja nein ja = nein ∧ istDatenbank nein ja ja nein = nein ∧
    istDatenbankwerk ja ja = ja ∧ istDatenbankwerk ja nein = nein ∧ istDatenbankwerk nein ja = nein ∧
    dienstgeberRechtDatenbankwerk ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ dienstgeberRechtDatenbankwerk ⟨1993, 3, 1⟩ ja ja nein = .besteht ∧
    dienstgeberRechtDatenbankwerk ⟨1993, 2, 28⟩ ja ja nein = .offen ∧ uebertragungOhneEinwilligung ⟨2027, 1, 1⟩ nein = .besteht ∧ uebertragungOhneEinwilligung ⟨2027, 1, 1⟩ ja = .nichtAusDieser ∧
    uebertragungOhneEinwilligung ⟨1993, 2, 28⟩ nein = .offen ∧ wiedergabeVorbehalten ja ja = .besteht ∧ wiedergabeVorbehalten ja nein = .nichtAusDieser ∧
    wiedergabeVorbehalten nein ja = .nichtAusDieser := by decide

/-! ## Freie Werknutzungen (§ 40h) -/

/-- § 40h Abs 1: Darf man sich eine private Kopie eines Datenbankwerks machen? Gerechnet mit `UrhG.Nutzung.pruefePrivatkopie` (§ 42 mit §§ 40d, 40h, Abs 5 und 8). Die eigene Regel des § 40h Abs 1: Bei
    elektronisch einzeln zugänglichen Elementen ist die Privatkopie ausgeschlossen. Andere Werke sagt die Funktion nichts. Die Forschungskopie (Abs 2) rechnet
    `UrhG.Vervielfaeltigung.forschungskopieGreift`. Vervielfältigungen vor dem 1. Juli 2003 sind nach altem Recht zu beurteilen.
    @key 10001848/p40h/abs1/satz1
    @key 10001848/p40h/abs1/satz2
    @nicht-modelliert p40h/abs2: In `UrhG.Vervielfaeltigung.forschungskopieGreift` gerechnet. -/
def privatkopie (kopiertAm : Datum) (k : AustrianLawLean.UrhG.Nutzung.Kopie) : Anspruchsfolge :=
  if k.werksorte = .datenbankElektronisch ∨ k.werksorte = .datenbankNichtElektronisch then
    if (Datum.mk 2003 7 1).toTag ≤ kopiertAm.toTag then
      match AustrianLawLean.UrhG.Nutzung.pruefePrivatkopie k with
      | .zulaessigDatenbank40h => .besteht
      | .keineSchranke40d40h => .ausgeschlossen
      | .abs5Offen => .offen
      | _ => .nichtAusDieser
    else .offen
  else .nichtAusDieser

/-- § 40h Abs 3 Satz 1: Darf der zur Benutzung Berechtigte Handlungen vornehmen, die sonst dem Urheber vorbehalten sind? Wenn sie für den Zugang zum Inhalt oder die bestimmungsgemäße
    Benutzung nötig sind. Satz 2: darauf kann nicht wirksam verzichtet werden, der Umfang der bestimmungsgemäßen Benutzung darf vereinbart werden.
    @key 10001848/p40h/abs3/satz1
    @key 10001848/p40h/abs3/satz2 -/
def notwendigeNutzung (berechtigt notwendigFuerZugangOderBenutzung _verzichtet : Wertung) : Anspruchsfolge := folgtWenn (und berechtigt notwendigFuerZugangOderBenutzung)

theorem urhg_datenbank_verzicht_unbeachtlich (b n x y : Wertung) : notwendigeNutzung b n x = notwendigeNutzung b n y := rfl

def papierKopie : AustrianLawLean.UrhG.Nutzung.Kopie :=
  { traeger := .papier, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein, werksorte := .datenbankNichtElektronisch }

theorem urhg_datenbank_kopie_beispiele :
    privatkopie ⟨2027, 1, 1⟩ papierKopie = .besteht ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with werksorte := .datenbankElektronisch } = .ausgeschlossen ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with natuerlichePerson := false } = .nichtAusDieser ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with einzelne := false } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with gebrauch := .beruflichEigen } = .nichtAusDieser ∧ privatkopie ⟨2027, 1, 1⟩ { papierKopie with kommerziell := true } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with vorlageOffensichtlichRechtswidrig := .ja } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with vorlageOffensichtlichRechtswidrig := .offen } = .offen ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with ganzesBuchZeitschriftNoten := true } = .nichtAusDieser ∧
    privatkopie ⟨2027, 1, 1⟩ { papierKopie with werksorte := .anderes } = .nichtAusDieser ∧ privatkopie ⟨2003, 7, 1⟩ papierKopie = .besteht ∧
    privatkopie ⟨2003, 6, 30⟩ papierKopie = .offen ∧ notwendigeNutzung ja ja nein = .besteht ∧ notwendigeNutzung ja nein nein = .nichtAusDieser ∧ notwendigeNutzung nein ja nein = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Datenbankwerke
