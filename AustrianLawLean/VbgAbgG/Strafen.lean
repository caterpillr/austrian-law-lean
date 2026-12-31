import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesabgabenStrafen.Rahmen

/-!
# Vorarlberg: Abgabengesetz, Strafen (§§ 10 bis 12)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000340`. Fassung: §§ 10, 11 und 12 (`LVB40035762`, `LVB40035763`, `LVB40035764`) seit 1. Jänner 2019 (Sammelnovelle
LGBl. Nr. 34/2018, § 14 Abs 5 des Gesetzes); für Taten davor gilt die Fassung 2014 bis 2018 bzw. 2010 bis 2013, die nicht gelesen ist
(`none`). Der Wortlaut ist der am 31. Dezember 2026 geltende Gesetzestext (RIS, Gesamtfassung).

Die Bausteine (Strafrahmen in Cent, Verkürzung, Verstoß) stehen in `LandesabgabenStrafen.Rahmen`, geteilt mit dem Oö. und dem Tiroler
Abgabengesetz. Dieses Modul gibt nur die Zahlen und Tatbestände des Vorarlberger Gesetzes an.

Zitate (wörtlich, RIS, Landesnorm):

§ 10 Abs 2 Vlbg. AbgG: „Die Abgabenhinterziehung ist von der Bezirkshauptmannschaft mit einer Geldstrafe zu ahnden. Die Geldstrafe kann bis zum Zweifachen des verkürzten Betrages, höchstens aber bis 60.000 Euro, bemessen werden.“

§ 10 Abs 3 Vlbg. AbgG: „Im Wiederholungsfalle oder bei einem verkürzten Betrag von über 30.000 Euro kann die Bezirkshauptmannschaft neben oder anstelle einer Geldstrafe eine Freiheitsstrafe von bis zu vier Wochen verhängen.“

§ 11 Abs 2 und 3 Vlbg. AbgG: „Macht sich eine Person, die zur berufsmäßigen Parteienvertretung befugt ist, in Ausübung ihres Berufes bei der Vertretung oder Beratung in Abgabensachen einer fahrlässigen Abgabenverkürzung schuldig, so ist sie nur dann strafbar, wenn sie ein schweres Verschulden trifft.“ Und: „Die Geldstrafe kann bis zum Einfachen des verkürzten Betrages, höchstens aber bis 58.000 Euro, bemessen werden.“

§ 12 Abs 3 Vlbg. AbgG: „Abgabenordnungswidrigkeiten sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 600 Euro zu ahnden.“

§ 10 Abs 1 Satz 1 Vlbg. AbgG: „Eine Abgabenhinterziehung begeht eine Person, die als abgabepflichtige Person oder bei Wahrnehmung der Angelegenheiten für eine abgabepflichtige Person zu ihrem oder einer anderen Person Vorteil vorsätzlich eine Abgabenverkürzung dadurch bewirkt, dass sie eine abgabenrechtliche Offenlegungs-, Anzeige- oder Wahrheitspflicht verletzt.“

Rechtsprechung (RIS, Abfrage des Lesers; Entscheidungstexte, keine Rechtssätze): VwGH 2011/17/0217 (15.12.2014) und VwGH 2013/17/0507 (24.06.2014) zitieren ältere Fassungen (Abgabengesetz LGBl. Nr. 56/2009, Stammfassung ab 1. Jänner 2010); der in 2011/17/0217 zitierte § 17 Abs 1 bis 4 der Stammfassung entspricht im Strafrahmen dem heutigen § 10 Abs 2 bis 4. Die Fassung 2014 bis 2018 ist nicht gelesen. VwGH 2015/17/0015 (27.10.2017) betrifft die Kriegsopferabgabe, keinen Strafrahmen. Suche ‚Abgabengesetz‘ mit ‚Abgabenhinterziehung‘: VwGH 3 Treffer, VfGH 1 Treffer, LVwG Vorarlberg 1 Treffer, Justiz 0; zu §§ 10 bis 12 der geltenden Fassung keine Entscheidung gefunden (Normsuche ‚Vlbg AbgG‘ beim VwGH: 0 Treffer). Kein Rechtssatz in diesem Modul.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2010 (§ 14 Abs 1). Die Strafsätze der §§ 10 bis 12 gelten nach dem Index seit 1. Jänner 2019. Vor diesem Tag
geben die Rahmenfunktionen `none` aus. Die Verstoßfunktionen sind nach der Fassung nicht unterschieden (sie erhalten die Tatsachen als Eingabe).

## Befunde

* **Die Kappe wird bei einem verkürzten Betrag von 30 000 Euro erreicht.** Die Geldstrafe ist höchstens das Doppelte des verkürzten Betrages,
  gedeckelt auf 60 000 Euro. Die Kappe ist also erst bei einer Verkürzung ab 30 000 Euro bindend (genau 30 000 Euro: beide Werte 60 000 Euro).
