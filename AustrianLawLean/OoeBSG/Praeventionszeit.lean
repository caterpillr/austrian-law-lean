import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Bediensteten-Schutzgesetz 2017: Präventionszeit der Gemeinden (§ 40)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Bediensteten-Schutzgesetz 2017, Gesetzesnummer `20000898`, § 40 (`LOO40017646`),
in Kraft seit 1. März 2017 (§ 59 Abs 1). Die Bestandsdaten der RIS-Tabelle nennen für § 40 keine ältere Fassung. Abruf am
1. Jänner 2027, gerechnet für den Stand am 2. Jänner 2027.
Änderung ab 1. März 2027 (Oö. ChG-Novelle 2026, LGBl. Nr. 105/2026, veröffentlicht 22. Dezember 2026): Nach der RIS-Gesamtfassung
vom 2. Jänner 2027 enden § 6, § 17 und § 41 am 28. Februar 2027 (§ 41 in der bisherigen Fassung). § 40 Abs 2 und 6 verweisen auf
§ 41 Abs 4 und 5 (Beiziehung sonstiger Fachleute); die Funktionen dieses Moduls rechnen nicht damit. Der Wortlaut der Novelle
ist nicht gelesen.

Zitate (Wortlaut der Fassung):
* § 40 Abs 1: „Die nachstehenden Absätze gelten nur für den Bereich der Gemeinden und Gemeindeverbände.“
* § 40 Abs 2: „mindestens im Ausmaß von 75 % der für sie gemäß Abs. 3 und 4 ermittelten jährlichen Präventionszeit“
* § 40 Abs 4 Z 1 bis 3: „hohen Gefährdungspotential 1,3 Stunden“, „mittleren Gefährdungspotential 0,8 Stunden“,
  „geringen Gefährdungspotential 0,4 Stunden“
* § 40 Abs 5 (Satz vor Z 1): „In die Präventionszeit der Sicherheitsfachkräfte darf nur die für folgende Tätigkeiten aufgewendete Zeit eingerechnet werden“
* § 40 Abs 5 Z 6: „bis zum Höchstausmaß von 15 % der für sie festgelegten jährlichen Präventionszeit“
* § 40 Abs 8 Z 1 bis 3: „hohen Gefährdungspotential 1,0 Stunden“, „mittleren Gefährdungspotential 0,6 Stunden“,
  „geringen Gefährdungspotential 0,3 Stunden“
* § 40 Abs 9 Z 6: „bis zum Höchstausmaß von 20 % der für sie festgelegten jährlichen Präventionszeit“

Annahmen und Lesarten:
* **Gefährdungspotential (§ 40 Abs 3)** definiert das Gesetz nicht. Die Einstufung einer Dienststelle ist deshalb eine Eingabe
  (`Potential`), keine Rechnung des Modells.
* **Teilzeit (§ 40 Abs 3 letzter Satz)**: Die Zahl der Bediensteten ist als Kopfzahl einzugeben, bereits anteilig umgerechnet.
  Die Umrechnung ist nicht modelliert; `sfkZeit` nimmt nur ganze Zahlen.
* **Ganze Minuten**: Die Stunden mit einer Nachkommastelle (1,3 Stunden usw.) sind als Minuten gerechnet (78, 48, 24; 60, 36, 18).
  Das ist exakt, weil alle Angaben ein Zehntel einer Stunde sind.
* **Prozentgrenzen** stehen ohne Rundung als Ungleichungen über ganze Zahlen (zum Beispiel `3 * soll ≤ 4 * ist` für 75 %).
  Das Gesetz sagt nichts über Rundung; eine Rundung würde eine Lesart sein.
* **Bezugsgröße**: § 40 Abs 2 nennt für die 75 % die „gemäß Abs. 3 und 4 ermittelte“ Zeit, Abs 5 Z 6 für die Weiterbildung die
  „für sie festgelegte“ Zeit. Das Modell nimmt beide gleich (`soll`); das ist eine Lesart.
* **Beschränkung auf die Gemeinden**: § 40 Abs 1 gilt nur für Gemeinden und Gemeindeverbände. Der Ergebnistyp `Geltung` gibt für
  das Land `nichtGeregelt`: dieses Gesetz setzt dort keine Stundenzahl. Nach § 39 Abs 1 hat jeder Dienstgeber die notwendige
  Zeit zu geben, ohne Zahl.
