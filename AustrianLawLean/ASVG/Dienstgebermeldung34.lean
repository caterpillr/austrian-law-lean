import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ASVG: Anmeldung, Änderungen und monatliche Beitragsgrundlagenmeldung (§§ 33, 34, 41, 41a ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 33 (`NOR40269755`),
§ 34 (`NOR40201627`), § 41 (`NOR40211037`), § 41a (`NOR40223701`).

Zitate:
* **§ 33 Abs 1 Satz 1 ASVG:** „Die Dienstgeber haben jede von ihnen beschäftigte, nach diesem Bundesgesetz in der
  Krankenversicherung pflichtversicherte Person (Vollversicherte und Teilversicherte) vor Arbeitsantritt beim zuständigen
  Krankenversicherungsträger anzumelden und binnen sieben Tagen nach dem Ende der Pflichtversicherung abzumelden.“
* **§ 33 Abs 1b und 1c:** „innerhalb von sieben Tagen ab dem Beginn der Pflichtversicherung nachzuholen“; „ist unzulässig
  und gilt nicht als Meldung nach § 41“.
* **§ 34 Abs 1 Satz 1:** „innerhalb von sieben Tagen dem zuständigen Krankenversicherungsträger zu melden“.
* **§ 34 Abs 2 Satz 1 und 2:** „die Frist für die Vorlage der monatlichen Beitragsgrundlagenmeldung endet mit dem 15. des
  Folgemonats.“ und „Wird ein Beschäftigungsverhältnis nach dem 15. des Eintrittsmonats aufgenommen, endet die Frist für die
  Meldung der monatlichen Beitragsgrundlage mit dem 15. des übernächsten Monats.“
* **§ 34 Abs 4:** „innerhalb von zwölf Monaten nach Ablauf des Zeitraumes, für den die Beitragsgrundlagenmeldung gilt, ohne
  nachteilige Rechtsfolgen vorgenommen werden.“
* **§ 34 Abs 5 Satz 3:** „endet die Frist für die Vorlage der monatlichen Beitragsgrundlagenmeldung mit dem Siebenten des
  Monats, der dem Monat der Anmeldung zur Pflichtversicherung oder der Änderung der Beitragsgrundlage folgt.“
* **§ 34 Abs 6 Satz 2:** „bis Ende Februar des folgenden Kalenderjahres“.
* **§ 41 Abs 4 Satz 1:** „Meldungen außerhalb elektronischer Datenfernübertragung gelten nur dann als erstattet, wenn sie
  gemäß den Richtlinien nach § 30a Abs. 1 Z 29 erfolgen.“

## Rechtsprechung

Zu den Fristen dieser Paragraphen ist keine Entscheidung ausgewertet (nicht abgefragt außer im Rahmen von § 35).

## Spannungen

**Wortlaut und Praxis:**
* ‚vor Arbeitsantritt‘ sagt nichts über die Uhrzeit. Eine Meldung am selben Tag bleibt ‚offen‘.
* Ob das Ende einer Meldefrist an einem freien Tag rückt, ist nach dem gemeinsamen Fristenbaustein (§ 903 ABGB, Art 5
  EuFrÜb) gerechnet; die Beispiele halten beide Richtungen fest.

## Nicht modelliert

Die Anmeldung in der Satzung für fallweise Beschäftigte (§ 33 Abs 3), Daten in der Anmeldung, die Sozialversicherungsprüfung
(§ 41a), die Richtlinien nach § 41 Abs 4. Säumnisfolgen (§§ 111 bis 115) stehen nicht hier.

## Stellen

@nicht-modelliert p33/abs1/satz2: Wirkung der Meldung für die anderen Versicherungszweige, keine Rechenregel
@nicht-modelliert p33/abs1c/satz2: Aufforderung durch den Träger; die Pflicht des Versicherten steht in Auskunft42
@nicht-modelliert p33/abs2: Zuständigkeit des Trägers für Teilversicherte
@nicht-modelliert p33/abs3/satz1: Ermächtigung der Satzung; ob und wie, steht nicht im Gesetz
@nicht-modelliert p33/abs3/satz2: Anmerkung zum aufgehobenen Abs 4
@nicht-modelliert p34/abs1/satz2: Gegenstand der Meldung (Abfertigungssystem), keine eigene Frist
@nicht-modelliert p41/abs1/satz1: Form der Meldung in Datensätzen des Dachverbands
@nicht-modelliert p41/abs1/satz2: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p41/abs3: Bestätigung durch den Träger, Datenfluss
@nicht-modelliert p41/abs4/satz2: Inhalt der Richtlinien für Privathaushalte, nicht geladen
@nicht-modelliert p41/abs4/z1/satz1: Inhalt der Richtlinien, nicht geladen
@nicht-modelliert p41/abs4/z1/lita: Inhalt der Richtlinien, nicht geladen
@nicht-modelliert p41/abs4/z1/litb: Inhalt der Richtlinien, nicht geladen
@nicht-modelliert p41/abs4/z2: Inhalt der Richtlinien, nicht geladen
@nicht-modelliert p41/abs4/s1: Inhalt der Richtlinien, nicht geladen
@nicht-modelliert p41/abs5/satz1: Abschriften durch den Träger, Verwaltungsablauf
@nicht-modelliert p41/abs6: Erfüllung durch den Dienstleistungsscheck, Verweis auf das DLSG
@nicht-modelliert p41a/abs1/satz1: Prüfungsauftrag des Trägers, Behördenorganisation
@nicht-modelliert p41a/abs1/satz2: Behördenorganisation
@nicht-modelliert p41a/abs1/z1: Gegenstand der Prüfung
@nicht-modelliert p41a/abs1/z2: Gegenstand der Prüfung
@nicht-modelliert p41a/abs1/z3: Gegenstand der Prüfung
@nicht-modelliert p41a/abs1/s1: Verweis auf die Bundesabgabenordnung
@nicht-modelliert p41a/abs2/satz1: Zusammenlegung mit der Lohnsteuerprüfung, Organisation
@nicht-modelliert p41a/abs2/satz2: Organisation
@nicht-modelliert p41a/abs2/satz3: Datenfluss zwischen Behörden
@nicht-modelliert p41a/abs2/satz4: Bindungsfrage der Finanzverwaltung
@nicht-modelliert p41a/abs3/satz1: Zusammenlegung mit der Kommunalsteuerprüfung, Organisation
@nicht-modelliert p41a/abs3/satz2: Organisation
@nicht-modelliert p41a/abs3/satz3: Datenfluss zwischen Behörden
@nicht-modelliert p41a/abs3/satz4: Bindungsfrage der Gemeinde
@nicht-modelliert p41a/abs4: Behördenorganisation
@nicht-modelliert p41a/abs5/satz1: Datenfluss zwischen Behörden
@nicht-modelliert p41a/abs5/satz2: Datenschutzschranke ohne Rechenregel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34, 41, 41a ASVG | `asvg_mbgm_frist_beispiele`, `asvg_meldefristen34_sieben_tage`

namespace AustrianLawLean.ASVG.Dienstgebermeldung34

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Ist der Tag tag bis zum Fristende `ende` (samt Verschiebung an freien Tagen)? -/
def bisEnde (ende tag : Datum) : Wertung := inFrist (argKalender .offen) ende tag

/-- § 33 Abs 1: Anmeldung vor Arbeitsantritt. Am selben Tag ist offen, weil der Wortlaut keine Uhrzeit nennt.
    @key p33/abs1/satz1, p33/abs1a/satz1, p33/abs1a/z1 -/
def anmeldungVorArbeitsantritt (antritt gemeldet : Datum) : Wertung :=
  if Datum.lt gemeldet antritt then .ja else if Datum.lt antritt gemeldet then .nein else .offen

/-- § 33 Abs 1: Abmeldung binnen sieben Tagen nach dem Ende der Pflichtversicherung. -/
def abmeldungRechtzeitig (pflichtEnde tag : Datum) : Wertung := bisEnde (pflichtEnde.plusTage 7) tag

/-- § 33 Abs 1b: Erfolgt die erste Anmeldung nicht elektronisch, ist die elektronische Übermittlung binnen sieben Tagen ab
    dem Beginn der Pflichtversicherung nachzuholen. Ging sie elektronisch ein, ist nichts nachzuholen.
    @key p33/abs1b -/
def nachholenRechtzeitig (elektronisch : Bool) (beginn tag : Datum) : Option Wertung :=
  if elektronisch then none else some (bisEnde (beginn.plusTage 7) tag)

/-- § 33 Abs 1c Satz 1: Die Anmeldung durch ein bescheidmäßig festgestelltes Scheinunternehmen ist unzulässig und gilt nicht
    als Meldung. Ohne Feststellung sagt der Satz nichts.
    @key p33/abs1c/satz1 -/
def anmeldungGiltAlsMeldung (scheinunternehmenFestgestellt : Bool) : Wertung :=
  if scheinunternehmenFestgestellt then .nein else .offen

/-- § 34 Abs 1 Satz 1: Änderungen, die nicht in der monatlichen Meldung stehen, binnen sieben Tagen.
    @key p34/abs1/satz1 -/
def aenderungRechtzeitig (aenderung tag : Datum) : Wertung := bisEnde (aenderung.plusTage 7) tag

/-- Monat `n` nach dem Monat `m` des Jahres `j` (Jahr, Monat). -/
def monatPlus (j m n : Nat) : Nat × Nat := (j + (m - 1 + n) / 12, (m - 1 + n) % 12 + 1)

/-- § 34 Abs 2 Satz 1 bis 3 und § 33 Abs 1a Z 2: Ende der Frist für die Beitragsgrundlagenmeldung zum Beitragszeitraum
    j/m. eintritt ist der Tag der Beschäftigungsaufnahme oder des Wiedereintritts des Entgeltanspruchs in diesem Monat;
    nach dem 15. endet die Frist am 15. des übernächsten Monats, sonst am 15. des Folgemonats.
    @key p34/abs2/satz1, p34/abs2/satz2, p34/abs2/satz3, p33/abs1a/z2 -/
def mbgmEnde (j m : Nat) (eintritt : Option Datum) : Datum :=
  let spaet := eintritt.any (fun e => e.jahr == j && e.monat == m && decide (15 < e.tag))
  let z := monatPlus j m (if spaet then 2 else 1)
  ⟨z.1, z.2, 15⟩

/-- § 34 Abs 2 Satz 4 und Abs 5 Satz 4: freie Dienstnehmer (§ 4 Abs 4) mit Entgelt für längere Zeiträume können bis zum 15.
    (im Vorschreibeverfahren bis zum Siebenten) des der Entgeltleistung folgenden Monats melden. Das ist eine Möglichkeit.
    @key p34/abs2/satz4, p34/abs5/satz4 -/
def freieDnEnde (vorschreibung : Bool) (entgeltJ entgeltM : Nat) : Datum :=
  let z := monatPlus entgeltJ entgeltM 1
  ⟨z.1, z.2, if vorschreibung then 7 else 15⟩

/-- § 34 Abs 5 Satz 3: Vorschreibeverfahren: Ende am Siebenten des Monats nach dem Monat der Anmeldung oder Änderung.
    @key p34/abs5/satz3 -/
def vorschreibeEnde (j m : Nat) : Datum := let z := monatPlus j m 1; ⟨z.1, z.2, 7⟩

/-- Wie die Beiträge eines Betriebs erhoben werden. -/
inductive Meldungsfall where
  /-- Selbstberechnung: Beitragszeitraum j/m, eintritt wie bei `mbgmEnde`. -/
  | selbstabrechnung (j m : Nat) (eintritt : Option Datum)
  /-- Vorschreibung (§ 58 Abs 4): j/m ist der Monat der Anmeldung oder der Änderung der Beitragsgrundlage. -/
  | vorschreibung (j m : Nat)
  deriving Repr

/-- § 34 Abs 2 und Abs 5 Satz 3: Ist die Meldung am Tag tag rechtzeitig? Im Vorschreibeverfahren endet die Frist am
    Siebenten (ob eine Meldung nötig ist, sagt `meldungImVorschreibeverfahren`).
    @key p34/abs5/satz3 -/
def mbgmRechtzeitig (fall : Meldungsfall) (tag : Datum) : Wertung :=
  match fall with
  | .selbstabrechnung j m eintritt => bisEnde (mbgmEnde j m eintritt) tag
  | .vorschreibung j m => bisEnde (vorschreibeEnde j m) tag

/-- § 41 Abs 5 Satz 2: Die Abschrift der bestätigten An- oder Abmeldung gibt der Dienstgeber unverzüglich an den Dienstnehmer
    weiter. ohneVerzug: ob die bisher verstrichene Zeit ohne schuldhaftes Zögern war (Wertung, keine Tageszahl). Ist noch
    nicht weitergegeben und noch kein Verzug, bleibt offen.
    @key p41/abs5/satz2 -/
def abschriftWeitergabe (weitergegeben : Bool) (ohneVerzug : Wertung) : Wertung :=
  if weitergegeben then ohneVerzug else match ohneVerzug with
    | .nein => .nein
    | _ => .offen

/-- § 34 Abs 5 Satz 1 und 2: Im Vorschreibeverfahren ist die Meldung für den ersten Beitragszeitraum und danach nur bei
    Änderung der Beitragsgrundlage zu erstatten.
    @key p34/abs5/satz1, p34/abs5/satz2 -/
def meldungImVorschreibeverfahren (ersterZeitraum geaendert : Bool) : Bool := ersterZeitraum || geaendert

/-- Woraus die Beitragsgrundlage kommt, solange nichts übermittelt ist. -/
inductive Ersatz where
  | vormonat
  | andereVerhaeltnisseSelberDienstgeber
  | gleichartigeBetriebe
  deriving DecidableEq, Repr

/-- § 34 Abs 3: Fortschreibung des Vormonats, sonst Daten anderer Versicherungsverhältnisse beim selben Dienstgeber, sonst
    gleichartiger Betriebe. Es ist eine Befugnis des Trägers (‚können‘, ‚berechtigt‘), keine Pflicht.
    @key p34/abs3/satz1, p34/abs3/satz2 -/
def ersatzgrundlage (vormonatDa selberDienstgeberDa : Bool) : Ersatz :=
  if vormonatDa then .vormonat
  else if selberDienstgeberDa then .andereVerhaeltnisseSelberDienstgeber else .gleichartigeBetriebe

/-- § 34 Abs 4: Berichtigung ohne nachteilige Rechtsfolgen binnen zwölf Monaten nach Ablauf des Zeitraums j/m, außer die
    Beiträge werden vorgeschrieben. Danach und im Vorschreibeverfahren sagt der Satz nichts (‚offen‘).
    @key p34/abs4 -/
def berichtigungFolgenlos (vorschreibung : Bool) (j m : Nat) (tag : Datum) : Wertung :=
  if vorschreibung then .offen
  else match bisEnde ⟨j + 1, m, Datum.tageImMonat (j + 1) m⟩ tag with
    | .ja => .ja
    | _ => .offen

/-- § 34 Abs 6: Adresse der Arbeitsstätte für das Jahr `jahr` bis Ende Februar des Folgejahres.
    @key p34/abs6/satz1, p34/abs6/satz2 -/
def arbeitsstaetteRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  bisEnde ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩ tag

/-- § 41 Abs 4 Satz 1: Eine Meldung außerhalb der elektronischen Datenfernübertragung, die den Richtlinien nicht entspricht,
    gilt nicht als erstattet. Richtlinienkonform ist nur notwendig.
    @key p41/abs4/satz1 -/
def meldungErstattetAusserhalbEdv (richtliniengemaess : Bool) : Wertung := if richtliniengemaess then .offen else .nein

/-- § 34 Abs 2 mit Eintritt: am 15. normal, am 16. um einen Monat später; Dezember läuft ins nächste Jahr. -/
theorem asvg_mbgm_frist_beispiele :
    mbgmEnde 2026 12 none = ⟨2027, 1, 15⟩ ∧
    mbgmEnde 2026 3 (some ⟨2026, 3, 15⟩) = ⟨2026, 4, 15⟩ ∧
    mbgmEnde 2026 3 (some ⟨2026, 3, 16⟩) = ⟨2026, 5, 15⟩ ∧
    mbgmEnde 2026 11 (some ⟨2026, 11, 20⟩) = ⟨2027, 1, 15⟩ ∧
    mbgmEnde 2026 3 (some ⟨2026, 2, 20⟩) = ⟨2026, 4, 15⟩ ∧
    vorschreibeEnde 2026 12 = ⟨2027, 1, 7⟩ ∧ freieDnEnde false 2026 4 = ⟨2026, 5, 15⟩ ∧
    freieDnEnde true 2026 4 = ⟨2026, 5, 7⟩ := by decide

/-- Der 15. November 2026 ist ein Sonntag: am Montag noch rechtzeitig, am Dienstag nicht mehr. -/
theorem asvg_mbgm_frist_sonntag :
    mbgmRechtzeitig (.selbstabrechnung 2026 10 none) ⟨2026, 11, 16⟩ = .ja ∧
    mbgmRechtzeitig (.selbstabrechnung 2026 10 none) ⟨2026, 11, 17⟩ = .nein := by decide +kernel

/-- Anmeldung im März 2026: im Vorschreibeverfahren endet die Frist am 7. April, ohne es erst am 15. -/
theorem asvg_mbgm_vorschreibung :
    mbgmRechtzeitig (.vorschreibung 2026 3) ⟨2026, 4, 7⟩ = .ja ∧ mbgmRechtzeitig (.vorschreibung 2026 3) ⟨2026, 4, 8⟩ = .nein ∧
    mbgmRechtzeitig (.selbstabrechnung 2026 3 none) ⟨2026, 4, 8⟩ = .ja := by decide +kernel

/-- § 41 Abs 5 Satz 2. -/
theorem asvg_abschrift41 :
    abschriftWeitergabe true .ja = .ja ∧ abschriftWeitergabe true .nein = .nein ∧ abschriftWeitergabe false .nein = .nein ∧
    abschriftWeitergabe false .ja = .offen ∧ abschriftWeitergabe false .offen = .offen := by decide

/-- Die sieben Tage der Abmeldung, der Änderung und der nachgeholten Anmeldung, beidseitig. -/
theorem asvg_meldefristen34_sieben_tage :
    abmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .ja ∧ abmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .nein ∧
    aenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .ja ∧ aenderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .nein ∧
    nachholenRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    nachholenRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    nachholenRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = none := by decide +kernel

/-- Anmeldung am Vortag, am selben Tag, am Folgetag; Scheinunternehmen; Vorschreibeverfahren. -/
theorem asvg_anmeldung_faelle :
    anmeldungVorArbeitsantritt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .ja ∧
    anmeldungVorArbeitsantritt ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .offen ∧
    anmeldungVorArbeitsantritt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    anmeldungGiltAlsMeldung true = .nein ∧ anmeldungGiltAlsMeldung false = .offen ∧
    meldungImVorschreibeverfahren false false = false ∧ meldungImVorschreibeverfahren true false = true ∧
    meldungImVorschreibeverfahren false true = true := by decide

/-- § 34 Abs 3 und § 41 Abs 4 Satz 1. -/
theorem asvg_ersatz_und_form :
    ersatzgrundlage true false = .vormonat ∧ ersatzgrundlage false true = .andereVerhaeltnisseSelberDienstgeber ∧
    ersatzgrundlage false false = .gleichartigeBetriebe ∧ meldungErstattetAusserhalbEdv false = .nein ∧
    meldungErstattetAusserhalbEdv true = .offen := by decide

/-- Berichtigung und Arbeitsstätte, beidseitig. Der 31. Jänner 2027 ist ein Sonntag, der 28. Februar 2027 auch. -/
theorem asvg_berichtigung_und_arbeitsstaette :
    berichtigungFolgenlos false 2026 1 ⟨2027, 2, 1⟩ = .ja ∧ berichtigungFolgenlos false 2026 1 ⟨2027, 2, 2⟩ = .offen ∧
    berichtigungFolgenlos true 2026 1 ⟨2026, 2, 1⟩ = .offen ∧
    arbeitsstaetteRechtzeitig 2026 ⟨2027, 3, 1⟩ = .ja ∧ arbeitsstaetteRechtzeitig 2026 ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

/-- Jahreswechsel der Monatsrechnung, Schaltjahr und sieben Tage an einem Werktagsende. -/
theorem asvg_meldung34_grenztage :
    monatPlus 2026 11 1 = (2026, 12) ∧ monatPlus 2026 12 1 = (2027, 1) ∧ mbgmEnde 2026 3 none = ⟨2026, 4, 15⟩ ∧
    freieDnEnde false 2026 12 = ⟨2027, 1, 15⟩ ∧
    berichtigungFolgenlos false 2027 2 ⟨2028, 2, 29⟩ = .ja ∧ arbeitsstaetteRechtzeitig 2027 ⟨2028, 2, 29⟩ = .ja ∧
    abmeldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = .ja ∧ abmeldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 11⟩ = .nein ∧
    aenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = .ja ∧ aenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 11⟩ = .nein ∧
    nachholenRechtzeitig false ⟨2026, 3, 3⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    nachholenRechtzeitig false ⟨2026, 3, 3⟩ ⟨2026, 3, 11⟩ = some .nein := by decide +kernel

/-- Endet die Woche am Karfreitag (3. April 2026), bleibt der Dienstag nach Ostern offen. -/
theorem asvg_meldung34_karfreitag : abmeldungRechtzeitig ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ = .offen := by decide +kernel

end AustrianLawLean.ASVG.Dienstgebermeldung34
