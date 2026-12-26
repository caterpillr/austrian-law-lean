import AustrianLawLean.LandesVergabe.Gebuehren
import AustrianLawLean.VbgVergNG.Nachpruefung

/-!
# Vorarlberger Vergabenachprüfungsgesetz: Gebühr, halber Gebührenersatz, Mutwillensstrafe (§§ 22 bis 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000369, Gesamtfassung vom 25. Dezember 2026. Dokumentnummern: § 22
`LVB40036016`, § 23 `LVB40036017`, § 24 `LVB40005103`; Übergang § 25 Abs 10 und 11.

**§ 23 Abs 1 und 3 Vergabenachprüfungsgesetz** (Auszug): „Nachprüfungsanträge und Anträge auf Erlassung einer einstweiligen
Verfügung unterliegen einer Gebühr.“ „Die Gebühr für einen Antrag darf nicht mehr als 3.800 Euro betragen.“ Keiner Gebühr
unterliegen Anträge auf Verfahrenshilfe, auf Überführung, auf Erstreckung einer einstweiligen Verfügung und auf
Unwirksamerklärung.

**§ 4 Abs 1 Vergabenachprüfungsgesetz**: „Die Nachprüfungsverfahren beim Landesverwaltungsgericht sind Nichtigerklärungsverfahren
(Abs. 2) oder Feststellungsverfahren (Abs. 3).“ (`LVB40036005`)

**§ 23 Abs 4 Vergabenachprüfungsgesetz**: „Die Landesregierung kann vorsehen, dass sich die Gebührensätze jeweils zu Beginn
eines Kalenderjahres in dem Ausmaß ändern, in dem sich der durchschnittliche österreichische Verbraucherpreisindex des
zweitvorangegangenen Jahres im Verhältnis zum Jahr 2004 geändert hat.“

**§ 24 Vergabenachprüfungsgesetz** (Auszug): Abs 1 die Hälfte der Gebühr erstattet das Gericht, „wenn der Antrag vor der
Entscheidung des Landesverwaltungsgerichtes zurückgezogen wird“; Abs 2 „Der Auftraggeber hat die Hälfte der Gebühr dem
Antragsteller zu ersetzen, wenn er den Antragsteller klaglos stellt.“; Abs 3 die Hälfte für die einstweilige Verfügung, „wenn das
Landesverwaltungsgericht die einstweilige Verfügung erlassen hat, der Antragsteller im Nachprüfungsverfahren auch nur
teilweise obsiegt und das Landesverwaltungsgericht nicht festgestellt hat, dass der Antragsteller auch bei rechtmäßigem
Verhalten keine echte Chance auf Erteilung des Zuschlags gehabt hätte“; Abs 4 ebenso für den Nachprüfungsantrag.

**§ 22 Vergabenachprüfungsgesetz**: „ein Prozent des geschätzten Auftragswertes. Keinesfalls darf sie 20.000 Euro bzw. bei
Konzessionsvergabeverfahren 40.000 Euro überschreiten.“

## Geltungsbeginn

Modelliert ist die Fassung für Verfahren, die ab dem 21. August 2018 eingeleitet wurden (`VbgVergNG.Nachpruefung.inkraft`;
§ 25 Abs 11).

## Lesarten

* Das Gesetz ersetzt nur die Hälfte der Gebühr, anders als die Gesetze in Kärnten, Salzburg, dem Burgenland und der
  Steiermark, die die ganze Gebühr ersetzen. Auch beim Bund gilt die ganze Gebühr (§ 341 Abs 1 BVergG
  2018: Ersatz der entrichteten Gebühren, ohne Halbierung).
* Abs 2 (Klaglosstellung) nennt „die Gebühr“ ohne Antragsart. Für die Gebühr der einstweiligen Verfügung ist daher bei
  Klaglosstellung offen, ob sie ohne die Voraussetzungen des Abs 3 halb zu ersetzen ist.
