import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Gemeindesanitätsdienstgesetz, Durchführungsverordnung: Grabtiefe, Ruhefrist, Gruft, Urne, Sarg, Exhumierung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Tirol, Gemeindesanitätsdienstgesetz, Durchführungsverordnung, Gesetzesnummer 10000014, in Kraft seit 1. Jänner 1953
(§ 7); die Bestimmungen stehen im RIS ohne spätere Fassung. Dokumentnummern: § 1 `LTI40014000`, § 2 `LTI40014001`, § 3 `LTI40014002`,
§ 4 `LTI40014003`, § 5 `LTI40014004`, § 6 `LTI40014005`, § 7 `LTI40014006`, Anlage 1 (Vordruck, nicht modelliert).

**Offen: Rechtsgrundlage.** Die Präambel beruft sich auf ‚§§ 34, 45 Abs. 3 und 46 Abs. 2 des Gesetzes vom 8. Oktober 1952‘ (LGBl. Nr. 33). Die heute geltende
Fassung des Gesetzes (Gesetzesnummer 20000193, in Kraft seit 1. Jänner 1953 nach § 52) regelt dieselben Gegenstände (Ruhefrist § 33 Abs 5, Beisetzung, Exhumierung)
mit anderer Nummerierung; die Anlage 1 nennt „§ 42 Abs. 2“, „§ 43“ und „§ 45“ GSDG. Ob die Verordnung unter der heutigen Nummerierung unverändert gilt,
hat das Modell nicht geprüft. Die Funktionen unten rechnen mit dem Wortlaut der Verordnung, nicht mit der Zuordnung zur heutigen Fassung.

Fassung: Durchführungsverordnung zum Gemeindesanitätsdienstgesetz (Tirol), Gesetzesnummer `10000014`, in Kraft am Stichtag 2. Januar 2027: § 1 (`LTI40014000`), § 2 (`LTI40014001`), § 3 (`LTI40014002`), § 4 (`LTI40014003`), § 5 (`LTI40014004`), § 6 (`LTI40014005`), § 7 (`LTI40014006`).

Zitate (wörtlich; Quelle: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 1 Abs 1** (`LTI40014000`): „Die Tiefe der Gräber hat bis zur Grabsohle mindestens 1,80 m, der Abstand der einzelnen Grabstellen voneinander mindestens 0,30 m zu betragen.“
* **§ 2 Abs 1** (`LTI40014001`): „Die Ruhefrist bis zur Wiederbelegung beträgt mindestens zehn Jahre. Vor Ablauf dieser Zeit kann eine neuerliche Belegung eines Grabes nur erfolgen, wenn der früher beigesetzte Sarg mindestens in einer Tiefe von 2,20 m eingestellt worden war.“
* **§ 2 Abs 2** (`LTI40014001`): „Gruftnischen dürfen, wenn die Leiche in einem Metallsarg beigesetzt wurde, nicht vor Ablauf von 50 Jahren eröffnet bzw. nachbelegt werden. Bei Verwendung eines Holzsarges verringert sich dieser Zeitraum auf 25 Jahre.“
* **§ 3** (`LTI40014002`): „Aschenreste sind in verschlossenen Behältnissen beizusetzen; dies kann sowohl in Erdgräbern in einer Tiefe von mindestens 50 cm als auch in eigenen Urnenstätten erfolgen.“
* **§ 4 Abs 1 lit a** (`LTI40014003`): „… kann, wenn keine sanitären Bedenken obliegen, ein einwandfrei hergestellter und innen gut ausgepichter verschraubter Holzsarg als entsprechend angesehen werden.“
* **§ 4 Abs 1 lit b** (`LTI40014003`): „… hat mindestens ein Holzsarg mit Blechauskleidung, die luftdicht zu verlöten ist, Verwendung zu finden.“
* **§ 6 Abs 1** (`LTI40014005`): „Jede Ausgrabung (Exhumierung) bedarf einer Genehmigung der Bezirksverwaltungsbehörde. Exhumierungen dürfen nur von konzessionierten Leichenbestattern durchgeführt werden.“
* **§ 6 Abs 4** (`LTI40014005`): „… gilt nicht für Ausgrabungen, die in Ausübung der Straf- oder Zivilgerichtsbarkeit vom Gericht angeordnet werden.“

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 1953 (§ 7). Für jeden Tag davor gibt es keine Antwort (die Funktionen prüfen das nicht; der Aufrufer gibt nur
Beisetzungen ab diesem Tag ein).

## Rechtsprechung

Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh): keine Entscheidung gefunden. Das Modell stützt sich auf keine Entscheidung.

## Annahmen