* **Geltungsbereich (§ 1 Abs 1, `LOO40017607`)**: Das Gesetz ist nicht anzuwenden auf bestimmte Lehrpersonen und auf „Bedienstete, die in Betrieben tätig sind“.
  Alle Ergebnisse setzen voraus, dass es gilt; Bedienstete in Betrieben zählen nicht in die Kopfzahl.
* **Anrechnung (§ 40 Abs 5)**: `ist` in `sfkMindestFestgestellt` ist die anrechenbare Zeit. Nur die Tätigkeiten des Katalogs zählen. Die Weiterbildung (Z 6) zählt nur bei eigenen
  Sicherheitsfachkräften; `sfkAnrechenbar` nimmt dafür die Eigenschaft `eigene` als Eingabe.

Rechtsprechung: RIS-Abfragen am 2. Jänner 2027 nach ‚Präventionszeit Sicherheitsfachkraft‘ (LVwG) und nach ‚Bildschirmarbeit‘
(VwGH), jeweils in den Rechtssätzen: 0 Treffer. Zum Gesetzestitel gab es nach dem Index keinen Rechtssatz.

Zitierte Nachbarnorm: § 1 (`LOO40017607`).

## Geltungsbeginn

§ 40 gilt in der gerechneten Fassung seit 1. März 2017. Vorher gab es das Oö. Landesbediensteten-Schutzgesetz 1998 und das
Oö. Gemeindebediensteten-Schutzgesetz 1999 (§ 59 Abs 2), die hier nicht gerechnet sind. `sfkZeitAm` gibt vor dem 1. März 2017
`none`; die übrigen Funktionen prüfen kein Datum.

## Befunde

* **Eine Gemeinde muss der Sicherheitsfachkraft-Zeit einen Mindestanteil geben**: Mit 30 mittel eingestuften Bediensteten sind bei
  voller Beschäftigung mindestens 1 080 Minuten (18 Stunden) im Jahr zu beschäftigen; 1 079 Minuten genügen nicht
  (`frage_gemeinde_mindestens_18_stunden`). Die Grenzen für Weiterbildung (15 %) und Untersuchungen (20 %) sind Höchstwerte.
* **Je Kopf braucht die Sicherheitsfachkraft bei jeder Stufe mehr Zeit als die Arbeitsmedizin** (`sfk_mehr_als_am`). Das folgt aus
  den Zahlen des Gesetzes; das Gesetz begründet es nicht.
* **Für das Land setzt dieses Gesetz keine Stundenzahl** (`geltung`, Fall `.land`): Das ist ein Befund über den Geltungsbereich,
  keine Aussage über die Zeit des Landes.

## Nicht modelliert

* § 40 Abs 2 letzter Satz und Abs 6 Satz 2 (Rest von 25 % mit sonstigen Fachleuten): die Pflicht, den Rest zu füllen, ist eine
  Auswahl nach § 41 Abs 4 und 5, keine Zahl.
* § 40 Abs 3 (kopfzahl nach Teilzeit) und Abs 7 (dasselbe für die Arbeitsmedizin): Eingabe, keine Rechnung.
* § 40 Abs 6 Satz 1 und Abs 7 (Arbeitsmedizin, Mindestzeit von 75 %): nicht gerechnet. Die Stundensätze (Abs 8) und die Grenze
  von 20 % (Abs 9 Z 6) sind als `amMinutenProKopf` und `untersuchungHoechstFestgestellt` gebaut.
* § 40 Abs 9 Satz 1 und Z 1 bis 5, 7 und 8 (Anrechnungskatalog der Arbeitsmedizin): nicht gerechnet.
* § 40 Abs 5 Z 1 verweist auf § 41 Abs 4 und 5 Z 1; der Verweis ist nicht gerechnet, `beratungDienstgeber` ist daher ohne Einschränkung anrechenbar.
* § 41 (Aufgaben, Information und Beiziehung) und § 39 (Bestellung): Gliederung gelesen, keine Zahl in der Hauptsache; nicht modelliert.
* § 45 Abs 3 (Bedienstetenschutzkommission, Bestellung auf sechs Jahre): keine Frist, an der eine Handlung hängt.
-/

namespace AustrianLawLean.OoeBSG.Praeventionszeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Gefährdungspotential einer Dienststelle (§ 40 Abs 3). Das Gesetz definiert es nicht: die Einstufung ist eine Eingabe.

