import AustrianLawLean.LandesabgabenStrafen.Rahmen

/-!
# Tiroler Abgabengesetz: Strafen der Abgabenverkürzung und des Zahlungsverzugs (§§ 7 bis 9), Wasserpreis (§ 13)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Abgabengesetz, Tiroler (Gesetzesnummer 20000424), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokumente der geltenden Fassung: § 7 `LTI40039739` (seit 1. Mai 2017), § 8 `LTI40043271` (seit 1. Jänner 2020),
§ 9 `LTI40043874` (seit 7. April 2020), § 13 `LTI40049189` (seit 22. April 2023). Der Volltext steht im Zwischenspeicher
(`state/topics/grundsteuer-abgaben-1/Tir-20000424.txt`).

## Geltungsbeginn

Frühere Fassungen sind jetzt gelesen (RIS-Auftrag, Punkt 4): § 7 von 1. 1. 2014 bis 30. 4. 2017 (LGBl 97/2009 idF 150/2012), § 8 von 1. 5. 2017 bis 31. 12. 2019 , § 9 von 1. 5. 2017 bis 6. 4. 2020. Die
Strafsätze und Ersatzstrafen sind in diesen Fassungen dieselben; geändert hat sich vor allem der Verweis in § 8 und § 9 (auf
„§ 8 oder § 9“, später „§ 7 oder § 8“). Der Wrapper `hoechstbetragFuer` bleibt trotzdem bei den Anfangsdaten, weil die Tatbestands-
fassung der Verweise anders war; für frühere Taten ist das Ergebnis `none`, auch wo die Beträge gleich sind.

Jede Vorschrift gilt von ihrem Beginn an (`fassungBeginn`): § 7 ab 1. Mai 2017, § 8 ab 1. Jänner 2020, § 9 ab 7. April 2020,
§ 13 ab 22. April 2023. Die früheren Fassungen (§ 7 bis 30. April 2017, § 8 und § 9 bis 6. April 2020) sind nicht gelesen; `hoechstbetragFuer` liefert für Taten davor `none`, nicht die Beträge der geltenden Fassung.
§ 13 ist keine Strafnorm; das Modell kennt nur die Schwellen, die Fassung ab 2023 gilt für die Pflicht.

## Wortlaut

**§ 7 Abs 1 Tir. AbgG:** „… mit einer Geldstrafe bis zum Zweifachen des verkürzten Betrages, höchstens aber bis zu 50.000,– Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen, zu bestrafen.“

**§ 7 Abs 2 Tir. AbgG:** „Eine Abgabenverkürzung im Sinn des Abs. 1 ist bewirkt, wenn a) Abgaben, die bescheidmäßig festzusetzen sind, nicht oder verkürzt festgesetzt wurden, b) Abgaben, die nicht bescheidmäßig festzusetzen sind, den Abgabenvorschriften zuwider nicht oder nur teilweise entrichtet oder abgeführt wurden oder c) auf einen Abgabenanspruch ganz oder teilweise verzichtet oder eine Abgabenschuldigkeit ganz oder teilweise nachgesehen wurde.“

**§ 8 Tir. AbgG:** „… mit einer Geldstrafe bis zur Höhe des verkürzten Betrages, höchstens aber bis zu 25.000,– Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu drei Wochen, zu bestrafen.“

**§ 9 Abs 1 Tir. AbgG:** „… eine Abgabe, die selbst zu berechnen ist, nicht spätestens am fünften Tag nach ihrer Fälligkeit entrichtet oder abführt, es sei denn, dass der zuständigen Abgabenbehörde bis zu diesem Zeitpunkt die Höhe des geschuldeten Betrages und die Gründe der nicht rechtzeitigen Entrichtung bzw. Abfuhr bekannt gegeben werden, … mit einer Geldstrafe bis zu 10.000,– Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen, zu bestrafen. Im Übrigen ist die Versäumung eines Zahlungstermins für sich allein nicht strafbar.“

