import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ASVG: Auskunft und Einsicht (§§ 42 bis 43a ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 42 (`NOR40272321`),
§ 42a (`NOR40211038`), § 42b (`NOR40211039`), § 42c (`NOR40279630`), § 43 (`NOR40174073`), § 43a (`NOR40232072`).

Zitate:
* **§ 42 Abs 1 Schlussteil ASVG:** „längstens binnen 14 Tagen wahrheitsgemäß Auskunft über alle für das Versicherungsverhältnis
  maßgebenden Umstände zu erteilen.“ und „während der Betriebszeit Einsicht in alle Geschäftsbücher und Belege sowie sonstigen
  Aufzeichnungen zu gewähren, die für das Versicherungsverhältnis von Bedeutung sind“.
* **§ 42 Abs 3 Satz 2:** „Der Versicherungsträger kann insbesondere die Höhe von Trinkgeldern, wenn solche in gleichartigen oder
  ähnlichen Betrieben üblich sind, bis zur Höhe eines nach § 44 Abs. 3 festgesetzten Maximalbetrages anhand von Schätzwerten
  ermitteln.“
* **§ 42c Abs 3 Satz 1:** „so kann der Versicherungsträger dem Dienstgeber eine Prüfungsabgabe“ vorschreiben (Fassung ab
  30. 7. 2026).
* **§ 43 Abs 1:** „längstens binnen 14 Tagen wahrheitsgemäß Auskunft zu erteilen.“
* **§ 43 Abs 4:** „binnen sechs Wochen nach schriftlicher Aufforderung persönlich beim Krankenversicherungsträger zu
  erscheinen.“
* **§ 43a Abs 1 Satz 2:** „tunlichst innerhalb der in § 42 Abs. 1 genannten Frist“.

## Rechtsprechung

* VwGH 15. 4. 2025, Ra 2024/08/0059 (`ECLI:AT:VWGH:2025:RA2024080059.L03`, Stammrechtssatz): Eine Schätzung setzt voraus, dass
  feststeht, dass eine konkrete Person tätig war, und die Daten zu ihr unvollständig sind oder fehlen. Beschäftigungsverhältnisse
  unbekannter Personen dürfen nicht durch die Schätzung ersetzt werden (`schaetzungZulaessig`).

Abgefragt am 28. 12. 2026: `ASVG §42`, VwGH, 56 Treffer, zehn angezeigt, eine ausgewertet.

## Spannungen

**Wortlaut:**
* § 43a Abs 1 Satz 2 nennt die 14 Tage nur ‚tunlichst‘; das ist keine Ausschlussfrist.
* § 42 Abs 2 Satz 2 ist eine Kann-Regel; daraus folgt keine Pflicht, Auslagen aufzuerlegen.

## Nicht modelliert

Die Befugnisse bei Verdacht auf Sozialbetrug (§ 42 Abs 1a), die Behördenhilfe (Abs 2 und 4), knappschaftliche Betriebe (§ 42a),
die Risikoanalyse und Datenflüsse (§ 42b), die Auskunft Dritter (§ 42c Abs 1 und 2) und die Höhe der Prüfungsabgabe.

## Stellen

@nicht-modelliert p42/abs1/satz1: Einleitung der Aufzählung, in `auskunftspflichtig` verarbeitet
@nicht-modelliert p42/abs1/s1/satz3: Ermächtigung der Träger, Dienstgebern Auskunft zu geben
@nicht-modelliert p42/abs1a/satz1: Befugnisse bei begründetem Verdacht, keine Rechenregel
@nicht-modelliert p42/abs1a/z1/satz1: Befugnis der Bediensteten
@nicht-modelliert p42/abs1a/z1/lita: Betretungsbefugnis bei Verdacht
@nicht-modelliert p42/abs1a/z1/litb: Auskunftsbefugnis bei Verdacht
@nicht-modelliert p42/abs1a/z2: Ausweispflicht bei Verdacht, keine Frist
@nicht-modelliert p42/abs1a/z3: Auskunftspflicht bei Verdacht, keine Frist
@nicht-modelliert p42/abs1a/s1: Organisationspflicht bei Abwesenheit
@nicht-modelliert p42/abs2/satz1: Zwang durch die Bezirksverwaltungsbehörde, Ermessen
@nicht-modelliert p42/abs2/satz2: Ermessen bei Auslagen
@nicht-modelliert p42/abs2/satz3: Eintreibung wie Beiträge, Verweis
@nicht-modelliert p42/abs4: Verständigung anderer Behörden, Datenfluss
@nicht-modelliert p42a/t1/satz1: Sonderauskunft knappschaftlicher Betriebe
@nicht-modelliert p42a/t1/satz2: entsprechende Geltung des § 42
@nicht-modelliert p42b/abs1/satz1: Risikoanalyse, Behördenorganisation
@nicht-modelliert p42b/abs1/satz2: Behördenorganisation
@nicht-modelliert p42b/abs1/z1: Prüfungsgesichtspunkte
@nicht-modelliert p42b/abs1/z2: Prüfungsgesichtspunkte
@nicht-modelliert p42b/abs2/satz1: Datenfluss zwischen Trägern und Behörden
@nicht-modelliert p42b/abs2/satz2: Datenschutzpflicht ohne Frist
@nicht-modelliert p42b/abs3/satz1: Datenübermittlung der Abgabenbehörden
@nicht-modelliert p42b/abs3/satz2: Verordnungsermächtigung
@nicht-modelliert p42b/abs4/satz1: Datenschutzrechtliche Rollen
@nicht-modelliert p42b/abs4/satz2: Datenschutzrechtliche Rollen
@nicht-modelliert p42b/abs4/satz3: Datenbankgestaltung
@nicht-modelliert p42b/abs5/satz1: Verordnungsermächtigung
@nicht-modelliert p42b/abs5/satz2: Organisation des Dachverbands
@nicht-modelliert p42c/abs1: Auskunft Dritter auf Verlangen, Voraussetzungen als Wertung nicht gerechnet
@nicht-modelliert p42c/abs2/satz1: Inhaltliche Pflicht der Auskunft Dritter
@nicht-modelliert p42c/abs2/satz2: Vorlagepflicht Dritter
@nicht-modelliert p42c/abs3/satz2: Begriff der Beiträge
@nicht-modelliert p42c/abs4/satz1: Verfahrensrecht der Einhebung
@nicht-modelliert p42c/abs4/satz2: Widmung der Abgabe
@nicht-modelliert p43/abs2/satz2: Verweis auf die Strafbestimmungen §§ 111 bis 113
@nicht-modelliert p43a/abs2: Auskunft an die Landwirtschaftskammer, Datenfluss zwischen Stellen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 43a ASVG, VwGH Ra 2024/08/0059 | `asvg_auskunft42_fristen`, `asvg_schaetzung42`

namespace AustrianLawLean.ASVG.Auskunft42

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Ist tag bis `ende` (samt Verschiebung an freien Tagen)? -/
def bisEnde (ende tag : Datum) : Wertung := inFrist (argKalender .offen) ende tag

/-- § 42 Abs 1 Z 1 bis 4: Wer auf Anfrage Auskunft geben muss: Dienstgeber, wer Bezüge leistet oder geleistet hat (auch an
    Personen, die nicht Dienstnehmer waren), sonstige Meldepflichtige und Bevollmächtigte.
    @key p42/abs1/z1, p42/abs1/z2, p42/abs1/z3, p42/abs1/z4 -/
def auskunftspflichtig (dienstgeber leistetBezuege sonstMeldepflichtig bevollmaechtigt : Bool) : Bool :=
  dienstgeber || leistetBezuege || sonstMeldepflichtig || bevollmaechtigt

/-- § 42 Abs 1 und § 43 Abs 1: Auskunft längstens binnen 14 Tagen ab der Anfrage.
    @key p42/abs1/s1/satz1, p43/abs1 -/
def auskunftRechtzeitig (anfrage tag : Datum) : Wertung := bisEnde (anfrage.plusTage 14) tag

/-- § 42 Abs 1 Schlussteil Satz 2: Einsicht ist während der Betriebszeit in bedeutsame Unterlagen zu gewähren. Außerhalb oder
    für Unbedeutendes sagt der Satz nichts.
    @key p42/abs1/s1/satz2 -/
def einsichtGeschuldet (inBetriebszeit bedeutsam : Bool) : Wertung := if inBetriebszeit && bedeutsam then .ja else .offen

/-- § 42 Abs 3 Satz 1 mit Ra 2024/08/0059: Schätzung nur, wenn eine konkrete Person feststeht und die Unterlagen für sie nicht
    reichen.
    @key p42/abs3/satz1 -/
def schaetzungZulaessig (konkretePersonFeststeht unterlagenReichen : Bool) : Bool :=
  konkretePersonFeststeht && !unterlagenReichen

/-- § 42 Abs 3 Satz 2: Ist Trinkgeld in gleichartigen Betrieben üblich, darf geschätzt werden, höchstens bis zum
    Maximalbetrag nach § 44 Abs 3 (in Cent). Sonst gibt dieser Satz keine Schätzung (keine Angabe).
    @key p42/abs3/satz2 -/
def trinkgeldSchaetzung (ueblich : Bool) (maximum schaetzwert : Nat) : Option Nat :=
  if ueblich then some (min schaetzwert maximum) else none

/-- § 42c Abs 3 Satz 1: Prüfungsabgabe, wenn die Unterlagen nicht reichen und der Träger wegen unbekannter Identität auch
    nicht nach § 42 Abs 3 schätzen kann. Kann-Regel; vor dem 30. 7. 2026 ist die frühere Fassung nicht gerechnet.
    @key p42c/abs3/satz1 -/
def pruefungsabgabeMoeglich (stichtag : Datum) (unterlagenReichen identitaetUnbekannt schaetzbar : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2026, 7, 30⟩ then .offen
  else if !unterlagenReichen && identitaetUnbekannt && !schaetzbar then .ja else .nein

/-- § 43 Abs 2 bis 4: Pflichten der Versicherten ohne eigene Frist. -/
inductive Pflichtauskunft where
  /-- Abs 2: freie Dienstnehmer über eine ausschließende Pflichtversicherung. -/
  | andereVersicherung
  /-- Abs 3: Umstände für den Zusatzbeitrag für Angehörige. -/
  | angehoerigenZusatzbeitrag
  deriving DecidableEq, Repr

/-- Wem die Auskunft zu geben ist (@key p43/abs2/satz1, p43/abs3).
    @key p43/abs2/satz1, p43/abs3 -/
def auskunftAn : Pflichtauskunft → String
  | .andereVersicherung => "Dienstgeber"
  | .angehoerigenZusatzbeitrag => "Krankenversicherungsträger"

/-- § 43 Abs 4: persönliches Erscheinen binnen sechs Wochen nach schriftlicher Aufforderung.
    @key p43/abs4 -/
def erscheinenRechtzeitig (aufforderung tag : Datum) : Wertung := bisEnde (aufforderung.plusTage 42) tag

/-- § 43a Abs 1: Auskunft des Krankenversicherungsträgers an Beteiligte, schriftlich; 14 Tage nur ‚tunlichst‘, daher ist
    danach nichts verwirkt.
    @key p43a/abs1/satz1, p43a/abs1/satz2 -/
def traegerAuskunftFristverletzung (anfrage tag : Datum) : Wertung :=
  if bisEnde (anfrage.plusTage 14) tag = .ja then .nein else .offen

/-- Fristen nach 14 Tagen und sechs Wochen, beidseitig; der 16. März 2026 ist ein Montag. -/
theorem asvg_auskunft42_fristen :
    auskunftRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ auskunftRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    erscheinenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧ erscheinenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein ∧
    traegerAuskunftFristverletzung ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .nein ∧
    traegerAuskunftFristverletzung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .offen := by decide +kernel

/-- Schätzung nur mit konkreter Person und Lücke; Trinkgeld höchstens bis zum Maximalbetrag. -/
theorem asvg_schaetzung42 :
    schaetzungZulaessig true false = true ∧ schaetzungZulaessig false false = false ∧
    schaetzungZulaessig true true = false ∧ trinkgeldSchaetzung true 100 70 = some 70 ∧
    trinkgeldSchaetzung true 100 130 = some 100 ∧ trinkgeldSchaetzung false 100 70 = none := by decide

/-- Kreis der Auskunftspflichtigen, Einsicht, Empfänger und Prüfungsabgabe am Stichtag. -/
theorem asvg_auskunft42_weitere :
    auskunftspflichtig false true false false = true ∧ auskunftspflichtig false false false false = false ∧
    auskunftspflichtig true false false false = true ∧ auskunftspflichtig false false true false = true ∧
    auskunftspflichtig false false false true = true ∧
    einsichtGeschuldet true true = .ja ∧ einsichtGeschuldet false true = .offen ∧ einsichtGeschuldet true false = .offen ∧
    auskunftAn .andereVersicherung = "Dienstgeber" ∧ auskunftAn .angehoerigenZusatzbeitrag = "Krankenversicherungsträger" ∧
    pruefungsabgabeMoeglich ⟨2026, 7, 29⟩ false true false = .offen ∧
    pruefungsabgabeMoeglich ⟨2026, 7, 30⟩ false true false = .ja ∧
    pruefungsabgabeMoeglich ⟨2026, 7, 30⟩ true true false = .nein ∧
    pruefungsabgabeMoeglich ⟨2026, 7, 30⟩ false false false = .nein ∧
    pruefungsabgabeMoeglich ⟨2026, 7, 30⟩ false true true = .nein := by decide +kernel

/-- Die Fristen mit Ende an einem Dienstag, beidseitig. -/
theorem asvg_auskunft42_werktagsende :
    auskunftRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .ja ∧ auskunftRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ = .nein ∧
    erscheinenRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = .ja ∧ erscheinenRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 15⟩ = .nein ∧
    traegerAuskunftFristverletzung ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = .nein ∧
    traegerAuskunftFristverletzung ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ = .offen := by decide +kernel

/-- Enden die 14 Tage am Karfreitag, bleibt der Dienstag nach Ostern offen. -/
theorem asvg_auskunft42_karfreitag : auskunftRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = .offen := by decide +kernel

end AustrianLawLean.ASVG.Auskunft42
