import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wie lange speichert die Polizei meine Daten? (§§ 53a, 58a, 58b, 58c, 58d, 58e, 60 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 53a (`NOR40263020`) und § 58e (`NOR40263024`) in Kraft ab 23. Juli 2024, § 58a (`NOR40202128`), § 58b (`NOR40202129`), § 58d (`NOR40202131`) und § 60 (`NOR40202134`) in Kraft ab 25. Mai 2018, § 58c (`NOR40235185`) in Kraft ab 7. Juli 2021.

* **Notruf:** Das Gespräch wird nach drei Monaten gelöscht, die übrigen Daten spätestens nach 18 Monaten.
* **Einsatz vor Ort:** Daten in der Einsatzdatei bleiben längstens ein Jahr.
* **Betretungsverbot:** Drei Jahre in der zentralen Gewaltschutzdatei. Wird das Verbot aufgehoben, ist sofort zu löschen.
* **Verwaltungsstrafe nach dem Sicherheitspolizeigesetz:** Fünf Jahre ab Rechtskraft.
* **Polizeihaft:** Das Foto wird bei der Entlassung gelöscht, anderes später.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 53a, 58a bis 58e und 60 SPG. Zu §§ 58a, 58b, 58d, 58e und 60 gab es keine Treffer.

* **VwGH Ro 2020/04/0027** (Dokumentnummer `JWR_2020040027_20220318J05`): Für Berichte über Hilfseinsätze ist die Bezirksverwaltungsbehörde verantwortlich, nicht der innere Dienst der Polizei: »Eine Zuordnung zum inneren Dienst kommt insoweit nicht in Betracht.«
* VfGH G3063/2023 und G590/2023 nennen § 58c, betreffen aber das Betretungsverbot (`SPG/Betretungsverbot`).

## Befunde

* **Opfer stehen zweimal drin** (`spg_dateien_fristen`): In der Evidenz nach § 53a längstens ein Jahr, in der zentralen Gewaltschutzdatei drei Jahre.
* **Für den Gefährder fehlt in § 53a eine Frist** (`spg_dateien_ohne_frist`): Das Gesetz nennt dort nur eine für die Opfer. Ebenso fehlt sie bei Betretungsverboten in Schutzzonen. Es gilt nur die allgemeine Pflicht zu löschen, was nicht mehr benötigt wird (§ 63).
* **Angehörige müssen persönlich kommen** (`spg_haft_auskunft`): Dann erfahren sie, dass jemand in Haft ist und welche Geldstrafe offen ist. Am Telefon gibt § 58b darauf kein Recht.

## Auslegung

* **Letzter Tag:** Das Modell rechnet den Tag, an dem die Frist voll ist, noch zur erlaubten Zeit.
* **Mehrere Speicherungen:** Wo das Gesetz auf die letzte abstellt, ist deren Tag einzusetzen.
* **Einsatzdaten:** Die Fristen sind Höchstfristen. Zu löschen ist schon, wenn der Einsatz beendet und ausgewertet ist.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p53a/abs1/satz1: Zwecke der Einsatzdatei.
* @nicht-modelliert p53a/abs1/satz2: Wer in der Einsatzdatei steht.
* @nicht-modelliert p53a/abs1/satz3: Sachdaten in der Einsatzdatei.
* @nicht-modelliert p53a/abs1a: Datei für den Personen- und Objektschutz.
* @nicht-modelliert p53a/abs3/satz1: Welche Angaben die Evidenz der Betretungsverbote enthält.
* @nicht-modelliert p53a/abs4: Welche Angaben die Evidenz der Schutzzonen enthält.
* @nicht-modelliert p53a/abs5/satz1: Gemeinsame Verantwortung mehrerer Behörden.
* @nicht-modelliert p53a/abs5/satz3: Übermittlung nur mit ausdrücklicher Ermächtigung.
* @nicht-modelliert p53a/abs5a/satz1: Gemeinsame Verantwortung beim Objektschutz.
* @nicht-modelliert p53a/abs5a/satz2: Empfänger der Daten zum Objektschutz.
* @nicht-modelliert p53a/abs6/satz1: Gemeinsame Verantwortung bei Analysen.
* @nicht-modelliert p53a/abs6/satz4: Empfänger der Analysedaten.
* @nicht-modelliert p58a/t1/satz1: Inhalt des Sicherheitsmonitors.
* @nicht-modelliert p58a/t1/satz2: Eingeschränkter Zugriff bei Sexualstraftaten.
* @nicht-modelliert p58b/abs1/satz1: Zweck der Vollzugsverwaltung.
* @nicht-modelliert p58b/abs1/satz2: Welche Daten über Angehaltene verarbeitet werden.
* @nicht-modelliert p58b/abs2/satz1: Übermittlung an Behörden und Gerichte.
* @nicht-modelliert p58b/abs3: Datenübergabe durch die Justizanstalt.
* @nicht-modelliert p58c/abs1: Inhalt der Gewaltschutzdatei.
* @nicht-modelliert p58c/abs2/satz1: Übermittlung für das Waffengesetz und die Strafrechtspflege.
* @nicht-modelliert p58c/abs2/satz2: Übermittlung an die Kinder- und Jugendhilfe.
* @nicht-modelliert p58d/abs2/satz1: Übermittlung an Gerichte und Justizanstalten.
* @nicht-modelliert p58d/abs2/satz2: Sonstige Übermittlungen.
* @nicht-modelliert p58e/abs1/satz1: Zweck der Datei für Notrufe und Einsätze.
* @nicht-modelliert p58e/abs1/satz2: Daten über Menschen bei Notruf und Einsatz.
* @nicht-modelliert p58e/abs1/satz3: Sachdaten bei Notruf und Einsatz.
* @nicht-modelliert p58e/abs2a: Live-Übertragung von Bildern an die Einsatzleitung.
* @nicht-modelliert p58e/abs3: Empfänger der Einsatzdaten.
* @nicht-modelliert p60/abs1: Führung der Verwaltungsstrafevidenz.
* @nicht-modelliert p60/abs2: Inhalt der Verwaltungsstrafevidenz.
* Welche Datenarten über wen gespeichert werden: `SPG/Analysedateien`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53a, 58a, 58b, 58c, 58d, 58e, 60 SPG; VwGH Ro 2020/04/0027 | `spg_dateien_fristen`, `spg_dateien_ohne_frist`, `spg_dateien_vorzeitig`, `spg_haftdatei`, `spg_haft_auskunft`

namespace AustrianLawLean.SPG.Polizeidateien

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Eine Gruppe von Daten mit eigener Löschregel. Dahinter steht, ab wann die Frist läuft. -/
inductive Daten where
  /-- § 53a Abs 1: Leitung und Koordination von Einsätzen; ab Ende des Einsatzes. -/
  | einsatz
  /-- § 53a Abs 2: Analyse; ab der letzten Speicherung. -/
  | analyseVerdaechtiger
  | analyseOpfer
  | analyseZeuge
  | analyseKontaktperson
  | analyseInformant
  /-- § 53a Abs 3: Evidenz der Betretungsverbote; ab der letzten Speicherung. -/
  | gewaltschutzOpfer
  | gewaltschutzGefaehrder
  /-- § 53a Abs 4: Betretungsverbote in Schutzzonen. -/
  | schutzzone
  /-- § 58a: angezeigte Vorsatztaten; ab der Speicherung. -/
  | sicherheitsmonitor
  /-- § 58c: zentrale Gewaltschutzdatei, Gefährder und Gefährdeter; ab der letzten Aufnahme. -/
  | zentraleGewaltschutzdatei
  /-- § 58d: Analyse schwerer Gewalt- und Sexualdelikte; ab der Aufnahme. -/
  | gewaltdelikteVerdaechtiger
  | gewaltdelikteOpfer
  | gewaltdelikteVermisster
  /-- § 58e: aufgezeichnetes Notrufgespräch; ab dem Gespräch. -/
  | notrufgespraech
  /-- § 58e: übrige Daten zu Notruf und Einsatz; ab Ende des Einsatzes. -/
  | notrufSonstiges
  /-- § 60: Verwaltungsstrafe nach den §§ 81 bis 84; ab Rechtskraft. -/
  | verwaltungsstrafe
  deriving DecidableEq, Repr

/-- So viele Monate dürfen die Daten höchstens bleiben. `none`: Die Bestimmung nennt keine Frist.
    * @key p53a/abs3/satz2
    * @key p53a/abs3/satz3
    * @key p53a/abs5/satz2
    * @key p53a/abs6/satz2
    * @key p53a/abs6/satz3
    * @key p58a/t1/satz3
    * @key p58c/abs3/satz2
    * @key p58d/abs3/satz2
    * @key p58e/abs2
    * @key p60/abs3 -/
def Daten.hoechstensMonate : Daten → Option Nat
  | .einsatz | .analyseOpfer | .analyseZeuge | .gewaltschutzOpfer => some 12
  | .analyseVerdaechtiger | .verwaltungsstrafe => some 60
  | .analyseKontaktperson | .analyseInformant | .zentraleGewaltschutzdatei => some 36
  | .gewaltschutzGefaehrder | .schutzzone => none
  | .sicherheitsmonitor | .notrufSonstiges => some 18
  | .gewaltdelikteVerdaechtiger => some 360
  | .gewaltdelikteOpfer | .gewaltdelikteVermisster => some 240
  | .notrufgespraech => some 3

/-- Letzter Tag, an dem die Daten noch gespeichert sein dürfen. -/
def Daten.letzterTag (d : Daten) (beginn : Datum) : Option Datum := d.hoechstensMonate.map (plusMonate beginn ·)

/-- Muss schon vor Ablauf der Frist gelöscht werden? `grundWeg`: Bei Kontaktpersonen und Vermissten ist der Grund für die Speicherung weggefallen, bei Einsatz und Notruf ist der Einsatz beendet und ausgewertet, bei der zentralen Gewaltschutzdatei wurde das Betretungsverbot aufgehoben. `none`: Diese Bestimmungen sagen dazu nichts; es gilt § 63.
    * @key p58c/abs3/satz1
    * @key p58d/abs3/satz1 -/
def Daten.vorzeitigLoeschen (d : Daten) (grundWeg : Bool) : Option Bool :=
  match d with
  | .einsatz | .notrufSonstiges | .analyseKontaktperson | .gewaltdelikteVermisster | .zentraleGewaltschutzdatei => some grundWeg
  | _ => none

/-- Daten über Menschen in Polizeihaft. -/
inductive Haftdaten where
  | lichtbild
  /-- Haft nach dem Verwaltungsstrafgesetz oder wegen eines Finanzvergehens. -/
  | verwaltungsstrafhaft
  /-- Zum Beispiel Schubhaft oder Festnahme wegen einer Straftat. -/
  | andere
  deriving DecidableEq, Repr

/-- § 58b Abs 4: Ab wann dürfen die Behörden nicht mehr zugreifen, und ab wann sind die Daten gelöscht?
    * @key p58b/abs4/satz1
    * @key p58b/abs4/satz2
    * @key p58b/abs4/satz3
    * @key p58b/abs4/satz4 -/
def Haftdaten.gesperrtUndGeloescht (entlassung : Datum) : Haftdaten → Datum × Datum
  | .lichtbild => (entlassung, entlassung)
  | .verwaltungsstrafhaft => (plusJahre entlassung 2, plusJahre entlassung 2)
  | .andere => (plusJahre entlassung 3, plusJahre entlassung 5)

/-- Wer nach einem Menschen in Polizeihaft fragt. -/
inductive Frager where
  /-- Eine Behörde. `wesentlich`: Sie braucht die Auskunft für ihre gesetzliche Aufgabe. -/
  | behoerde (wesentlich : Wertung)
  /-- Naher Angehöriger oder Lebensgefährte. -/
  | angehoeriger (persoenlich identitaetNachgewiesen : Bool)
  | andere
  deriving DecidableEq, Repr

inductive Auskunft where
  | obInHaft
  /-- Betrag einer offenen Geldstrafe. -/
  | offeneGeldstrafe
  deriving DecidableEq, Repr

/-- § 58b Abs 2 Satz 2 und 3: Muss die Polizei das sagen?
    * @key p58b/abs2/satz2
    * @key p58b/abs2/satz3 -/
def Frager.bekommt : Frager → Auskunft → Wertung
  | .behoerde w, .obInHaft => w
  | .behoerde _, .offeneGeldstrafe => nein
  | .angehoeriger p i, _ => ofBool (p && i)
  | .andere, _ => nein

/-- Befund: Die Fristen der Polizeidateien; Opfer von Gewalt stehen ein Jahr in der einen und drei Jahre in der anderen Datei. -/
theorem spg_dateien_fristen :
    let t : Datum := ⟨2026, 2, 10⟩
    Daten.notrufgespraech.letzterTag t = some ⟨2026, 5, 10⟩ ∧ Daten.notrufSonstiges.letzterTag t = some ⟨2027, 8, 10⟩ ∧ Daten.einsatz.letzterTag t = some ⟨2027, 2, 10⟩ ∧ Daten.analyseVerdaechtiger.letzterTag t = some ⟨2031, 2, 10⟩ ∧
    Daten.analyseOpfer.letzterTag t = some ⟨2027, 2, 10⟩ ∧ Daten.analyseZeuge.letzterTag t = some ⟨2027, 2, 10⟩ ∧ Daten.analyseKontaktperson.letzterTag t = some ⟨2029, 2, 10⟩ ∧ Daten.analyseInformant.letzterTag t = some ⟨2029, 2, 10⟩ ∧
    Daten.gewaltschutzOpfer.letzterTag t = some ⟨2027, 2, 10⟩ ∧ Daten.zentraleGewaltschutzdatei.letzterTag t = some ⟨2029, 2, 10⟩ ∧ Daten.sicherheitsmonitor.letzterTag t = some ⟨2027, 8, 10⟩ ∧ Daten.verwaltungsstrafe.letzterTag t = some ⟨2031, 2, 10⟩ ∧
    Daten.gewaltdelikteVerdaechtiger.letzterTag t = some ⟨2056, 2, 10⟩ ∧ Daten.gewaltdelikteOpfer.letzterTag t = some ⟨2046, 2, 10⟩ ∧ Daten.gewaltdelikteVermisster.letzterTag t = some ⟨2046, 2, 10⟩ := by
  decide +kernel

/-- Befund: Für Gefährder in der Evidenz nach § 53a Abs 3 und für Schutzzonen nennt das Gesetz keine Frist. -/
theorem spg_dateien_ohne_frist (beginn : Datum) : Daten.gewaltschutzGefaehrder.letzterTag beginn = none ∧ Daten.schutzzone.letzterTag beginn = none := ⟨rfl, rfl⟩

/-- Fällt der Grund weg, ist bei manchen Dateien sofort zu löschen, etwa nach der Aufhebung eines Betretungsverbots. -/
theorem spg_dateien_vorzeitig :
    Daten.zentraleGewaltschutzdatei.vorzeitigLoeschen true = some true ∧ Daten.zentraleGewaltschutzdatei.vorzeitigLoeschen false = some false ∧ Daten.gewaltdelikteVermisster.vorzeitigLoeschen true = some true ∧
    Daten.analyseKontaktperson.vorzeitigLoeschen true = some true ∧ Daten.einsatz.vorzeitigLoeschen true = some true ∧ Daten.notrufSonstiges.vorzeitigLoeschen true = some true ∧ Daten.notrufgespraech.vorzeitigLoeschen true = none ∧
    Daten.gewaltdelikteOpfer.vorzeitigLoeschen true = none := by
  decide

/-- Das Foto verschwindet mit der Entlassung, Daten zur Verwaltungsstrafhaft nach zwei Jahren, andere werden nach drei gesperrt und nach fünf gelöscht. -/
theorem spg_haftdatei :
    let e : Datum := ⟨2026, 2, 10⟩
    Haftdaten.lichtbild.gesperrtUndGeloescht e = (e, e) ∧ Haftdaten.verwaltungsstrafhaft.gesperrtUndGeloescht e = (⟨2028, 2, 10⟩, ⟨2028, 2, 10⟩) ∧ Haftdaten.andere.gesperrtUndGeloescht e = (⟨2029, 2, 10⟩, ⟨2031, 2, 10⟩) := by
  decide +kernel

/-- Befund: Angehörige erfahren von der Haft und der offenen Geldstrafe, wenn sie persönlich kommen und sich ausweisen. -/
theorem spg_haft_auskunft :
    (Frager.angehoeriger true true).bekommt .obInHaft = ja ∧ (Frager.angehoeriger true true).bekommt .offeneGeldstrafe = ja ∧ (Frager.angehoeriger false true).bekommt .obInHaft = nein ∧ (Frager.angehoeriger true false).bekommt .obInHaft = nein ∧
    (Frager.behoerde ja).bekommt .obInHaft = ja ∧ (Frager.behoerde nein).bekommt .obInHaft = nein ∧ (Frager.behoerde ja).bekommt .offeneGeldstrafe = nein ∧ Frager.andere.bekommt .obInHaft = nein := by
  decide

end AustrianLawLean.SPG.Polizeidateien