* **Ablauf der Frist am Jahrestag (Lesart):** Die Ruhefrist „mindestens zehn Jahre“ und die Gruftfrist „50 Jahre“ (25 Jahre) sind mit dem Ablauf des Jahrestags der
  Beisetzung abgelaufen (§ 902 ABGB sinngemäß, Lesart: erst der Tag danach); gerechnet wird mit `Datum.plusJahre`. Fällt der Jahrestag auf einen 29. Februar, der im Zieljahr fehlt, gilt der letzte Tag
  des Monats (Lesart der Monatsrechnung).
* **Kein Feiertags- oder Werktagsschutz:** Die Verordnung verschiebt keine Frist. Ob ein Feiertag das Ende verschiebt, sagt sie nicht.
* **Sargtiefe und Grabtiefe als Messwert:** Die Funktionen nehmen Zentimeter als Eingabe; Messung und Einhaltung kontrolliert das Modell nicht.
* **Wiederbelegung vor Ablauf (Lesart):** Der Satz „kann … nur erfolgen, wenn“ nennt eine notwendige Bedingung. Ist sie erfüllt, bleibt die Antwort offen:
  Das Gesetz selbst verlangt bei Erdgräbern mindestens zehn Jahre Ruhefrist, nennt keine Ausnahme für tief eingestellte Särge (§ 33 Abs 5
  GSDG, Gesetzesnummer 20000193, Modul `TirGSDG.Bestattung`) und bestraft den Verstoß (§ 50 Abs 1 lit g GSDG). Ob die Ausnahme der
  Verordnung daneben besteht, entscheidet das Modell nicht; auch Friedhofsordnung und Einzelfall bleiben offen. Ist sie nicht erfüllt, verlangt der Text vorher die Exhumierung und das Tieferlegen.

## Befunde

* **Der Grabtiefe gilt der Mindestwert von 1,80 m (`grabtiefeGenuegt`):** Bei 1,79 m ist die Grabtiefe nicht ausreichend, bei 1,80 m genügt sie.
  Der Abstand zwischen Grabstellen muss mindestens 0,30 m betragen (`abstandGenuegt`).
* **Wiederbelegung vor Ablauf braucht einen tiefen Sarg, sonst Exhumierung (`wiederbelegung`):** Drei Fälle stehen nebeneinander: die Ruhefrist ist
  abgelaufen; vor Ablauf ist der frühere Sarg auf 2,20 m eingestellt (dann nach der Verordnung nicht ausgeschlossen, das Gesetz nennt
  diese Ausnahme nicht); sonst ist vorher zu exhumieren und tiefer zu legen.
* **Gruftfrist hängt vom Sarg ab (`gruftFristAbgelaufen`):** Metallsarg 50 Jahre, Holzsarg 25 Jahre.
* **Urne nur verschlossen und in Erdgrab mit 50 cm oder in Urnenstätte (`aschenBeisetzungNachParagraph3`):** Das Verschließen ist Pflicht, der Ort hat
  zwei Möglichkeiten. Weitere Voraussetzungen des Gesetzes (Gesetzesnummer 20000193) sind nicht geprüft.
* **Sarg nach Transportdauer (`sargRegel`):** Nur für bewilligungspflichtige Überführungen: Unter 24 Stunden mit einem Leichenwagen und ohne sanitäre Bedenken kann ein verschraubter Holzsarg
  genügen (Befugnis, nicht Pflicht). In allen anderen Fällen ist ein Holzsarg mit verlöteter Blechauskleidung Pflicht.
* **Exhumierung braucht Bewilligung und Konzession (`exhumierungNichtausgeschlossen`):** Ohne Bewilligung geht es nur bei gerichtlicher Anordnung;
  die Konzession des Leichenbestatters braucht es immer. Erfüllt ist das nicht, was die Exhumierung erlaubt, sondern nur, was sie nicht ausschließt.

## Nicht modelliert

* **§ 1 Abs 2 (Grüfte, Überbauung, Tiefe „nicht bedeutend größer“):** Wertung (bedeutend); die Genehmigung des Friedhofeigentümers ist eine Eingabe.
  Die Gruftdecke von 0,50 m unter der Erdhöhe steht im Modell als `gruftdeckeGenuegt`.
* **§ 2 Abs 2 zweiter Satz (Zeitraum bei anderen Sargarten):** nur Metall und Holz sind im Text genannt.
* **§ 4 Abs 2 (weitere Vorsichtsmaßregeln der Bezirksverwaltungsbehörde), Abs 3 (amtsärztliche Überwachung, Leichenpass):** Ermessen und Verfahren.
* **§ 5 (Anatomisches Institut Innsbruck, Transport und Kosten):** Regelung für eine bestimmte Einrichtung; `sargRegel` antwortet dafür nicht.
* **§ 4 Abs 1 lit b Satz 2 (etwa 5 cm säureverzehrender Stoff am Sargboden):** nicht gerechnet.
* **§ 6 Abs 2 (Anwesenheit des Amtsarztes, Tageszeit):** Der Satz „nur bei kühler Temperatur und während der warmen Jahreszeit ausschließlich nur in den Morgenstunden“ lässt zwei Lesarten zu; offen, nicht modelliert.
* **§ 6 Abs 3 (Sprengelarzt statt Amtsarzt bei Tieferlegung im eigenen Grab):** Ermessen der Behörde.
* **Anlage 1 (Leichenpass, Vordruck):** Vordruck mit Ausfüllfeldern, nicht modelliert.

