import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.TirGO.Gemeinderat
import AustrianLawLean.AVG.Angehoerige

/-!
# Tiroler Gemeindeordnung 2001: Einberufung auf Verlangen, Dringlichkeit, Befangenheit, Öffentlichkeit und Niederschrift

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gemeindeordnung 2001, Tiroler, Gesetzesnummer 20000101, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 29 (`LTI40042517`), § 34 (`LTI40033543`), § 35 (`LTI40017000`), § 36 (`LTI40049771`), § 46 (`LTI40056174`).

Zitate (wörtlich, Auszüge):

* **§ 29 Abs 1:** „Die Mitglieder der Kollegialorgane der Gemeinde sind, ausgenommen bei der Beratung und Beschlussfassung über
  Verordnungen und bei der Durchführung von Wahlen, von der Beratung und Beschlussfassung über einen Verhandlungsgegenstand
  ausgeschlossen:“
* **§ 29 Abs 2:** „Befangenheit liegt nicht vor, wenn der Verhandlungsgegenstand oder die Amtshandlung die Interessen einer
  Bevölkerungs- oder Berufsgruppe berührt und das Mitglied des Kollegialorganes die Interessen lediglich als deren Angehöriger
  zu vertreten hat.“
* **§ 29 Abs 7:** „Ist der Gemeindevorstand wegen der Befangenheit der Mehrheit seiner Mitglieder in einem Verhandlungsgegenstand
  beschlussunfähig, so entscheidet darüber der Gemeinderat.“
* **§ 34 Abs 1:** „Er hat den Gemeinderat innerhalb einer Woche zu einer Sitzung einzuberufen, wenn dies wenigstens ein Drittel
  der Mitglieder unter Angabe der Tagesordnung verlangt. Der Beginn einer solchen Sitzung ist auf einen Tag innerhalb von zwei
  Wochen nach dem Einlangen des Verlangens beim Gemeindeamt festzulegen.“
* **§ 35 Abs 2:** „Er hat einen Verhandlungsgegenstand auf die Tagesordnung zu setzen, wenn dies wenigstens ein Drittel der
  Mitglieder des Gemeinderates oder die Mehrheit der Mitglieder eines Ausschusses verlangt.“
* **§ 35 Abs 3:** „Über Verhandlungsgegenstände, die nicht in der bekannt gegebenen Tagesordnung enthalten sind, darf nur
  abgestimmt werden, wenn der Gemeinderat mit einer Mehrheit von zwei Dritteln der anwesenden Mitglieder die Dringlichkeit
  zuerkennt.“
* **§ 36 Abs 3:** „Bei der Beratung und Beschlussfassung über den Voranschlag und den Rechnungsabschluss der Gemeinde, über die
  Ausschreibung der Gemeindeabgaben und über die Bezüge der Gemeindefunktionäre darf die Öffentlichkeit nicht ausgeschlossen
  werden.“
* **§ 46 Abs 4:** „Die Niederschrift ist längstens innerhalb von zwei Monaten nach der Sitzung zu erstellen“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: § 29 ab 12. Juli 2019, § 34 ab 22. Februar 2012, § 35 ab 1. Juli 2001,
§ 36 ab 1. Juli 2025, § 46 ab 14. November 2026 (die frühere Fassung `LTI40052527` setzte keine Frist für die Niederschrift).
Jede Funktion nimmt den Stichtag und antwortet für einen früheren Tag mit `none`.

## Rechtsprechung

VwGH 21. Mai 2015, Ra 2014/06/0024 (ECLI:AT:VWGH:2015:RA2014060024.L03): »Die Zuständigkeit zur Beschlussfassung ging daher gemäß § 29 Abs. 7 Tir GdO 2001 auf den Gemeinderat über.«
Zum Fall, dass mehr als die Hälfte befangen ist, VwGH 8. September 2014, 2013/06/0001 (ECLI:AT:VWGH:2014:2013060001.X02). Abfrage
„GdO Tir 2001 §29“ (VwGH): 10 Rechtssätze (25. Dezember 2026).

## Spannungen

### Befangenheit von zwei der vier Vorstandsmitglieder genügt für den Übergang auf den Gemeinderat
**Art:** Höchstgericht

**Wortlaut:** § 29 Abs 7 TGO: „wegen der Befangenheit der Mehrheit seiner Mitglieder“ (`LTI40042517`)