* **Zurückziehung nach Klaglosstellung** (`vbg_rueckzug_nach_klaglosstellung`): Abs 1 (Hälfte vom Gericht) und Abs 2 (Hälfte
  vom Auftraggeber) knüpfen an verschiedene Umstände; nach dem Wortlaut können beide zugleich zutreffen, zusammen also die
  ganze Gebühr.
* **Indexanpassung und Höchstbetrag:** Ob eine nach Abs 4 angepasste Gebühr 3.800 Euro übersteigen darf, sagt das Gesetz
  nicht (`vbg_hoechstbetrag_indexiert_offen`).
* Die Gebührensätze sind ganze Euro; die Hälfte wird in Cent gerechnet.
* Die Übertragung der Salzburger Rechtsprechung zur Klaglosstellung (Ursächlichkeit und Notwendigkeit) ist eine **Analogie**:
  Ohne feststehende Voraussetzungen ist der Ersatz bei Klaglosstellung ‚offen‘.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergNG Vlbg §23‘ und ‚§24‘): keine Treffer.

EuGH 14. Juli 2022, C-274/21 und C-275/21 (EPIC Financial Consulting), Spruchpunkt 6: Art. 47 der Charta steht einer Regelung
entgegen, nach der bei einem Verfahren ohne vorherige Bekanntmachung »Pauschalgebühren in nicht absehbarer Höhe zu entrichten«
sind. Spruchpunkt 5 betrifft Ermittlungen zur Gebühr vor der Entscheidung über den Eilantrag. Die Vergabegebührenverordnung
2018 (§ 2) staffelt nach Art des Verfahrens und des Auftrags; eine Ersatzregel wie § 340 Abs 6 BVergG 2018 für unbekannte
Angaben haben wir darin nicht gefunden. Ob die Höhe bei einem Verfahren ohne Bekanntmachung vorhersehbar ist, ist damit
zweifelhaft; entschieden haben wir das nicht.

## Befunde

* **Nur die Hälfte (`vbg_ersatz_nur_haelfte`):** Der Auftraggeber ersetzt in Vorarlberg nie mehr als die halbe Gebühr.
* **Keine Chance auf den Zuschlag:** Stellt das Gericht fest, dass auch rechtmäßiges Verhalten dem Antragsteller keine echte
  Chance auf den Zuschlag gebracht hätte, gibt es auch bei teilweisem Obsiegen keinen Ersatz (`keine_chance_kein_ersatz`).

## Nicht modelliert

* Die Folge einer nicht entrichteten Gebühr für den Antrag (Zulässigkeit, Verbesserungsauftrag).
* Eine bewilligte Verfahrenshilfe (für Feststellungsanträge; § 8a VwGVG): ob sie von der Pauschalgebühr befreit, ist nicht modelliert;
  alle Beträge gelten ohne Verfahrenshilfe.
* § 23 Abs 2 (einmal je Gemeinschaft), Abs 3 Satz 3 (Staffelung der Sätze durch Verordnung), § 24 Abs 5 (Zuständigkeit).
* Ob der Mutwille vorliegt (§ 35 AVG).
-/

-- Modultabelle: §§ 22 bis 24 Vergabenachprüfungsgesetz (Vorarlberg): Höchstgebühr 3.800 Euro, halbe Erstattung und halber Ersatz, Mutwillensstrafe | `vbg_ersatz_nur_haelfte`, `keine_chance_kein_ersatz`

namespace AustrianLawLean.VbgVergNG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren
open AustrianLawLean.LandesVergabe.Nachpruefung (abInkraft)

/-- § 23 Abs 1. Nachprüfungsverfahren sind nach § 4 Abs 1 Nichtigerklärungs- und Feststellungsverfahren; der Feststellungsantrag
ist daher ein Nachprüfungsantrag. -/
def gebuehrenpflichtig : Antragsart → Option Bool
  | .nachpruefung | .einstweiligeVerfuegung | .feststellung => some true
  | .verfahrenshilfe | .ueberfuehrung | .erstreckung | .unwirksamerklaerung => some false

