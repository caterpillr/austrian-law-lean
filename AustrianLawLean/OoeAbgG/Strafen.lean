import AustrianLawLean.LandesabgabenStrafen.Rahmen

/-!
# Oö. Abgabengesetz: Strafen der Abgabenverkürzung und des Zahlungsverzugs (§§ 10 bis 12, § 14)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Abgabengesetz (Gesetzesnummer 20000583), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente: § 10 `LOO40010135`, § 11 `LOO40010136`, § 12 `LOO40010137`, § 14 `LOO40010139` (je seit 1. Jänner 2010).
Der Volltext steht im Zwischenspeicher der Fassung (`state/topics/grundsteuer-abgaben-1/OÖ-20000583.txt`).

## Geltungsbeginn

§§ 10 bis 12 und 14 gelten seit 1. Jänner 2010 in dieser Fassung. `hoechstbetragFuer` liefert für Taten vor diesem Tag `none`.
§ 9 (seit 1. September 2026 „Entfallen“, davor eine frühere Fassung) ist nicht modelliert: Das Modell kennt weder den
früheren Inhalt von § 9 noch die Strafe für Taten vor dem 1. September 2026 nach dieser Vorschrift.
Dasselbe gilt für § 1 Abs 1 (‚mit Ausnahme der Landes- und Gemeindeverwaltungsabgaben‘): Die Verwaltungsabgaben stehen
außerhalb; die Abgrenzung der Verwaltungsabgaben prüft das Modell nicht; die Eingabe muss sie beachten.

## Wortlaut

**§ 10 Oö. AbgG:** „Die Tat wird mit Geldstrafe geahndet, deren Höchstmaß bis zum Zweifachen des verkürzten Betrags, höchstens aber 50.000 Euro beträgt.“

**§ 11 Oö. AbgG:** „Die Tat wird mit Geldstrafe geahndet, deren Höchstmaß bis zum Einfachen des verkürzten Betrags, höchstens aber 25.000 Euro beträgt.“

**§ 12 Abs 1 Oö. AbgG:** „Wer, ohne hiedurch den Tatbestand des § 10 oder des § 11 zu verwirklichen, vorsätzlich eine Abgabe, die selbst zu berechnen ist, nicht spätestens am fünften Tag nach Fälligkeit entrichtet oder abführt, …“ … „mit einer Geldstrafe bis zu 5.000 Euro zu bestrafen“ … „Im Übrigen ist die Versäumung eines Zahlungstermins für sich allein nicht strafbar.“

**§ 12 Abs 2 Oö. AbgG:** „… begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 500 Euro zu bestrafen …“

**§ 14 Oö. AbgG:** „Die Geldstrafen fließen bei Landesabgaben dem Land, bei Gemeindeabgaben der abgabenberechtigten Gemeinde zu.“

Die Ersatzfreiheitsstrafen (Höchstmaß): § 10 sechs Wochen, § 11 drei Wochen, § 12 Abs 1 zwei Wochen, § 12 Abs 2 eine Woche.
Verwaltungsstrafbehörde ist nach § 2 Abs 3 die Bezirksverwaltungsbehörde.

## Lesarten

* „bis zu“ und „höchstens aber“ sind Obergrenzen. Das Modell gibt das Höchstmaß aus, nicht die verhängte Strafe.
* Die Schuldform (vorsätzlich, fahrlässig) ist eine Wertung der Eingabe, keine Tatsache. Die Verletzung der Pflicht und die
  Verkürzung sind Tatsachen.
* § 12 Abs 1 ist nach dem Wortlaut („ohne hiedurch den Tatbestand des § 10 oder des § 11 zu verwirklichen“) subsidiär; die Eingabe
  `tatbestand10oder11` trägt das. Die Vorsätzlichkeit ist eine Wertung der Eingabe.
* Der fünfte Tag nach Fälligkeit: Das Gesetz ordnet keine Verschiebung auf den nächsten Werktag an. Fällt der fünfte Tag auf einen
  Samstag, Sonntag oder Feiertag, ergibt ein Verzug am folgenden Tag `offen`, bis die anzuwendende Verfahrensvorschrift geklärt ist.