**§ 9 Abs 2 Tir. AbgG:** „… mit einer Geldstrafe bis zu 1.000,– Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einem Tag, zu bestrafen.“

**§ 13 Abs 2 Tir. AbgG:** „Gemeinden, die mindestens 10.000 m³ Wasser pro Tag bereitstellen oder mindestens 50.000 Personen mit Wasser versorgen, haben weiters mindestens einmal jährlich über die Struktur der Benützungsgebühren pro Kubikmeter Wasser zu informieren.“

Verwaltungsstrafbehörde ist nach § 4 Abs 4 die Bezirksverwaltungsbehörde.

## Lesarten

* „bis zu“ und „höchstens aber“ sind Obergrenzen. Das Modell gibt das Höchstmaß aus, nicht die verhängte Strafe.
* § 7 Abs 1 und § 9 Abs 1 gelten „sofern die Tat nicht eine nach anderen Abgabenvorschriften strafbare Verwaltungsübertretung
  darstellt“ bzw. ohne Tatbestand nach § 7 oder § 8: Diese Subsidiarität ist Eingabe.
* Die Schuldform des § 7 (Vorsatz) ist eine Wertung der Eingabe; § 8 verlangt Fahrlässigkeit als Wertung; § 9 nennt keine Schuldform.
* Der fünfte Tag nach Fälligkeit wird wie beim Oö. Abgabengesetz behandelt: Fällt er auf einen Nichtwerktag, ist die Verschiebung
  eine offene Lesart und das Ergebnis `offen`.
* § 13 Abs 2: Die Schwellen gelten nach dem Wortlaut für „Gemeinden“, nicht nur für jene mit ausgeschriebenen Gebühren. Das Modell
  folgt dem Wortlaut; die Verbindung zu Abs 1 ist eine Lesart.

## Rechtsprechung

Der Zwischenspeicher hat zu §§ 7 bis 9 keinen geprüften Rechtssatz. Die Abfrage steht im RIS-Auftrag
(`work/landesabgaben-strafen-wasserverband/RIS-WANT.md`, Punkt 1); belegt ist: LVwG Tirol 2020/29/0705-6 (27. November 2020, `LVWGT_TI_20201127_LVwG_2020_29_0705_6_00`) zitiert § 7 und § 8
wörtlich und sagt, die Strafhöhe bemesse sich nach dem Verkürzungsbetrag pro Delikt, gedeckelt mit 25.000 Euro (§ 8). Zur fahrlässigen
Verkürzung verlangt § 8, dass der Abgabepflichtige eine Verletzung der Offenlegungs-, Anzeige- oder Wahrheitspflicht zu verantworten
hat. Die Entscheidung ist ein Beleg für die Lesart, nicht für die Auslegung der Abs 2. Der Treffer LVwG-2025/49/0588-2 (§ 3 Abs 1)
ist nicht gelesen. Der Vwgh-Treffer zu „Abgabengesetz Tirol“ betrifft die Abgabenordnung Tirol und nicht dieses Gesetz.

## Befunde

* `hoechstbetrag`: Hinterziehung zwei Mal den verkürzten Betrag, höchstens 50.000 Euro; fahrlässige Verkürzung einmal, höchstens
  25.000 Euro; selbst zu berechnende Abgabe 10.000 Euro; sonstige Ordnungswidrigkeit 1.000 Euro.
* `verkuerzung_bewirkt`: Die Verkürzung liegt nicht nur bei nicht entrichteten Abgaben vor, sondern auch bei einem Verzicht oder einer
  Nachsicht (§ 7 Abs 2 lit c), unabhängig davon, ob ein Bescheid nötig war.
* `hinterziehung_ohne_verkuerzung`: Ohne bewirkte Verkürzung gibt es keinen Verstoß nach § 7, auch bei Vorsatz.
* `selbstberechnet`: Der Zahlungsverzug wird nicht strafbar, wenn die Höhe und die Gründe bis zum fünften Tag bekanntgegeben sind; am
  verschiebbaren fünften Tag ist das Ergebnis `offen`.

