import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Berg- und Schiführergesetz: Bergsteigerschulen (§§ 34, 36, 37)

Fassung: RIS, Landesrecht Kärnten, K-BSFG, Gesetzesnummer `10000263` (Abruf 26. Dezember 2026). Dokumentnummern: § 34 `LKT12004822`,
§ 36 `LKT12004824`, § 37 `LKT12004825` (im RIS je ab 9. März 2010).

## Geltungsbeginn

Das RIS nennt bei den Paragraphen den 9. März 2010; nach Art II Abs 1 von LGBl Nr 12/2010 (Anl. 1, `LKT12004830`) trat die Novelle
aber erst am Monatsersten nach der Kundmachung in Kraft. Das Gesetzblatt wurde am 10. März 2010 herausgegeben, also gilt sie seit dem
1. April 2010; jede Funktion mit Stichtag antwortet davor mit `none`. Ältere Fassungen sind nicht gelesen. `anzeigepflichtig` nimmt
keinen Stichtag: Es gibt nur den Wortlaut des § 36 Abs 3 wieder.

## Wortlaut

* **§ 34 Abs 1a:** „In Bergsteigerschulen darf auch die entgeltliche Unterweisung in den für die selbständige Durchführung von
  Schluchtentouren erforderlichen Fertigkeiten und Kenntnissen erfolgen. Diesfalls darf auch die Bezeichnung “Schluchtentourenschule”
  alleine oder als Zusatz verwendet werden.“
* **§ 34 Abs 1b:** „In Bergsteigerschulen darf auch die entgeltliche Unterweisung in den für die selbständige Durchführung von
  Bergwanderungen erforderlichen Fertigkeiten und Kenntnissen erfolgen. Diesfalls darf die Bezeichnung „Bergwanderschule“ als Zusatz
  verwendet werden.“
* **§ 34 Abs 2:** „Die Errichtung einer Bergsteigerschule bedarf der Bewilligung der Landesregierung.“
* **§ 36 Abs 1:** „Der Bewilligungsinhaber hat die Bergsteigerschule persönlich zu leiten.“
* **§ 36 Abs 2:** „Eine Vertretung des Bewilligungsinhabers bei der Leitung darf nur dann erfolgen, wenn dieser vorübergehend erkrankt
  oder aus ähnlichen triftigen Gründen vorübergehend an der Leitung verhindert ist und sein Vertreter die Voraussetzungen des § 35
  erfüllt.“
* **§ 36 Abs 3:** „Die Aufnahme, die dauernde oder vorübergehende Einstellung und die Wiederaufnahme der Führung einer
  Bergsteigerschule sowie der Fall einer Vertretung nach Abs. 2 sind der Landesregierung unverzüglich anzuzeigen.“
* **§ 37 Abs 1:** „Der Bewilligungsinhaber ist berechtigt, Berg- und Schiführer – im Falle des § 34 Abs. 1a Schluchtenführer oder im
  Falle des § 34 Abs. 1b Bergwanderführer – als Lehrkräfte an der Bergsteigerschule zu verwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. Dezember 2026: Justiz-Rechtssätze zu ‚Wanderführer‘, ‚Bergwanderführer‘, ‚Bergsteigerschule‘ und
‚Schluchtenführer‘ ohne Treffer. Die Volltextsuche bei VwGH und LVwG nach diesen Wörtern und ‚Bergführergesetz‘ findet
Entscheidungen zu den Gesetzen anderer Länder und zum Sozialversicherungs- und Steuerrecht; in ihren Normenangaben kommt das K-BSFG
nicht vor (nicht alle im Volltext gelesen). Kein Rechtssatz in diesem Modul.

## Befunde

* **„Bergwanderschule“ nur als Zusatz (`bergwanderschule_nie_allein`):** Anders als die „Schluchtentourenschule“ darf die Bezeichnung
  Bergwanderschule nach Abs 1b nicht für sich allein verwendet werden.
* **Berg- und Schiführer in den Kursen der Abs 1a und 1b (`lehrkraft`):** § 37 Abs 1 nennt dort Schluchten- bzw.
  Bergwanderführer; die §§ 20 Abs 1 und 27 Abs 1 behalten ihnen die entgeltliche Unterweisung vor. Annahme: Die Person hat nicht auch
  die andere Genehmigung.
