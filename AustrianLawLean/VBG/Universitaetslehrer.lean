import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.UG.Personalueberleitung

/-!
# Vertragsbedienstete an Universitäten: Bestimmungen für alle Universitätslehrer (§§ 49a bis 49e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 49a (`NOR40212512`), § 49b (`NOR40060273`), § 49c (`NOR40047693`), § 49d (`NOR40031262`), § 49e (`NOR40060274`).

Ergänzend gelesen: Universitätsgesetz 2002 § 126 (`NOR40232395`).

**Für wen das heute noch gilt.** § 49a erfasst privatrechtliche Dienstverhältnisse, die nach dem 30. September 2001 begründet
wurden. Seit dem 1. Jänner 2004 sind die Universitäten selbst Arbeitgeberinnen: Wer am 31. Dezember 2003 Vertragsbediensteter des
Bundes an der Universität war, wurde Arbeitnehmerin oder Arbeitnehmer der Universität; das Vertragsbedienstetengesetz gilt nach
§ 126 Abs 4 UG als Inhalt des Arbeitsvertrags (`UG.Personalueberleitung.vbgAlsVertragsinhalt`), sofern nicht in den
Kollektivvertrag übergetreten wurde. Für später Aufgenommene gelten diese Bestimmungen nicht kraft § 126.

Zitate:
* **§ 49a VBG:** „Dieser Unterabschnitt ist auf Professoren und Assistenten an Universitäten anzuwenden, deren privatrechtliches Dienstverhältnis nach dem 30. September 2001 begründet wird.“
* **§ 49b Abs 5 Satz 2 VBG:** „Die Heranziehung zu ärztlichen oder zahnärztlichen Journal- und Bereitschaftsdiensten bedarf bei Universitätslehrern in Teilbeschäftigung der Zustimmung des Universitätslehrers, es sei denn der Spitalsbetrieb kann anders nicht aufrechterhalten werden.“
* **§ 49c Abs 2 Satz 2 VBG:** „Die Erteilung entgeltlichen Privatunterrichtes an Studierende, für die der Universitätslehrer an der Feststellung des Studienerfolges mitzuwirken hat, ist unzulässig.“
* **§ 49d Abs 2 Satz 2 VBG:** „Freistellungen unter Entfall der Bezüge sind für Rechte, die von der Dauer des Dienstverhältnisses abhängig sind, zu berücksichtigen.“
* **§ 49e Abs 5 VBG:** „Im Falle der Ausübung einer der im Abs. 3 und Abs. 4 genannten akademischen Funktionen während einer weiteren Funktionsperiode oder mehrerer weiterer Funktionsperioden besteht Anspruch auf Freistellung für insgesamt ein weiteres Semester.“
* **§ 49e Abs 7 VBG:** „Der Anspruch auf diese Freistellung ist bis zum dritten auf die Beendigung der Ausübung der akademischen Funktion folgenden Studienjahr geltend zu machen und möglichst ein Jahr vor dem beabsichtigten Antritt anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §49a“ bis „§49e“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH
nicht abgefragt.

## Spannungen

* **§ 49e Abs 3 und 4, Wortlaut:** Abs 4 nennt für Funktionen nach dem Universitätsgesetz 2002 nur den Senatsvorsitz, das studienrechtliche
  Organ, Rektor und Vizerektor. Dekaninnen und Dekane stehen nur in Abs 3 (Funktionen nach UOG 1993 oder KUOG).

## Befunde

* Freistellungen unter Entfall der Bezüge zählen bei Vertragsbediensteten ohne Höchstmaß (`vbg_uni_freistellung_zaehlt_ohne_deckel`); im
  Beamtenrecht (§ 160 Abs 2 BDG) gibt es eines.

## Annahmen und Lesarten

* Die Forschungssemester rechnen wie § 160a BDG (`BDG.UniversitaetsLehrer.forschungssemester`): ein oder zwei Semester je nach Funktion,
  ab der zweiten vollen Periode insgesamt eines mehr. Die Frist des Abs 7 wie dort: sicher rechtzeitig vor Beginn des dritten folgenden
  Studienjahres, sicher zu spät danach, dazwischen offen.
