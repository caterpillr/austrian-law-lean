import AustrianLawLean.VBG.Universitaetslehrer
import AustrianLawLean.BDG.UniversitaetsAssistenten

/-!
# Vertragsassistentinnen und -assistenten: Aufnahme, Dauer, Aufgaben, Dienstzeit, Rechte (§§ 49l bis 49p VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 49l (`NOR40060278`), § 49m (`NOR40031268`), § 49n (`NOR40060279`), § 49o (`NOR40047713`), § 49p (`NOR40019854`).

Personenkreis: Assistenten nach dem 3. Unterabschnitt (Vertragsbedienstete des Bundes, heute als Inhalt des Arbeitsvertrags mit der
Universität, siehe `VBG.Universitaetslehrer`); nicht die Beamtinnen und Beamten nach §§ 174 bis 189 BDG und nicht die Vertragsassistenten
des § 52a.

Zitate:
* **§ 49l Abs 4 Satz 2 VBG:** „Das Beschäftigungsausmaß darf nicht unter der Hälfte des für Vollbeschäftigte vorgesehenen Ausmaßes liegen.“
* **§ 49m Abs 1 Satz 1 VBG:** „Die Dauer des Dienstverhältnisses des Assistenten ist vom Rektor je nach Bedarf mit vier bis sechs Jahren festzusetzen.“
* **§ 49m Abs 2 Schlussteil Satz 1 VBG:** „Verlängerungszeiträume gemäß Z 1 und 2 dürfen zusammen fünf Jahre nicht überschreiten.“
* **§ 49n Abs 3 Satz 1 VBG:** „Das Rektorat hat den Assistenten auf Vorschlag oder nach Anhörung des Leiters der Organisationseinheit, der der Assistent zugeordnet ist, und des Assistenten selbst mit der selbständigen Abhaltung von Lehrveranstaltungen im Ausmaß von vier Semesterstunden, bei Teilbeschäftigung im Ausmaß von zwei Semesterstunden, im Durchschnitt eines Studienjahres zu beauftragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §49l“ bis „§49p“ am 2. Jänner 2027: nur „§49m“ mit einem Rechtssatz (OGH RS0125136, Befristung mit Ersatzkräften,
9 ObA 7/09h); er sagt, was der Vertrag enthalten muss, damit die Befristung mit einer Ersatzkraft wirkt, und ist hier nicht gerechnet.
Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht abgefragt.

## Spannungen

Keine.

## Befunde

* Alle Verlängerungen zusammen sind auf fünf Jahre begrenzt (`vbg_ass_verlaengerung_hoechstens_fuenf_jahre`).

## Annahmen und Lesarten

* § 49m Abs 2: die Höchstgrenzen zählen in Monaten; ‚Beschäftigungsverbot, Karenz, Präsenz-, Ausbildungs- oder Zivildienst‘ teilen sich die
  Grenze von drei Jahren.
* § 49n Abs 3: „im Ausmaß von vier Semesterstunden“ ist der Regelwert; darunter nur, wenn der Bedarf es erfordert, darüber sagt der Satz
  nichts (offen). Semesterstunden in Hundertsteln.

## Nicht modelliert

Die Aufgabenbeschreibungen (§ 49n Abs 1), die Abwägung der Dienstzeiteinteilung, Veröffentlichungshinweise (§ 49p Abs 2).

@nicht-modelliert p49n/abs1/satz1: Mitwirkung an den Aufgaben der Einheit, Beschreibung
@nicht-modelliert p49n/abs1/satz2: Einleitung des Aufgabenkatalogs
@nicht-modelliert p49n/abs1/z1: selbständige Forschung (Katalog)
@nicht-modelliert p49n/abs1/z2: Mitwirkung an Projekten (Katalog)
@nicht-modelliert p49n/abs1/z3: Lehre nach Beauftragung (Katalog; das Ausmaß steht in Abs 3)
@nicht-modelliert p49n/abs1/z4: Betreuung (Katalog)
@nicht-modelliert p49n/abs1/z5: Organisation und Evaluierung (Katalog)
@nicht-modelliert p49n/abs1/z6: weitere Pflichten nach § 49b Abs 4 oder 6, dort modelliert
@nicht-modelliert p49n/abs2/satz3: Bedachtnahme auf Zeit für eigene Leistungen, ohne Maß
@nicht-modelliert p49n/abs3/satz2: Bedarf und Qualifikation sind Leitlinie der Beauftragung
@nicht-modelliert p49n/abs6: persönliche Erfüllung an der Universität, soweit der Gegenstand nichts anderes erfordert
@nicht-modelliert p49o/abs1/satz1: die Dienstzeit wird vom Leiter nach Anhörung im Voraus eingeteilt; Verfahrensvorgabe ohne eigene Rechtsfolge
@nicht-modelliert p49o/abs1/satz2: Bedachtnahme auf Aufgaben und Interessen, Abwägung
@nicht-modelliert p49p/abs2: Pflicht, Art und Umfang der Mitarbeit in der Veröffentlichung zu bezeichnen, ohne eigene Voraussetzung
@nicht-modelliert p49p/abs5/satz1: Anrechnung von Leistungen in einer späteren Grundausbildung nach besonderen Vorschriften
@nicht-modelliert p49p/abs5/satz2: auf Antrag ist die Stellungnahme eines namhaft gemachten Experten einzuholen; bloßer Verfahrensschritt

