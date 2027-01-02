import AustrianLawLean.VBG.Universitaetslehrer
import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.VBG.Verwendung

/-!
# Vertragsprofessorinnen und -professoren an Universitäten (§§ 49f bis 49k VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 49f (`NOR40274544`), § 49g (`NOR40060276`), § 49h (`NOR40047702`), § 49i (`NOR40047704`), § 49j (`NOR40060277`), § 49k (`NOR40047708`).

Ergänzend gelesen: Gehaltsgesetz 1956 § 48 (`NOR40274367`), § 32 VBG, § 84 VBG.

Personenkreis: Professorinnen und Professoren nach diesem Unterabschnitt (Vertragsbedienstete des Bundes, heute als Inhalt des Arbeitsvertrags
mit der Universität, siehe `VBG.Universitaetslehrer`); nicht Beamte, nicht Vertragsprofessoren nach § 57.

Zitate:
* **§ 49f Abs 2 VBG:** „Professoren gemäß Abs. 1 stehen in einem zeitlich befristeten oder in einem unbefristeten Dienstverhältnis. Das zeitlich befristete Dienstverhältnis ist mit längstens sieben Jahren zu begrenzen.“
* **§ 49f Abs 8 Satz 1 und 2 VBG:** „Eine Versetzung (§ 6) oder eine Dienstzuteilung (§ 6a) ist nur mit Zustimmung des Professors zulässig. Keiner solchen Zustimmung bedarf es bei Auflassung des betreffenden Faches an der Universität im Rahmen studienrechtlicher Änderungen.“
* **§ 49f Abs 9 Satz 3 VBG:** „§ 32 Abs. 2 Z 7 ist mit der Maßgabe anzuwenden, dass eine Kündigung erst mit Wirksamkeit des Ablaufs des Studienjahres erfolgen darf, in dem der Professor das 65. Lebensjahr vollendet.“
* **§ 49g Abs 1 Schlussteil VBG:** „längstens jedoch um drei Jahre. Eine solche Verlängerung tritt nicht ein, wenn der Vertragsprofessor als Ersatzkraft für einen unter Entfall der Bezüge beurlaubten oder freigestellten Universitätsprofessor oder Vertragsprofessor aufgenommen worden ist.“
* **§ 49h Abs 2 Satz 1 VBG:** „Das Rektorat hat den Professor auf Vorschlag oder nach Anhörung des Leiters der Organisationseinheit, der der Professor zugeordnet ist, und des Professors selbst mit der selbständigen Abhaltung von Lehrveranstaltungen im Ausmaß von mindestens sechs und höchstens zwölf Semesterstunden in wissenschaftlichen oder mindestens zwölf und höchstens 24 Semesterstunden in künstlerischen Fächern zu betrauen.“
* **§ 49i Abs 2 VBG:** „Das Ausmaß des Erholungsurlaubes beträgt für den Professor in jedem Kalenderjahr 240 Stunden. Der Verbrauch der Urlaubsstunden ist nur tageweise zulässig. Einem Urlaubstag entsprechen dabei acht Stunden.“
* **§ 49j Abs 1 VBG:** „Das Entgelt des vollbeschäftigten Professors ist unter Berücksichtigung seiner Aufgaben und Funktionen, der Stellung des zu vertretenden Faches an der betreffenden Universität, des Bedarfs nach den Studienvorschriften und der budgetären Bedeckbarkeit mit einem Jahresbruttobetrag in einem Rahmen von 43 952,5 € bis 131 857,6 € zu vereinbaren.“
* **§ 49k Abs 1 Satz 1 und Abs 2 VBG:** „Bei Beendigung des Dienstverhältnisses durch Zeitablauf gebührt dem Vertragsprofessor abweichend von § 84 Abs. 2 Z 1 eine Abfertigung, sofern er zu diesem Zeitpunkt wenigstens eine ununterbrochene fünfjährige tatsächliche Verwendung in dieser Funktion aufweist.“ „Die Abfertigung beträgt nach einer ununterbrochenen Verwendung von fünf Jahren 20%, nach sieben Jahren 25% des dem Vertragsprofessor gebührenden Jahresbruttoentgelts.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §49f“ bis „§49k“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH
nicht abgefragt. OGH RS0125131 (9 ObA 103/08z, zu einem Universitätsassistenten): § 35 kommt neben § 84 Abs 1 nicht zum Tragen.

## Spannungen

* **§ 49k Abs 1 und Vertretung, Wortlaut:** § 84 Abs 2 Z 1 nimmt Dienstverhältnisse zu Vertretungszwecken vom Ausschluss aus; § 49k Abs 1
  weicht von Z 1 ab. Ob bei Vertretung die Abfertigung nach § 84 oder nach § 49k zu bemessen ist, sagt der Text nicht. Das Modell führt
  diesen Fall als offen.

## Befunde