* § 49c Abs 1: „mindestens alle zwei Jahre“ als mehr als 24 volle Monate seit dem letzten Gespräch überfällig.
* § 49b Abs 5 Satz 2 spricht nur über Teilbeschäftigte; für Vollbeschäftigte bleibt die Frage offen.
* § 49d Abs 1: die Freistellung ist Ermessen („kann“), ohne Forschungs- oder Lehrzweck ausgeschlossen.

## Nicht modelliert

Die Beschreibung der Aufgaben (§ 49b Abs 1 bis 3, 7, 9), die Bedachtnahme bei der Nebenbeschäftigung (§ 49c Abs 2 Satz 1), die
Bedachtnahme bei der Freistellung (§ 49d Abs 3) und die Rechte während des Karenzurlaubs (§ 49e Abs 1 Satz 4).

@nicht-modelliert p49b/abs1/satz1: Katalog der Aufgaben, ohne eigene Rechtsfolge
@nicht-modelliert p49b/abs2: Programmsatz zur Erfüllung in Verbindung mit den Fachbereichen
@nicht-modelliert p49b/abs3/satz1: Weiterbildungspflicht ohne Maß und ohne eigene Rechtsfolge
@nicht-modelliert p49b/abs7/satz1: Auslegungsregel ohne rechenbaren Inhalt
@nicht-modelliert p49b/abs7/satz2: Schwerpunkt der Aufgaben, Beschreibung aus Eingliederung, Stellung und Qualifikation
@nicht-modelliert p49b/abs8: Rechte aus der Lehrbefugnis bleiben in den Fällen des § 29i unberührt; kein eigener Anspruch aus diesem Absatz
@nicht-modelliert p49b/abs9: Pflicht, örtliche Ordnungsvorschriften einzuhalten
@nicht-modelliert p49c/abs2/satz1: Abwägung bei der Beurteilung der Nebenbeschäftigung (Verbindung mit Fachbereichen), ohne Zahl
@nicht-modelliert p49c/abs3/satz2: Inhalt der Meldung (Arbeitsaufwand, Personal und Sachmittel); die Meldepflicht selbst rechnet das Modell
@nicht-modelliert p49d/abs2/satz1: die Freistellung kann mit oder ohne Bezüge gewährt werden (Ermessen)
@nicht-modelliert p49d/abs3: Bedachtnahme auf Einkünfte und Mehraufwand bei der Wahl, ohne Zahl
@nicht-modelliert p49e/abs1/satz4: Rechte zur Nutzung der Lehrbefugnis und der Einrichtungen während des Karenzurlaubs

## Mutation

`tools/mutiere.py`: 113 Mutanten, 110 gültig, 108 getötet. Die zwei Überlebenden sind gleichwertig (Abs 3 ist vor dem Bereich 4 bis 6
schon behandelt; die Argumente von funktionRuht sind vertauschbar).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49a bis 49e VBG (Universitätslehrer: Anwendungsbereich, Aufgaben, Freistellung, akademische Funktionäre), § 126 UG | `vbg_uni_freistellung_zaehlt_ohne_deckel`

namespace AustrianLawLean.VBG.Universitaetslehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UniversitaetsLehrer (Funktion)

/-! ## Gemeinsame Typen -/

/-- Wer nach diesem Abschnitt Universitätslehrer ist; `andere`: Beamtinnen, Beamte, Landes- und Gemeindebedienstete und alle übrigen. -/
inductive Gruppe where
  | professor
  | assistent
  | staffScientist
  | andere
  deriving DecidableEq, Repr

/-- Eine Stelle des Abschnitts I VBG: Paragraf, Buchstabe (0 ohne, 1 „a“, 2 „b“ …) und Absatz. -/
structure Stelle where
  paragraf : Nat
  buchstabe : Nat
  absatz : Nat
  deriving DecidableEq, Repr