## Nicht modelliert

* Die Verweisfassungen der §§ 8 und 9 aus 2017 bis 2020 sind nicht einzeln mit den Tatbeständen verglichen.
* Versuch (§ 7 Abs 3, § 9 Abs 3): strafbar, im Modell nicht eigens abgebildet; der Strafrahmen wäre derselbe.
* Die Abgabenbehörden-Zuständigkeit (§ 4), die örtliche Zuständigkeit (§ 5), die Haftung (§ 6), die Anzeigepflicht (§ 10),
  die Nachzahlung (§ 11), das gesetzliche Pfandrecht (§ 12), der Datenschutz (§ 15) und das Inkrafttreten (§ 16): als Organisation
  nicht modelliert.
* § 9 Abs 2 lit a bis c: nur das Vorliegen des Tatbestands als Eingabe, die einzelnen Tatbestände sind nicht geprüft.
* Verfolgungsverjährung (§ 31 VStG) und Strafbemessung (§ 19 VStG): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7 bis 9 und § 13 Tir. AbgG | `hoechstbetrag`, `verkuerzungBewirkt`, `selbstberechnet`, `hinterziehung`

namespace AustrianLawLean.TirAbgG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Verwaltungsübertretungen der §§ 7 bis 9 mit eigenem Strafrahmen. -/
inductive Tat where
  /-- § 7 Abs 1: vorsätzliche Abgabenverkürzung. -/
  | hinterziehung
  /-- § 8: fahrlässige Abgabenverkürzung. -/
  | fahrlaessig
  /-- § 9 Abs 1: selbst zu berechnende Abgabe nicht am fünften Tag nach Fälligkeit entrichtet. -/
  | selbstberechnet
  /-- § 9 Abs 2: Zahlungserleichterung, Pflicht- oder Verordnungsverstoß. -/
  | ordnung
  deriving DecidableEq, Repr

/-- Beginn der geltenden Fassung der jeweiligen Vorschrift. -/
def fassungBeginn : Tat → Datum
  | .hinterziehung => Datum.mk 2017 5 1
  | .fahrlaessig => Datum.mk 2020 1 1
  | .selbstberechnet => Datum.mk 2020 4 7
  | .ordnung => Datum.mk 2020 4 7

/-- Höchstbetrag in Cent. Bei § 7 und § 8 hängt er vom verkürzten Betrag ab (in Cent). -/
def hoechstbetrag : Tat → Nat → Nat
  | .hinterziehung, v => AustrianLawLean.LandesabgabenStrafen.strafeBis 2 v 5000000
  | .fahrlaessig, v => AustrianLawLean.LandesabgabenStrafen.strafeBis 1 v 2500000
  | .selbstberechnet, _ => 1000000
  | .ordnung, _ => 100000

/-- Höchstmaß der Ersatzfreiheitsstrafe in Tagen. -/
def ersatzTage : Tat → Nat
  | .hinterziehung => AustrianLawLean.LandesabgabenStrafen.wochen 6
  | .fahrlaessig => AustrianLawLean.LandesabgabenStrafen.wochen 3
  | .selbstberechnet => AustrianLawLean.LandesabgabenStrafen.wochen 2
  | .ordnung => 1

/-- Höchstbetrag für einen Sachverhalt am `stichtag` (Tag der Tat); `none` vor dem Beginn der jeweiligen Fassung. -/
def hoechstbetragFuer (t : Tat) (verkuerzt : Nat) (stichtag : Datum) : Option Nat :=
  AustrianLawLean.LandesabgabenStrafen.mitFassung (fassungBeginn t) stichtag (hoechstbetrag t verkuerzt)