* **Verweisfehler im Gesetzestext:** § 38 Abs 2 verweist auf die „Unterweisung gemäß § 20 Abs. 1a“. LGBl Nr 12/2010 hat die
  §§ 20 bis 27 in §§ 34 bis 41 umbenannt, den Verweis aber nicht geändert; gemeint ist § 34 Abs 1a. Siehe die Fehlerseite
  ‚ktn-berg-schifuehrer-38-verweis-20‘. Ohne Folge für das Modell.

## Nicht modelliert

* § 34 Abs 3 (Ansuchen und Belege), § 35 (persönliche Voraussetzungen) und § 40 (Rücknahme): `KtnBSFG.Befugnis`.
* § 38 (Pflichten, Lehrprogramm, Haftpflichtversicherung) und § 39 (Überwachung, Mängelbehebung in gesetzter Frist): keine
  Rechenregel.
* Ob eine Einrichtung eine Bergsteigerschule im Sinn des § 34 Abs 1 ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 36, 37 des Kärntner Berg- und Schiführergesetzes (Bergsteigerschulen) | `bergwanderschule_nie_allein`, `vertretung_nur_wenn`

namespace AustrianLawLean.KtnBSFG.Schulen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der verwendeten Fassung der §§ 34, 36 und 37. -/
def geltungsbeginn : Datum := ⟨2010, 4, 1⟩

/-- `some antwort` ab dem 1. April 2010, sonst `none`. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-- Was an der Schule unterrichtet wird (§ 34 Abs 1 bis 1b). -/
inductive Kurs where
  /-- Bergtouren (Abs 1: Klettern, Eis, hochalpine Schitouren). -/
  | bergtouren
  /-- Schluchtentouren (Abs 1a). -/
  | schlucht
  /-- Bergwanderungen (Abs 1b). -/
  | wandern
  deriving DecidableEq

/-- Die beiden Zusatzbezeichnungen der Abs 1a und 1b. -/
inductive Bezeichnung where
  /-- „Schluchtentourenschule“. -/
  | schluchtentourenschule
  /-- „Bergwanderschule“. -/
  | bergwanderschule
  deriving DecidableEq

/-- § 34 Abs 1a und 1b: Darf die bewilligte Bergsteigerschule die Bezeichnung führen? `alleinstehend` heißt: nicht als Zusatz zur
Bezeichnung als Bergsteigerschule. Beide setzen voraus, dass der jeweilige Kurs unterrichtet wird. Über andere Bezeichnungen sagt das
Modell nichts. -/
def bezeichnungErlaubt (tag : Datum) (b : Bezeichnung) (angebot : List Kurs) (alleinstehend : Bool) : Option Bool :=
  geltend tag <| match b with
    | .schluchtentourenschule => angebot.contains .schlucht
    | .bergwanderschule => angebot.contains .wandern && !alleinstehend

/-- Beide Bezeichnungen, allein und als Zusatz, mit und ohne Kurs. -/
theorem kbsfg_bezeichnung_beispiele :
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .schluchtentourenschule [.schlucht] true = some true ∧
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .schluchtentourenschule [.bergtouren, .schlucht] false = some true ∧
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .schluchtentourenschule [.bergtouren] false = some false ∧
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.wandern] false = some true ∧
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.wandern] true = some false ∧
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.bergtouren] false = some false ∧
    bezeichnungErlaubt ⟨2010, 3, 31⟩ .bergwanderschule [.wandern] false = none ∧
    bezeichnungErlaubt ⟨2010, 4, 1⟩ .bergwanderschule [.wandern] false = some true := by decide

/-- „Bergwanderschule“ ist allein nie erlaubt, was immer angeboten wird. -/
theorem bergwanderschule_nie_allein (tag : Datum) (angebot : List Kurs) :
    bezeichnungErlaubt tag .bergwanderschule angebot true ≠ some true := by
  unfold bezeichnungErlaubt geltend
  split <;> simp

example : bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.wandern, .schlucht] true ≠ some true :=
  bergwanderschule_nie_allein _ _

/-- § 36 Abs 2: die Umstände einer Vertretung bei der Leitung. -/
structure Vertretungslage where
  /-- Der Inhaber ist vorübergehend erkrankt. -/
  voruebergehendErkrankt : Bool
  /-- Ein ähnlicher triftiger Grund verhindert ihn vorübergehend (Wertung). -/
  aehnlicherGrund : Wertung
  /-- Der Vertreter erfüllt die Voraussetzungen des § 35. -/
  vertreterErfuellt35 : Wertung
  /-- § 40 Abs 2: Der Inhaber hat die körperliche und gesundheitliche Eignung verloren. -/
  eignungVerloren : Bool

