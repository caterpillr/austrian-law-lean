import AustrianLawLean.VbgStrG.Zustimmung
import AustrianLawLean.NOeStrG.Enteignung

/-!
# Vorarlberger Straßengesetz: außerordentliche Verhältnisse (§ 60)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752, § 60 `LVB40009728` (gültig ab
10. 9. 2014; davor `LVB40025564`: Antrag beim Landesgericht Feldkirch statt bei der Landesregierung).
Zitate (RIS):
* **§ 60 Abs 2 Satz 1:** „Die Behörde kann im Falle außerordentlicher Verhältnisse zum Bau oder zur Erhaltung von Landes- oder Gemeindestraßen auf Antrag des Straßenerhalters zu dessen Gunsten Baustoffe soweit in Anspruch nehmen, als dies zur Schaffung oder Aufrechterhaltung lebensnotwendiger Verkehrsverbindungen unbedingt erforderlich ist.“
* **§ 60 Abs 3 Satz 2:** „Der Anspruch auf Entschädigung ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Kenntnis von der Inanspruchnahme des Baustoffes geltend zu machen.“
* **§ 60 Abs 3 Satz 3:** „Kommt eine Einigung über die Entschädigung nicht zustande, so kann der Anspruchsberechtigte bei sonstigem Verlust des Anspruchs spätestens ein Jahr nach Geltendmachung des Anspruchs die Festsetzung der Entschädigung bei der Landesregierung beantragen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026, `LStG Vlbg 2013 §60` (VwGH, OGH, LVwG): je 0 Treffer.

## Geltungsbeginn

Die Funktionen nehmen den Tag der Inanspruchnahme bzw. der Kenntnis und sagen vor dem 10. 9. 2014 `none`.

## Spannungen

Keine bekannt.

## Befunde

Keine.

## Nicht modelliert

* Die ‚Angemessenheit‘ der Entschädigung (§ 60 Abs 3 Satz 1) und ihre Höhe; § 61 (Zwangsbefugnisse).
* Ob die beiden Fristen des § 60 Abs 3 unter die COVID-19-Begleitgesetze fielen: Ein `verspätet` über den Zeitraum 22. 3. bis
  30. 4. 2020 bleibt für 44 Tage `offen`.
-/

-- Modultabelle: § 60 Vorarlberger Straßengesetz (Ausnahmen und Baustoffe bei außerordentlichen Verhältnissen, Entschädigungsfristen) | `baustoff_nicht_fuer_genossenschaftsstrassen`

namespace AustrianLawLean.VbgStrG.Notstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.NOeStrG.Enteignung (fristWahrtOffen beispielKalender)
open AustrianLawLean.VbgStrG.Zustimmung (seit)

/-- Inkrafttreten der Fassung des § 60. -/
def ab2014 : Datum := ⟨2014, 9, 10⟩

/-- **§ 60 Abs 1**: Kann die Behörde Ausnahmen von den §§ 38 und 39 und den Verordnungen dazu zulassen? Nur im Fall außerordentlicher
    Verhältnisse, soweit die Einhaltung nicht tunlich ist und erhebliche sicherheitstechnische Bedenken nicht bestehen.
    @key 20000752/p60/abs1 -/
def ausnahmeMoeglich (stichtag : Datum) (ausserordentlich nichtTunlich bedenken : Wertung) : Option Wertung :=
  seit ab2014 stichtag (Wertung.und ausserordentlich (Wertung.und nichtTunlich (Wertung.nicht bedenken)))

/-- Die Straße, für die Baustoffe gebraucht werden. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  | andere
  deriving DecidableEq, Repr

/-- **§ 60 Abs 2**: Kann die Behörde Baustoffe in Anspruch nehmen? Nur für Landes- oder Gemeindestraßen, auf Antrag des Straßenerhalters,
    bei außerordentlichen Verhältnissen und soweit zur Aufrechterhaltung lebensnotwendiger Verkehrsverbindungen unbedingt erforderlich.
    @key 20000752/p60/abs2/satz1
    @nicht-modelliert 20000752/p60/abs2/satz2: Die Wirkung (Baustoff der Verfügung entzogen) folgt allein aus der Inanspruchnahme. -/