/-- § 7 Abs 2: Die Verkürzung ist bewirkt, wenn a) eine bescheidpflichtige Abgabe nicht oder zu niedrig festgesetzt ist,
    b) eine nicht bescheidpflichtige Abgabe den Abgabenvorschriften zuwider nicht oder nur teilweise entrichtet ist, oder
    c) auf den Anspruch verzichtet oder nachgesehen wurde. Ein Zahlungsaufschub, der nach den Vorschriften erlaubt ist, ist keine
    Verkürzung (lit b verlangt „den Abgabenvorschriften zuwider“). Alle Argumente sind Tatsachen. -/
def verkuerzungBewirkt (bescheidpflichtig richtigFestgesetzt vollstaendigEntrichtet abgabenvorschriftenZuwider verzichtOderNachsicht : Bool) : Bool :=
  (bescheidpflichtig && !richtigFestgesetzt) || (!bescheidpflichtig && abgabenvorschriftenZuwider && !vollstaendigEntrichtet) ||
    verzichtOderNachsicht

/-- § 7 Abs 1: Verstoß, wenn der Täter Abgabepflichtiger (oder für ihn Handelnder) ist, nicht eine andere Abgabenvorschrift
    greift, eine Pflicht verletzt und eine Verkürzung bewirkt ist. Die Schuldform ist eine Wertung. -/
def hinterziehung (taeterAbgabepflichtig andereVorschrift pflichtVerletzt verkuerzt : Bool)
    (vorsatz : AustrianLawLean.Grundlagen.Wertung.Wertung) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if !taeterAbgabepflichtig || andereVorschrift then .nein
  else AustrianLawLean.LandesabgabenStrafen.verkuerzungsVerstoss vorsatz pflichtVerletzt verkuerzt

/-- § 8: wie § 7, mit Fahrlässigkeit als Schuldform und ohne den Vorrang des § 7 Abs 1 (eine Eingabe). -/
def fahrlaessig (taeterAbgabepflichtig andereVorschrift pflichtVerletzt verkuerzt : Bool)
    (fahrlaessigkeit : AustrianLawLean.Grundlagen.Wertung.Wertung) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if !taeterAbgabepflichtig || andereVorschrift then .nein
  else AustrianLawLean.LandesabgabenStrafen.verkuerzungsVerstoss fahrlaessigkeit pflichtVerletzt verkuerzt

/-- § 9 Abs 1: Die selbst zu berechnende Abgabe ist nicht am fünften Tag nach Fälligkeit entrichtet, die Höhe und die Gründe
    sind bis dahin nicht bekanntgegeben, und kein Tatbestand nach § 7 oder § 8 und keine andere Vorschrift greift.
    Eingaben: Tage, Nichtwerktag des fünften Tages, Tage bis zum nächsten Werktag. -/
def selbstberechnet (selbstZuBerechnen hoeheUndGruendeBekanntgegeben : Bool) (tageNachFaelligkeit : Nat)
    (fuenfterTagKeinWerktag tatbestandAnderer andereVorschrift : Bool) (tageBisWerktag : Nat) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if !selbstZuBerechnen || hoeheUndGruendeBekanntgegeben || tatbestandAnderer || andereVorschrift then .nein
  else AustrianLawLean.LandesabgabenStrafen.zahlungsverzug tageNachFaelligkeit fuenfterTagKeinWerktag tageBisWerktag

/-- § 9 Abs 2: Verstoß, wenn der Täter Abgabepflichtiger (oder für ihn Handelnder) ist, einer der Tatbestände (lit a bis c) erfüllt ist
    und keine andere Vorschrift greift. -/
def ordnungVerstoss (taeterAbgabepflichtig tatbestandErfuellt andereVorschrift : Bool) : Bool :=
  taeterAbgabepflichtig && tatbestandErfuellt && !andereVorschrift

/-- Beispiel: Hinterziehung von 25.000 Euro verkürztem Betrag, Kappe greift genau bei 25.000 Euro. -/
example : hoechstbetrag .hinterziehung 2499999 = 4999998 ∧ hoechstbetrag .hinterziehung 2500000 = 5000000 := by decide