* Nach einer befristeten Vertragsprofessur gibt es erst ab fünf Jahren eine Abfertigung (`vbg_prof_abfertigung_erst_ab_fuenf_jahren`).

## Annahmen und Lesarten

* § 49j: Der Rahmen erhöht sich mit dem Gehalt der Gehaltsstufe 5 nach § 48 Abs 1 GehG seit 1. Jänner 2002. Beide Gehälter sind Eingaben
  (das GehG ist noch nicht formalisiert, das Gehalt 2002 nicht gelesen). Ohne Rundungsregel rechnet das Modell ganzzahlig über Kreuz.
* § 49k Abs 5: „innerhalb von zwölf Monaten“ bis einschließlich des Tages mit derselben Zahl zwölf Monate später.
* § 49k Abs 2: „nach sieben Jahren“ ab 84 vollen Monaten.
* § 49g Abs 3: „vier“ Experten als mindestens vier; die Soll-Vorschrift zum inländischen Experten ändert nichts.

## Nicht modelliert

Aufgaben- und Methodenbeschreibungen, die Leistungsprämien (Ermessen), die Bemessung des Entgelts innerhalb des Rahmens, die Prüfung der
Qualifikationen selbst.

@nicht-modelliert p49f/abs1/satz1: Funktionsbeschreibung (Universitätsprofessor nach § 97 UG)
@nicht-modelliert p49f/abs1/satz2: funktionelle Gleichstellung mit Vertragsprofessoren nach § 57, ohne eigene Rechtsfolge
@nicht-modelliert p49f/abs2/satz1: zwei Arten des Dienstverhältnisses; die Grenze der Befristung rechnet das Modell
@nicht-modelliert p49f/abs5: Methode der Personalauswahl, ohne Folge für den Anspruch
@nicht-modelliert p49g/abs4/satz2: Bedachtnahme auf die Bewertung durch Studierende
@nicht-modelliert p49h/abs1/satz1: Einleitung des Aufgabenkatalogs
@nicht-modelliert p49h/abs1/z1: Aufgabe Fach in Forschung und Lehre vertreten (Katalog)
@nicht-modelliert p49h/abs1/z2: Aufgabe Lehrveranstaltungen und Prüfungen (Katalog; das Ausmaß steht in Abs 2)
@nicht-modelliert p49h/abs1/z3: Aufgabe Betreuung (Katalog)
@nicht-modelliert p49h/abs1/z4: Aufgabe Organisation und Evaluierung (Katalog)
@nicht-modelliert p49h/abs1/z5: weitere Pflichten nach § 49b Abs 4 oder 6, dort modelliert
@nicht-modelliert p49h/abs2/satz3: Bedarf und Bedeckbarkeit sind Leitlinie der Betrauung, ohne Zahl
@nicht-modelliert p49h/abs3/satz1: persönliche Erfüllung mit örtlicher und zeitlicher Bindung
@nicht-modelliert p49j/abs6/satz3: Leistungsprämien nach Ermessen („können“)

## Mutation

`tools/mutiere.py`: 361 Mutanten, 359 gültig, 354 getötet. Die fünf Überlebenden sind gleichwertig: Musterwerte über der Schwelle (Experten,
Verwendungsmonate), „mehr als 1 Stunde“ bei Vielfachen von 8, und die Sonderzahlung mit gleichem Entgelt in beiden Monaten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49f bis 49k VBG (Vertragsprofessuren an Universitäten: Befristung, Erfordernisse, Lehre, Urlaub, Entgelt, Abfertigung), OGH RS0125131 | `vbg_prof_abfertigung_erst_ab_fuenf_jahren`

namespace AustrianLawLean.VBG.Universitaetsprofessoren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Universitaetslehrer
open AustrianLawLean.BDG.UniversitaetsLehrer (Fach)

/-! ## Dienstverhältnis (§ 49f) -/

/-- § 49f Abs 2 Satz 2: Eine Befristung dauert längstens sieben Jahre.
    @key p49f/abs2/satz2 -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ 84)

/-- Angaben zur Bewerbung um eine Professur. -/
structure Bewerbung where
  /-- Z 1: entsprechende abgeschlossene Hochschulbildung. -/
  hochschulbildung : Bool
  /-- Abs 4 Schlussteil (nur künstlerisch): gleich zu wertende Eignung statt Z 1. -/
  gleichzuwertendeEignung : Wertung
  /-- Z 2: hervorragende Qualifikation. -/
  qualifikation : Wertung
  /-- Z 3. -/
  paedagogischeEignung : Wertung
  /-- Z 4. -/
  fuehrungskraft : Wertung
  /-- Z 5. -/
  auslandserfahrung : Bool
  /-- Z 6: außeruniversitäre Praxis. -/
  praxis : Bool
  /-- Z 6: ob sie im Fach möglich und sinnvoll ist. -/
  praxisMoeglichUndSinnvoll : Bool
  /-- Abs 3 Z 7: ärztliche oder zahnärztliche Verwendung. -/
  aerztlicheVerwendung : Bool
  /-- Abs 3 Z 7: Befugnis als Fachärztin, Facharzt, Zahnärztin oder Zahnarzt. -/
  facharztBefugnis : Bool