* **Freiheitsstrafe nur über 30 000 Euro oder im Wiederholungsfall.** § 10 Abs 3 stellt beide Fälle als Alternativen nebeneinander. Unter der
  Grenze ist eine Freiheitsstrafe nach dieser Vorschrift nicht möglich, außer im Wiederholungsfall. Ob ein Wiederholungsfall vorliegt, ist
  eine Tatsache der Eingabe.
* **Fahrlässig: nur die Geldstrafe.** Für die fahrlässige Verkürzung (§ 11) sieht der Wortlaut keine Freiheitsstrafe vor.
* **Der Berufsvertreter nach § 11 Abs 2 haftet nur bei schwerem Verschulden.** Das Modell gibt `offen` aus, wenn die Frage „schweres
  Verschulden“ offen ist; das Gesetz ordnet keine Beweislast an.
* **§ 12 gilt nur, wenn kein Tatbestand der §§ 10 und 11 erfüllt ist.** Der Wortlaut sagt „ohne einen Tatbestand nach § 10 oder 11 zu
  erfüllen“ (Subsidiarität in § 12 Abs 1). Dazu kommt, dass die Tat nicht gerichtlich strafbar sein darf.

## Annahmen

* Die Verkürzung in Cent ist die Eingabe; das Modell rechnet die Verkürzung nicht aus den Abgabenbescheiden.
* Der Vorsatz (§ 10) und die Pflichtverletzung sind Eingaben. Die Schuldform ist eine Wertung (`Wertung`), nicht ein Bool.
* Der Versuch (§ 10 Abs 4) ist strafbar; das Modell rechnet nur die vollendete Tat (Nicht modelliert).
* Die Bezirkshauptmannschaft ist zuständig (§ 10 Abs 2, § 11 Abs 3, § 12 Abs 3); die Zuständigkeit (§ 7) ist nicht Teil des Modells.

## Nicht modelliert

* § 10 Abs 1 lit a bis c (die drei Arten der Verkürzung: Festsetzung zu niedrig, Nichtentrichtung, Verzicht oder Nachsicht zu Unrecht):
  Die Verkürzung ist eine Tatsache der Eingabe; die Unterscheidung nach den Buchstaben ist nicht gerechnet.
* Täterkreis (§ 10 Abs 1, § 11 Abs 1: „abgabepflichtige Person“ oder Vertreter, „zu ihrem oder einer anderen Person Vorteil“): vorausgesetzt, keine Eingabe.
* § 10 Abs 4 (Versuch ist strafbar): nicht gerechnet; `hinterziehungVerstoss` betrifft nur die vollendete Tat.
* Das Verschulden der fahrlässigen Verkürzung (§ 11 Abs 1) ist eine Wertung der Eingabe (`fahrlaessig`).
* § 12 Abs 2 (Berufsvertreter bei fahrlässiger Ordnungswidrigkeit, schweres Verschulden): nicht gerechnet.
* § 12 Abs 1 lit b und c (Behinderung der Nachschau, ungerechtfertigte Zahlungserleichterung): nicht gerechnet.
* § 2 (Abgaben ohne Landes- und Gemeindeverwaltungsabgaben): Annahme der Eingabe, nicht gerechnet.
* § 8 und § 9 (Anzeigepflicht der Abgabenbehörde, Nachzahlung der verkürzten Abgabe unberührt): Verfahrenspflichten ohne Strafrahmen.
* Das Verwaltungsstrafrecht des Bundes (Bundes-VStG: Strafbemessung, Verschulden, Verfolgungsverjährung, Ersatzfreiheitsstrafe): nicht hier;
  die Subsidiarität nach § 3 (Vorrang haben die einzelnen Abgabenvorschriften: Das Gesetz gilt nicht, wenn sich aus ihnen etwas anderes ergibt) ist Tatsache, keine Rechenregel; die Funktionen setzen voraus, dass keine abweichende Vorschrift besteht.
* § 4 bis § 7 (Abgabenbehörden, Haftung, örtliche Zuständigkeit), § 13 (eigener Wirkungsbereich), § 14 Abs 2 bis 8 (Außerkrafttreten, Übergangsrecht
  für Abgabenkommissionen und Berufungen 2018): nicht gerechnet.

## Ergebnis

Die Funktionen geben `Option Strafrahmen` (Strafrahmen in Cent, Freiheitsstrafe ja/nein) oder `Wertung` (Verstoß) aus. `none` heißt ‚vor
dem Stichtag der gelesenen Fassung‘, nie ‚straflos‘.