## Mutation

`tools/mutiere.py`: 205 Mutanten, 204 gültig, 202 getötet. Die zwei Überlebenden sind gleichwertig (Gleichheit ist vorher abgefangen; die
zwei Merkmale des Vorzugs sind vertauschbar).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49l bis 49p VBG (Vertragsassistenten: Aufnahme, Dauer, Lehre, Dienstzeit, Rechte), OGH RS0125136 | `vbg_ass_verlaengerung_hoechstens_fuenf_jahre`

namespace AustrianLawLean.VBG.Universitaetsassistenten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Universitaetslehrer

/-! ## Aufnahme (§ 49l) -/

/-- § 49l Abs 1: Welche Stellen des Abschnitts I gelten für Assistenten nicht? §§ 4 Abs 4, 4a, 10 bis 15a, 19, 22 Abs 2 bis 4 und 6, 22a, 22b, 26,
    27a Abs 8, 27c, 30 Abs 5 und 6. Anders als bei Professoren gelten §§ 3 Abs 2 und 3, 3b, 27a Abs 1 und 28b.
    @key p49l/abs1 -/
def abschnittEinsAusgenommen (s : Stelle) : Bool :=
  let n := s.paragraf
  let b := s.buchstabe
  let a := s.absatz
  (n == 4 && b == 0 && a == 4) || (n == 4 && b == 1) || (decide (10 ≤ n ∧ n ≤ 14)) || (n == 15 && b ≤ 1) || (n == 19 && b == 0) ||
  (n == 22 && b == 0 && (decide (2 ≤ a ∧ a ≤ 4) || a == 6)) || (n == 22 && (b == 1 || b == 2)) || (n == 26 && b == 0) ||
  (n == 27 && b == 1 && a == 8) || (n == 27 && b == 3) || (n == 30 && b == 0 && (a == 5 || a == 6))

example : abschnittEinsAusgenommen ⟨3, 0, 2⟩ = false ∧ abschnittEinsAusgenommen ⟨4, 0, 4⟩ = true ∧ abschnittEinsAusgenommen ⟨4, 0, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨4, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨10, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨9, 0, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨15, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨15, 2, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨19, 0, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨22, 0, 2⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 4⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 5⟩ = false ∧
    abschnittEinsAusgenommen ⟨22, 0, 6⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨26, 0, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨27, 1, 8⟩ = true ∧ abschnittEinsAusgenommen ⟨27, 1, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 3, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨28, 2, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨30, 0, 5⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 4⟩ = false := by
  decide

example : abschnittEinsAusgenommen ⟨14, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨22, 2, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨22, 3, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 1, 9⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 2, 8⟩ = false ∧
    abschnittEinsAusgenommen ⟨30, 0, 6⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 7⟩ = false := by decide

/-- Angaben zur Bestellung. -/
structure Bestellung where
  /-- Abs 2 Z 1. -/
  doktorat : Bool
  /-- Abs 2 Z 2: gleich zu wertende Befähigung. -/
  gleichwertigeBefaehigung : Wertung
  /-- Abs 3: Ärztin, Arzt oder Facharzt für Zahn-, Mund- und Kieferheilkunde. -/
  arzt : Bool
  facharztBefugnis : Bool
  /-- Abs 3 Satz 3: Studium der Human- oder Zahnmedizin absolviert. -/
  humanoderZahnstudium : Bool
  doktoratMedWissenschaft : Bool

/-- § 49l Abs 2 und 3: Kann die Person zum Assistenten bestellt werden? Fehlt eine Voraussetzung, nein; sonst bleibt es Ermessen.
    @key p49l/abs2/satz1 @key p49l/abs2/z1 @key p49l/abs2/z2 @key p49l/abs3/satz1 @key p49l/abs3/satz2 @key p49l/abs3/satz3 -/