**Rechtsprechung:** VwGH 21. Mai 2015, Ra 2014/06/0024 (ECLI:AT:VWGH:2015:RA2014060024.L03): »Auf Grund der Befangenheit von zwei der vier Mitglieder des Gemeindevorstandes war dieser im vorliegenden Fall gemäß § 48 Abs. 6 Tir GdO 2001 nicht beschlussfähig«
In der seit 14. November 2026 geltenden Fassung des § 48 (`LTI40056175`) steht die Beschlussfähigkeit in Abs 7 Satz 1: „wenn mehr
als die Hälfte der Mitglieder anwesend ist“ (Abs 6 regelt dort die Videokonferenz). Die Schwelle, auf die sich das Erkenntnis
stützt, gilt damit weiter; die frühere Fassung wurde nicht eigens verglichen.

**Modell:** `vorstandUnfaehigWortlaut` folgt dem Wortlaut (Mehrheit befangen), `vorstandUnfaehig` dem Verwaltungsgerichtshof (nicht
mehr als die Hälfte stimmberechtigt anwesend); `vorstand_hälfte_befangen` zeigt den Unterschied.

## Befunde

* Der Vorstand wird nach dem Verwaltungsgerichtshof schon beschlussunfähig, wenn die Hälfte befangen ist; der Wortlaut des
  § 29 Abs 7 spricht von der Mehrheit (`vorstand_hälfte_befangen`).

## Lesarten

* „innerhalb einer Woche“: sieben Tage nach dem Einlangen; „innerhalb von zwei Wochen“: 14 Tage nach dem Einlangen.
* Die zwei Drittel des § 35 Abs 3 zählen die anwesenden Mitglieder: `3 * Zustimmungen ≥ 2 * Anwesende`.
* „Mehrheit der Mitglieder eines Ausschusses“: mehr als die Hälfte aller Ausschussmitglieder.
* Für die Angehörigen nach § 36a AVG steht `AVG.Angehoerige.istAngehoeriger`.

## Nicht modelliert

* § 36 Abs 3 Satz 1 (Ausschluss der Öffentlichkeit bei behördlichen Maßnahmen gegen anzeigepflichtige Krankheiten).
* „unter Angabe der Tagesordnung“ (§ 34 Abs 1) ist Voraussetzung des Verlangens und nicht geprüft; § 46 Abs 4 Unterfertigung
  und Übermittlung.
* § 29 Abs 3 bis 6 (Wahrnehmung, Zweifel, Auskünfte, Bürgermeister, Gefahr im Verzug, Verfahrensrecht).
* § 36 Abs 1 und 2 (Aufnahmen, Kundmachung) und die Beschlüsse, die entgegen § 36 nichtig sind.
* § 46 Abs 1 bis 3 und 5 (Inhalt, Einsicht, Veröffentlichung).
-/

-- Modultabelle: §§ 29, 34 Abs 1, 35, 36 Abs 3, 46 Abs 4 TGO | `vorstand_hälfte_befangen`

namespace AustrianLawLean.TirGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der modellierten Fassung des § 29. -/
def beginn29 : Datum := ⟨2019, 7, 12⟩
/-- Beginn der modellierten Fassung des § 34. -/
def beginn34 : Datum := ⟨2012, 2, 22⟩
/-- Beginn der modellierten Fassung des § 35. -/
def beginn35 : Datum := ⟨2001, 7, 1⟩
/-- Beginn der modellierten Fassung des § 36. -/
def beginn36 : Datum := ⟨2025, 7, 1⟩
/-- Beginn der modellierten Fassung des § 46. -/
def beginn46 : Datum := ⟨2026, 11, 14⟩

/-! ## § 34 Abs 1: Fristen nach dem Verlangen -/

/-- § 34 Abs 1 Satz 2: Einberufung innerhalb einer Woche nach dem Einlangen des Verlangens. -/
def einberufungRechtzeitig (einlangen einberufen : Datum) : Option Wertung :=
  seit beginn34 einlangen (binnenTagen einlangen einberufen 7)

/-- § 34 Abs 1 Satz 3: Beginn der Sitzung innerhalb von zwei Wochen nach dem Einlangen. -/
def sitzungRechtzeitig (einlangen sitzung : Datum) : Option Wertung :=
  seit beginn34 einlangen (binnenTagen einlangen sitzung 14)

/-! ## § 35: Tagesordnung und Dringlichkeit -/