/-- Arten von Leistungen bei der Abgeltung durch das Entgelt. -/
inductive Leistung where
  /-- Mengen- und zeitmäßige Mehrleistung im Übrigen. -/
  | mehrleistung
  /-- Ärztlicher, zahn- oder tierärztlicher Journal- oder Bereitschaftsdienst. -/
  | journaldienst
  /-- Dienstleistung im Rahmen eines solchen Dienstes. -/
  | imJournaldienst
  /-- Tätigkeit nach § 26 Abs 1 UG, für die gesondert abgegolten wird. -/
  | ug26Abgegolten
  /-- Tätigkeit nach § 27 UG, für die gesondert abgegolten wird (§ 49c Abs 4). -/
  | ug27Abgegolten
  deriving DecidableEq, Repr

/-- Stelle der §§ 47a bis 48f BDG, die über § 20 VBG gelten würde; `absatz` 0 mit `satz` 0 für ganze Paragrafen. -/
inductive ArbeitszeitStelle where
  | p47a
  /-- § 48 Abs `absatz` mit Buchstaben (0 ohne), Satz `satz`. -/
  | p48 (absatz buchstabe satz : Nat)
  /-- § 48a bis § 48f: `buchstabe` 1 bis 6. -/
  | p48x (buchstabe : Nat)
  deriving DecidableEq, Repr

/-- § 49h Abs 5 (Professoren) und § 49o Abs 2 Satz 2 (Assistenten): Welche Bestimmungen des BDG gelten nicht? Für Professoren Abs 3 bis 6 des
    § 48 BDG, für Assistenten nur Abs 4 bis 6. Ob Abs 3a und 3b unter „Abs. 3 bis 6“ fallen, sagt der Text nicht klar (§ 20 Abs 4 VBG wendet sie
    an). -/
def arbeitszeitAusgeschlossen (professor : Bool) : ArbeitszeitStelle → Wertung
  | .p47a => .ja
  | .p48 absatz buchstabe satz =>
    if absatz = 1 ∧ buchstabe = 0 then .ja
    else if absatz = 2 ∧ buchstabe = 0 then Wertung.ofBool (satz = 3)
    else if absatz = 2 ∧ buchstabe = 1 then Wertung.ofBool (satz = 1 || satz = 2)
    else if absatz = 3 ∧ buchstabe ≠ 0 then (if professor then .offen else .nein)
    else if absatz = 3 then Wertung.ofBool professor
    else Wertung.ofBool (decide (4 ≤ absatz ∧ absatz ≤ 6) && buchstabe = 0)
  | .p48x b => Wertung.ofBool (decide (1 ≤ b ∧ b ≤ 6))

example : arbeitszeitAusgeschlossen true .p47a = .ja ∧ arbeitszeitAusgeschlossen false (.p48 1 0 1) = .ja ∧
    arbeitszeitAusgeschlossen true (.p48 2 0 3) = .ja ∧ arbeitszeitAusgeschlossen true (.p48 2 0 2) = .nein ∧
    arbeitszeitAusgeschlossen true (.p48 2 1 1) = .ja ∧ arbeitszeitAusgeschlossen true (.p48 2 1 2) = .ja ∧
    arbeitszeitAusgeschlossen true (.p48 2 1 3) = .nein ∧ arbeitszeitAusgeschlossen true (.p48 3 0 1) = .ja ∧
    arbeitszeitAusgeschlossen false (.p48 3 0 1) = .nein ∧ arbeitszeitAusgeschlossen true (.p48 3 1 1) = .offen ∧
    arbeitszeitAusgeschlossen false (.p48 3 2 1) = .nein ∧ arbeitszeitAusgeschlossen false (.p48 4 0 1) = .ja ∧
    arbeitszeitAusgeschlossen false (.p48 6 0 1) = .ja ∧ arbeitszeitAusgeschlossen false (.p48 7 0 1) = .nein ∧
    arbeitszeitAusgeschlossen false (.p48 4 1 1) = .nein ∧ arbeitszeitAusgeschlossen true (.p48x 1) = .ja ∧
    arbeitszeitAusgeschlossen true (.p48x 6) = .ja ∧ arbeitszeitAusgeschlossen true (.p48x 7) = .nein ∧
    arbeitszeitAusgeschlossen true (.p48x 0) = .nein := by decide

/-! ## Anwendungsbereich (§ 49a) -/