def bestellbar (b : Bestellung) : Wertung :=
  let befaehigung := (Wertung.ofBool b.doktorat).oder b.gleichwertigeBefaehigung
  let arzt := Wertung.ofBool (!b.arzt || (b.facharztBefugnis && (!b.humanoderZahnstudium || b.doktoratMedWissenschaft)))
  match befaehigung.und arzt with
  | .nein => .nein
  | _ => .offen

def bestellungMuster : Bestellung :=
  { doktorat := true, gleichwertigeBefaehigung := .nein, arzt := false, facharztBefugnis := false, humanoderZahnstudium := false,
    doktoratMedWissenschaft := false }

example : bestellbar bestellungMuster = .offen ∧ bestellbar { bestellungMuster with doktorat := false } = .nein ∧
    bestellbar { bestellungMuster with doktorat := false, gleichwertigeBefaehigung := .ja } = .offen ∧
    bestellbar { bestellungMuster with arzt := true } = .nein ∧
    bestellbar { bestellungMuster with arzt := true, facharztBefugnis := true } = .offen ∧
    bestellbar { bestellungMuster with arzt := true, facharztBefugnis := true, humanoderZahnstudium := true } = .nein ∧
    bestellbar { bestellungMuster with arzt := true, facharztBefugnis := true, humanoderZahnstudium := true, doktoratMedWissenschaft := true } = .offen := by
  decide

/-- § 49l Abs 4: Teilbeschäftigung nur in besonders begründeten Ausnahmefällen und mindestens zur Hälfte.
    @key p49l/abs4/satz1 @key p49l/abs4/satz2 -/
def teilbeschaeftigungZulaessig (erfordernisInForschungUndLehre nurTeilPlanstelle : Bool) (prozent : Nat) : Wertung :=
  if prozent < 50 || !(erfordernisInForschungUndLehre || nurTeilPlanstelle) then .nein else .offen

/-- § 49l Abs 5: Aufnahme ohne österreichische oder gleichgestellte Staatsangehörigkeit, wenn notwendig und die Vorbildung gleichwertig ist (keine
    förmliche Nostrifizierung nötig); mit erfasster Staatsangehörigkeit braucht es diesen Absatz nicht.
    @key p49l/abs5 -/
def abweichendeAufnahmeMoeglich (staatsangehoerigkeitErfasst : Bool) (notwendig gleichwertigeVorbildung : Wertung) : Wertung :=
  if staatsangehoerigkeitErfasst then .offen else notwendig.und gleichwertigeVorbildung

example : teilbeschaeftigungZulaessig true false 50 = .offen ∧ teilbeschaeftigungZulaessig false true 50 = .offen ∧
    teilbeschaeftigungZulaessig false false 50 = .nein ∧ teilbeschaeftigungZulaessig true true 49 = .nein ∧
    abweichendeAufnahmeMoeglich true .nein .nein = .offen ∧ abweichendeAufnahmeMoeglich false .ja .ja = .ja ∧
    abweichendeAufnahmeMoeglich false .nein .ja = .nein ∧ abweichendeAufnahmeMoeglich false .ja .nein = .nein := by decide

/-! ## Dauer (§ 49m) -/

/-- § 49m Abs 1: Dauer in Monaten: vier bis sechs Jahre; kürzer nur, wenn andere Gesetze es verlangen.
    @key p49m/abs1/satz1 @key p49m/abs1/satz2 -/
def dauerZulaessig (monate : Nat) (kuerzerGesetzlichErforderlich : Bool) : Bool :=
  decide (monate ≤ 72) && (decide (48 ≤ monate) || kuerzerGesetzlichErforderlich)

/-- § 49m Abs 2: Verlängerung in Monaten: Beschäftigungsverbot, Karenz und Präsenz-, Ausbildungs- oder Zivildienst zusammen höchstens drei Jahre,
    Freistellung für Tätigkeit im Ausland höchstens vier Jahre, beide zusammen höchstens fünf; nicht für Ersatzkräfte.
    @key p49m/abs2/satz1 @key p49m/abs2/z1/satz1 @key p49m/abs2/z1/lita @key p49m/abs2/z1/litb @key p49m/abs2/z1/litc @key p49m/abs2/z1/s1
    @key p49m/abs2/z2 @key p49m/abs2/s1/satz1 @key p49m/abs2/s1/satz2 -/