/-- § 35 Abs 2: Ein Drittel des Gemeinderates oder die Mehrheit eines Ausschusses verlangt die Aufnahme. -/
def aufzunehmen (gemeinderaete mitglieder ausschuss ausschussGroesse : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn35 stichtag <|
    Wertung.oder (pruefeZahl gemeinderaete mitglieder (mindestensEinTeil 3 gemeinderaete mitglieder))
      (if ausschuss = 0 ∧ ausschussGroesse = 0 then .nein
        else pruefeZahl ausschuss ausschussGroesse (mehrAlsHaelfte ausschuss ausschussGroesse))

/-- § 35 Abs 3: Über einen nicht angekündigten Gegenstand darf nur abgestimmt werden, wenn zwei Drittel der Anwesenden die
Dringlichkeit zuerkennen; ein Antrag auf Selbstauflösung muss in der bekannt gegebenen Tagesordnung stehen. -/
def abstimmbar (inTagesordnung selbstaufloesung : Bool) (dafuer anwesend : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn35 stichtag <|
    if inTagesordnung then .ja
    else if selbstaufloesung then .nein
    else pruefeZahl dafuer anwesend (decide (2 * anwesend ≤ 3 * dafuer))

/-! ## § 29: Befangenheit -/

/-- Art der Beratung: Verordnungen und Wahlen sind nach § 29 Abs 1 ausgenommen. -/
inductive Gegenstand where
  | verordnung | wahl | sonstiger
  deriving DecidableEq, Repr

/-- Die Umstände eines Mitglieds zu einem Gegenstand. -/
structure Lage where
  gegenstand : Gegenstand
  /-- lit a: selbst beteiligt. -/
  selbstBeteiligt : Bool
  /-- lit a: ein Angehöriger im Sinn des § 36a AVG beteiligt (`AVG.Angehoerige.istAngehoeriger`). -/
  angehoerigerBeteiligt : Wertung
  /-- lit b: Bevollmächtigte einer Partei, früher oder noch. -/
  bevollmaechtigt : Bool
  /-- lit c: sonstige wichtige Gründe. -/
  wichtigeGruende : Wertung
  /-- Abs 2: nur als Angehöriger einer Bevölkerungs- oder Berufsgruppe berührt. -/
  nurGruppeninteresse : Wertung

/-- § 29 Abs 1 und 2: ausgeschlossen von Beratung und Beschlussfassung. Die Ausnahme des Abs 2 greift nicht für die
Bevollmächtigung nach lit b (Lesart). -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  seit beginn29 stichtag <|
    match l.gegenstand with
    | .verordnung => .nein
    | .wahl => .nein
    | .sonstiger =>
        Wertung.oder (Wertung.ofBool l.bevollmaechtigt)
          (Wertung.und (Wertung.nicht l.nurGruppeninteresse)
            (Wertung.oder (Wertung.ofBool l.selbstBeteiligt) (Wertung.oder l.angehoerigerBeteiligt l.wichtigeGruende)))

/-- § 29 Abs 7 nach dem Wortlaut: beschlussunfähig wegen Befangenheit der Mehrheit der Mitglieder. -/
def vorstandUnfaehigWortlaut (befangene mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn29 stichtag (pruefeZahl befangene mitglieder (mehrAlsHaelfte befangene mitglieder))

/-- § 29 Abs 7 in der Lesart des VwGH (Ra 2014/06/0024): Befangene zählen nicht als anwesend, der Vorstand ist nur beschlussfähig,
wenn mehr als die Hälfte stimmberechtigt ist. -/
def vorstandUnfaehig (befangene mitglieder : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginn29 stichtag
    (pruefeZahl befangene mitglieder (!mehrAlsHaelfteDerMitglieder (mitglieder - befangene) mitglieder))

/-! ## § 36 Abs 3: Ausschluss der Öffentlichkeit -/

/-- Gegenstand der Beratung für § 36 Abs 3. -/
inductive Thema where
  | voranschlag | rechnungsabschluss | gemeindeabgaben | bezuege | sonstiges
  deriving DecidableEq, Repr

/-- § 36 Abs 3 Satz 2 und 3: Ausschluss in Ausnahmefällen mit zwei Dritteln der Anwesenden, nie bei Voranschlag,
Rechnungsabschluss, Abgabenausschreibung und Bezügen. Ob ein Ausnahmefall vorliegt, ist Wertung. -/
def oeffentlichkeitAusschliessbar (t : Thema) (ausnahmefall : Wertung) (dafuer anwesend : Nat) (stichtag : Datum) :
    Option Wertung :=
  seit beginn36 stichtag <|
    match t with
    | .sonstiges => Wertung.und ausnahmefall (pruefeZahl dafuer anwesend (decide (2 * anwesend ≤ 3 * dafuer)))
    | _ => .nein

/-! ## § 46 Abs 4: Niederschrift -/

/-- § 46 Abs 4: längstens innerhalb von zwei Monaten nach der Sitzung. -/
def niederschriftRechtzeitig (sitzung erstellt : Datum) : Option Wertung :=
  seit beginn46 sitzung (binnenMonaten sitzung erstellt 2)

/-! ## Sätze und Beispiele -/

/-- Zwei von vier Vorstandsmitgliedern befangen: nach dem Wortlaut nicht beschlussunfähig, nach dem VwGH schon.
Ausgewiesen an festen Werten. -/
theorem vorstand_hälfte_befangen :
    vorstandUnfaehigWortlaut 2 4 ⟨2027, 3, 16⟩ = some .nein ∧ vorstandUnfaehig 2 4 ⟨2027, 3, 16⟩ = some .ja ∧
    vorstandUnfaehigWortlaut 3 4 ⟨2027, 3, 16⟩ = some .ja ∧ vorstandUnfaehig 1 4 ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

/-- Sieben Tage und vierzehn Tage nach dem Verlangen am Montag, dem 1. März 2027. -/
example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- Drei von neun Gemeinderäten oder drei von fünf Ausschussmitgliedern genügen; zwei und zwei nicht. -/
example : aufzunehmen 3 9 0 5 ⟨2027, 3, 16⟩ = some .ja ∧ aufzunehmen 2 9 3 5 ⟨2027, 3, 16⟩ = some .ja ∧
    aufzunehmen 2 9 2 5 ⟨2027, 3, 16⟩ = some .nein ∧
    aufzunehmen 2 9 0 0 ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- Zwei Drittel der Anwesenden: 10 von 15, nicht 9; Selbstauflösung nie ohne Tagesordnungspunkt. -/
example : abstimmbar false false 10 15 ⟨2027, 3, 16⟩ = some .ja ∧ abstimmbar false false 9 15 ⟨2027, 3, 16⟩ = some .nein ∧
    abstimmbar false true 15 15 ⟨2027, 3, 16⟩ = some .nein ∧ abstimmbar true true 0 15 ⟨2027, 3, 16⟩ = some .ja := by
  decide +kernel

/-- Befangenheit zählt nicht bei Verordnungen und Wahlen. -/
def beispielBruder : Lage := ⟨.sonstiger, false, .ja, false, .nein, .nein⟩

example : befangen beispielBruder ⟨2027, 3, 16⟩ = some .ja ∧
    befangen { beispielBruder with gegenstand := .verordnung } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielBruder with gegenstand := .wahl } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielBruder with nurGruppeninteresse := .ja } ⟨2027, 3, 16⟩ = some .nein ∧
    befangen { beispielBruder with angehoerigerBeteiligt := .offen } ⟨2027, 3, 16⟩ = some .offen := by decide

/-- Der Voranschlag ist immer öffentlich; Niederschrift binnen zwei Monaten erst seit dem 14. November 2026. -/
example : oeffentlichkeitAusschliessbar .voranschlag .ja 15 15 ⟨2027, 3, 16⟩ = some .nein ∧
    oeffentlichkeitAusschliessbar .sonstiges .ja 10 15 ⟨2027, 3, 16⟩ = some .ja ∧
    oeffentlichkeitAusschliessbar .sonstiges .ja 9 15 ⟨2027, 3, 16⟩ = some .nein ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 14⟩ = some .ja ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 19⟩ = some .nein ∧
    niederschriftRechtzeitig ⟨2026, 11, 13⟩ ⟨2027, 1, 13⟩ = none := by decide +kernel

/-- Grenztage: zwei Monate enden am Pfingstsonntag, dem 16. Mai 2027; vor dem Inkrafttreten der Fassung keine Antwort. -/
example : niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 16⟩ = some .ja ∧
    niederschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 5, 18⟩ = some .offen ∧
    vorstandUnfaehig 2 4 ⟨2019, 7, 11⟩ = none ∧
    einberufungRechtzeitig ⟨2012, 2, 1⟩ ⟨2012, 2, 8⟩ = none := by decide +kernel

end AustrianLawLean.TirGO.Sitzung