## Rechtsprechung

Die Abfrage nach dem Titel „Oö. Abgabengesetz“ bei Vwgh und Lvwg ergab im Zwischenspeicher keinen Rechtssatz. Die Abfrage zu
§§ 10 bis 12 steht im RIS-Auftrag (`work/landesabgaben-strafen-wasserverband/RIS-WANT.md`, Punkt 2); bis zu ihrer Antwort ist
kein Ergebnis durch eine Entscheidung belegt.

## Befunde

* `hoechstbetrag`: Hinterziehung zwei Mal den verkürzten Betrag, höchstens 50.000 Euro; fahrlässige Verkürzung einmal, höchstens
  25.000 Euro. Die Kappe greift bei beiden ab einem verkürzten Betrag von 25.000 Euro.
* `hinterziehung_hoch_wie_fahrlaessig`: Der Höchstbetrag der Hinterziehung ist nie niedriger als der der fahrlässigen Verkürzung
  (gleicher verkürzter Betrag).
* `sonstigeAbgabe`: Der Zahlungsverzug nach dem fünften Tag ist nur strafbar, wenn die Abgabe selbst zu berechnen ist und die Höhe
  nicht bis dahin bekanntgegeben wurde; sonst ergibt sich `nein`. Am verschiebbaren fünften Tag ist es `offen`.

## Nicht modelliert

* § 9 (siehe Geltungsbeginn): früherer Inhalt und Fassung vor dem 1. September 2026 nicht gelesen.
* § 12 Abs 2: die einzelnen Verstöße (Anzeige-, Aufzeichnungs-, Beleg- und Erwirkungspflichten) sind nicht je geprüft; nur der
  Höchstbetrag ist modelliert.
* Subsidiarität des § 12 gegenüber § 10 und § 11 und gegenüber anderen Abgabenvorschriften: Eingabe, nicht geprüft.
* Verfolgungsverjährung (§ 31 VStG, ein Jahr) und Strafbemessung (§ 19 VStG): nicht modelliert; § 22 VStG (Zusammentreffen) nicht.
* Ersatzfreiheitsstrafe: nur das Höchstmaß in Tagen, nicht die Umrechnung der Geldstrafe.
* Verwaltungsabgaben (§ 1 Abs 1): nicht eingerichtet, die Eingabe ist keine Prüfung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 10 bis 12 und 14 Oö. AbgG | `hoechstbetrag`, `OoeAbgG.Strafen.sonstigeAbgabe`, `hinterziehung`

namespace AustrianLawLean.OoeAbgG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Verwaltungsübertretungen der §§ 10 bis 12 mit eigenem Strafrahmen. -/
inductive Tat where
  /-- § 10: vorsätzliche Verkürzung unter Verletzung einer Pflicht. -/
  | hinterziehung
  /-- § 11: fahrlässige Verkürzung unter Verletzung einer Pflicht. -/
  | fahrlaessigeVerkuerzung
  /-- § 12 Abs 1: selbst zu berechnende Abgabe nicht am fünften Tag nach Fälligkeit entrichtet. -/
  | sonstigeAbgabe
  /-- § 12 Abs 2: Anzeige-, Aufzeichnungs-, Beleg- und Erwirkungsverstöße. -/
  | sonstigeOrdnung
  deriving DecidableEq, Repr

/-- Beginn der geltenden Fassung der §§ 10 bis 12 (seit 1. Jänner 2010). -/
def fassungBeginn : Datum := Datum.mk 2010 1 1

/-- Höchstbetrag in Cent. Bei § 10 und § 11 hängt er vom verkürzten Betrag ab (in Cent). -/
def hoechstbetrag : Tat → Nat → Nat
  | .hinterziehung, v => AustrianLawLean.LandesabgabenStrafen.strafeBis 2 v 5000000
  | .fahrlaessigeVerkuerzung, v => AustrianLawLean.LandesabgabenStrafen.strafeBis 1 v 2500000
  | .sonstigeAbgabe, _ => 500000
  | .sonstigeOrdnung, _ => 50000