/-- § 49f Abs 3 und 4: Sind die Anstellungserfordernisse erfüllt? Das ist nur notwendig für die Aufnahme.
    @key p49f/abs3/satz1 @key p49f/abs3/z1 @key p49f/abs3/z2 @key p49f/abs3/z3 @key p49f/abs3/z4 @key p49f/abs3/z5 @key p49f/abs3/z6 @key p49f/abs3/z7
    @key p49f/abs4/satz1 @key p49f/abs4/z1 @key p49f/abs4/z2 @key p49f/abs4/z3 @key p49f/abs4/z4 @key p49f/abs4/z5 @key p49f/abs4/z6 @key p49f/abs4/s1 -/
def erfordernisseErfuellt (f : Fach) (b : Bewerbung) : Wertung :=
  let bildung := match f with
    | .wissenschaftlich => Wertung.ofBool b.hochschulbildung
    | .kuenstlerisch => (Wertung.ofBool b.hochschulbildung).oder b.gleichzuwertendeEignung
  let praxis := Wertung.ofBool (b.praxis || !b.praxisMoeglichUndSinnvoll)
  let arzt := match f with
    | .wissenschaftlich => Wertung.ofBool (!b.aerztlicheVerwendung || b.facharztBefugnis)
    | .kuenstlerisch => .ja
  bildung.und (b.qualifikation.und (b.paedagogischeEignung.und (b.fuehrungskraft.und
    ((Wertung.ofBool b.auslandserfahrung).und (praxis.und arzt)))))

/-- Muster: alles erfüllt. -/
def bewerbungMuster : Bewerbung :=
  { hochschulbildung := true, gleichzuwertendeEignung := .nein, qualifikation := .ja, paedagogischeEignung := .ja, fuehrungskraft := .ja,
    auslandserfahrung := true, praxis := true, praxisMoeglichUndSinnvoll := true, aerztlicheVerwendung := false, facharztBefugnis := false }

example : erfordernisseErfuellt .wissenschaftlich bewerbungMuster = .ja ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with hochschulbildung := false, gleichzuwertendeEignung := .ja } = .nein ∧
    erfordernisseErfuellt .kuenstlerisch { bewerbungMuster with hochschulbildung := false, gleichzuwertendeEignung := .ja } = .ja ∧
    erfordernisseErfuellt .kuenstlerisch { bewerbungMuster with hochschulbildung := false } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with qualifikation := .nein } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with paedagogischeEignung := .nein } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with fuehrungskraft := .offen } = .offen ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with auslandserfahrung := false } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with praxis := false } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with praxis := false, praxisMoeglichUndSinnvoll := false } = .ja ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with aerztlicheVerwendung := true } = .nein ∧
    erfordernisseErfuellt .wissenschaftlich { bewerbungMuster with aerztlicheVerwendung := true, facharztBefugnis := true } = .ja ∧
    erfordernisseErfuellt .kuenstlerisch { bewerbungMuster with aerztlicheVerwendung := true } = .ja := by decide

/-- § 49f Abs 6: Im Dienstvertrag sind Fachbezeichnung und Universität anzuführen. true: ordnungsgemäß.
    @key p49f/abs6 -/
def vertragsangabenVollstaendig (fachbezeichnung universitaet : Bool) : Bool := fachbezeichnung && universitaet

/-- § 49f Abs 7: Welche Stellen des Abschnitts I gelten für Professoren nicht? §§ 3 Abs 2 und 3, 3b, 4 Abs 4, 4a, 10 bis 15a, 19, 22 Abs 2 bis 4
    und 6, 22a, 22b, 26, 27a Abs 1 und 4 bis 8, 27c, 28b, 30 Abs 5 und 6. Übrige Stellen gelten, soweit sich aus den folgenden
    Bestimmungen nichts anderes ergibt.
    @key p49f/abs7 -/
def abschnittEinsAusgenommen (s : Stelle) : Bool :=
  let n := s.paragraf
  let b := s.buchstabe
  let a := s.absatz
  (n == 3 && b == 0 && (a == 2 || a == 3)) || (n == 3 && b == 2) || (n == 4 && b == 0 && a == 4) || (n == 4 && b == 1) ||
  (decide (10 ≤ n ∧ n ≤ 14)) || (n == 15 && b ≤ 1) || (n == 19 && b == 0) ||
  (n == 22 && b == 0 && (decide (2 ≤ a ∧ a ≤ 4) || a == 6)) || (n == 22 && (b == 1 || b == 2)) || (n == 26 && b == 0) ||
  (n == 27 && b == 1 && (a == 1 || decide (4 ≤ a ∧ a ≤ 8))) || (n == 27 && b == 3) || (n == 28 && b == 2) ||
  (n == 30 && b == 0 && (a == 5 || a == 6))