-/
-- Modultabelle: §§ 10 bis 12 Vlbg. AbgG: Geldstrafe bis zum Zweifachen (höchstens 60 000 €) und Einfachen (höchstens 58 000 €) der Verkürzung, Freiheitsstrafe über 30 000 € oder im Wiederholungsfall, Berufsvertreter nur bei schwerem Verschulden, Ordnungswidrigkeit bis 600 € | `hinterziehung_hoechstens_60000`, `hinterziehung_ohne_verkuerzung`

namespace AustrianLawLean.VbgAbgG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesabgabenStrafen (strafeBis verkuerzungsVerstoss mitFassung)

/-- Der Strafrahmen einer Verwaltungsübertretung nach diesem Gesetz: Höchstbetrag der Geldstrafe in Cent und ob eine Freiheitsstrafe
    möglich ist. -/
structure Strafrahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  geldMaxCent : Nat
  /-- Eine Freiheitsstrafe von bis zu vier Wochen ist möglich (§ 10 Abs 3). -/
  freiheit : Bool
  deriving DecidableEq

/-- Die Fassung der §§ 10 bis 12 gilt seit 1. Jänner 2019. -/
def fassungStrafen : Datum := ⟨2019, 1, 1⟩

/-- Die Abgabenhinterziehung (§ 10 Abs 2 und 3): Geldstrafe bis zum Zweifachen des verkürzten Betrags, höchstens 60 000 Euro
    (6 000 000 Cent); Freiheitsstrafe bei Wiederholung oder bei einer Verkürzung über 30 000 Euro (3 000 000 Cent). -/
def hinterziehungRahmen (stichtag : Datum) (verkuerzt : Nat) (wiederholung : Bool) : Option Strafrahmen :=
  mitFassung fassungStrafen stichtag
    { geldMaxCent := strafeBis 2 verkuerzt 6000000,
      freiheit := wiederholung || decide (3000000 < verkuerzt) }

/-- Die fahrlässige Abgabenverkürzung (§ 11 Abs 3): Geldstrafe bis zum Einfachen des verkürzten Betrags, höchstens 58 000 Euro
    (5 800 000 Cent). Keine Freiheitsstrafe. -/
def fahrlaessigRahmen (stichtag : Datum) (verkuerzt : Nat) : Option Strafrahmen :=
  mitFassung fassungStrafen stichtag { geldMaxCent := strafeBis 1 verkuerzt 5800000, freiheit := false }

/-- Die Abgabenordnungswidrigkeit (§ 12 Abs 3): Geldstrafe bis zu 600 Euro (60 000 Cent). Keine Freiheitsstrafe. -/
def ordnungswidrigkeitRahmen (stichtag : Datum) : Option Strafrahmen :=
  mitFassung fassungStrafen stichtag { geldMaxCent := 60000, freiheit := false }

/-- Die vollendete Hinterziehung (§ 10 Abs 1), Täterkreis und Vorteil vorausgesetzt, ohne Versuch (Abs 4): Verstoß nur bei vorsätzlicher Verkürzung durch Verletzung einer Pflicht (`verkuerzungsVerstoss`). -/
def hinterziehungVerstoss (vorsatz : Wertung) (pflichtVerletzt verkuerzt : Bool) : Wertung :=
  verkuerzungsVerstoss vorsatz pflichtVerletzt verkuerzt

/-- Die Strafbarkeit nach § 11 Abs 2 (`berufsvertreter`: zur berufsmäßigen Parteienvertretung befugt und in Ausübung des Berufs
    in Abgabensachen; nur bei schwerem Verschulden, `schwer`),
    alle anderen ohne weitere Voraussetzung. -/
def fahrlaessigStrafbar (berufsvertreter : Bool) (schwer : Wertung) : Wertung :=
  if berufsvertreter then schwer else .ja

/-- Der Verstoß nach § 11: Pflicht verletzt, Verkürzung bewirkt, und die Strafbarkeit des § 11 Abs 2. -/
def fahrlaessigVerstoss (fahrlaessig : Wertung) (berufsvertreter : Bool) (schwer : Wertung) (pflichtVerletzt verkuerzt : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (pflichtVerletzt && verkuerzt))
    (Wertung.und fahrlaessig (fahrlaessigStrafbar berufsvertreter schwer))

/-- Der Tatbestand der Ordnungswidrigkeit nach § 12 Abs 1 lit a: Pflicht verletzt, ohne den Tatbestand des § 10 oder § 11, und nicht
    gerichtlich strafbar (Tatsachen der Eingabe; Verschulden nach dem Bundes-VStG nicht geprüft). -/
def tatbestandAbs12Lita (pflichtVerletzt andererTatbestand gerichtlich : Bool) : Bool :=
  pflichtVerletzt && !andererTatbestand && !gerichtlich

/-- Beispiel: 10 000 Euro verkürzt, vorsätzlich: Geldstrafe bis 20 000 Euro (das Zweifache), keine Freiheitsstrafe. -/
example : (hinterziehungRahmen ⟨2026, 12, 31⟩ 1000000 false).map (·.geldMaxCent) = some 2000000 := by decide