/-- § 36 Abs 2 („darf nur dann erfolgen, wenn“): Ist die Vertretung nach dieser Bedingung **nicht ausgeschlossen**? `nein`: sie ist
unzulässig; `ja`: die genannten Bedingungen sind erfüllt. Hat der Inhaber die Eignung verloren, kann die Landesregierung nach § 40
Abs 2 bei geeignetem Vertreter von der Rücknahme absehen; ob dann vertreten werden darf, ist `offen`. -/
def vertretung (tag : Datum) (l : Vertretungslage) : Option Wertung :=
  geltend tag <|
    let verhindert := Wertung.oder (Wertung.ofBool l.voruebergehendErkrankt) l.aehnlicherGrund
    let grund := if l.eignungVerloren then Wertung.oder verhindert .offen else verhindert
    Wertung.und grund l.vertreterErfuellt35

/-- Krankheit, anderer Grund, Vertreter ohne Voraussetzungen. -/
theorem kbsfg_vertretung_beispiele :
    vertretung ⟨2026, 6, 1⟩ ⟨true, .nein, .ja, false⟩ = some .ja ∧
    vertretung ⟨2026, 6, 1⟩ ⟨false, .ja, .ja, false⟩ = some .ja ∧
    vertretung ⟨2026, 6, 1⟩ ⟨false, .nein, .ja, false⟩ = some .nein ∧
    vertretung ⟨2026, 6, 1⟩ ⟨true, .nein, .nein, false⟩ = some .nein ∧
    vertretung ⟨2026, 6, 1⟩ ⟨false, .offen, .ja, false⟩ = some .offen ∧
    vertretung ⟨2026, 6, 1⟩ ⟨false, .nein, .ja, true⟩ = some .offen ∧
    vertretung ⟨2026, 6, 1⟩ ⟨false, .nein, .nein, true⟩ = some .nein := by decide

/-- Ohne die Voraussetzungen des § 35 beim Vertreter ist die Vertretung unzulässig, aus welchem Grund der Inhaber auch fehlt. -/
theorem vertretung_nur_wenn (tag : Datum) (h : Datum.le geltungsbeginn tag = true) (l : Vertretungslage)
    (hn : l.vertreterErfuellt35 = .nein) : vertretung tag l = some .nein := by
  have hu : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  simp [vertretung, geltend, h, hn, hu]

example : vertretung ⟨2026, 6, 1⟩ ⟨true, .ja, .nein, false⟩ = some .nein := vertretung_nur_wenn _ (by decide) _ rfl

/-- § 36 Abs 3: die Vorgänge an der Schule. -/
inductive Vorgang where
  /-- Aufnahme der Führung. -/
  | aufnahme
  /-- Dauernde Einstellung. -/
  | dauerndeEinstellung
  /-- Vorübergehende Einstellung. -/
  | voruebergehendeEinstellung
  /-- Wiederaufnahme. -/
  | wiederaufnahme
  /-- Vertretung nach Abs 2. -/
  | vertretungsfall
  /-- Verlegung innerhalb der Schule, neue Lehrkraft u. a. (in Abs 3 nicht genannt). -/
  | sonstiges

/-- § 36 Abs 3: Ist der Vorgang der Landesregierung unverzüglich anzuzeigen? Bei Vorgängen, die Abs 3 nicht nennt, sagt dieser Absatz
nichts (`none`). -/
def anzeigepflichtig : Vorgang → Option Bool
  | .aufnahme | .dauerndeEinstellung | .voruebergehendeEinstellung | .wiederaufnahme | .vertretungsfall => some true
  | .sonstiges => none

/-- Die fünf genannten Vorgänge und ein nicht genannter. -/
theorem kbsfg_anzeige_beispiele :
    anzeigepflichtig .aufnahme = some true ∧ anzeigepflichtig .dauerndeEinstellung = some true ∧
    anzeigepflichtig .voruebergehendeEinstellung = some true ∧ anzeigepflichtig .wiederaufnahme = some true ∧
    anzeigepflichtig .vertretungsfall = some true ∧ anzeigepflichtig .sonstiges = none := by decide

/-- Eine Person, die als Lehrkraft oder Hilfslehrkraft eingesetzt werden soll. -/
inductive Person where
  /-- Berg- und Schiführer. -/
  | bergfuehrer
  /-- Schluchtenführer. -/
  | schluchtenfuehrer
  /-- Bergwanderführer. -/
  | wanderfuehrer
  /-- In Ausbildung zum Berg- und Schiführer. -/
  | bergfuehrerAnwaerter
  /-- In Ausbildung zum Schluchtenführer. -/
  | schluchtenfuehrerAnwaerter
  /-- In Ausbildung zum Bergwanderführer. -/
  | wanderfuehrerAnwaerter
  deriving DecidableEq