example : abschnittEinsAusgenommen ⟨3, 0, 2⟩ = true ∧ abschnittEinsAusgenommen ⟨3, 0, 3⟩ = true ∧ abschnittEinsAusgenommen ⟨3, 0, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨3, 2, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨3, 1, 2⟩ = false ∧ abschnittEinsAusgenommen ⟨4, 0, 4⟩ = true ∧
    abschnittEinsAusgenommen ⟨4, 0, 3⟩ = false ∧ abschnittEinsAusgenommen ⟨4, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨10, 0, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨9, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨15, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨15, 2, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨19, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨19, 1, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨22, 0, 2⟩ = true ∧
    abschnittEinsAusgenommen ⟨22, 0, 4⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 5⟩ = false ∧ abschnittEinsAusgenommen ⟨22, 0, 6⟩ = true ∧
    abschnittEinsAusgenommen ⟨22, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨22, 2, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨26, 0, 1⟩ = true ∧
    abschnittEinsAusgenommen ⟨27, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨27, 1, 3⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 1, 8⟩ = true ∧
    abschnittEinsAusgenommen ⟨27, 3, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨28, 2, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨28, 1, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨30, 0, 5⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 6⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 4⟩ = false := by
  decide

example : abschnittEinsAusgenommen ⟨14, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨27, 1, 4⟩ = true ∧
    abschnittEinsAusgenommen ⟨27, 1, 9⟩ = false ∧ abschnittEinsAusgenommen ⟨30, 0, 1⟩ = false := by decide

/-- § 49f Abs 8: Versetzung oder Dienstzuteilung. Ohne Zustimmung der Professorin oder des Professors nur bei Auflassung des Faches im Rahmen
    studienrechtlicher Änderungen; immer nur mit Zustimmung der beteiligten Universitäten. Bei der Auflassung bleiben die übrigen Voraussetzungen
    der §§ 6 und 6a zu prüfen (offen); die Entscheidung trifft das Wissenschaftsministerium.
    @key p49f/abs8/satz1 @key p49f/abs8/satz2 @key p49f/abs8/satz3 -/
def versetzungZulaessig (zustimmung fachAufgelassen universitaetenStimmenZu : Bool) : Wertung :=
  if !universitaetenStimmenZu || (!zustimmung && !fachAufgelassen) then .nein
  else if zustimmung then .ja else .offen

/-- § 49f Abs 9 Satz 1: § 32 Abs 2 Z 4 (Grundausbildung und Prüfungen) und § 32 Abs 3 bis 5 sind nicht anzuwenden. `ziffer` 0 für den Absatz.
    @key p49f/abs9/satz1 -/
def paragraf32Ausgenommen (absatz ziffer : Nat) : Bool := (absatz == 2 && ziffer == 4) || decide (3 ≤ absatz ∧ absatz ≤ 5)

/-- § 49f Abs 9 Satz 2: Keine Kündigung wegen der in Forschung oder Lehre vertretenen Auffassung oder Methode.
    @key p49f/abs9/satz2 -/
def kuendigungWegenAuffassungZulaessig (wegenAuffassungOderMethode : Bool) : Wertung :=
  if wegenAuffassungOderMethode then .nein else .offen

/-- § 49f Abs 9 Satz 3: Die Alterskündigung (§ 32 Abs 2 Z 7) darf frühestens mit Ablauf des Studienjahres wirken, in dem das 65. Lebensjahr
    vollendet wird; davor nein, danach kommt es auf die übrigen Voraussetzungen an.
    @key p49f/abs9/satz3 -/
def alterskuendigungWirksamZulaessig (geburt wirksamkeit : Datum) : Wertung :=
  if Datum.lt wirksamkeit (AustrianLawLean.BDG.UniversitaetsLehrer.studienjahrEnde geburt 65) then .nein else .offen

example : vertragsangabenVollstaendig true true = true ∧ vertragsangabenVollstaendig true false = false ∧
    vertragsangabenVollstaendig false true = false ∧ befristungZulaessig 84 = true ∧ befristungZulaessig 85 = false ∧
    versetzungZulaessig true false true = .ja ∧ versetzungZulaessig true false false = .nein ∧ versetzungZulaessig false false true = .nein ∧
    versetzungZulaessig false true true = .offen ∧ versetzungZulaessig false true false = .nein ∧ paragraf32Ausgenommen 2 4 = true ∧
    paragraf32Ausgenommen 2 7 = false ∧ paragraf32Ausgenommen 3 0 = true ∧ paragraf32Ausgenommen 5 0 = true ∧
    paragraf32Ausgenommen 6 0 = false ∧ paragraf32Ausgenommen 1 4 = false ∧ kuendigungWegenAuffassungZulaessig true = .nein ∧
    kuendigungWegenAuffassungZulaessig false = .offen ∧
    alterskuendigungWirksamZulaessig ⟨1962, 5, 10⟩ ⟨2027, 9, 29⟩ = .nein ∧
    alterskuendigungWirksamZulaessig ⟨1962, 5, 10⟩ ⟨2027, 9, 30⟩ = .offen := by decide +kernel