def verlaengerungMonate (beschaeftigungsverbot karenz praesenzOderZivil freistellungAusland : Nat) (ersatzkraft : Bool) : Nat :=
  if ersatzkraft then 0
  else min (min (beschaeftigungsverbot + karenz + praesenzOderZivil) 36 + min freistellungAusland 48) 60

/-- Befund: Auch bei vielen Gründen zusammen verlängert sich die Assistenzzeit höchstens um fünf Jahre. -/
theorem vbg_ass_verlaengerung_hoechstens_fuenf_jahre (a b c d : Nat) (e : Bool) : verlaengerungMonate a b c d e ≤ 60 := by
  unfold verlaengerungMonate
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

example : dauerZulaessig 48 false = true ∧ dauerZulaessig 72 false = true ∧ dauerZulaessig 73 true = false ∧ dauerZulaessig 47 false = false ∧
    dauerZulaessig 12 true = true ∧ verlaengerungMonate 4 12 0 0 false = 16 ∧ verlaengerungMonate 12 24 6 0 false = 36 ∧
    verlaengerungMonate 10 10 10 0 false = 30 ∧ verlaengerungMonate 0 0 0 48 false = 48 ∧ verlaengerungMonate 0 0 0 49 false = 48 ∧
    verlaengerungMonate 12 12 0 30 false = 54 ∧ verlaengerungMonate 20 20 20 48 false = 60 ∧ verlaengerungMonate 4 12 0 24 true = 0 := by decide

/-! ## Aufgaben (§ 49n) -/

/-- § 49n Abs 2: Die Aufgaben sind bei der Aufnahme schriftlich festzulegen; Assistent und unmittelbarer Vorgesetzter sind anzuhören.
    @key p49n/abs2/satz1 @key p49n/abs2/satz2 -/
def aufgabenfestlegungOrdnungsgemaess (schriftlich assistentGehoert vorgesetzterGehoert : Bool) : Bool :=
  schriftlich && assistentGehoert && vorgesetzterGehoert

/-- § 49n Abs 3: Selbständige Lehre im Durchschnitt eines Studienjahres in Hundertstel Semesterstunden: vier, bei Teilbeschäftigung zwei; darunter nur,
    wenn der Bedarf es erfordert.
    @key p49n/abs3/satz1 @key p49n/abs3/satz3 -/
def lehrauftragZulaessig (teilbeschaeftigt : Bool) (hundertstel : Nat) (bedarfErfordertWeniger : Bool) : Wertung :=
  let soll := if teilbeschaeftigt then 200 else 400
  if hundertstel = soll then .ja
  else if hundertstel < soll then Wertung.ofBool bedarfErfordertWeniger
  else .offen

/-- § 49n Abs 4: Assistenzärzte im Klinischen Bereich lehren nur, soweit der Studienbetrieb es erfordert; für andere sagt der Absatz nichts.
    @key p49n/abs4 -/
def lehreAssistenzarzt (assistenzarztKlinisch studienbetriebErfordert : Bool) : Wertung :=
  if assistenzarztKlinisch then Wertung.ofBool studienbetriebErfordert else .offen

/-- § 49n Abs 5: Anrechnung einer Lehrveranstaltung in Hundertstel (wie § 180b Abs 8 BDG).
    @key p49n/abs5/satz1 @key p49n/abs5/z1 @key p49n/abs5/z2 @key p49n/abs5/z3 @key p49n/abs5/z4 @key p49n/abs5/s1 -/
def anrechnungHundertstel (a : AustrianLawLean.BDG.UniversitaetsAssistenten.Lehrart) (stunden : Nat) : Nat :=
  AustrianLawLean.BDG.UniversitaetsAssistenten.anrechnungHundertstel a stunden

example : aufgabenfestlegungOrdnungsgemaess true true true = true ∧ aufgabenfestlegungOrdnungsgemaess false true true = false ∧
    aufgabenfestlegungOrdnungsgemaess true false true = false ∧ aufgabenfestlegungOrdnungsgemaess true true false = false ∧
    lehrauftragZulaessig false 400 false = .ja ∧ lehrauftragZulaessig false 399 false = .nein ∧ lehrauftragZulaessig false 399 true = .ja ∧
    lehrauftragZulaessig false 401 false = .offen ∧ lehrauftragZulaessig true 200 false = .ja ∧ lehrauftragZulaessig true 199 false = .nein ∧
    lehrauftragZulaessig true 300 false = .offen ∧ lehreAssistenzarzt true true = .ja ∧ lehreAssistenzarzt true false = .nein ∧
    lehreAssistenzarzt false true = .offen ∧ anrechnungHundertstel .wissenschaftlich 4 = 400 ∧
    anrechnungHundertstel .kuenstlerischOderPraktisch 4 = 300 ∧ anrechnungHundertstel .kuenstlerischeAssistenz 4 = 260 ∧
    anrechnungHundertstel .anleitend 4 = 200 := by decide