/-- § 37 Abs 1 mit §§ 1 Abs 1, 20 Abs 1 und 27 Abs 1: Darf die Person als Lehrkraft in diesem Kurs verwendet werden? `some .ja`:
ausdrücklich genannt; `some .nein`: die entgeltliche Unterweisung ist den Berg- und Schiführern (Bergtouren), Schluchtenführern bzw.
Bergwanderführern vorbehalten, der Führer einer anderen Sparte ist es nicht schon als solcher; `none`: Die Person in Ausbildung nennt
Abs 1 nicht (siehe `hilfslehrkraft`). -/
def lehrkraft (tag : Datum) (k : Kurs) (p : Person) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    match k, p with
    | .bergtouren, .bergfuehrer => some .ja
    | .schlucht, .schluchtenfuehrer => some .ja
    | .wandern, .wanderfuehrer => some .ja
    | .schlucht, .bergfuehrer => some .nein
    | .wandern, .bergfuehrer => some .nein
    | .schlucht, .wanderfuehrer => some .nein
    | .wandern, .schluchtenfuehrer => some .nein
    | .bergtouren, .wanderfuehrer => some .nein
    | .bergtouren, .schluchtenfuehrer => some .nein
    | _, _ => none
  else none

/-- § 37 Abs 2: Darf die Person die Lehrkräfte als Hilfslehrkraft unterstützen? Anwärter der allgemeinen Ausbildung in jedem Kurs, die
der Schluchten- und Bergwanderführer im jeweiligen Kurs; sonst `none`. -/
def hilfslehrkraft (tag : Datum) (k : Kurs) (p : Person) : Option Bool :=
  if Datum.le geltungsbeginn tag then
    match k, p with
    | _, .bergfuehrerAnwaerter => some true
    | .schlucht, .schluchtenfuehrerAnwaerter => some true
    | .wandern, .wanderfuehrerAnwaerter => some true
    | _, _ => none
  else none

/-- Die ganze Tabelle der Lehrkräfte aus den Führern, samt erstem Tag der Fassung. -/
theorem kbsfg_lehrkraft_tabelle :
    [lehrkraft geltungsbeginn .bergtouren .bergfuehrer, lehrkraft geltungsbeginn .bergtouren .schluchtenfuehrer,
      lehrkraft geltungsbeginn .bergtouren .wanderfuehrer, lehrkraft geltungsbeginn .schlucht .bergfuehrer,
      lehrkraft geltungsbeginn .schlucht .schluchtenfuehrer, lehrkraft geltungsbeginn .schlucht .wanderfuehrer,
      lehrkraft geltungsbeginn .wandern .bergfuehrer, lehrkraft geltungsbeginn .wandern .schluchtenfuehrer,
      lehrkraft geltungsbeginn .wandern .wanderfuehrer] =
      [some .ja, some .nein, some .nein, some .nein, some .ja, some .nein, some .nein, some .nein, some .ja] := by decide

/-- Lehrkräfte und Hilfslehrkräfte, je alle Ausgänge. -/
theorem lehrkraft_beispiele :
    lehrkraft ⟨2026, 6, 1⟩ .wandern .wanderfuehrer = some .ja ∧
    lehrkraft ⟨2026, 6, 1⟩ .schlucht .bergfuehrer = some .nein ∧
    lehrkraft ⟨2026, 6, 1⟩ .bergtouren .wanderfuehrer = some .nein ∧
    lehrkraft ⟨2026, 6, 1⟩ .bergtouren .schluchtenfuehrer = some .nein ∧
    lehrkraft ⟨2026, 6, 1⟩ .bergtouren .bergfuehrerAnwaerter = none ∧
    lehrkraft ⟨2009, 6, 1⟩ .bergtouren .bergfuehrer = none ∧
    hilfslehrkraft ⟨2026, 6, 1⟩ .wandern .wanderfuehrerAnwaerter = some true ∧
    hilfslehrkraft ⟨2026, 6, 1⟩ .schlucht .bergfuehrerAnwaerter = some true ∧
    hilfslehrkraft ⟨2026, 6, 1⟩ .bergtouren .wanderfuehrerAnwaerter = none := by decide

end AustrianLawLean.KtnBSFG.Schulen