/-! ## Verlängerung (§ 49g) -/

/-- § 49g Abs 1: Um wie viele Monate verlängert sich die befristete Vertragsprofessur wegen Beschäftigungsverbots nach §§ 3 bis 5 MSchG und Karenz nach
    MSchG oder VKG? Zusammen höchstens drei Jahre; nicht bei Aufnahme als Ersatzkraft.
    @key p49g/abs1/satz1 @key p49g/abs1/z1 @key p49g/abs1/z2 @key p49g/abs1/s1/satz1 @key p49g/abs1/s1/satz2 -/
def verlaengerungMonate (beschaeftigungsverbot karenz : Nat) (ersatzkraft : Bool) : Nat :=
  if ersatzkraft then 0 else min (beschaeftigungsverbot + karenz) 36

/-- Voraussetzungen der Umwandlung in ein unbefristetes Dienstverhältnis. -/
structure Umwandlung where
  zustimmungDerProfessur : Bool
  bedarfImEntwicklungsplan : Bool
  experten : Nat
  /-- Davon im Ausland als Universitätsprofessoren oder gleich zu wertend tätig. -/
  expertenImAusland : Nat
  evaluierungPositiv : Bool

/-- § 49g Abs 2 bis 4: Kann der Rektor auf unbestimmte Zeit verlängern? Fehlt eine Voraussetzung, nein; sonst liegt es beim Rektor („kann“).
    @key p49g/abs2 @key p49g/abs3/satz1 @key p49g/abs3/z1 @key p49g/abs3/z2 @key p49g/abs4/satz1 -/
def unbefristetMoeglich (u : Umwandlung) : Wertung :=
  if u.zustimmungDerProfessur && u.bedarfImEntwicklungsplan && decide (4 ≤ u.experten) && decide (2 ≤ u.expertenImAusland) &&
      u.evaluierungPositiv then .offen else .nein

def umwandlungMuster : Umwandlung :=
  { zustimmungDerProfessur := true, bedarfImEntwicklungsplan := true, experten := 4, expertenImAusland := 2, evaluierungPositiv := true }

example : verlaengerungMonate 4 12 false = 16 ∧ verlaengerungMonate 12 24 false = 36 ∧ verlaengerungMonate 12 25 false = 36 ∧
    verlaengerungMonate 4 12 true = 0 ∧ unbefristetMoeglich umwandlungMuster = .offen ∧
    unbefristetMoeglich { umwandlungMuster with zustimmungDerProfessur := false } = .nein ∧
    unbefristetMoeglich { umwandlungMuster with bedarfImEntwicklungsplan := false } = .nein ∧
    unbefristetMoeglich { umwandlungMuster with experten := 3 } = .nein ∧
    unbefristetMoeglich { umwandlungMuster with expertenImAusland := 1 } = .nein ∧
    unbefristetMoeglich { umwandlungMuster with evaluierungPositiv := false } = .nein := by decide

/-! ## Aufgaben und Arbeitszeit (§ 49h) -/

/-- § 49h Abs 2: Ist die Betrauung mit Lehre in diesem Ausmaß (Semesterstunden) zulässig? 6 bis 12 wissenschaftlich, 12 bis 24 künstlerisch; darunter
    nur vorübergehend in besonders begründeten Fällen. Anders als § 165 Abs 4 BDG nennt das VBG ein Höchstmaß.
    @key p49h/abs2/satz1 @key p49h/abs2/satz2 -/
def lehrbetrauungZulaessig (f : Fach) (stunden : Nat) (besondersBegruendet voruebergehend : Bool) : Bool :=
  let (u, o) := match f with
    | .wissenschaftlich => (6, 12)
    | .kuenstlerisch => (12, 24)
  if o < stunden then false else if stunden < u then besondersBegruendet && voruebergehend else true

/-- § 49h Abs 3 Satz 2 und 3: Bindung an Ort und Zeit bei Forschung nur, soweit Zusammenarbeit oder Sachmittel es erfordern; ohne Bindung muss man
    erreichbar sein. true: Bindung besteht.
    @key p49h/abs3/satz2 @key p49h/abs3/satz3 -/
def ortsUndZeitbindung (nurForschung zusammenarbeitOderSachmittelErfordern : Bool) : Bool :=
  !nurForschung || zusammenarbeitOderSachmittelErfordern