def baustoffInanspruchnahme (stichtag : Datum) (s : Strasse) (antragErhalter : Bool) (ausserordentlich unbedingtErforderlich : Wertung) :
    Option Wertung :=
  seit ab2014 stichtag (
    if s == .andere || !antragErhalter then .nein else Wertung.und ausserordentlich unbedingtErforderlich)

/-- **§ 60 Abs 3 Satz 2**: Ist der Entschädigungsanspruch am `stichtag` noch rechtzeitig geltend gemacht? Binnen zwei Jahren ab Kenntnis von der
    Inanspruchnahme; Ende an freien Tagen verschoben, bei Lauf über die COVID-Unterbrechung 2020 `offen` statt `nein`.
    @key 20000752/p60/abs3/satz2
    @nicht-modelliert 20000752/p60/abs3/satz1: Der Erhalter hat alle unmittelbar verursachten vermögensrechtlichen Nachteile angemessen zu ersetzen; Höhe unbestimmt. -/
def anspruchRechtzeitig (k : Fristkalender) (kenntnis tag : Datum) : Option Wertung :=
  seit ab2014 kenntnis (fristWahrtOffen k kenntnis (kenntnis.plusJahre 2) tag)

/-- **§ 60 Abs 3 Satz 3**: Ist der Antrag auf Festsetzung bei der Landesregierung rechtzeitig? Spätestens ein Jahr nach der
    Geltendmachung des Anspruchs; Ende und COVID-Unterbrechung wie bei `anspruchRechtzeitig`.
    @key 20000752/p60/abs3/satz3
    @nicht-modelliert 20000752/p60/abs3/satz4: Die Landesregierung setzt die Entschädigung mit Bescheid fest. -/
def festsetzungsantragRechtzeitig (k : Fristkalender) (geltendmachung tag : Datum) : Option Wertung :=
  seit ab2014 geltendmachung (fristWahrtOffen k geltendmachung (geltendmachung.plusJahre 1) tag)

/-! ## Sätze -/

/-- **Für Genossenschafts- und Privatstraßen dürfen keine Baustoffe in Anspruch genommen werden.** Ausgewiesen: entfaltet die
    Definition. -/
theorem baustoff_nicht_fuer_genossenschaftsstrassen (stichtag : Datum) (h : stichtag.lt ab2014 = false) (a : Bool) (x y : Wertung) :
    baustoffInanspruchnahme stichtag .andere a x y = some .nein := by
  simp [baustoffInanspruchnahme, seit, h]

example : baustoffInanspruchnahme ⟨2026, 1, 1⟩ .andere true .ja .ja = some .nein :=
  baustoff_nicht_fuer_genossenschaftsstrassen _ (by decide) _ _ _

example : ausnahmeMoeglich ⟨2026, 1, 1⟩ .ja .ja .nein = some .ja ∧ ausnahmeMoeglich ⟨2026, 1, 1⟩ .ja .ja .ja = some .nein ∧
    ausnahmeMoeglich ⟨2026, 1, 1⟩ .nein .ja .nein = some .nein ∧ ausnahmeMoeglich ⟨2026, 1, 1⟩ .ja .nein .nein = some .nein ∧
    ausnahmeMoeglich ⟨2014, 9, 9⟩ .ja .ja .nein = none := by decide
example : baustoffInanspruchnahme ⟨2026, 1, 1⟩ .landesstrasse true .ja .ja = some .ja ∧
    baustoffInanspruchnahme ⟨2026, 1, 1⟩ .gemeindestrasse true .ja .offen = some .offen ∧
    baustoffInanspruchnahme ⟨2026, 1, 1⟩ .landesstrasse false .ja .ja = some .nein ∧
    baustoffInanspruchnahme ⟨2026, 1, 1⟩ .landesstrasse true .nein .ja = some .nein := by decide
-- Kenntnis Montag, 2. 3. 2026: zwei Jahre enden am Donnerstag, 2. 3. 2028; ein Jahr nach Geltendmachung am 2. 3. 2027.
example : anspruchRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ = some .ja ∧
    anspruchRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ = some .nein ∧
    festsetzungsantragRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    festsetzungsantragRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    anspruchRechtzeitig beispielKalender ⟨2014, 9, 9⟩ ⟨2015, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.VbgStrG.Notstand