/-- Beispiel: Fahrlässige Verkürzung von 30.000 Euro: Kappe 25.000 Euro. -/
example : hoechstbetrag .fahrlaessig 3000000 = 2500000 := by decide

/-- Beispiel: Die Höchstbeträge des § 9 sind feste Beträge. -/
example : hoechstbetrag .selbstberechnet 1 = 1000000 ∧ hoechstbetrag .ordnung 1 = 100000 := by decide

/-- Ersatzfreiheitsstrafe: sechs Wochen bei § 7, ein Tag bei § 9 Abs 2. -/
example : ersatzTage .hinterziehung = 42 ∧ ersatzTage .ordnung = 1 := by decide

/-- Fassung: Vor dem 7. April 2020 keine Aussage für § 9, am 7. April 2020 der Höchstbetrag. -/
example : hoechstbetragFuer .selbstberechnet 0 ⟨2020, 4, 6⟩ = none ∧
    hoechstbetragFuer .selbstberechnet 0 ⟨2020, 4, 7⟩ = some 1000000 := by decide

/-- Grenze: Bescheidpflichtige Abgabe richtig festgesetzt: keine Verkürzung; nicht richtig festgesetzt: Verkürzung. -/
example : verkuerzungBewirkt true true true false false = false ∧ verkuerzungBewirkt true false true false false = true := by decide

/-- Grenze: Nicht bescheidpflichtig, nicht entrichtet, aber nicht den Abgabenvorschriften zuwider (erlaubter Aufschub): keine Verkürzung. -/
example : verkuerzungBewirkt false true false false false = false ∧ verkuerzungBewirkt false true false true false = true := by decide

/-- Verzicht allein genügt (lit c). -/
example : verkuerzungBewirkt false true true false true = true := by decide

/-- Ohne bewirkte Verkürzung gibt es keinen Verstoß nach § 7, auch bei Vorsatz. -/
theorem hinterziehung_ohne_verkuerzung (t a p : Bool) (w : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    hinterziehung t a p false w = .nein := by
  cases w <;> cases t <;> cases a <;> cases p <;> rfl

/-- Beispiel: Vorsatz offen, alle übrigen Voraussetzungen erfüllt: offen. -/
example : hinterziehung true false true true .offen = .offen := by decide

/-- Beispiel: Vorsatz gegeben, aber eine andere Vorschrift greift: § 7 scheidet aus. -/
example : hinterziehung true true true true .ja = .nein := by decide

/-- § 9 Abs 1: Bekanntgabe von Höhe und Gründen vor dem Ablauf schließt den Verstoß aus. -/
example : selbstberechnet true true 9 false false false 0 = .nein := by decide

/-- Grenze: am fünften Tag kein Verstoß, am sechsten Werktag Verstoß. -/
example : selbstberechnet true false 5 false false false 0 = .nein ∧ selbstberechnet true false 6 false false false 0 = .ja := by decide

/-- Grenze: am sechsten Tag, wenn der fünfte Tag ein Nichtwerktag ist und der nächste Werktag zwei Tage später: offen. -/
example : selbstberechnet true false 6 true false false 2 = .offen := by decide

/-- § 9 Abs 2: der Tatbestand allein genügt nicht; ein Abgabepflichtiger muss ihn begehen, eine andere Vorschrift schließt aus. -/
example : ordnungVerstoss true true false = true ∧ ordnungVerstoss true true true = false ∧ ordnungVerstoss false true false = false := by decide

/-- § 13 Abs 2: Schwellen des Wasserpreis-Gesetzes; siehe `LandesabgabenStrafen.strukturinfoPflichtig`. -/
example : AustrianLawLean.LandesabgabenStrafen.strukturinfoPflichtig 10000 0 = true := by decide

end AustrianLawLean.TirAbgG.Strafen
