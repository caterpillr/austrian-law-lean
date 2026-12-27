import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Wann darf die Polizei Kinder und unzurechnungsfähige Menschen festnehmen? (§§ 45, 47 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 45 (`NOR40245809`) und § 47 (`NOR40245810`) in Kraft ab 1. Juli 2023. § 46 ist seit 1. Juli 2023 aufgehoben.

* **Nur eine kleine Gruppe:** Das Sicherheitspolizeigesetz erlaubt die Festnahme nur bei Menschen, die nicht zurechnungsfähig sind, und bei Kindern unter 14. Für alle anderen gelten vor allem die Strafprozessordnung und das Verwaltungsstrafgesetz.
* **Voraussetzung:** der Verdacht einer schweren Tat, frisch entdeckt.
* **Dauer:** nur bis der Sachverhalt geklärt ist. Danach kommt das Kind zu den Eltern.
* **Nachts allein unterwegs:** Zwischen 0 und 5 Uhr bringt die Polizei gefährdete Kinder unter 14 heim. Das ist keine Festnahme wegen einer Tat.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 45, 46 und 47 SPG.

* **VwGH 2008/09/0075** (`ECLI:AT:VWGH:2011:2008090075.X08`): »die Verweigerung des Verrichtens der Notdurft in der Polizeiwachstube« entspricht nicht dem Gesetz. Im entschiedenen Fall hatte die Polizei den Wunsch aber nicht erkennen können.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rechtsbeistand für Kinder:** § 47 Abs 1 nennt die Verständigung eines Rechtsbeistands nur bei Unzurechnungsfähigen. Art 4 Abs 7 des Verfassungsgesetzes über den Schutz der persönlichen Freiheit gibt „jedem Festgenommenen“ das Recht, dass ein Angehöriger und ein Rechtsbeistand verständigt werden. `zuVerstaendigenNachSpg` und `zuVerstaendigen` zeigen beides; für die Antwort folgt das Modell der Verfassung (`spg_festnahme_rechtsbeistand`).

## Befunde

* **Auch ein Kind darf einen Rechtsbeistand verlangen** (`spg_festnahme_rechtsbeistand`): Das folgt aus der Verfassung, nicht aus § 47.
* **Leichte Taten genügen nicht** (`spg_festnahme`): Ist die Tat mit höchstens einem Jahr Freiheitsstrafe bedroht, erlaubt § 45 keine Festnahme, siehe `SPG.GefaehrlicherAngriff`.
* **Nachts allein reicht nicht** (`spg_kind_nachts`): Das Kind muss Angriffen besonders ausgesetzt sein. Ab 14 gilt die Regel nicht.
* **Keine feste Stundenzahl im SPG** (`spg_festnahme_dauer`): Die Anhaltung endet mit der Klärung des Sachverhalts. Die äußerste Grenze von 48 Stunden kommt aus der Verfassung.

## Auslegung

* **48 Stunden:** Die Festnahme auf frischer Tat zur Feststellung des Sachverhalts gehört nach Ansicht des Modells zu Art 2 Abs 1 Z 2 lit a des Verfassungsgesetzes. Dafür gilt Art 4 Abs 2.
* **Unmündig** ist, wer das 14. Lebensjahr nicht vollendet hat (§ 74 Abs 1 Z 1 StGB).
* **5 Uhr:** Das Modell zählt 5.00 Uhr noch mit.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. §§ 45 und 47 gelten so seit 1. Juli 2023.

## Nicht modelliert

* @nicht-modelliert p47/abs2: siehe `VStG.VollzugFreiheitsstrafen53`; Regeln über Haftraum, Verpflegung und Arbeit.
* @nicht-modelliert p47/abs3/satz1, p47/abs3/satz2: Hausordnung für die Hafträume.
* Einweisung in eine psychiatrische Abteilung nach dem Unterbringungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 47 SPG, Art 4 PersFrBVG, VwGH 2008/09/0075 | `spg_festnahme`, `spg_kind_nachts`, `spg_festnahme_uebergabe`, `spg_festnahme_unzurechnungsfaehig`, `spg_festnahme_rechtsbeistand`, `spg_festnahme_dauer`, `spg_anhaltung_menschenwuerde`

namespace AustrianLawLean.SPG.Festnahme

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- § 74 Abs 1 Z 1 StGB: unter 14 Jahre alt. -/
def unmuendig (alter : Nat) : Bool := decide (alter < 14)

structure Verdacht where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat
  /-- Zur Tatzeit nicht zurechnungsfähig (§ 11 StGB). -/
  zurechnungsunfaehig : Wertung
  /-- Einer mit beträchtlicher Strafe bedrohten Handlung verdächtig (§ 17). -/
  schwereTatVerdaechtig : Wertung
  /-- Auf frischer Tat betreten. -/
  frischeTat : Wertung
  /-- Der Verdacht ist sonst in engem zeitlichem Zusammenhang mit der Tat entstanden. -/
  engerZusammenhang : Wertung
  /-- Die Festnahme dient der sofortigen Feststellung des Sachverhalts. -/
  zurKlaerung : Wertung
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 45 Abs 1: Darf die Polizei nach dem SPG festnehmen? `nein` heißt nicht, dass eine Festnahme nach anderen Gesetzen ausscheidet.
    * @key p45/abs1/satz1
    * @key p45/abs1/z1
    * @key p45/abs1/z2
    * @key p45/abs1/s1 -/
def Verdacht.festnahmeErlaubt (v : Verdacht) : Wertung :=
  und (oder v.zurechnungsunfaehig (ofBool (unmuendig v.alter)))
    (und v.schwereTatVerdaechtig (und (oder v.frischeTat v.engerZusammenhang) (und v.zurKlaerung v.verhaeltnismaessig)))

/-- § 45 Abs 2 Z 2: Muss die Polizei ein nachts angetroffenes Kind heimbringen? `minute`: Uhrzeit in Minuten seit Mitternacht. `ausgesetzt`: Es wäre gefährlichen Angriffen besonders ausgesetzt.
    * @key p45/abs2/z2 -/
def nachtsHeimbringen (alter minute : Nat) (ohneAufsicht oeffentlicherOrt : Bool) (ausgesetzt : Wertung) : Wertung :=
  und (ofBool (unmuendig alter && decide (minute ≤ 300) && ohneAufsicht && oeffentlicherOrt)) ausgesetzt

inductive Wohin where
  /-- Zu einem Menschen, der das Kind pflegt und erzieht. -/
  | elternOderErziehende
  /-- Das Pflegschaftsgericht hat anders entschieden. -/
  | nachGericht
  /-- Der Kinder- und Jugendhilfeträger entscheidet und übernimmt das Kind allenfalls. -/
  | jugendhilfeEntscheidet
  deriving DecidableEq, Repr

/-- § 45 Abs 2: Wohin kommt das Kind, unverzüglich, nach einer Festnahme nach Klärung des Sachverhalts? `gerichtAnders`: Das Pflegschaftsgericht hat nach einer Festnahme anders verfügt.
    * @key p45/abs2/satz1
    * @key p45/abs2/z1
    * @key p45/abs2/s1/satz1
    * @key p45/abs2/s1/satz2 -/
def wohin (festgenommen gerichtAnders uebergabeMoeglich : Bool) : Wohin :=
  if festgenommen && gerichtAnders then .nachGericht else if uebergabeMoeglich then .elternOderErziehende else .jugendhilfeEntscheidet

inductive Danach where
  | entlassen
  /-- Vorführung zur Untersuchung (§ 9 UbG) oder gerichtlicher Beschluss (§ 429 StPO). -/
  | andereAnhaltung
  deriving DecidableEq, Repr

/-- § 45 Abs 3: Was geschieht mit einem Unzurechnungsfähigen nach Klärung des Sachverhalts?
    * @key p45/abs3/satz1 -/
def danach (unterbringung gerichtsbeschluss : Bool) : Danach := if unterbringung || gerichtsbeschluss then .andereAnhaltung else .entlassen

/-- Angehörige eines Unzurechnungsfähigen. -/
inductive Naher where
  /-- Wohnt mit ihm oder sorgt für ihn. -/
  | wohntOderSorgt
  /-- Kind, Ehegatte oder Elternteil. -/
  | kindEhegatteElternteil
  | anderer
  deriving DecidableEq, Repr

/-- § 45 Abs 3 Satz 2: Darf die Behörde diesen Angehörigen verständigen, wenn der Betroffene nicht entlassen wird? `naeherBekannt`: Ihr ist ein Angehöriger bekannt, der mit ihm wohnt oder für ihn sorgt; dann kommt nur dieser in Frage.
    * @key p45/abs3/satz2 -/
def darfVerstaendigen (d : Danach) (wer : Naher) (naeherBekannt : Bool) : Bool := d == .andereAnhaltung && match wer with
  | .wohntOderSorgt => true
  | .kindEhegatteElternteil => !naeherBekannt
  | .anderer => false

inductive Verstaendigung where
  | angehoeriger
  | rechtsbeistand
  deriving DecidableEq, Repr

/-- § 47 Abs 1 Satz 1 nach dem Wortlaut: Wen muss die Polizei auf Verlangen verständigen?
    * @key p47/abs1/satz1 -/
def zuVerstaendigenNachSpg (zurechnungsunfaehig : Bool) : List Verstaendigung := .angehoeriger :: if zurechnungsunfaehig then [.rechtsbeistand] else []

/-- Art 4 Abs 7 des Verfassungsgesetzes: Jeder Festgenommene darf beides verlangen. Ohne Verlangen muss niemand verständigt werden. -/
def zuVerstaendigen (verlangtAngehoerigen verlangtRechtsbeistand : Bool) : List Verstaendigung :=
  (if verlangtAngehoerigen then [.angehoeriger] else []) ++ if verlangtRechtsbeistand then [.rechtsbeistand] else []

/-- § 47 Abs 1 Satz 2: Wurde der Festgenommene richtig behandelt?
    * @key p47/abs1/satz2 -/
def behandlungRichtig (menschenwuerdeGeachtet moeglichstGeschont : Wertung) : Wertung := und menschenwuerdeGeachtet moeglichstGeschont

/-- Darf die Anhaltung noch dauern? Nur solange der Sachverhalt nicht geklärt ist und keine 48 Stunden vorbei sind. `minuten` seit der Festnahme. -/
def anhaltungNochErlaubt (sachverhaltGeklaert : Bool) (minuten : Nat) (nochNoetig : Wertung) : Wertung :=
  und (ofBool (!sachverhaltGeklaert && PersFrBVG.Festnahme.uebergabeGericht.haeltMin 0 minuten)) nochNoetig

/-- Ein Kind von 12 Jahren, auf frischer Tat bei einer schweren Tat betreten. -/
def beispielKind : Verdacht := ⟨12, nein, ja, ja, nein, ja, ja⟩

/-- Befund: Es braucht eine schwere Tat und einen frischen Verdacht. Ab 14 geht es nur bei Unzurechnungsfähigkeit. -/
theorem spg_festnahme :
    beispielKind.festnahmeErlaubt = ja ∧ { beispielKind with alter := 13 }.festnahmeErlaubt = ja ∧ { beispielKind with alter := 14 }.festnahmeErlaubt = nein ∧
    { beispielKind with alter := 40, zurechnungsunfaehig := ja }.festnahmeErlaubt = ja ∧ { beispielKind with alter := 40, zurechnungsunfaehig := offen }.festnahmeErlaubt = offen ∧
    { beispielKind with schwereTatVerdaechtig := nein }.festnahmeErlaubt = nein ∧ { beispielKind with frischeTat := nein }.festnahmeErlaubt = nein ∧
    { beispielKind with frischeTat := nein, engerZusammenhang := ja }.festnahmeErlaubt = ja ∧ { beispielKind with zurKlaerung := nein }.festnahmeErlaubt = nein ∧
    { beispielKind with verhaeltnismaessig := nein }.festnahmeErlaubt = nein := by
  decide

/-- Befund: Zwischen 0 und 5 Uhr bringt die Polizei ein gefährdetes Kind unter 14 heim, das allein an einem öffentlichen Ort ist. -/
theorem spg_kind_nachts :
    nachtsHeimbringen 13 0 true true ja = ja ∧ nachtsHeimbringen 13 300 true true ja = ja ∧ nachtsHeimbringen 13 301 true true ja = nein ∧ nachtsHeimbringen 14 60 true true ja = nein ∧
    nachtsHeimbringen 13 60 false true ja = nein ∧ nachtsHeimbringen 13 60 true false ja = nein ∧ nachtsHeimbringen 13 60 true true nein = nein ∧ nachtsHeimbringen 13 60 true true offen = offen := by
  decide

/-- Das Kind kommt zu den Eltern, sonst entscheidet die Kinder- und Jugendhilfe. Das Gericht kann nur nach einer Festnahme anders verfügen. -/
theorem spg_festnahme_uebergabe :
    wohin true false true = .elternOderErziehende ∧ wohin true true true = .nachGericht ∧ wohin false true true = .elternOderErziehende ∧ wohin true false false = .jugendhilfeEntscheidet ∧
    wohin false false false = .jugendhilfeEntscheidet := by
  decide

/-- Unzurechnungsfähige sind nach der Klärung zu entlassen, wenn es keinen anderen Grund gibt, sie anzuhalten. Sonst darf die Behörde einen Angehörigen verständigen, zuerst den, der mit ihnen wohnt oder für sie sorgt. -/
theorem spg_festnahme_unzurechnungsfaehig :
    danach false false = .entlassen ∧ danach true false = .andereAnhaltung ∧ danach false true = .andereAnhaltung ∧
    darfVerstaendigen .andereAnhaltung .wohntOderSorgt true = true ∧ darfVerstaendigen .andereAnhaltung .kindEhegatteElternteil false = true ∧
    darfVerstaendigen .andereAnhaltung .kindEhegatteElternteil true = false ∧ darfVerstaendigen .andereAnhaltung .anderer false = false ∧ darfVerstaendigen .entlassen .wohntOderSorgt true = false := by
  decide

/-- Befund: Nach dem Wortlaut des § 47 fehlt bei Kindern der Rechtsbeistand; nach der Verfassung darf ihn jeder Festgenommene verlangen. -/
theorem spg_festnahme_rechtsbeistand :
    zuVerstaendigenNachSpg false = [.angehoeriger] ∧ zuVerstaendigenNachSpg true = [.angehoeriger, .rechtsbeistand] ∧
    zuVerstaendigen true true = [.angehoeriger, .rechtsbeistand] ∧ zuVerstaendigen false true = [.rechtsbeistand] ∧ zuVerstaendigen false false = [] := by
  decide

/-- Befund: Ist der Sachverhalt geklärt, endet die Anhaltung. 48 Stunden sind in jedem Fall zu lang. -/
theorem spg_festnahme_dauer :
    anhaltungNochErlaubt false 60 ja = ja ∧ anhaltungNochErlaubt true 60 ja = nein ∧ anhaltungNochErlaubt false 60 nein = nein ∧ anhaltungNochErlaubt false 60 offen = offen ∧
    anhaltungNochErlaubt false 2879 ja = ja ∧ anhaltungNochErlaubt false 2880 ja = nein := by
  decide

/-- Menschenwürde und Schonung gelten bei jeder Festnahme und Anhaltung. -/
theorem spg_anhaltung_menschenwuerde :
    behandlungRichtig ja ja = ja ∧ behandlungRichtig nein ja = nein ∧ behandlungRichtig ja nein = nein ∧ behandlungRichtig ja offen = offen := by
  decide

end AustrianLawLean.SPG.Festnahme