/-- § 49h Abs 4: Durch die persönliche Erfüllung der Aufgaben gilt die regelmäßige Wochendienstzeit als erbracht (wie § 165 Abs 3 BDG).
    @key p49h/abs4 -/
def wochendienstzeitErbracht (persoenlichErfuellt : Bool) : Wertung :=
  AustrianLawLean.BDG.UniversitaetsLehrer.wochendienstzeitErbracht true persoenlichErfuellt

/-- § 49h Abs 5: Welche BDG-Bestimmungen zur Dienstzeit gelten für Professoren nicht? (§ 20 VBG gilt mit dieser Maßgabe.)
    @key p49h/abs5 -/
def arbeitszeitAusgenommen (s : ArbeitszeitStelle) : Wertung := arbeitszeitAusgeschlossen true s

example : lehrbetrauungZulaessig .wissenschaftlich 6 false false = true ∧ lehrbetrauungZulaessig .wissenschaftlich 12 false false = true ∧
    lehrbetrauungZulaessig .wissenschaftlich 13 true true = false ∧ lehrbetrauungZulaessig .wissenschaftlich 5 false false = false ∧
    lehrbetrauungZulaessig .wissenschaftlich 5 true true = true ∧ lehrbetrauungZulaessig .wissenschaftlich 5 true false = false ∧
    lehrbetrauungZulaessig .wissenschaftlich 5 false true = false ∧ lehrbetrauungZulaessig .kuenstlerisch 12 false false = true ∧
    lehrbetrauungZulaessig .kuenstlerisch 11 false false = false ∧ lehrbetrauungZulaessig .kuenstlerisch 24 false false = true ∧
    lehrbetrauungZulaessig .kuenstlerisch 25 false false = false ∧ ortsUndZeitbindung true false = false ∧
    ortsUndZeitbindung true true = true ∧ ortsUndZeitbindung false false = true ∧ wochendienstzeitErbracht true = .ja ∧
    wochendienstzeitErbracht false = .offen ∧ arbeitszeitAusgenommen (.p48 3 0 1) = .ja ∧ arbeitszeitAusgenommen (.p48 7 0 1) = .nein := by
  decide

/-! ## Titel und Urlaub (§ 49i) -/

/-- § 49i Abs 1: „Vertragsprofessor“ im befristeten, „Universitätsprofessor“ im unbefristeten Dienstverhältnis.
    @key p49i/abs1/satz1 @key p49i/abs1/z1 @key p49i/abs1/z2 -/
def funktionsbezeichnung (befristet : Bool) : String := if befristet then "Vertragsprofessor" else "Universitätsprofessor"

/-- § 49i Abs 2 Satz 1: Erholungsurlaub in Stunden je Kalenderjahr, unabhängig vom Alter.
    @key p49i/abs2/satz1 -/
def urlaubStunden : Nat := 240

/-- § 49i Abs 2 Satz 2 und 3: Nur tageweise; ein Tag sind acht Stunden. true: zulässiger Verbrauch.
    @key p49i/abs2/satz2 @key p49i/abs2/satz3 -/
def verbrauchTageweise (stunden : Nat) : Bool := decide (0 < stunden) && stunden % 8 == 0

/-- § 49i Abs 3: Der Urlaub ist nicht auf die lehrveranstaltungsfreie Zeit beschränkt, aber unter Berücksichtigung der dienstlichen Interessen festzulegen
    (wie § 167 Abs 2 BDG).
    @key p49i/abs3 -/
def urlaubWaehrendLehrzeit (dienstlicheInteressenEntgegen : Wertung) : Wertung :=
  AustrianLawLean.BDG.UniversitaetsLehrer.urlaubInLehrzeit dienstlicheInteressenEntgegen

example : funktionsbezeichnung true = "Vertragsprofessor" ∧ funktionsbezeichnung false = "Universitätsprofessor" ∧ urlaubStunden / 8 = 30 ∧
    verbrauchTageweise 8 = true ∧ verbrauchTageweise 16 = true ∧ verbrauchTageweise 12 = false ∧ verbrauchTageweise 0 = false ∧
    urlaubWaehrendLehrzeit .nein = .ja ∧ urlaubWaehrendLehrzeit .ja = .offen := by decide

example : urlaubStunden = 240 := by decide

/-! ## Entgelt (§ 49j) -/

/-- Untere und obere Grenze des Rahmens zum 1. Jänner 2002 in Cent. -/
def rahmen2002 : Nat × Nat := (4395250, 13185760)

/-- § 49j Abs 1 und 5: Liegt der Jahresbruttobetrag eines Vollbeschäftigten im Rahmen? Die Grenzen erhöhen sich um den Prozentsatz, um den das Gehalt der
    Gehaltsstufe 5 eines Universitätsprofessors nach § 48 Abs 1 GehG seit 1. Jänner 2002 gestiegen ist (beide Gehälter als Eingabe, Cent).
    @key p49j/abs1 @key p49j/abs5 -/