/-- § 49a: Gilt der 1. Unterabschnitt (§§ 49b bis 49e)? Für Professoren und Assistenten, deren privatrechtliches Dienstverhältnis nach dem 30. September 2001
    begründet wurde; für Staff Scientists über § 49s Abs 2 Z 2 nur, soweit es der Art der Verwendung entspricht (offen).
    @key p49a/t1 -/
def unterabschnittEins (g : Gruppe) (beginn : Datum) : Wertung :=
  match g with
  | .professor | .assistent => Wertung.ofBool (Datum.lt ⟨2001, 9, 30⟩ beginn)
  | .staffScientist => .offen
  | .andere => .nein

example : unterabschnittEins .professor ⟨2001, 10, 1⟩ = .ja ∧ unterabschnittEins .assistent ⟨2001, 9, 30⟩ = .nein ∧
    unterabschnittEins .staffScientist ⟨2003, 1, 1⟩ = .offen ∧ unterabschnittEins .andere ⟨2003, 1, 1⟩ = .nein := by decide

/-! ## Aufgaben, Evaluierung, Arbeitszeit (§ 49b) -/

/-- § 49b Abs 1 Satz 2: Die Erfüllung der Aufgaben ist zumindest alle fünf Jahre zu evaluieren. true: die Frist ist überschritten.
    @key p49b/abs1/satz2 -/
def evaluierungUeberfaellig (monateSeitLetzter : Nat) : Bool := AustrianLawLean.BDG.UniversitaetsLehrer.evaluierungUeberfaellig monateSeitLetzter

/-- § 49b Abs 3 Satz 2: Wer Organisations-, Verwaltungs- oder Managementaufgaben ausübt oder an Evaluierungen mitzuwirken hat, muss sich dafür aus- und
    weiterbilden; sonst sagt der Satz nichts.
    @key p49b/abs3/satz2 -/
def zusatzausbildungPflicht (verwaltungOderManagement evaluierungMitwirkung : Bool) : Wertung :=
  if verwaltungOderManagement || evaluierungMitwirkung then .ja else .offen

/-- Weitere Aufgaben nach § 49b Abs 4 und 6. -/
inductive Zusatzaufgabe where
  /-- Öffentliches Gesundheitswesen und Behandlung von Menschen (§ 29 Abs 4 Z 1 UG). -/
  | menschen
  /-- Untersuchung und Behandlung von Tieren. -/
  | tiere
  deriving DecidableEq, Repr

/-- § 49b Abs 4 und 6: Wer ärztlich oder zahnärztlich verwendet wird, wirkt an der Behandlung von Menschen mit; wer Veterinärmedizin
    abgeschlossen hat und als Tierärztin oder Tierarzt verwendet wird, an der Behandlung von Tieren.
    @key p49b/abs4 @key p49b/abs6 -/
def zusatzaufgaben (aerztlichOderZahnaerztlich veterinaerStudium tieraerztlicheVerwendung : Bool) : List Zusatzaufgabe :=
  (if aerztlichOderZahnaerztlich then [.menschen] else []) ++ (if veterinaerStudium && tieraerztlicheVerwendung then [.tiere] else [])

example : evaluierungUeberfaellig 60 = false ∧ evaluierungUeberfaellig 61 = true ∧ zusatzausbildungPflicht true false = .ja ∧
    zusatzausbildungPflicht false true = .ja ∧ zusatzausbildungPflicht false false = .offen ∧
    zusatzaufgaben true false false = [.menschen] ∧ zusatzaufgaben false true true = [.tiere] ∧
    zusatzaufgaben false true false = [] ∧ zusatzaufgaben false false true = [] ∧ zusatzaufgaben true true true = [.menschen, .tiere] := by
  decide

/-- § 49b Abs 5 Satz 1: Gilt das KA-AZG? Für ärztlich oder zahnärztlich Verwendete im Klinischen Bereich einer Medizinischen Universität; nicht
    kraft dieser Vorschrift für Personen mit leitender Funktion; sonst sagt der Satz nichts.
    @key p49b/abs5/satz1 -/