-- Modultabelle: §§ 1 bis 4, 6 Durchführungsverordnung zum Gemeindesanitätsdienstgesetz (Tirol) | `grabtiefeGenuegt`, `wiederbelegung`, `sargRegel`, `exhumierungNichtausgeschlossen`

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirGSDGDV.Durchfuehrung

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn nach § 7: 1. Jänner 1953. -/
def geltungsbeginn : Datum := { jahr := 1953, monat := 1, tag := 1 }

/-- Mindesttiefe des Grabes bis zur Grabsohle (§ 1 Abs 1), in Zentimetern. @key 10000014/p1/abs1 -/
def grabtiefeGenuegt (cm : Nat) : Bool := decide (180 ≤ cm)

/-- Mindestabstand der Grabstellen (§ 1 Abs 1), in Zentimetern. @key 10000014/p1/abs1 -/
def abstandGenuegt (cm : Nat) : Bool := decide (30 ≤ cm)

/-- Gruftdecke mindestens 0,50 m unter der Erdhöhe (§ 1 Abs 2 Satz 2), in Zentimetern. @key 10000014/p1/abs2 -/
def gruftdeckeGenuegt (cm : Nat) : Bool := decide (50 ≤ cm)

/-- Der Ausgang der Wiederbelegung (§ 2 Abs 1). -/
inductive Wiederbelegung where
  | ruhefristAbgelaufen
  | sargTiefNichtAusgeschlossen
  | nurMitExhumierung
  deriving DecidableEq, Repr

/-- Wiederbelegung eines Grabes am Tag `heute` (§ 2 Abs 1). Die Ruhefrist läuft zehn Jahre ab der Beisetzung (`plusJahre`). Vor ihrem Ende
    ist eine Wiederbelegung nach der Verordnung nur möglich, wenn der frühere Sarg mindestens in 2,20 m eingestellt war; sonst ist vorher
    zu exhumieren. § 33 Abs 5 GSDG nennt diese Ausnahme nicht (siehe Annahmen).
    @key 10000014/p2/abs1 -/
def wiederbelegung (beisetzung heute : Datum) (sargTiefeCm : Nat) : Wiederbelegung :=
  if (beisetzung.plusJahre 10).lt heute then .ruhefristAbgelaufen
  else if decide (220 ≤ sargTiefeCm) then .sargTiefNichtAusgeschlossen
  else .nurMitExhumierung

/-- Sargart für die Gruft (§ 2 Abs 2). -/
inductive Sargmaterial where
  | metall
  | holz
  deriving DecidableEq, Repr

/-- Frist der Gruftnische in Jahren (§ 2 Abs 2): 50 bei Metallsarg, 25 bei Holzsarg. @key 10000014/p2/abs2 -/
def gruftFrist : Sargmaterial → Nat
  | .metall => 50
  | .holz => 25

/-- Ist die Frist, vor deren Ablauf die Gruftnische nicht eröffnet oder nachbelegt werden darf (§ 2 Abs 2), am Tag `heute` abgelaufen? Weitere Voraussetzungen
    sind nicht geprüft. Ja vom Tag nach dem Jahrestag an (die Frist endet mit dem Ablauf des Jahrestags). @key 10000014/p2/abs2 -/
def gruftFristAbgelaufen (beisetzung heute : Datum) (material : Sargmaterial) : Bool :=
  (beisetzung.plusJahre (gruftFrist material)).lt heute

/-- Aschenreste (§ 3): in verschlossenen Behältnissen, in einem Erdgrab von mindestens 50 cm oder in einer eigenen Urnenstätte.
    @key 10000014/p3 -/
def aschenBeisetzungNachParagraph3 (verschlossen urnenstaette : Bool) (erdgrabCm : Nat) : Bool :=
  verschlossen && (urnenstaette || decide (50 ≤ erdgrabCm))