def imRahmen (jahresCent gehalt2002Cent gehaltHeuteCent : Nat) : Wertung :=
  if gehalt2002Cent = 0 then .offen
  else Wertung.ofBool (decide (rahmen2002.1 * gehaltHeuteCent ≤ jahresCent * gehalt2002Cent) &&
    decide (jahresCent * gehalt2002Cent ≤ rahmen2002.2 * gehaltHeuteCent))

/-- § 49j Abs 2: Bei Teilbeschäftigung der entsprechende Anteil (§ 21).
    @key p49j/abs2 -/
def entgeltTeilbeschaeftigt (jahresCent teil voll : Nat) : Nat := AustrianLawLean.VBG.Entlohnung.teilentgelt jahresCent teil voll

/-- § 49j Abs 3: Das Jahresentgelt sind 14 gleiche Teile, zwölf Monatsentgelte und zwei Sonderzahlungen. Abgerundet und aufgerundet je Teil (Cent).
    @key p49j/abs3 -/
def vierzehntel (jahresCent : Nat) : Nat × Nat := (jahresCent / 14, (jahresCent + 13) / 14)

/-- § 49j Abs 4: Bei Verwendung nur während eines Teils des Jahres gebührt das Entgelt nach den Regeln des § 8a anteilig; die Sonderzahlung wie dort
    (`VBG.Verwendung.sonderzahlung`). Die monatliche Aufteilung nennt § 8a nicht.
    @key p49j/abs4 -/
def sonderzahlungAnteilig (monatsentgelt : Nat) (teil ganz : Nat) : Nat × Nat :=
  AustrianLawLean.VBG.Verwendung.sonderzahlung monatsentgelt monatsentgelt false false teil ganz

/-- § 49j Abs 6 Satz 1 und 2: Ist die Leistung mit dem Entgelt abgegolten? Nicht Journal- und Bereitschaftsdienste und die Leistungen darin, auch nicht
    Tätigkeiten nach § 26 Abs 1 und § 27 UG, für die gesondert abgegolten wird.
    @key p49j/abs6/satz1 @key p49j/abs6/satz2 -/
def abgegolten : Leistung → Bool
  | .mehrleistung => true
  | .journaldienst | .imJournaldienst | .ug26Abgegolten | .ug27Abgegolten => false

example : imRahmen 4395250 100 100 = .ja ∧ imRahmen 4395249 100 100 = .nein ∧ imRahmen 13185760 100 100 = .ja ∧
    imRahmen 13185761 100 100 = .nein ∧ imRahmen 8790500 100 200 = .ja ∧ imRahmen 8790499 100 200 = .nein ∧
    imRahmen 5000000 0 100 = .offen ∧ entgeltTeilbeschaeftigt 4200000 20 40 = 2100000 ∧ vierzehntel 14000000 = (1000000, 1000000) ∧
    vierzehntel 14000001 = (1000000, 1000001) ∧ sonderzahlungAnteilig 300000 2 3 = (600000, 6) ∧ abgegolten .mehrleistung = true ∧
    abgegolten .journaldienst = false ∧ abgegolten .imJournaldienst = false ∧ abgegolten .ug26Abgegolten = false ∧
    abgegolten .ug27Abgegolten = false := by decide

/-! ## Abfertigung (§ 49k) -/

/-- Ende einer befristeten Vertragsprofessur. -/
structure ProfEnde where
  zeitablauf : Bool
  /-- Dienstverhältnis zu Vertretungszwecken. -/
  vertretung : Bool
  /-- Ununterbrochene tatsächliche Verwendung in dieser Funktion in Monaten. -/
  verwendungMonate : Nat
  /-- Zeiten der Freistellung nach § 49d, des Beschäftigungsverbots und der Karenz nach MSchG oder VKG (einzurechnen). -/
  einzurechnendeMonate : Nat
  /-- Abs 3: gleichzeitig mit mindestens halbem Ausmaß bei einer inländischen Gebietskörperschaft. -/
  zweitesDienstverhaeltnisHalb : Bool
  /-- Abs 3: unmittelbar anschließend beim Bund oder bei einer Universität übernommen. -/
  unmittelbarUebernommen : Bool

