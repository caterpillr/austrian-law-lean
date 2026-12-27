import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Die Polizei hat falsche Daten über mich. Was muss sie tun? (§§ 59, 61, 63 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 59 (`NOR40202133`) und § 61 (`NOR40202135`) in Kraft ab 25. Mai 2018, § 63 (`NOR40263025`) in Kraft ab 23. Juli 2024.

* **Falsch oder rechtswidrig:** Die Behörde muss unverzüglich berichtigen oder löschen.
* **Nicht mehr gebraucht:** Dann muss sie löschen, außer ein Gesetz regelt die Löschung eigens.
* **Verfahren eingestellt oder beendet:** Das muss sie in der gemeinsamen Datei dazuschreiben, auch den Grund.
* **Wer hat nachgesehen?** Abfragen werden protokolliert, die Protokolle bleiben drei Jahre.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 59, 61 und 63 SPG. Zu § 59 gab es keine Treffer.

* **VfGH G94/00** (Dokumentnummer `JFR_09989684_00G00094_01`): Die Sicherheitsbehörden sind »von Amts wegen verpflichtet«, eingetragene Ermittlungen um deren Ausgang zu ergänzen, etwa um einen Freispruch.
* **VwGH 2004/06/0086** (Dokumentnummer `JWR_2004060086_20041021X01`): § 63 »normiert eine Pflicht der Behörde zur Richtigstellung oder Löschung von Daten«. Beschweren kann man sich aber nur nach dem Datenschutzgesetz. Die Entscheidung betrifft das DSG 2000.
* **VfGH B298/09** (Dokumentnummer `JFR_09908784_09B00298_01`): Der Anspruch auf Löschung gilt für Dateien, nicht für den Kopienakt aus Papier.

## Befunde

* **Einstellung und Freispruch gehören in die Datei** (`spg_verfahrensende`): Fehlt die Anmerkung, sind die Daten unrichtig.
* **Nach sechs Jahren nachsehen** (`spg_daten_pruefen`): Hat sich so lange nichts geändert, muss die Behörde prüfen, ob sie die Daten noch braucht.
* **Automatischer Abgleich von Kennzeichen** (`spg_protokoll`): Beim Abgleich durch Kennzeichengeräte (§ 54 Abs 4b) wird nur ein Treffer protokolliert. Fragt ein Polizist ein Kennzeichen selbst ab, gilt diese Ausnahme nicht.

## Auslegung

* **Antrag des Betroffenen:** § 63 richtet sich an die Behörde. Wer Berichtigung oder Löschung durchsetzen will, stützt sich auf das Datenschutzgesetz (§ 51 Abs 2 SPG, § 45 DSG).
* **Besondere Löschregeln:** Für die Zentrale Informationssammlung gelten §§ 58 und 59, für Fingerabdrücke und DNA §§ 73 und 74 (`SPG/Informationssammlung`, `SPG/ErkennungsdienstLoeschung`).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p59/abs1/satz5: Anmerkung des RIS zu einem aufgehobenen Absatz.
* Beschwerde an die Datenschutzbehörde (§ 90 SPG); siehe `SPG.Beschwerde`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 61, 63 SPG; VfGH G94/00, B298/09; VwGH 2004/06/0086 | `spg_aktualisieren`, `spg_berichtigen_loeschen`, `spg_daten_pruefen`, `spg_protokoll`, `spg_gemeinsame_datei`, `spg_verfahrensende`

namespace AustrianLawLean.SPG.Richtigstellung

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 61: Darf die Behörde ihre Daten auf den neuesten Stand bringen?
    * @key p61/t1 -/
def darfAktualisieren (neuereDaten rechtmaessigErmittelt : Wertung) : Wertung := und neuereDaten rechtmaessigErmittelt

/-- § 63 Abs 1 Satz 1: Muss die Behörde unverzüglich berichtigen oder löschen?
    * @key p63/abs1/satz1 -/
def mussRichtigstellenOderLoeschen (unrichtig rechtswidrigVerarbeitet : Wertung) : Wertung := oder unrichtig rechtswidrigVerarbeitet

/-- § 63 Abs 1 Satz 2: Muss sie löschen, weil sie die Daten nicht mehr braucht? `none`: Eine besondere Regelung geht vor.
    * @key p63/abs1/satz2 -/
def mussLoeschen (nochBenoetigt : Wertung) (besondereRegelung : Bool) : Option Wertung := if besondereRegelung then none else some (nicht nochBenoetigt)

/-- § 63 Abs 2 Satz 1: Ab wann muss sie automationsunterstützt verarbeitete Daten überprüfen? `none`: In der Zentralen Informationssammlung gelten §§ 58 und 59.
    * @key p63/abs2/satz1
    * @key p63/abs2/satz2 -/
def pruefenAb (letzteAenderung : Datum) (zentraleInformationssammlung : Bool) : Option Datum := if zentraleInformationssammlung then none else some (plusJahre letzteAenderung 6)

/-- Wie eine Abfrage zustande kam. -/
inductive Abfrage where
  /-- Ein Mensch hat abgefragt. -/
  | durchBedienstete
  /-- Nur ein Programm hat abgefragt. -/
  | programmgesteuert
  /-- Automatische Kennzeichenerfassung nach § 54 Abs 4b. -/
  | kennzeichen (treffer : Bool)
  deriving DecidableEq, Repr

inductive Protokoll where
  | keines
  /-- Ohne Zuordnung zu einem bestimmten Bediensteten. -/
  | ohneName
  | mitName
  deriving DecidableEq, Repr

/-- § 63 Abs 3 Satz 1 und 3: Was wird protokolliert?
    * @key p63/abs3/satz1
    * @key p63/abs3/satz3 -/
def Abfrage.protokoll : Abfrage → Protokoll
  | .durchBedienstete => .mitName
  | .programmgesteuert | .kennzeichen true => .ohneName
  | .kennzeichen false => .keines

/-- § 63 Abs 3 Satz 2: Letzter Tag der Aufbewahrung des Protokolls.
    * @key p63/abs3/satz2 -/
def protokollBis (abgefragt : Datum) : Datum := plusJahre abgefragt 3

inductive Behoerde where
  /-- Hat die Daten ursprünglich verarbeitet. -/
  | urspruengliche
  /-- Eine andere Sicherheitsbehörde. -/
  | andere
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Satz 1 bis 3: Darf die Behörde in einer gemeinsamen Datei berichtigen? `angabeZurPerson`: Name, frühere Namen, Geschlecht, Staatsangehörigkeit, Geburtsdatum, Geburtsort, Anschrift, Eltern oder Aliasdaten. Zweiter Wert: Muss sie die ursprüngliche Behörde informieren?
    * @key p59/abs1/satz1
    * @key p59/abs1/satz2
    * @key p59/abs1/satz3 -/
def Behoerde.darfBerichtigen (angabeZurPerson : Bool) : Behoerde → Bool × Bool
  | .urspruengliche => (true, false)
  | .andere => (angabeZurPerson, angabeZurPerson)

/-- Was die Polizei in die gemeinsame Datei schreiben muss. -/
inductive Anmerkung where
  /-- Einstellung oder Ende des Verfahrens. -/
  | ende
  /-- Der Grund, zum Beispiel Freispruch. -/
  | grund
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Satz 4: Welche Anmerkungen sind nötig?
    * @key p59/abs1/satz4 -/
def anmerkungen (ermittlungenEingestellt verfahrenBeendet grundBekannt : Bool) : List Anmerkung :=
  if ermittlungenEingestellt || verfahrenBeendet then .ende :: (if grundBekannt then [.grund] else []) else []

/-- § 59 Abs 3: Muss die Berichtigung in dieser späteren Auskunft gekennzeichnet sein? `falschUebermittelt`: Falsche oder unvollständige Daten wurden schon übermittelt.
    * @key p59/abs3 -/
def kennzeichnen (falschUebermittelt : Bool) (berichtigtAm auskunftAm : Datum) : Bool := falschUebermittelt && le berichtigtAm auskunftAm

/-- Aktualisieren nur mit rechtmäßig ermittelten Daten. -/
theorem spg_aktualisieren : darfAktualisieren ja ja = ja ∧ darfAktualisieren ja nein = nein ∧ darfAktualisieren nein ja = nein := by
  decide

/-- Falsches und Rechtswidriges sofort, nicht mehr Benötigtes ebenfalls, wenn keine besondere Regelung gilt. -/
theorem spg_berichtigen_loeschen :
    mussRichtigstellenOderLoeschen ja nein = ja ∧ mussRichtigstellenOderLoeschen nein ja = ja ∧ mussRichtigstellenOderLoeschen nein nein = nein ∧ mussLoeschen nein false = some ja ∧ mussLoeschen ja false = some nein ∧
    mussLoeschen offen false = some offen ∧ mussLoeschen nein true = none := by
  decide

/-- Befund: Nach sechs Jahren ohne Änderung muss die Behörde prüfen. -/
theorem spg_daten_pruefen : pruefenAb ⟨2020, 3, 1⟩ false = some ⟨2026, 3, 1⟩ ∧ pruefenAb ⟨2020, 3, 1⟩ true = none := by
  decide +kernel

/-- Befund: Abfragen werden drei Jahre lang protokolliert, die Kennzeichenerfassung nur bei einem Treffer. -/
theorem spg_protokoll :
    Abfrage.durchBedienstete.protokoll = .mitName ∧ Abfrage.programmgesteuert.protokoll = .ohneName ∧ (Abfrage.kennzeichen true).protokoll = .ohneName ∧ (Abfrage.kennzeichen false).protokoll = .keines ∧
    protokollBis ⟨2026, 3, 1⟩ = ⟨2029, 3, 1⟩ := by
  decide +kernel

/-- Angaben zur Person darf jede Sicherheitsbehörde berichtigen, muss es aber der ursprünglichen melden. -/
theorem spg_gemeinsame_datei :
    Behoerde.urspruengliche.darfBerichtigen false = (true, false) ∧ Behoerde.andere.darfBerichtigen true = (true, true) ∧ Behoerde.andere.darfBerichtigen false = (false, false) ∧
    kennzeichnen true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ kennzeichnen true ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ = false ∧ kennzeichnen false ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = false := by
  decide +kernel

/-- Befund: Endet das Verfahren, muss das samt bekanntem Grund in die Datei. -/
theorem spg_verfahrensende :
    anmerkungen true false true = [.ende, .grund] ∧ anmerkungen false true true = [.ende, .grund] ∧ anmerkungen true false false = [.ende] ∧ anmerkungen false false true = [] := by
  decide

end AustrianLawLean.SPG.Richtigstellung