/-! ## Dienstzeit (§ 49o) -/

/-- § 49o Abs 2 Satz 1: Die eingeteilte Dienstzeit ist einzuhalten, außer bei Befreiung, Enthebung oder gerechtfertigter Abwesenheit.
    @key p49o/abs2/satz1 -/
def dienstzeitEinzuhalten (befreit enthoben gerechtfertigtAbwesend : Bool) : Bool := !(befreit || enthoben || gerechtfertigtAbwesend)

/-- § 49o Abs 2 Satz 2: Welche BDG-Bestimmungen zur Dienstzeit gelten für Assistenten nicht? Anders als bei Professoren nur § 48 Abs 4 bis 6, nicht
    Abs 3.
    @key p49o/abs2/satz2 -/
def arbeitszeitAusgenommen (s : ArbeitszeitStelle) : Wertung := arbeitszeitAusgeschlossen false s

example : dienstzeitEinzuhalten false false false = true ∧ dienstzeitEinzuhalten true false false = false ∧
    dienstzeitEinzuhalten false true false = false ∧ dienstzeitEinzuhalten false false true = false ∧
    arbeitszeitAusgenommen (.p48 3 0 1) = .nein ∧ arbeitszeitAusgenommen (.p48 4 0 1) = .ja := by decide

/-! ## Rechte (§ 49p) -/

/-- § 49p Abs 1: „Assistenzarzt“ bei ärztlicher, zahn- oder tierärztlicher Verwendung, sonst „Universitätsassistent“ (wie § 185 BDG für
    nicht definitive).
    @key p49p/abs1 -/
def funktionsbezeichnung (aerztlich zahnaerztlich tieraerztlich : Bool) : String :=
  AustrianLawLean.BDG.UniversitaetsAssistenten.amtstitel false (aerztlich || zahnaerztlich || tieraerztlich)

/-- § 49p Abs 3: Eigene Arbeiten selbständig veröffentlichen; unter Berufung auf die Einrichtung nur mit Zustimmung ihrer Leitung, die bloße
    Dienstadresse ist keine Berufung (wie § 183 BDG).
    @key p49p/abs3/satz1 @key p49p/abs3/satz2 @key p49p/abs3/satz3 -/
def veroeffentlichungZulaessig (eigeneArbeit berufungAufEinrichtung nurDienstadresse zustimmungLeiter : Bool) : Wertung :=
  AustrianLawLean.BDG.UniversitaetsAssistenten.veroeffentlichungZulaessig eigeneArbeit berufungAufEinrichtung nurDienstadresse zustimmungLeiter

/-- § 49p Abs 4: Vorzug bei der Bewerbung um eine nicht für Universitätslehrer vorgesehene Planstelle bei mindestens gleicher Eignung, während des
    Dienstverhältnisses und vier Jahre danach (wie § 186 Abs 2 BDG). `monateSeitEnde` 0 im laufenden Dienstverhältnis.
    @key p49p/abs4 -/
def vorzugBewerbung (monateSeitEnde : Nat) (fremdePlanstelle gleichGeeignet : Bool) : Bool :=
  AustrianLawLean.BDG.UniversitaetsAssistenten.vorzugBewerbung monateSeitEnde fremdePlanstelle gleichGeeignet

example : funktionsbezeichnung false false false = "Universitätsassistent" ∧ funktionsbezeichnung true false false = "Assistenzarzt" ∧
    funktionsbezeichnung false true false = "Assistenzarzt" ∧ funktionsbezeichnung false false true = "Assistenzarzt" ∧
    veroeffentlichungZulaessig true true false false = .nein ∧ veroeffentlichungZulaessig true true true false = .ja ∧
    veroeffentlichungZulaessig true true false true = .ja ∧ veroeffentlichungZulaessig false false false true = .offen ∧
    vorzugBewerbung 48 true true = true ∧ vorzugBewerbung 49 true true = false ∧ vorzugBewerbung 0 false true = false ∧
    vorzugBewerbung 0 true false = false := by decide

end AustrianLawLean.VBG.Universitaetsassistenten