/-- § 23 Abs 3 Satz 2 und Abs 4: Hält ein Gebührensatz von `satz` Euro den Höchstbetrag von 3.800 Euro ein? `indexiert`: Der Satz
ist nach Abs 4 an den Verbraucherpreisindex angepasst; dann ist ein höherer Satz offen. Ob der Satz auch nach Abs 3 Satz 3
sachlich abgestuft ist, prüft die Funktion nicht. `none` vor dem Geltungsbeginn. -/
def haeltHoechstbetrag (eingeleitet : Datum) (satz : Nat) (indexiert : Bool) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (if satz ≤ 3800 then .ja else if indexiert then .offen else .nein)

/-- Die Hälfte eines Satzes in Euro, in Cent. -/
def haelfte (satz : Nat) : Nat := satz * 50

/-- § 24 Abs 1: Rückerstattung durch das Gericht bei Zurückziehung vor der Entscheidung. -/
def rueckerstattung (eingeleitet : Datum) (vorEntscheidungZurueckgezogen : Bool) (satz : Nat) : Option Nat :=
  abInkraft Nachpruefung.inkraft eingeleitet (if vorEntscheidungZurueckgezogen then haelfte satz else 0)

/-- Die Lage beim Ersatz nach § 24 Abs 2 bis 4. -/
structure Lage where
  /-- Der Auftraggeber hat den Antragsteller klaglos gestellt. -/
  klaglos : Bool
  /-- Der Antragsteller obsiegt im Nachprüfungsverfahren, wenn auch nur teilweise. -/
  obsiegt : Bool
  /-- Das Gericht hat festgestellt, dass keine echte Chance auf den Zuschlag bestanden hätte. -/
  keineChanceFestgestellt : Bool
  /-- ursächlich und zur zweckentsprechenden Rechtsverfolgung notwendig (**Analogie** zu VwGH Ro 2021/04/0036), je für sich -/
  ursaechlich : Wertung.Wertung := .offen
  notwendig : Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- § 24 Abs 2 und 4: Besteht Anspruch auf die Hälfte (`haelfte`) der Gebühr des Nachprüfungs- oder Feststellungsantrags? -/
def ersatzWertung (l : Lage) : Wertung.Wertung :=
  if l.obsiegt && !l.keineChanceFestgestellt then .ja
  else if l.klaglos then notwendigkeit false (Wertung.Wertung.und l.ursaechlich l.notwendig)
  else .nein

/-- `ersatzWertung` für Verfahren ab dem Geltungsbeginn. -/
def ersatz (eingeleitet : Datum) (l : Lage) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzWertung l)

/-- § 24 Abs 2 und 4: was der Auftraggeber für den Hauptantrag ersetzt, in Cent. `none` vor dem Geltungsbeginn, `some none`:
offen. -/
def ersatzCent (eingeleitet : Datum) (l : Lage) (satz : Nat) : Option (Option Nat) :=
  abInkraft Nachpruefung.inkraft eingeleitet
    (match ersatzWertung l with
     | .ja => some (haelfte satz)
     | .nein => some 0
     | .offen => none)

/-- § 24 Abs 3 (und Abs 2): Ersatz der Hälfte der Gebühr des Antrags auf einstweilige Verfügung. Bei Klaglosstellung ohne die
Voraussetzungen des Abs 3 offen. -/
def ersatzEVWertung (l : Lage) (erlassen : Bool) : Wertung.Wertung :=
  if erlassen && l.obsiegt && !l.keineChanceFestgestellt then .ja
  else if l.klaglos then .offen else .nein

/-- `ersatzEVWertung` für Verfahren ab dem Geltungsbeginn. -/
def ersatzEV (eingeleitet : Datum) (l : Lage) (erlassen : Bool) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzEVWertung l erlassen)

/-- § 22: Höchstgrenze der Mutwillensstrafe in Cent. -/
def mutwillenHoechst (eingeleitet : Datum) (konzession : Bool) (auftragswertCent : Nat) : Option Nat :=
  abInkraft Nachpruefung.inkraft eingeleitet
    (mutwillenHoechstCent auftragswertCent (if konzession then 4000000 else 2000000))