def kaAzgAnwendbar (aerztlichOderZahnaerztlich klinischMedUni leitend : Bool) : Wertung :=
  if aerztlichOderZahnaerztlich && klinischMedUni then Wertung.ofBool (!leitend) else .offen

/-- § 49b Abs 5 Satz 2: Darf eine ärztlich oder zahnärztlich verwendete Lehrperson in Teilbeschäftigung zum Journal- oder Bereitschaftsdienst
    herangezogen werden? Mit Zustimmung oder wenn der Spitalsbetrieb anders nicht aufrechterhalten werden kann.
    @key p49b/abs5/satz2 -/
def journaldienstZulaessig (aerztlich teilbeschaeftigt zustimmung spitalsbetriebSonstUnmoeglich : Bool) : Wertung :=
  if !(aerztlich && teilbeschaeftigt) then .offen else Wertung.ofBool (zustimmung || spitalsbetriebSonstUnmoeglich)

example : kaAzgAnwendbar true true false = .ja ∧ kaAzgAnwendbar true true true = .nein ∧ kaAzgAnwendbar true false false = .offen ∧
    kaAzgAnwendbar false true false = .offen ∧ journaldienstZulaessig true true true false = .ja ∧
    journaldienstZulaessig true true false true = .ja ∧ journaldienstZulaessig true true false false = .nein ∧
    journaldienstZulaessig true false false false = .offen ∧ journaldienstZulaessig false true false false = .offen := by decide

/-- § 49b Abs 10: Die Lehrverpflichtung wird in Semesterstunden festgesetzt; eine Semesterstunde sind so viele Einheiten zu 45 Minuten, wie
    das Semester Unterrichtswochen hat. Ergebnis in Minuten (wie § 155 Abs 10 BDG).
    @key p49b/abs10/satz1 @key p49b/abs10/satz2 @key p49b/abs10/satz3 -/
def semesterstundeMinuten (unterrichtswochen : Nat) : Nat := AustrianLawLean.BDG.UniversitaetsLehrer.semesterstundeMinuten unterrichtswochen

example : semesterstundeMinuten 15 = 675 ∧ semesterstundeMinuten 14 = 630 := by decide

/-! ## Vorgesetztenfunktion, Nebenbeschäftigung, Gutachten, Abgeltung (§ 49c) -/

/-- § 49c Abs 1: Wer eine Vorgesetztenfunktion ausübt, muss mindestens alle zwei Jahre nachweislich ein Mitarbeitergespräch führen. true: überfällig.
    @key p49c/abs1/satz1 @key p49c/abs1/satz2 -/
def mitarbeitergespraechUeberfaellig (vorgesetzt : Bool) (monateSeitLetztem : Nat) : Bool := vorgesetzt && decide (24 < monateSeitLetztem)

/-- § 49c Abs 2 Satz 2: Entgeltlicher Privatunterricht an Studierende, deren Studienerfolg die Lehrperson mit feststellt, ist unzulässig;
    sonst sagt der Satz nichts.
    @key p49c/abs2/satz2 -/
def privatunterrichtZulaessig (entgeltlich studierende mitFeststellungDesErfolgs : Bool) : Wertung :=
  if entgeltlich && studierende && mitFeststellungDesErfolgs then .nein else .offen

/-- § 49c Abs 3 Satz 1: Jährliche nachträgliche Meldung der außergerichtlichen Gutachten, für die Personal oder Sachmittel der Universität
    nötig waren (wie § 159 BDG).
    @key p49c/abs3/satz1 -/
def gutachtenMeldepflicht (gerichtlich personalOderSachmittel : Bool) : Bool :=
  AustrianLawLean.BDG.UniversitaetsLehrer.gutachtenMeldepflicht gerichtlich personalOderSachmittel

/-- § 49c Abs 4: Eine gesonderte Abgeltung für die Mitwirkung an Aufgaben nach § 27 UG ist zulässig, soweit Mehrleistungen zu erbringen sind,
    die nicht nach anderen Vorschriften abgegolten werden, und die Universität die Bedeckung aus solchen Tätigkeiten hat.
    @key p49c/abs4/satz1 @key p49c/abs4/z1 @key p49c/abs4/z2 -/