@nicht-modelliert p40/abs3: Kopfzahl nach Teilzeit (Abs 3 letzter Satz) und Einstufung des Potentials sind Eingaben, keine Rechnung des Modells -/
inductive Potential where
  | hoch
  | mittel
  | gering
  deriving DecidableEq, Repr

/-- Dienstgeber (§ 40 Abs 1). -/
inductive Dienstgeber where
  | land
  | gemeindeOderVerband
  deriving DecidableEq, Repr

/-- Ergebnis der Anwendbarkeit von § 40. Für das Land gibt dieses Gesetz keine Stundenzahl, daher `nichtGeregelt`. -/
inductive Geltung where
  | gilt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 40 Abs 1: nur für Gemeinden und Gemeindeverbände.

@key p40/abs1 -/
def geltung : Dienstgeber → Geltung
  | .land => .nichtGeregelt
  | .gemeindeOderVerband => .gilt

/-- § 40 Abs 4: Präventionszeit der Sicherheitsfachkräfte je Bediensteter oder Bediensteten und Kalenderjahr, in Minuten
(1,3 / 0,8 / 0,4 Stunden).

@key p40/abs4 -/
def sfkMinutenProKopf : Potential → Nat
  | .hoch => 78
  | .mittel => 48
  | .gering => 24

/-- § 40 Abs 8: Präventionszeit der Arbeitsmedizin je Bediensteter oder Bediensteten und Kalenderjahr, in Minuten
(1,0 / 0,6 / 0,3 Stunden).

@key p40/abs8

@nicht-modelliert p40/abs6, p40/abs7: Mindestens 75 % für die Arbeitsmedizin und die Kopfzahl nach Teilzeit (wie Abs 2 und 3); nicht gerechnet, die Ungleichung ist dieselbe wie bei `sfkMindestFestgestellt`
@nicht-modelliert p40/abs9/satz1: Einleitung der Liste für die Arbeitsmedizin; gerechnet ist nur die Grenze in Z 6
@nicht-modelliert p40/abs9/z1: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z2: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z3: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z4: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z5: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z7: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet
@nicht-modelliert p40/abs9/z8: anrechenbare Tätigkeit der Arbeitsmedizin, als Liste nicht abgebildet -/
def amMinutenProKopf : Potential → Nat
  | .hoch => 60
  | .mittel => 36
  | .gering => 18

/-- Beginn der gerechneten Fassung (§ 59 Abs 1): 1. März 2017. -/
def fassungBeginn : Datum := ⟨2017, 3, 1⟩

/-- Jährliche Sicherheitsfachkraft-Zeit in Minuten bei `kopfzahl` Bediensteten (§ 40 Abs 4). -/
def sfkZeit (kopfzahl : Nat) (p : Potential) : Nat := kopfzahl * sfkMinutenProKopf p

/-- Sicherheitsfachkraft-Zeit am `stichtag`: vor dem Beginn der Fassung gibt es keine Antwort dieses Moduls (`none`). -/
def sfkZeitAm (stichtag : Datum) (kopfzahl : Nat) (p : Potential) : Option Nat :=
  if Datum.lt stichtag fassungBeginn then none else some (sfkZeit kopfzahl p)

/-- Jährliche Arbeitsmedizin-Zeit in Minuten bei `kopfzahl` Bediensteten (§ 40 Abs 8). -/
def amZeit (kopfzahl : Nat) (p : Potential) : Nat := kopfzahl * amMinutenProKopf p

/-- § 40 Abs 2: die Sicherheitsfachkräfte sind mindestens im Ausmaß von 75 % der Präventionszeit `soll` zu beschäftigen;
`ist` sind die nach Abs 5 anrechenbaren Minuten (nur Tätigkeiten des Katalogs, Weiterbildung höchstens 15 %), nicht alle
Minuten der Beschäftigung. Ohne Rundung: `3 * soll ≤ 4 * ist`.

@key p40/abs2 -/
def sfkMindestFestgestellt (ist soll : Nat) : Bool := 3 * soll ≤ 4 * ist

/-- § 40 Abs 5 Z 6: die Weiterbildung bis zum Höchstausmaß von 15 % der Präventionszeit `soll`; nur bei eigenen
Sicherheitsfachkräften (Lesart: `soll` wie in Abs 2).

@key p40/abs5/z6 -/
def weiterbildungHoechstFestgestellt (zeit soll : Nat) : Bool := 100 * zeit ≤ 15 * soll