/-- Der Auftraggeber ersetzt für den Hauptantrag in keiner Lage mehr als die halbe Gebühr (wo der Ersatz offen ist, gibt es keinen Betrag). -/
theorem vbg_ersatz_nur_haelfte (t : Datum) (l : Lage) (satz c : Nat) (h : ersatzCent t l satz = some (some c)) :
    c * 2 ≤ satz * 100 := by
  unfold ersatzCent abInkraft haelfte at h
  split at h
  · split at h <;> simp at h <;> omega
  · simp at h

/-- Klaglos gestellt und zurückgezogen: die Hälfte vom Gericht und, bei feststehenden Voraussetzungen, die Hälfte vom
Auftraggeber. -/
theorem vbg_rueckzug_nach_klaglosstellung :
    rueckerstattung ⟨2026, 1, 5⟩ true 3800 = some 190000 ∧
    ersatzCent ⟨2026, 1, 5⟩ ⟨true, false, false, .ja, .ja⟩ 3800 = some (some 190000) ∧
    ersatzCent ⟨2026, 1, 5⟩ ⟨true, false, false, .offen, .offen⟩ 3800 = some none ∧
    ersatzCent ⟨2026, 1, 5⟩ ⟨false, true, false, .offen, .offen⟩ 3800 = some (some 190000) ∧
    ersatzCent ⟨2026, 1, 5⟩ ⟨false, false, false, .offen, .offen⟩ 3800 = some (some 0) ∧
    ersatzCent ⟨2018, 8, 20⟩ ⟨false, true, false, .offen, .offen⟩ 3800 = none := by decide +kernel

/-- Ohne Klaglosstellung gibt es bei festgestellter Chancenlosigkeit nichts, auch nicht für die einstweilige Verfügung. -/
theorem keine_chance_kein_ersatz (l : Lage) (h : l.keineChanceFestgestellt = true) (k : l.klaglos = false) (erlassen : Bool) :
    ersatzWertung l = .nein ∧ ersatzEVWertung l erlassen = .nein := by
  simp [ersatzWertung, ersatzEVWertung, h, k]

/-- Ein indexierter Satz über 3.800 Euro ist offen, ein nicht angepasster unzulässig; 3.800 Euro selbst sind zulässig. -/
theorem vbg_hoechstbetrag_indexiert_offen :
    haeltHoechstbetrag ⟨2026, 1, 5⟩ 3800 false = some .ja ∧ haeltHoechstbetrag ⟨2026, 1, 5⟩ 3801 false = some .nein ∧
    haeltHoechstbetrag ⟨2026, 1, 5⟩ 3801 true = some .offen ∧ haeltHoechstbetrag ⟨2018, 8, 20⟩ 3800 false = none := by
  decide +kernel

example :
    ersatz ⟨2026, 1, 5⟩ ⟨false, false, false, .offen, .offen⟩ = some .nein ∧
    ersatz ⟨2026, 1, 5⟩ ⟨true, false, false, .ja, .ja⟩ = some .ja ∧
    ersatz ⟨2026, 1, 5⟩ ⟨true, false, false, .offen, .offen⟩ = some .offen ∧
    ersatz ⟨2026, 1, 5⟩ ⟨true, false, false, .ja, .nein⟩ = some .offen ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨false, true, false, .offen, .offen⟩ true = some .ja ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨false, true, false, .offen, .offen⟩ false = some .nein ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨true, false, false, .offen, .offen⟩ false = some .offen ∧
    rueckerstattung ⟨2026, 1, 5⟩ true 3000 = some 150000 ∧ rueckerstattung ⟨2026, 1, 5⟩ false 3000 = some 0 ∧
    ersatz ⟨2018, 8, 20⟩ ⟨false, true, false, .offen, .offen⟩ = none ∧
    ersatz ⟨2018, 8, 21⟩ ⟨false, true, false, .offen, .offen⟩ = some .ja ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ false 1000000000 = some 2000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ true 1000000000 = some 4000000 ∧
    gebuehrenpflichtig .unwirksamerklaerung = some false ∧ gebuehrenpflichtig .feststellung = some true := by decide +kernel

end AustrianLawLean.VbgVergNG.Gebuehren