inductive Abfertigungsfolge where
  /-- Prozent des Jahresbruttoentgelts. -/
  | prozent (p : Nat)
  | keine
  /-- Der Text entscheidet nicht (nicht Zeitablauf, oder Vertretung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 49k Abs 1 bis 3: Abfertigung nach Zeitablauf. Ab fünf Jahren 20 %, ab sieben 25 %; keine bei Doppelverhältnis oder Übernahme.
    @key p49k/abs1/satz1 @key p49k/abs1/satz2 @key p49k/abs2 @key p49k/abs3 -/
def abfertigungZeitablauf (e : ProfEnde) : Abfertigungsfolge :=
  let monate := e.verwendungMonate + e.einzurechnendeMonate
  if e.zweitesDienstverhaeltnisHalb || e.unmittelbarUebernommen then .keine
  else if !e.zeitablauf || e.vertretung then .offen
  else if monate < 60 then .keine else if monate < 84 then .prozent 20 else .prozent 25

def profEndeMuster : ProfEnde :=
  { zeitablauf := true, vertretung := false, verwendungMonate := 60, einzurechnendeMonate := 0, zweitesDienstverhaeltnisHalb := false,
    unmittelbarUebernommen := false }

/-- Befund: Nach Zeitablauf gibt es erst ab fünf Jahren tatsächlicher Verwendung eine Abfertigung, ab sieben Jahren eine höhere. -/
theorem vbg_prof_abfertigung_erst_ab_fuenf_jahren :
    abfertigungZeitablauf { profEndeMuster with verwendungMonate := 59 } = .keine ∧
    abfertigungZeitablauf profEndeMuster = .prozent 20 ∧
    abfertigungZeitablauf { profEndeMuster with verwendungMonate := 84 } = .prozent 25 := by decide

example : abfertigungZeitablauf { profEndeMuster with verwendungMonate := 83 } = .prozent 20 ∧
    abfertigungZeitablauf { profEndeMuster with verwendungMonate := 50, einzurechnendeMonate := 10 } = .prozent 20 ∧
    abfertigungZeitablauf { profEndeMuster with zeitablauf := false } = .offen ∧
    abfertigungZeitablauf { profEndeMuster with vertretung := true } = .offen ∧
    abfertigungZeitablauf { profEndeMuster with zweitesDienstverhaeltnisHalb := true } = .keine ∧
    abfertigungZeitablauf { profEndeMuster with unmittelbarUebernommen := true, zeitablauf := false } = .keine := by decide

/-- § 49k Abs 4: Darf bei einvernehmlicher Lösung eine Abfertigung vereinbart werden? Nicht bei den Ausschlüssen des Abs 3; sonst nur, wenn nach den
    Voraussetzungen des § 84 Abs 3 aufgelöst wurde und das Dienstverhältnis mindestens drei Jahre gedauert hat.
    @key p49k/abs4 -/
def einvernehmlicheVereinbarungZulaessig (ausschlussNachAbs3 voraussetzungenNach84Abs3 : Bool) (dienstMonate : Nat) : Bool :=
  !ausschlussNachAbs3 && voraussetzungenNach84Abs3 && decide (36 ≤ dienstMonate)

/-- § 49k Abs 5: Wie viel Prozent der erhaltenen Abfertigung sind bei Wiederaufnahme in den Bundesdienst oder ein Arbeitsverhältnis zur Universität
    zurückzuzahlen? Nach dem Ende innerhalb von 12, 24, 36, 48 Monaten 50, 40, 30, 20 %, danach nichts.
    @key p49k/abs5/satz1 @key p49k/abs5/z1 @key p49k/abs5/z2 @key p49k/abs5/z3 @key p49k/abs5/z4 @key p49k/abs5/s1 -/
def rueckzahlungProzent (abfertigungNachAbs1Erhalten : Bool) (ende aufnahme : Datum) : Nat :=
  if !abfertigungNachAbs1Erhalten then 0
  else if Datum.le aufnahme (Datum.plusMonate ende 12) then 50
  else if Datum.le aufnahme (Datum.plusMonate ende 24) then 40
  else if Datum.le aufnahme (Datum.plusMonate ende 36) then 30
  else if Datum.le aufnahme (Datum.plusMonate ende 48) then 20
  else 0

example : rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = 40 ∧ rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2030, 1, 15⟩ = 30 := by
  decide +kernel

/-- § 49k Abs 6: Für die Abfertigung von (unbefristeten) Universitätsprofessoren gilt § 84. true: § 84 anzuwenden.
    @key p49k/abs6 -/
def paragraf84Anzuwenden (befristet : Bool) : Wertung := if befristet then .offen else .ja

example : einvernehmlicheVereinbarungZulaessig false true 36 = true ∧ einvernehmlicheVereinbarungZulaessig false true 35 = false ∧
    einvernehmlicheVereinbarungZulaessig true true 36 = false ∧ einvernehmlicheVereinbarungZulaessig false false 36 = false ∧
    rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ = 50 ∧ rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2028, 1, 16⟩ = 40 ∧
    rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ = 30 ∧ rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2030, 1, 16⟩ = 20 ∧
    rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2031, 1, 15⟩ = 20 ∧ rueckzahlungProzent true ⟨2027, 1, 15⟩ ⟨2031, 1, 16⟩ = 0 ∧
    rueckzahlungProzent false ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ = 0 ∧ paragraf84Anzuwenden false = .ja ∧ paragraf84Anzuwenden true = .offen := by
  decide +kernel

end AustrianLawLean.VBG.Universitaetsprofessoren
