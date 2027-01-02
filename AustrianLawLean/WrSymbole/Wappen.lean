import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Symbole: Verwendung von Wappen, Siegel und Flagge, Verwaltungsübertretung, Strafrahmen (§§ 1, 2 Abs 2, 5, 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, geltende Fassung am 2. Jänner 2027 (Gesetzesnummer 20000334). Fassung: § 1 (`LWI40006301`), § 2 (`LWI40006302`),
§ 5 (`LWI40006305`), § 6 (`LWI40011281`); § 6 gilt seit 1. 1. 2002, davor die Fassung vom 13. 2. 1998 bis 31. 12. 2001 (der RIS-Text nennt dort dieselbe Geldstrafe; ohne Dokumentnummer zitiert).
Das Gesetz gilt seit 13. Februar 1998.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 1 Abs 2** (`LWI40006301`): „Diese Form des Wappens ist der Verwendung durch die Organe der Gemeinde Wien und des Landes Wien vorbehalten.“
* **§ 5** (`LWI40006305`): „soweit sie geeignet ist, eine öffentliche Berechtigung vorzutäuschen oder das Ansehen der Bundeshauptstadt Wien zu beeinträchtigen“
* **§ 6** (`LWI40011281`): „… ist vom Magistrat mit Geldstrafe bis zu 3 500 Euro zu bestrafen.“

## Geltungsbeginn

Die Strafgrenze des § 6 ist in der Fassung ab 1. Jänner 2002 gelesen. Für Taten vor dem 1. Jänner 2002 gibt das Modell `none` aus: die Geldbeträge
der älteren Fassung sind nicht geprüft. Die Verbote der §§ 1, 2 und 5 gelten in der gelesenen Fassung seit 1998 unverändert; die Funktionen für Verbote haben
keinen Stichtag.

## Annahmen

* **Organ** (§ 1 Abs 2, § 2 Abs 2) ist eine Tatsache (`organ`), die der Aufrufer feststellt. Das Modell sagt nicht, wer Organ ist.
* **Eignung** (§ 5) ist eine Wertung (`eignung`): Ob die Verwendung geeignet ist, eine öffentliche Berechtigung vorzutäuschen oder das Ansehen zu beeinträchtigen,
  entscheidet der Einzelfall. Fehlt die Feststellung, bleibt das Ergebnis `offen`.
* **Schlussteil zu § 6** („sofern die Tat nicht den Tatbestand einer … strafbaren Handlung bildet“): Eine gerichtlich strafbare Tat ist keine
  Verwaltungsübertretung; das Modell gibt dafür `nein` für die Verwaltungsübertretung, nicht für die Tat insgesamt.
* **Geldstrafe „bis zu“** ist eine Obergrenze, keine feste Strafe.

## Nicht modelliert

* § 1 Abs 3, § 2 Abs 3, § 3 Abs 4 (Abbildungen in den Anlagen): Darstellung, keine Rechtsfolge.
* § 2 Abs 1 (Umschrift des Siegels, Bezeichnung des Organs): Gestaltung.
* § 3 Abs 1 bis 3 (Farben rot-weiß, Flagmaße 2:3, Streifen): Gestaltung, keine Rechtsfolge mit Zahl.
* § 4 (Einheitlichkeit der Symbole von Gemeinde und Land): Zuordnung, ohne eigene Folge.
* § 7 (eigener Wirkungsbereich der Gemeinde, Verwaltungsstrafverfahren ausgenommen): Zuständigkeit.
* § 8 Abs 1 (Inkrafttreten am Tag nach der Kundmachung) und Abs 2 (Außerkrafttreten des Gesetzes vom 13. Februar 1925 in der Fassung von 1969): Übergang.
* § 8 Abs 3 (Außerkrafttreten von § 32 Abs 1 dritter Satz Wiener Fischereigesetz, § 2 Abs 2 zweiter Satz Wiener Tourismusförderungsgesetz und § 1 Abs 2
  Wiener Landwirtschaftskammergesetz): Die Vorschriften der anderen Gesetze sind nicht gelesen; keine Rechnung hier.
* Anlagen 1 bis 3 (Abbildungen): nicht darstellbar im Modell.

## Rechtsprechung

Im RIS nach „Symbole der Bundeshauptstadt Wien“ und „Wappen“ bei OGH, VwGH, VfGH und LVwG gesucht (2. 1. 2027): kein Treffer.

## Befunde

* **Der Adler ist Organen vorbehalten (`organ_darf_adler`)**: Nur mit Organ ist die Form mit dem Brustschild erlaubt; ohne Organ ist sie ein Verstoß.
* **Eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung (`schlussteil_gericht`)**: Ist die Tat gerichtlich strafbar, gibt das Modell für die
  Verwaltungsübertretung `nein`; die gerichtliche Strafbarkeit selbst ist nicht geprüft.
* **Ungeklärte Eignung bleibt offen (`eignung_offen_bleibt`)**: Für Wappen in der Form des roten Schildes und für die Flagge entscheidet § 5 über die
  Eignung; ohne Feststellung bleibt der Verstoß `offen`, er wird nicht `nein`.

-/

-- Modultabelle: Wr. Symbole §§ 1 Abs 2, 2 Abs 2, 5, 6 (Organe, Eignung, Schlussteil, Geldstrafe bis 3 500 Euro) | `verstoss`, `verwaltungsuebertretung`

namespace AustrianLawLean.WrSymbole.Wappen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die geregelten Verwendungen: Wappen in der Form des roten Schildes (§ 1 Abs 1), Wappen mit dem Adler (§ 1 Abs 2), Siegel (§ 2), Flagge (§ 3 Abs 2). -/
inductive Verwendung where
  | wappenForm1
  | wappenForm2
  | siegel
  | flagge
  deriving DecidableEq, Repr

/-- Verstoß gegen die Verwendungsregel vor dem Schlussteil des § 6. Der Adler (§ 1 Abs 2) und das Siegel (§ 2 Abs 2) sind den Organen vorbehalten: ohne
    Organ ein Verstoß (`ja`), mit Organ keiner (`nein`). Wappen in der Form des roten Schildes und die Flagge sind nach § 5 verboten, soweit sie geeignet
    sind; dann ist es die Wertung `eignung`.

    @key 20000334/p1@LWI40006301/abs1
    @key 20000334/p1@LWI40006301/abs2
    @key 20000334/p2@LWI40006302/abs2
    @key 20000334/p3@LWI40006303/abs3
    @key 20000334/p5@LWI40006305 -/
def verstoss (v : Verwendung) (organ : Bool) (eignung : Wertung) : Wertung :=
  match v with
  | .wappenForm2 => if organ then .nein else .ja
  | .siegel => if organ then .nein else .ja
  | .wappenForm1 => eignung
  | .flagge => eignung

/-- § 6 Nr 1 bis 3 mit dem Schlussteil: eine Verwaltungsübertretung, sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet.
    `gerichtlich` ist Eingabe. Ist sie gerichtlich strafbar, gibt es keine Verwaltungsübertretung: `nein`.

    @key 20000334/p6@LWI40011281 -/
def verwaltungsuebertretung (v : Verwendung) (organ : Bool) (eignung : Wertung) (gerichtlich : Bool) : Wertung :=
  if gerichtlich then .nein else verstoss v organ eignung

/-- § 6: die Geldstrafe in Cent, Obergrenze 350 000 Cent (3 500 Euro), nur für Taten ab dem 1. Jänner 2002 gelesen. Davor `none`.

    @nicht-modelliert 20000334/p1@LWI40006301/abs3: Gestaltung von Wappen und Abbildungen, keine Rechtsfolge mit Zahl
    @nicht-modelliert 20000334/p2@LWI40006302/abs1: Umschrift des Siegels und Bezeichnung des Organs, Gestaltung
    @nicht-modelliert 20000334/p2@LWI40006302/abs3: Abbildung des Siegels in Anlage 2
    @nicht-modelliert 20000334/p3@LWI40006303/abs1: Farben rot-weiß, Gestaltung
    @nicht-modelliert 20000334/p3@LWI40006303/abs2: Flagge in zwei Streifen und Verhältnis 2:3, Gestaltung
    @nicht-modelliert 20000334/p3@LWI40006303/abs4: Abbildung der Flagge in Anlage 3
    @nicht-modelliert 20000334/p4@LWI40006304: Einheitlichkeit der Symbole von Gemeinde und Land, ohne eigene Folge
    @nicht-modelliert 20000334/p7@LWI40006307: eigener Wirkungsbereich der Gemeinde, Zuständigkeit
    @nicht-modelliert 20000334/p8@LWI40006308/abs1: Inkrafttreten, ohne Rechtsfolge für die Rechnung
    @nicht-modelliert 20000334/p8@LWI40006308/abs2: Außerkrafttreten des Gesetzes von 1925, Übergang
    @nicht-modelliert 20000334/p8@LWI40006308/abs3: Außerkrafttreten von Bestimmungen anderer Gesetze, nicht gelesen
    @nicht-modelliert 20000334/anl1: Abbildung im Schwarz-Weiß, nicht darstellbar
 -/
def strafobergrenzeCent (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ stichtag then some 350000 else none

/-! ## Sätze und Beispiele -/

/-- Der Adler ist ohne Organ ein Verstoß und mit Organ keiner, bei jeder Eignung. -/
theorem organ_darf_adler (e : Wertung) :
    verstoss .wappenForm2 true e = .nein ∧ verstoss .wappenForm2 false e = .ja := by
  simp [verstoss]

/-- Das Siegel folgt derselben Regel wie der Adler: nur Organe. -/
theorem organ_darf_siegel (e : Wertung) :
    verstoss .siegel true e = .nein ∧ verstoss .siegel false e = .ja := by
  simp [verstoss]

/-- Ein gerichtlich strafbarer Verstoß ist keine Verwaltungsübertretung, für jede Verwendung. -/
theorem schlussteil_gericht (v : Verwendung) (organ : Bool) (e : Wertung) :
    verwaltungsuebertretung v organ e true = .nein := by
  simp [verwaltungsuebertretung]

/-- Ohne gerichtliche Strafbarkeit bleibt es beim Verstoß selbst. -/
theorem schlussteil_nicht_gericht (v : Verwendung) (organ : Bool) (e : Wertung) :
    verwaltungsuebertretung v organ e false = verstoss v organ e := by
  simp [verwaltungsuebertretung]

/-- Ist die Eignung offen, bleibt der Verstoß bei der Flagge und beim Wappen in der Form des roten Schildes offen, er wird nicht `nein`. -/
theorem eignung_offen_bleibt (organ : Bool) :
    verwaltungsuebertretung .flagge organ .offen false = .offen ∧
    verwaltungsuebertretung .wappenForm1 organ .offen false = .offen := by
  cases organ <;> simp [verwaltungsuebertretung, verstoss]

example : verstoss .wappenForm1 true .ja = .ja := by decide
example : verstoss .wappenForm1 true .nein = .nein := by decide
example : verwaltungsuebertretung .siegel false .offen false = .ja := by decide
example : strafobergrenzeCent ⟨2026, 3, 1⟩ = some 350000 := by decide
example : strafobergrenzeCent ⟨2001, 12, 31⟩ = none := by decide

end AustrianLawLean.WrSymbole.Wappen
