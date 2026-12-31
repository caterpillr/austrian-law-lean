import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bachelor-, Diplom-, Master- und Doktorarbeiten und ihre Veröffentlichung (§§ 80 bis 83, 86 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 80
(`NOR40232373`), § 81 (`NOR40196482`), § 82 (`NOR40196483`), § 83 (`NOR40232374`), § 86 (`NOR40196487`).

Zitate:
* **§ 81 Abs 1 Satz 2 und 3 UG:** „In besonders berufsorientierten Studien mit Ausnahme von Lehramtsstudien ist es
  zulässig, im Curriculum anstelle der Diplom- oder Masterarbeit einen anderen gleichwertigen Nachweis vorzusehen. Die
  Abfassung als Klausurarbeit ist unzulässig.“
* **§ 81 Abs 2 UG:** „Die Aufgabenstellung der Diplom- oder Masterarbeit ist so zu wählen, dass für eine Studierende
  oder einen Studierenden die Bearbeitung innerhalb von sechs Monaten möglich und zumutbar ist.“
* **§ 86 Abs 3 UG:** „Von der Veröffentlichungspflicht ausgenommen sind die wissenschaftlichen oder künstlerischen
  Arbeiten oder deren Teile, die einer Massenvervielfältigung nicht zugänglich sind.“
* **§ 86 Abs 4 UG:** „Anlässlich der Übergabe einer wissenschaftlichen oder künstlerischen Arbeit oder der
  Dokumentation der künstlerischen Arbeit ist die Verfasserin oder der Verfasser berechtigt, den Ausschluss der Benützung
  der abgelieferten Exemplare für längstens fünf Jahre nach der Übergabe zu beantragen. Dem Antrag ist vom für die
  studienrechtlichen Angelegenheiten zuständigen Organ stattzugeben, wenn die oder der Studierende glaubhaft macht, dass
  wichtige rechtliche oder wirtschaftliche Interessen der oder des Studierenden gefährdet sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die studienrechtlichen Bestimmungen in der Fassung BGBl. I Nr. 93/2021 gelten ab dem Studienjahr 2022/23 (§ 143
Abs 76). §§ 80 bis 83 und 86 sind davon nicht unterschiedlich behandelt; die Funktionen ohne Datum meinen die heutige
Fassung.

## Rechtsprechung

Siehe den Paketbericht in `reviews/`.

## Befunde

* **Sperre höchstens fünf Jahre (`sperre_hoechstens_fuenf_jahre`):** Länger lässt § 86 Abs 4 keine Sperre zu.
* **Veröffentlichung auch zweimal (`dissertation_auch_nationalbibliothek`):** Die Dissertation geht an die
  Universitätsbibliothek und an die Nationalbibliothek, die Masterarbeit nur an die Universitätsbibliothek.

## Annahmen

* Ob wichtige Interessen glaubhaft gemacht sind, ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert 20002128/p80/abs1/satz1: Vorgabe für das Curriculum, Bachelorarbeiten im Rahmen von Lehrveranstaltungen.
* @nicht-modelliert 20002128/p80/abs1/satz2: Regelungsauftrag an das Curriculum.
* @nicht-modelliert 20002128/p80/abs2: Verweis auf das Urheberrechtsgesetz, dessen Folgen dort geregelt sind.
* @nicht-modelliert 20002128/p81/abs1/satz4: Regelungsauftrag an Satzung und Curriculum.
* @nicht-modelliert 20002128/p81/abs4: Verweis auf § 80 Abs 2.
* @nicht-modelliert 20002128/p82/abs2/satz3: Regelungsauftrag an Satzung und Curriculum.
* @nicht-modelliert 20002128/p82/abs3: Sinngemäße Geltung von §§ 80 Abs 2 und 81 Abs 3, dort gerechnet.
* @nicht-modelliert 20002128/p83/abs1/satz2: Regelungsauftrag an Satzung und Curriculum.
* @nicht-modelliert 20002128/p83/abs2: Sinngemäße Geltung von §§ 80 Abs 2 und 81 Abs 3, dort gerechnet.
* @nicht-modelliert 20002128/p86/abs1/satz2: Ermächtigung der Satzung zur elektronischen Übergabe.
* @nicht-modelliert 20002128/p86/abs1/satz3: Ermächtigung der Satzung zum Repositorium.
* @nicht-modelliert 20002128/p86/abs2/satz2: Ermächtigung der Satzung zur elektronischen Übergabe.
* @nicht-modelliert 20002128/p86/abs2/satz3: Ermächtigung der Satzung zum Repositorium.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80 bis 83, 86 UG | `sperre_hoechstens_fuenf_jahre`, `dissertation_auch_nationalbibliothek`, `thema_in_sechs_monaten`

namespace AustrianLawLean.UG.Arbeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Studium, an dessen Ende eine Arbeit steht. -/
inductive Studium where
  /-- Diplom- oder Masterstudium in wissenschaftlichen Fächern. -/
  | diplomOderMaster
  /-- Künstlerisches Diplom- oder Masterstudium. -/
  | kuenstlerisch
  /-- Doktoratsstudium oder kombiniertes Master- und Doktoratsstudium. -/
  | doktorat
  deriving DecidableEq, Repr

/-- Welche Arbeit verlangt ist. -/
inductive Arbeitsform where
  | diplomOderMasterarbeit
  | gleichwertigerNachweis
  | kuenstlerischeArbeit
  | wissenschaftlicheStattKuenstlerische
  | dissertation
  deriving DecidableEq, Repr

/-- § 81 Abs 1 Satz 1 und 2, § 82 Abs 1, § 83 Abs 1 Satz 1: Ist diese Form der Arbeit zulässig? Ein anderer
    gleichwertiger Nachweis braucht eine Vorschrift im Curriculum (`ersatzImCurriculum`), kein Lehramtsstudium und ein
    besonders berufsorientiertes Studium (Wertung).
    * @key 20002128/p81/abs1/satz1
    * @key 20002128/p81/abs1/satz2
    * @key 20002128/p82/abs1/satz1
    * @key 20002128/p82/abs1/satz2
    * @key 20002128/p83/abs1/satz1 -/
def formZulaessig (s : Studium) (f : Arbeitsform) (lehramt ersatzImCurriculum : Bool)
    (besondersBerufsorientiert : Wertung) : Wertung :=
  match s, f with
  | .diplomOderMaster, .diplomOderMasterarbeit => .ja
  | .diplomOderMaster, .gleichwertigerNachweis =>
      if !ersatzImCurriculum || lehramt then .nein else besondersBerufsorientiert
  | .kuenstlerisch, .kuenstlerischeArbeit => .ja
  | .kuenstlerisch, .wissenschaftlicheStattKuenstlerische => .ja
  | .doktorat, .dissertation => .ja
  | _, _ => .nein

/-- § 82 Abs 2 Satz 1 und 2: Die künstlerische Arbeit braucht neben dem künstlerischen Teil einen schriftlichen Teil,
    der ihn erläutert.
    * @key 20002128/p82/abs2/satz1
    * @key 20002128/p82/abs2/satz2 -/
def kuenstlerischeArbeitVollstaendig (kuenstlerischerTeil schriftlicherTeil erlaeutert : Bool) : Bool :=
  kuenstlerischerTeil && schriftlicherTeil && erlaeutert

/-- § 81 Abs 1 Satz 3 und Abs 2: Die Aufgabe ist unzulässig als Klausurarbeit, und sie ist so zu wählen, dass sie in
    sechs Monaten möglich und zumutbar ist.
    * @key 20002128/p81/abs1/satz3
    * @key 20002128/p81/abs2 -/
def themaZulaessig (alsKlausur : Bool) (inSechsMonatenZumutbar : Wertung) : Wertung :=
  if alsKlausur then .nein else inSechsMonatenZumutbar

/-- § 81 Abs 3 Satz 1: Gemeinsame Bearbeitung eines Themas ist zulässig, wenn die Leistungen gesondert beurteilbar
    bleiben.
    * @key 20002128/p81/abs3/satz1 -/
def gemeinsameBearbeitung (mehrere : Bool) (gesondertBeurteilbar : Wertung) : Wertung :=
  if mehrere then gesondertBeurteilbar else .ja

/-- § 81 Abs 3 Satz 2: Braucht das Thema Geld- oder Sachmittel der Universität, ist die Vergabe nur zulässig, wenn die
    Leiterin oder der Leiter der Einrichtung informiert wurde und sie nicht binnen eines Monats wegen einer wesentlichen
    Beeinträchtigung des Lehr- und Forschungsbetriebes untersagt hat. `binnenEinesMonats`: die Untersagung kam
    rechtzeitig; `monatVerstrichen`: seit der Information ist der Monat abgelaufen. Ohne Bedarf an Mitteln sagt Satz 2
    nichts (`offen`).
    * @key 20002128/p81/abs3/satz2 -/
def mittelVergabe (brauchtMittel informiert untersagt wegenWesentlicherBeeintraechtigung binnenEinesMonats
    monatVerstrichen : Bool) : Wertung :=
  if !brauchtMittel then .offen
  else if !informiert || (untersagt && wegenWesentlicherBeeintraechtigung && binnenEinesMonats) then .nein
  else if monatVerstrichen then .ja else .offen

/-! ## Veröffentlichung (§ 86) -/

/-- Art der veröffentlichten Arbeit. -/
inductive Arbeit where
  | diplomOderMasterarbeit
  | dissertation
  deriving DecidableEq, Repr

/-- Wohin ein Exemplar zu übergeben ist. -/
inductive Stelle where
  | universitaetsbibliothek
  | nationalbibliothek
  deriving DecidableEq, Repr

/-- § 86 Abs 1 Satz 1, Abs 2 Satz 1 und Abs 3: Stellen für die Übergabe vor der Verleihung. Was der Massenvervielfältigung
    nicht zugänglich ist, ist ausgenommen.
    * @key 20002128/p86/abs1/satz1
    * @key 20002128/p86/abs2/satz1
    * @key 20002128/p86/abs3 -/
def uebergabeAn (a : Arbeit) (vervielfaeltigbar : Bool) : List Stelle :=
  if !vervielfaeltigbar then []
  else match a with
    | .diplomOderMasterarbeit => [.universitaetsbibliothek]
    | .dissertation => [.universitaetsbibliothek, .nationalbibliothek]

/-- Antwort auf einen Antrag, die Benützung auszuschließen. -/
inductive Sperre where
  /-- Dem Antrag ist stattzugeben. -/
  | stattzugeben
  /-- Mehr als fünf Jahre lässt das Gesetz nicht zu. -/
  | nichtFuerDieseDauer
  /-- § 86 Abs 4 Satz 2 begründet ohne glaubhafte Gefährdung keinen Anspruch. -/
  | keinAnspruch
  /-- Die Glaubhaftmachung ist offen, oder der Antrag wird nicht anlässlich der Übergabe gestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 86 Abs 4: Sperre für `jahre` Jahre nach der Übergabe.
    * @key 20002128/p86/abs4/satz1
    * @key 20002128/p86/abs4/satz2 -/
def sperre (anlaesslichUebergabe : Bool) (jahre : Nat) (interessenGlaubhaft : Wertung) : Sperre :=
  if 5 < jahre then .nichtFuerDieseDauer
  else if !anlaesslichUebergabe then .offen
  else match interessenGlaubhaft with
    | .ja => .stattzugeben
    | .nein => .keinAnspruch
    | .offen => .offen

/-- Ende der Sperre nach der Übergabe. -/
def sperreBis (uebergabe : Datum) (jahre : Nat) : Datum := uebergabe.plusJahre jahre

/-! ## Sätze und Beispiele -/

/-- Befund: Keine Sperre über fünf Jahre. -/
theorem sperre_hoechstens_fuenf_jahre (j : Nat) (h : 5 < j) (b : Bool) (w : Wertung) :
    sperre b j w = .nichtFuerDieseDauer := by
  simp [sperre, h]

/-- Befund: Die Dissertation geht auch an die Nationalbibliothek. -/
theorem dissertation_auch_nationalbibliothek :
    uebergabeAn .dissertation true = [.universitaetsbibliothek, .nationalbibliothek] ∧
    uebergabeAn .diplomOderMasterarbeit true = [.universitaetsbibliothek] := by
  decide

/-- Befund: Ein Thema, das nicht in sechs Monaten zu bewältigen ist, ist nicht zulässig, auch wenn es keine Klausur
    ist. -/
theorem thema_in_sechs_monaten : themaZulaessig false .nein = .nein ∧ themaZulaessig false .ja = .ja := by
  decide

/-- Beispiele zu den Formen der Arbeit. -/
example :
    formZulaessig .diplomOderMaster .diplomOderMasterarbeit false false .nein = .ja ∧
    formZulaessig .diplomOderMaster .gleichwertigerNachweis false true .ja = .ja ∧
    formZulaessig .diplomOderMaster .gleichwertigerNachweis false true .offen = .offen ∧
    formZulaessig .diplomOderMaster .gleichwertigerNachweis false true .nein = .nein ∧
    formZulaessig .diplomOderMaster .gleichwertigerNachweis true true .ja = .nein ∧
    formZulaessig .diplomOderMaster .gleichwertigerNachweis false false .ja = .nein ∧
    formZulaessig .diplomOderMaster .dissertation false true .ja = .nein ∧
    formZulaessig .kuenstlerisch .kuenstlerischeArbeit false false .nein = .ja ∧
    formZulaessig .kuenstlerisch .wissenschaftlicheStattKuenstlerische false false .nein = .ja ∧
    formZulaessig .kuenstlerisch .diplomOderMasterarbeit false false .nein = .nein ∧
    formZulaessig .doktorat .dissertation false false .nein = .ja ∧
    formZulaessig .doktorat .diplomOderMasterarbeit false false .nein = .nein := by
  decide

/-- Beispiele zu Vollständigkeit, Thema, gemeinsamer Arbeit und Mitteln. -/
example :
    kuenstlerischeArbeitVollstaendig true true true = true ∧ kuenstlerischeArbeitVollstaendig false true true = false ∧
    kuenstlerischeArbeitVollstaendig true false true = false ∧ kuenstlerischeArbeitVollstaendig true true false = false ∧
    themaZulaessig true .ja = .nein ∧ themaZulaessig false .offen = .offen ∧
    gemeinsameBearbeitung false .nein = .ja ∧ gemeinsameBearbeitung true .nein = .nein ∧ gemeinsameBearbeitung true .ja = .ja ∧
    mittelVergabe false false false false false false = .offen ∧ mittelVergabe true false false false false true = .nein ∧
    mittelVergabe true true true true true true = .nein ∧ mittelVergabe true true true true true false = .nein ∧
    mittelVergabe true true true false true true = .ja ∧ mittelVergabe true true true true false true = .ja ∧
    mittelVergabe true true false false false true = .ja ∧ mittelVergabe true true false false false false = .offen := by
  decide

/-- Beispiele zur Sperre und zu ihrem Ende. -/
example :
    sperre true 5 .ja = .stattzugeben ∧ sperre true 6 .ja = .nichtFuerDieseDauer ∧ sperre true 5 .nein = .keinAnspruch ∧
    sperre true 5 .offen = .offen ∧ sperre false 2 .ja = .offen ∧ uebergabeAn .dissertation false = [] ∧
    sperreBis ⟨2027, 3, 1⟩ 5 = ⟨2032, 3, 1⟩ := by
  decide +kernel

end AustrianLawLean.UG.Arbeiten