/-- Höchstmaß der Ersatzfreiheitsstrafe in Tagen. -/
def ersatzTage : Tat → Nat
  | .hinterziehung => AustrianLawLean.LandesabgabenStrafen.wochen 6
  | .fahrlaessigeVerkuerzung => AustrianLawLean.LandesabgabenStrafen.wochen 3
  | .sonstigeAbgabe => AustrianLawLean.LandesabgabenStrafen.wochen 2
  | .sonstigeOrdnung => AustrianLawLean.LandesabgabenStrafen.wochen 1

/-- Höchstbetrag für einen Sachverhalt am `stichtag` (Tag der Tat); `none` vor dem Beginn der geltenden Fassung. -/
def hoechstbetragFuer (t : Tat) (verkuerzt : Nat) (stichtag : Datum) : Option Nat :=
  AustrianLawLean.LandesabgabenStrafen.mitFassung fassungBeginn stichtag (hoechstbetrag t verkuerzt)

/-- § 10: Verstoß bei Vorsatz (Wertung), Pflichtverletzung und Verkürzung (Tatsachen). -/
def hinterziehung (vorsatz : AustrianLawLean.Grundlagen.Wertung.Wertung) (pflichtVerletzt verkuerzt : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.LandesabgabenStrafen.verkuerzungsVerstoss vorsatz pflichtVerletzt verkuerzt

/-- § 11: Verstoß bei Fahrlässigkeit (Wertung), Pflichtverletzung und Verkürzung (Tatsachen). -/
def fahrlaessigeVerkuerzung (fahrlaessig : AustrianLawLean.Grundlagen.Wertung.Wertung) (pflichtVerletzt verkuerzt : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.LandesabgabenStrafen.verkuerzungsVerstoss fahrlaessig pflichtVerletzt verkuerzt

/-- § 12 Abs 1: Verstoß, wenn der Täter vorsätzlich (Wertung) eine selbst zu berechnende Abgabe nicht am fünften Tag nach Fälligkeit
    entrichtet, die Höhe bis dahin nicht bekanntgegeben ist und kein Tatbestand des § 10 oder des § 11 erfüllt ist („ohne hiedurch
    den Tatbestand … zu verwirklichen“, Subsidiarität als Eingabe). Eine nicht selbst zu berechnende Abgabe wird durch den Zahlungsverzug
    allein nicht strafbar. Eingaben: Tage nach Fälligkeit, Nichtwerktag des fünften Tages und die Zahl der Tage bis zum nächsten Werktag. -/
def sonstigeAbgabe (tatbestand10oder11 selbstZuBerechnen hoeheBekanntgegeben : Bool) (vorsatz : AustrianLawLean.Grundlagen.Wertung.Wertung)
    (tageNachFaelligkeit : Nat) (fuenfterTagKeinWerktag : Bool) (tageBisWerktag : Nat) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if tatbestand10oder11 then .nein
  else if !selbstZuBerechnen then .nein
  else if hoeheBekanntgegeben then .nein
  else AustrianLawLean.LandesabgabenStrafen.wertungUnd vorsatz
    (AustrianLawLean.LandesabgabenStrafen.zahlungsverzug tageNachFaelligkeit fuenfterTagKeinWerktag tageBisWerktag)

/-- Beispiel: Vorsätzlich, am sechsten Werktag: Verstoß. -/
example : sonstigeAbgabe false true false .ja 6 false 0 = .ja := by decide

/-- Grenze: am fünften Tag kein Verstoß. -/
example : sonstigeAbgabe false true false .ja 5 false 0 = .nein := by decide

/-- Ohne Vorsatz kein Verstoß nach § 12 Abs 1; offener Vorsatz bleibt offen. -/
example : sonstigeAbgabe false true false .nein 6 false 0 = .nein ∧ sonstigeAbgabe false true false .offen 6 false 0 = .offen := by decide

/-- Fällt der fünfte Tag auf einen Nichtwerktag: am sechsten Tag offen. -/
example : sonstigeAbgabe false true false .ja 6 true 2 = .offen := by decide

/-- Subsidiarität: Ist ein Tatbestand des § 10 oder § 11 erfüllt, entfällt § 12 Abs 1. -/
example : sonstigeAbgabe true true false .ja 6 false 0 = .nein := by decide

/-- Bekanntgabe der Höhe vor dem Ablauf: kein Verstoß. -/
example : sonstigeAbgabe false true true .ja 30 false 0 = .nein := by decide

/-- Eine nicht selbst zu berechnende Abgabe wird durch den Zahlungsverzug allein nicht strafbar. -/
example : sonstigeAbgabe false false false .ja 30 false 0 = .nein := by decide

/-- § 14: Empfänger der Geldstrafe. -/
inductive Empfaenger where
  | land
  | abgabenberechtigteGemeinde
  deriving DecidableEq, Repr

/-- Art der Abgabe, für die die Geldstrafe verhängt wird (Eingabe; Verwaltungsabgaben sind nicht Gegenstand). -/
inductive Abgabe where
  | landesabgabe
  | gemeindeabgabe
  deriving DecidableEq, Repr

/-- § 14: Bei Landesabgaben fließt die Geldstrafe dem Land zu, bei Gemeindeabgaben der Gemeinde. -/
def empfaenger : Abgabe → Empfaenger
  | .landesabgabe => .land
  | .gemeindeabgabe => .abgabenberechtigteGemeinde

/-- Beispiel: Hinterziehung von 20.000 Euro, Höchstbetrag 40.000 Euro. -/
example : hoechstbetrag .hinterziehung 2000000 = 4000000 := by decide

/-- Grenze: Ab 25.000 Euro verkürztem Betrag greift die Kappe von 50.000 Euro. -/
example : hoechstbetrag .hinterziehung 2499999 = 4999998 ∧ hoechstbetrag .hinterziehung 2500000 = 5000000 := by decide

/-- Beispiel: Fahrlässige Verkürzung von 30.000 Euro, die Kappe von 25.000 Euro greift. -/
example : hoechstbetrag .fahrlaessigeVerkuerzung 3000000 = 2500000 := by decide

/-- Die Hinterziehung hat nie einen niedrigeren Höchstbetrag als die fahrlässige Verkürzung. -/
theorem hinterziehung_hoch_wie_fahrlaessig (v : Nat) :
    hoechstbetrag .fahrlaessigeVerkuerzung v ≤ hoechstbetrag .hinterziehung v := by
  unfold hoechstbetrag AustrianLawLean.LandesabgabenStrafen.strafeBis
  apply Nat.le_min.mpr
  constructor
  · exact Nat.le_trans (Nat.min_le_left _ _) (by omega)
  · exact Nat.le_trans (Nat.min_le_right _ _) (by omega)

/-- Ersatzfreiheitsstrafe: sechs Wochen bei § 10, eine Woche bei § 12 Abs 2. -/
example : ersatzTage .hinterziehung = 42 ∧ ersatzTage .sonstigeOrdnung = 7 := by decide

/-- Beispiel: Vorsatz offen, Pflicht und Verkürzung gegeben: die Wertung bleibt offen. -/
example : hinterziehung .offen true true = .offen := by decide

/-- Beispiel: Ohne Verkürzung kein Verstoß, auch bei Vorsatz. -/
example : hinterziehung .ja true false = .nein := by decide

/-- Vor dem Beginn der geltenden Fassung keine Aussage (`none`), am ersten Tag der Fassung der Höchstbetrag. -/
example : hoechstbetragFuer .hinterziehung 2000000 ⟨2009, 12, 31⟩ = none ∧
    hoechstbetragFuer .hinterziehung 2000000 ⟨2010, 1, 1⟩ = some 4000000 := by decide

/-- § 14: Ein Landesabgabe-Verstoß bringt das Geld dem Land. -/
example : empfaenger .landesabgabe = .land ∧ empfaenger .gemeindeabgabe = .abgabenberechtigteGemeinde := by decide

end AustrianLawLean.OoeAbgG.Strafen