def abgeltungZulaessig (mehrleistung andersAbgegolten bedeckungAusUg27 : Bool) : Bool := mehrleistung && !andersAbgegolten && bedeckungAusUg27

example : mitarbeitergespraechUeberfaellig true 24 = false ∧ mitarbeitergespraechUeberfaellig true 25 = true ∧
    mitarbeitergespraechUeberfaellig false 30 = false ∧ privatunterrichtZulaessig true true true = .nein ∧
    privatunterrichtZulaessig false true true = .offen ∧ privatunterrichtZulaessig true false true = .offen ∧
    privatunterrichtZulaessig true true false = .offen ∧ gutachtenMeldepflicht false true = true ∧ gutachtenMeldepflicht true true = false ∧
    abgeltungZulaessig true false true = true ∧ abgeltungZulaessig false false true = false ∧ abgeltungZulaessig true true true = false ∧
    abgeltungZulaessig true false false = false := by decide

/-! ## Freistellung (§ 49d) -/

/-- § 49d Abs 1: Der Rektor „kann“ für Forschungs- oder Lehrzwecke, die in den Aufgaben begründet sind, freistellen; ohne solchen Zweck nicht.
    Wie § 160 Abs 1 BDG.
    @key p49d/abs1 -/
def freistellungMoeglich (zweckInAufgabenBegruendet : Wertung) : Wertung :=
  AustrianLawLean.BDG.UniversitaetsLehrer.freistellung160 zweckInAufgabenBegruendet

/-- § 49d Abs 2 Satz 2: Wie viele Monate einer Freistellung unter Entfall der Bezüge zählen für dienstzeitabhängige Rechte? Alle; ein
    Höchstmaß wie in § 160 Abs 2 BDG nennt das VBG nicht.
    @key p49d/abs2/satz2 -/
def freistellungZaehlt (dienstmonate freistellungOhneBezuege : Nat) : Nat := dienstmonate + freistellungOhneBezuege

/-- Befund: Freistellungen unter Entfall der Bezüge zählen ungekürzt; ein Beamter käme mit 72 Monaten ohne Professorenzeit nur auf 60. -/
theorem vbg_uni_freistellung_zaehlt_ohne_deckel :
    freistellungZaehlt 0 72 = 72 ∧ AustrianLawLean.BDG.UniversitaetsLehrer.beruecksichtigteFreistellungMonate 72 0 = 60 := by decide

example : freistellungMoeglich .nein = .nein ∧ freistellungMoeglich .ja = .offen ∧ freistellungZaehlt 10 5 = 15 := by decide

/-! ## Akademische Funktionäre (§ 49e) -/

/-- Folgen des Karenzurlaubs als Rektor oder hauptamtlicher Vizerektor. -/
structure KarenzFolgen where
  bezuegeEntfallen : Bool
  zaehltFuerDienstzeit : Bool
  abberufungVomArbeitsplatz : Bool
  deriving DecidableEq, Repr

/-- § 49e Abs 1: Wer zum Rektor oder hauptamtlichen Vizerektor gewählt wird, ist für die Dauer des Amtes ohne Bezüge beurlaubt; die Zeit zählt,
    der Arbeitsplatz bleibt. `none`: keine Wahl in eines dieser Ämter.
    @key p49e/abs1/satz1 @key p49e/abs1/satz2 @key p49e/abs1/satz3 -/
def rektorKarenz (gewaehltRektorOderHauptamtlicherVizerektor : Bool) : Option KarenzFolgen :=
  if gewaehltRektorOderHauptamtlicherVizerektor then some ⟨true, true, false⟩ else none

/-- § 49e Abs 2: Wer Mitglied des Nationalrates, Bundesrates, eines Landtages, des Europäischen Parlaments oder des VfGH wird, dessen Funktion als nicht
    hauptamtlicher Vizerektor, Senatsvorsitzender oder studienrechtliches Organ ruht (wie § 160a Abs 2 BDG).
    @key p49e/abs2 -/
def funktionRuht (mandatOderVfgh solcheFunktion : Bool) : Bool :=
  AustrianLawLean.BDG.UniversitaetsLehrer.funktionRuht mandatOderVfgh solcheFunktion