/-- Grenze: 30 000 Euro verkürzt ergeben das Zweifache von 60 000 Euro, also genau die Kappe. -/
example : (hinterziehungRahmen ⟨2026, 12, 31⟩ 3000000 false).map (·.geldMaxCent) = some 6000000 := by decide

/-- Grenze: 29 999,99 Euro ergeben knapp unter der Kappe; die Geldstrafe bleibt unter 60 000 Euro. -/
example : (hinterziehungRahmen ⟨2026, 12, 31⟩ 2999999 false).map (·.geldMaxCent) = some 5999998 := by decide

/-- Beispiel: 40 000 Euro verkürzt: die Kappe von 60 000 Euro gilt, und eine Freiheitsstrafe ist möglich (über 30 000 Euro). -/
example : hinterziehungRahmen ⟨2026, 12, 31⟩ 4000000 false = some { geldMaxCent := 6000000, freiheit := true } := by decide

/-- Grenze: Genau 30 000 Euro verkürzt: keine Freiheitsstrafe ohne Wiederholung. -/
example : (hinterziehungRahmen ⟨2026, 12, 31⟩ 3000000 false).map (·.freiheit) = some false := by decide

/-- Grenze: Im Wiederholungsfall ist eine Freiheitsstrafe auch bei geringer Verkürzung möglich. -/
example : (hinterziehungRahmen ⟨2026, 12, 31⟩ 100000 true).map (·.freiheit) = some true := by decide

/-- Beispiel: Fahrlässig 20 000 Euro verkürzt: Geldstrafe bis 20 000 Euro (das Einfache), keine Freiheitsstrafe. -/
example : fahrlaessigRahmen ⟨2026, 12, 31⟩ 2000000 = some { geldMaxCent := 2000000, freiheit := false } := by decide

/-- Grenze: Fahrlässig über 58 000 Euro verkürzt: die Kappe von 58 000 Euro. -/
example : (fahrlaessigRahmen ⟨2026, 12, 31⟩ 9000000).map (·.geldMaxCent) = some 5800000 := by decide

/-- Vor dem 1. Jänner 2019 gibt das Modell nichts aus (Fassung nicht gelesen). -/
example : hinterziehungRahmen ⟨2018, 12, 31⟩ 1000000 false = none := by decide

/-- Berufsvertreter (§ 11 Abs 2): ohne schweres Verschulden entsteht kein Verstoß. -/
example : fahrlaessigVerstoss .ja true .nein true true = .nein := by decide

/-- Ohne Verschulden (§ 11 Abs 1) entsteht kein Verstoß, auch bei Verkürzung und Pflichtverletzung. -/
example : fahrlaessigVerstoss .nein false .ja true true = .nein := by decide

/-- Berufsvertreter mit offenem schwerem Verschulden: `offen`, nicht `nein`. -/
example : fahrlaessigVerstoss .ja true .offen true true = .offen := by decide

/-- Die Ordnungswidrigkeit hat keine Freiheitsstrafe und den Höchstbetrag 600 €. -/
example : (ordnungswidrigkeitRahmen ⟨2026, 12, 31⟩).map (·.geldMaxCent) = some 60000 := by decide

/-- Tatbestand des § 12 Abs 1 lit a: Pflicht verletzt, kein anderer Tatbestand, nicht gerichtlich. -/
example : tatbestandAbs12Lita true false false = true := by decide

/-- Jeder anderen Person reicht die fahrlässige Verkürzung (§ 11 Abs 1). -/
example : fahrlaessigVerstoss .ja false .offen true true = .ja := by decide

/-- Die Kappe ist eine Obergrenze: Die Geldstrafe der Hinterziehung übersteigt nie 60 000 Euro. -/
theorem hinterziehung_hoechstens_60000 (stichtag : Datum) (v : Nat) (w : Bool) (r : Strafrahmen)
    (h : hinterziehungRahmen stichtag v w = some r) : r.geldMaxCent ≤ 6000000 := by
  unfold hinterziehungRahmen mitFassung at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact Nat.min_le_right _ _
  · simp at h

/-- Der vollendete Verstoß nach § 10 setzt eine Verkürzung voraus (der Versuch, Abs 4, ist nicht gerechnet): ohne Verkürzung ist er `nein`, auch bei Vorsatz. Ausgewiesen: entfaltet die Definition. -/
theorem hinterziehung_ohne_verkuerzung (vorsatz : Wertung) (pflicht : Bool) :
    hinterziehungVerstoss vorsatz pflicht false = .nein := by
  unfold hinterziehungVerstoss verkuerzungsVerstoss
  simp

end AustrianLawLean.VbgAbgG