/-- Sargart nach § 4 Abs 1. -/
inductive Sargart where
  | holzOhneBlechKannGenuegen
  | holzMitBlechPflicht
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- Sarg bei Überführung (§ 4 Abs 1): Die Regel gilt bei der Erteilung der Bewilligung, also nur für bewilligungspflichtige Überführungen
    (`bewilligungspflichtig`); sonst und für Leichen für das Anatomische Institut (§ 5, `fuerAnatomie`) ist das Ergebnis `hierNichtGeregelt`. Sonst: unter 24 Stunden mit einem Leichenwagen und ohne sanitäre Bedenken kann ein verschraubter Holzsarg genügen
    (Befugnis, § 4 Abs 1 lit a); in allen anderen Fällen ist ein Holzsarg mit verlöteter Blechauskleidung Pflicht (lit b).
    `stunden` ist die Transportdauer. @key 10000014/p4/abs1
    @nicht-modelliert 10000014/p4/abs2: weitere Vorsichtsmaßregeln der Bezirksverwaltungsbehörde, Ermessen
    @nicht-modelliert 10000014/p4/abs3: amtsärztliche Überwachung und Leichenpass, Verfahren
-/
def sargRegel (bewilligungspflichtig fuerAnatomie : Bool) (stunden : Nat) (leichenwagen sanitaerUnbedenklich : Bool) : Sargart :=
  if !bewilligungspflichtig || fuerAnatomie then .hierNichtGeregelt
  else if decide (stunden < 24) && leichenwagen && sanitaerUnbedenklich then .holzOhneBlechKannGenuegen
  else .holzMitBlechPflicht

/-- Die Exhumierung ist nicht ausgeschlossen (§ 6 Abs 1 und 4): entweder die Bewilligung der Bezirksverwaltungsbehörde oder eine gerichtliche
    Anordnung, und in jedem Fall ein konzessionierter Leichenbestatter (§ 6 Abs 1 Satz 2). Keine Antwort „erlaubt“, nur „nicht ausgeschlossen“.
    @key 10000014/p6/abs1
    @key 10000014/p6/abs4
    @nicht-modelliert 10000014/p6/abs2: Anwesenheit des Amtsarztes und Tageszeit, Wortlaut zweideutig (offen)
    @nicht-modelliert 10000014/p6/abs3: Sprengelarzt statt Amtsarzt bei Tieferlegung im eigenen Grab, Ermessen
-/
def exhumierungNichtausgeschlossen (bewilligt gerichtlichAngeordnet konzessioniert : Bool) : Bool :=
  (bewilligt || gerichtlichAngeordnet) && konzessioniert

/-! ## Beispiele und Sätze -/

example : grabtiefeGenuegt 180 = true := by decide
example : grabtiefeGenuegt 179 = false := by decide
example : abstandGenuegt 30 = true ∧ abstandGenuegt 29 = false := by decide

example : wiederbelegung ⟨2010, 3, 15⟩ ⟨2020, 3, 14⟩ 100 = .nurMitExhumierung := by decide
example : wiederbelegung ⟨2010, 3, 15⟩ ⟨2020, 3, 14⟩ 220 = .sargTiefNichtAusgeschlossen := by decide
example : wiederbelegung ⟨2010, 3, 15⟩ ⟨2020, 3, 15⟩ 100 = .nurMitExhumierung := by decide
example : wiederbelegung ⟨2010, 3, 15⟩ ⟨2020, 3, 16⟩ 100 = .ruhefristAbgelaufen := by decide

example : gruftFrist .metall = 50 ∧ gruftFrist .holz = 25 := by decide
example : gruftFristAbgelaufen ⟨1990, 6, 1⟩ ⟨2039, 5, 31⟩ .metall = false := by decide
example : gruftFristAbgelaufen ⟨1990, 6, 1⟩ ⟨2040, 6, 1⟩ .metall = false := by decide
example : gruftFristAbgelaufen ⟨1990, 6, 1⟩ ⟨2040, 6, 2⟩ .metall = true := by decide
example : gruftFristAbgelaufen ⟨2000, 6, 1⟩ ⟨2025, 6, 2⟩ .holz = true := by decide

example : aschenBeisetzungNachParagraph3 true false 50 = true := by decide
example : aschenBeisetzungNachParagraph3 true false 49 = false := by decide
example : aschenBeisetzungNachParagraph3 true true 0 = true := by decide
example : aschenBeisetzungNachParagraph3 false true 100 = false := by decide

example : sargRegel true false 23 true true = .holzOhneBlechKannGenuegen := by decide
example : sargRegel true false 24 true true = .holzMitBlechPflicht := by decide
example : sargRegel true false 10 false true = .holzMitBlechPflicht := by decide
example : sargRegel false false 30 true true = .hierNichtGeregelt := by decide
example : sargRegel true true 30 true true = .hierNichtGeregelt := by decide

example : exhumierungNichtausgeschlossen true false true = true := by decide
example : exhumierungNichtausgeschlossen false true true = true := by decide
example : exhumierungNichtausgeschlossen false false true = false := by decide
example : exhumierungNichtausgeschlossen true true false = false := by decide

end AustrianLawLean.TirGSDGDV.Durchfuehrung