/-- Die in § 49e Abs 3 und 4 genannten Funktionen. -/
inductive AkademischeFunktion where
  /-- Abs 3 (UOG 1993, KUOG) Z 1. -/
  | studiendekan
  | vizestudiendekan
  | vorsitzKollegium
  /-- Abs 3 Z 2. -/
  | rektorAlt
  | vizerektorAlt
  | dekan
  | vizedekan
  /-- Abs 4 (UG 2002) Z 1. -/
  | senatsvorsitz
  | studienrechtlichesOrgan
  /-- Abs 4 Z 2. -/
  | rektor
  | vizerektor
  deriving DecidableEq, Repr

/-- § 49e Abs 3 und 4: Gibt die Funktion ein oder zwei Semester?
    @key p49e/abs3/satz1 @key p49e/abs3/z1/satz1 @key p49e/abs3/z1/lita @key p49e/abs3/z1/litb @key p49e/abs3/z2/satz1
    @key p49e/abs3/z2/lita @key p49e/abs3/z2/litb @key p49e/abs4/satz1 @key p49e/abs4/z1 @key p49e/abs4/z2 -/
def semesterKlasse : AkademischeFunktion → Funktion
  | .studiendekan | .vizestudiendekan | .vorsitzKollegium | .senatsvorsitz | .studienrechtlichesOrgan => .einSemester
  | .rektorAlt | .vizerektorAlt | .dekan | .vizedekan | .rektor | .vizerektor => .zweiSemester

/-- § 49e Abs 3 bis 5: Semester der Freistellung mit Entgelt nach vollen Funktionsperioden (wie § 160a BDG).
    @key p49e/abs5 -/
def forschungssemester (f : AkademischeFunktion) (volleFunktionsperioden : Nat) : Nat :=
  AustrianLawLean.BDG.UniversitaetsLehrer.forschungssemester (semesterKlasse f) volleFunktionsperioden

/-- Aufgaben einer Lehrperson. -/
inductive Aufgabe where
  | forschung
  | lehre
  | verwaltung
  deriving DecidableEq, Repr

/-- § 49e Abs 6: Im Forschungssemester bleibt nur die Pflicht zur Forschung (Entwicklung und Erschließung der Künste).
    @key p49e/abs6 -/
def imForschungssemesterVerpflichtet (a : Aufgabe) : Bool := a == .forschung

/-- § 49e Abs 7: Geltendmachung bis zum dritten auf das Ende der Funktion folgenden Studienjahr (wie § 160a Abs 6 BDG).
    @key p49e/abs7 -/
def geltendmachungRechtzeitig (funktionsende tag : Datum) : Wertung :=
  AustrianLawLean.BDG.UniversitaetsLehrer.forschungssemesterRechtzeitig funktionsende tag

example : rektorKarenz true = some ⟨true, true, false⟩ ∧ rektorKarenz false = none ∧ funktionRuht true true = true ∧
    funktionRuht false true = false ∧ funktionRuht true false = false ∧ forschungssemester .studiendekan 1 = 1 ∧
    forschungssemester .vizestudiendekan 1 = 1 ∧ forschungssemester .vorsitzKollegium 1 = 1 ∧ forschungssemester .senatsvorsitz 0 = 0 ∧
    forschungssemester .studienrechtlichesOrgan 3 = 2 ∧ forschungssemester .rektorAlt 1 = 2 ∧ forschungssemester .vizerektorAlt 1 = 2 ∧
    forschungssemester .dekan 2 = 3 ∧ forschungssemester .vizedekan 1 = 2 ∧ forschungssemester .rektor 1 = 2 ∧
    forschungssemester .vizerektor 2 = 3 ∧ imForschungssemesterVerpflichtet .forschung = true ∧
    imForschungssemesterVerpflichtet .lehre = false ∧ imForschungssemesterVerpflichtet .verwaltung = false ∧
    geltendmachungRechtzeitig ⟨2027, 9, 30⟩ ⟨2029, 9, 30⟩ = .ja ∧ geltendmachungRechtzeitig ⟨2027, 9, 30⟩ ⟨2030, 10, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.VBG.Universitaetslehrer
