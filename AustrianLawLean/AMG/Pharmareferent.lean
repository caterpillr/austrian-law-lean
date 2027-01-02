import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pharmareferent: Qualifikation und Pflichten (§§ 72 bis 74 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 72 (`NOR40241778`), § 73 (`NOR40071276`), § 74 (`NOR12133247`).

* **§ 72 Abs 1:** nur wer „1. ein Universitätsstudium aus den Studienrichtungen Humanmedizin, Zahnmedizin, Veterinärmedizin oder Pharmazie … erfolgreich abgeschlossen [hat] oder die Qualifikation einer
  sachkundigen Person“ hat, „2. durch eine Prüfung nachgewiesen [hat], daß ihre Berufsvorbildung … der Berufsvorbildung gemäß Z 1 gleichzuhalten ist“.
* **Prüfung (Abs 4 Z 3):** Voraussetzung mindestens allgemeine Universitätsreife, Abschluss eines außerordentlichen Studiums oder Berufsberechtigung im gehobenen Dienst für Gesundheits- und
  Krankenpflege.
* **EWR und Schweiz (Abs 5 bis 7):** Zulassung bei Befähigungsnachweis; Eignungsprüfung bei wesentlich abweichenden Kenntnissen; Entscheidung „innerhalb von vier Monaten ab Vorlage“.
* **§ 73:** Angaben der Fachinformation „uneingeschränkt“ vermitteln, nicht gedeckte Aussagen sind unzulässig; Nebenwirkungsinformationen unverzüglich an den Auftraggeber.
* **§ 74:** keine Bestellungen entgegennehmen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 72 bis 74: kein einschlägiger Treffer.

## Spannungen

### Verweis auf Informationen gemäß § 75a

* **Art:** Wortlaut.
* **Wortlaut:** § 73 Abs 2 spricht von „Informationen gemäß § 75a“. § 75a ist seit BGBl. I Nr. 110/2012 die Verordnungsermächtigung über die zu meldenden Nebenwirkungen; die Meldepflicht stand in der
  früheren Fassung des § 75a Abs 1.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Versteht darunter Informationen über die Nebenwirkungen, die die Verordnung nach § 75a erfasst.

## Annahmen

* **§ 72 Abs 1 Z 1 oder Z 2:** Die beiden Ziffern sind Alternativen.
* **Vier Monate:** Frist der Behörde; bei freiem Ende offen, ob sie rückt.

## Nicht modelliert

* @nicht-modelliert p72/abs2: Zuständigkeit der Prüfungskommission.
* @nicht-modelliert p72/abs3: Verordnungsermächtigung.
* @nicht-modelliert p72/abs4/satz1: Einleitung des Mindestinhalts der Verordnung.
* @nicht-modelliert p72/abs4/z1: Zusammensetzung der Prüfungskommission.
* @nicht-modelliert p72/abs4/z2: Mindestfächer der Prüfung.
* @nicht-modelliert p72/abs8: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72–74 AMG: Wer Pharmareferent sein darf und was er tun muss und nicht darf | `amg_pharmareferent_wege`, `amg_pharmareferent_keine_bestellungen`

namespace AustrianLawLean.AMG.Pharmareferent

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Qualifikation. -/
structure Qualifikation where
  /-- Abgeschlossenes Studium der Human-, Zahn- oder Veterinärmedizin oder Pharmazie in Österreich, dem EWR oder der Schweiz. -/
  studium : Bool
  /-- Qualifikation einer sachkundigen Person. -/
  sachkundig : Bool
  /-- Prüfung nach Abs 1 Z 2 bestanden. -/
  pruefungBestanden : Bool
  /-- Zulassung zur Berufsausübung nach Abs 5 (EWR- oder Schweizer Befähigungsnachweis). -/
  zulassungNachAbs5 : Bool

/-- § 72 Abs 1 und 5: Darf die Person als Pharmareferent tätig sein?
    * @key p72/abs1/satz1
    * @key p72/abs1/z1
    * @key p72/abs1/z2 -/
def darfTaetigSein (q : Qualifikation) : Bool := q.studium || q.sachkundig || q.pruefungBestanden || q.zulassungNachAbs5

/-- § 72 Abs 4 Z 3: Erfüllt sie die Mindestvoraussetzung für die Prüfung?
    * @key p72/abs4/z3 -/
def pruefungZulassungVoraussetzung (universitaetsreife ausserordentlichesStudium gehobenerPflegedienst : Bool) : Bool :=
  universitaetsreife || ausserordentlichesStudium || gehobenerPflegedienst

/-- Ergebnis der Anerkennung. -/
inductive Anerkennung where
  /-- Zulassung ist zu erteilen. -/
  | zulassen
  /-- Zulassung, an eine Eignungsprüfung geknüpft. -/
  | zulassenNachEignungspruefung
  | offen
  deriving DecidableEq, Repr

/-- § 72 Abs 5 und 6: EWR- oder Schweizer Staatsangehörige mit Befähigungsnachweis nach der Richtlinie 2005/36/EG, der zur Ausübung berechtigt, sind zuzulassen; bei wesentlich abweichenden
    Kenntnissen mit Eignungsprüfung.
    * @key p72/abs5
    * @key p72/abs6 -/
def anerkennung (staatsangehoerigEwrSchweiz befaehigungsnachweis : Bool) (wesentlicheUnterschiede : Wertung) : Anerkennung :=
  if staatsangehoerigEwrSchweiz && befaehigungsnachweis then
    match wesentlicheUnterschiede with
    | .ja => .zulassenNachEignungspruefung
    | .nein => .zulassen
    | .offen => .offen
  else .offen

/-- § 72 Abs 7: War die Entscheidung rechtzeitig (vier Monate ab Vorlage)?
    * @key p72/abs7 -/
def entscheidungRechtzeitig (vorlage am : Datum) : Wertung :=
  if Datum.lt am vorlage then .offen
  else
    let monat := vorlage.monat + 4
    let ende : Datum := if monat ≤ 12 then ⟨vorlage.jahr, monat, vorlage.tag⟩ else ⟨vorlage.jahr + 1, monat - 12, vorlage.tag⟩
    rechtzeitigMitOderOhneVerschiebung ende am

/-- Ein Fehlverhalten beim Besuch. -/
inductive Verstoss where
  /-- Angaben der Fachinformation nicht uneingeschränkt vermittelt (Abs 1). -/
  | fachinfoUnvollstaendig
  /-- Aussage, die die Fachinformation nicht deckt (Abs 1). -/
  | ungedeckteAussage
  /-- Nebenwirkungsinformation nicht unverzüglich an den Auftraggeber (Abs 2). -/
  | meldungNichtWeitergeleitet
  /-- Bestellung entgegengenommen (§ 74). -/
  | bestellungAngenommen
  deriving DecidableEq, Repr

/-- §§ 73 und 74: Welche Pflichten verletzt der Pharmareferent? `informationErhalten`: Er hat Informationen gemäß § 75a erfahren.
    * @key p73/abs1/satz1
    * @key p73/abs1/satz2
    * @key p73/abs2
    * @key p74/t1 -/
def verstoesse (fachinfoVollstaendig ungedeckteAussage informationErhalten unverzueglichWeitergeleitet bestellungAngenommen : Bool) : List Verstoss :=
  (if !fachinfoVollstaendig then [.fachinfoUnvollstaendig] else []) ++ (if ungedeckteAussage then [.ungedeckteAussage] else []) ++
  (if informationErhalten && !unverzueglichWeitergeleitet then [.meldungNichtWeitergeleitet] else []) ++ (if bestellungAngenommen then [.bestellungAngenommen] else [])

/-- Studium, sachkundige Person, Prüfung oder Zulassung nach Abs 5 führen jeder für sich zum Beruf. -/
theorem amg_pharmareferent_wege :
    darfTaetigSein ⟨true, false, false, false⟩ = true ∧ darfTaetigSein ⟨false, true, false, false⟩ = true ∧ darfTaetigSein ⟨false, false, true, false⟩ = true ∧
    darfTaetigSein ⟨false, false, false, true⟩ = true ∧ darfTaetigSein ⟨false, false, false, false⟩ = false ∧
    pruefungZulassungVoraussetzung true false false = true ∧ pruefungZulassungVoraussetzung false true false = true ∧
    pruefungZulassungVoraussetzung false false true = true ∧ pruefungZulassungVoraussetzung false false false = false ∧
    anerkennung true true .nein = .zulassen ∧ anerkennung true true .ja = .zulassenNachEignungspruefung ∧ anerkennung true true .offen = .offen ∧
    anerkennung false true .nein = .offen ∧ anerkennung true false .nein = .offen ∧
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 5, 11⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 5, 12⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen ∧ entscheidungRechtzeitig ⟨2027, 10, 11⟩ ⟨2028, 2, 11⟩ = .ja ∧
    entscheidungRechtzeitig ⟨2027, 10, 11⟩ ⟨2028, 2, 12⟩ = .nein ∧ entscheidungRechtzeitig ⟨2027, 8, 11⟩ ⟨2027, 12, 13⟩ = .offen := by
  decide +kernel

/-- Pharmareferenten dürfen nichts Ungedecktes sagen und keine Bestellungen annehmen. -/
theorem amg_pharmareferent_keine_bestellungen :
    verstoesse true false false false false = [] ∧ verstoesse true false true true false = [] ∧ verstoesse false true true false true =
      [.fachinfoUnvollstaendig, .ungedeckteAussage, .meldungNichtWeitergeleitet, .bestellungAngenommen] ∧
    verstoesse true false false false true = [.bestellungAngenommen] := by
  decide

/-- Randtage der vier Monate: Vorlagetag, und eine Vorlage im September endet im Jänner. -/
theorem amg_pharmareferent_randtage :
    entscheidungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 9, 13⟩ ⟨2028, 1, 13⟩ = .ja ∧
    entscheidungRechtzeitig ⟨2027, 9, 13⟩ ⟨2028, 1, 14⟩ = .nein := by
  decide +kernel

end AustrianLawLean.AMG.Pharmareferent