/-- § 40 Abs 9 Z 6: die arbeitsmedizinische Untersuchung bis zum Höchstausmaß von 20 % der Präventionszeit `soll`.

@key p40/abs9/z6 -/
def untersuchungHoechstFestgestellt (zeit soll : Nat) : Bool := 100 * zeit ≤ 20 * soll

/-- Tätigkeiten der Sicherheitsfachkraft nach § 40 Abs 5 Z 1 bis 8 (`andere` steht nicht in der Liste). -/
inductive SfkTaetigkeit where
  | beratungDienstgeber
  | beratungBeschaeftigte
  | besichtigung
  | unfallursachen
  | gefahrenevaluierung
  | weiterbildung
  | dokumentation
  | koordination
  | andere
  deriving DecidableEq, Repr

/-- § 40 Abs 5: nur die Zeit für die Tätigkeiten des Katalogs zählt; `andere` nie. Die Weiterbildung (Z 6) zählt nur, wenn
`eigene` gilt (eigene Sicherheitsfachkräfte).

@key p40/abs5 -/
def sfkAnrechenbar (eigene : Bool) : SfkTaetigkeit → Bool
  | .andere => false
  | .weiterbildung => eigene
  | _ => true

/-! ## Beispiele und Sätze -/

/-- Beispiel: vor dem 1. März 2017 keine Antwort, danach 480 Minuten für zehn Bedienstete mit mittlerem Potential. -/
example : sfkZeitAm ⟨2016, 12, 31⟩ 10 .mittel = none := by decide
example : sfkZeitAm ⟨2017, 3, 1⟩ 10 .mittel = some 480 := by decide

/-- Beispiel: zehn Bedienstete mit mittlerem Potential ergeben 480 Minuten (§ 40 Abs 4 Z 2). -/
example : sfkZeit 10 .mittel = 480 := by decide

/-- Beispiel: 30 Bedienstete mit mittlerem Potential: 75 % von 1 440 Minuten sind 1 080 Minuten, also 18 Stunden. -/
example : sfkMindestFestgestellt 1080 (sfkZeit 30 .mittel) = true := by decide

/-- Grenze: 1 080 Minuten genügen, 1 079 nicht (bei Soll 1 440). -/
example : sfkMindestFestgestellt 1080 1440 = true := by decide
example : sfkMindestFestgestellt 1079 1440 = false := by decide

/-- Grenze der Weiterbildung: bei Soll 480 sind 72 Minuten erlaubt, 73 nicht. -/
example : weiterbildungHoechstFestgestellt 72 480 = true := by decide
example : weiterbildungHoechstFestgestellt 73 480 = false := by decide

/-- Grenze der Untersuchungen: bei Soll 480 sind 96 Minuten erlaubt, 97 nicht. -/
example : untersuchungHoechstFestgestellt 96 480 = true := by decide
example : untersuchungHoechstFestgestellt 97 480 = false := by decide

/-- Beispiel: das Land hat keine Regelung in diesem Gesetz. -/
example : geltung .land = .nichtGeregelt := rfl

/-- Beispiel: eine Gemeinde hat die Regelung. -/
example : geltung .gemeindeOderVerband = .gilt := rfl

/-- Beispiel: Tätigkeiten außerhalb des Katalogs zählen nicht; die Weiterbildung zählt nur bei eigenen Kräften. -/
example : sfkAnrechenbar true .andere = false := rfl
example : sfkAnrechenbar true .besichtigung = true := rfl
example : sfkAnrechenbar false .weiterbildung = false := rfl
example : sfkAnrechenbar true .weiterbildung = true := rfl

/-- Für jedes Gefährdungspotential braucht die Sicherheitsfachkraft mehr Zeit je Kopf als die Arbeitsmedizin
(§ 40 Abs 4 gegen Abs 8). Das ist ein Satz über die Zahlen des Gesetzes, nicht über die Praxis. -/
theorem sfk_mehr_als_am (p : Potential) : amMinutenProKopf p < sfkMinutenProKopf p := by
  cases p <;> decide

/-- Ausgewiesen (entfaltet nur die Definition von `geltung`): jeder Gemeinde- oder Verbandsdienstgeber fällt unter § 40. -/
theorem geltung_gemeinde_gilt (d : Dienstgeber) (h : d = .gemeindeOderVerband) : geltung d = .gilt := by
  subst h; rfl

end AustrianLawLean.OoeBSG.Praeventionszeit
