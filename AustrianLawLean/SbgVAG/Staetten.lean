import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgVAG.Anmeldung

/-!
# Salzburger Veranstaltungsgesetz 2026: Veranstaltungsstätten, Genehmigung und Obliegenheiten (§§ 17 bis 19, 33)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, gelesen am 25. Dezember 2026: § 17 (`LSB40030561`), § 18
(`LSB40030562`), § 19 (`LSB40030563`), § 33 (`LSB40030577`). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 17 Abs 2 lit c: Keiner Genehmigung bedürfen „Spielapparate, wenn nicht mehr als drei Spielapparate in räumlichem
Zusammenhang aufgestellt werden oder die Aufstellung im Rahmen von Veranstaltungen im Umherziehen in der dort üblichen Weise
erfolgt“.

§ 17 Abs 4: zuständig ist „wenn es sich um eine Veranstaltungsstätte handelt, die nur für Kleinveranstaltungen (§ 3 Abs 2)
bestimmt sind, der Bürgermeister bzw die Bürgermeisterin im eigenen Wirkungsbereich der Gemeinde; nicht darunter fallen
betriebstechnische Einrichtungen für Veranstaltungen im Umherziehen“.

§ 18 Abs 2: „Großkinos sind Kinos mit einem Fassungsvermögen von mehr als 500, in der Stadt Salzburg mehr als 1.000 Besuchern
bzw Besucherinnen, auch wenn sich die Besucherplätze auf mehrere Kinosäle verteilen.“

§ 18 Abs 3: „Spielhallen dürfen im Umkreis von 500 m von Schulen, Schülerheimen, Horten sowie von anderen Jugendeinrichtungen
(Jugendzentren und -heimen), die vornehmlich von Kindern oder Jugendlichen (§ 22 Abs 1 Z 1 und 2 Salzburger Jugendgesetz)
besucht werden, nicht eingerichtet oder betrieben werden. Spielhallen sind Räume oder Raumgruppen, in denen mehr als drei
Spielapparate aufgestellt oder angebracht sind, die durch Geldeinwurf in Betrieb zu setzen sind und die hiedurch einen
wenigstens teilweise automatischen Spielablauf bewirken.“

§ 18 Abs 4: „Sportstadien mit einem Fassungsvermögen von mehr als 10.000 Besuchern bzw Besucherinnen haben zur abgesonderten
Unterbringung rivalisierender Anhängergruppen geeignete Zuschauersektoren mit gesonderten Zu- und Abgängen aufzuweisen. Ab einem
Fassungsvermögen von 3.000 Besuchern bzw Besucherinnen sind Sportstätten mit einer ausreichenden Lautsprecheranlage
auszustatten.“

§ 18 Abs 5: „Für körperbehinderte Personen haben bei einem Fassungsvermögen bis 500 Personen wenigstens ein, bei einem
Fassungsvermögen über 500 Personen wenigstens zwei Stellplätze für Rollstühle vorhanden zu sein.“

§ 19 Abs 2: „Betriebstechnische Einrichtungen, die geeignet sind, Gefahren für das Leben und die Gesundheit von Menschen zu
verursachen, sind von der verfügungsberechtigten Person alle drei Jahre wiederkehrend von einem geeigneten Sachverständigen
auf ihre Sicherheit und die Einhaltung des Genehmigungsbescheides überprüfen zu lassen.“

§ 33 Abs 3 (Satz 1): „Die im Zeitpunkt des Inkrafttretens dieses Gesetzes bestehenden und der Abhaltung von Veranstaltungen
dienenden genehmigungspflichtigen Veranstaltungsstätten gelten, wenn sie den im § 18 Abs 1 vorgeschriebenen Bestimmungen
entsprechen, als im Sinn dieses Gesetzes genehmigt.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Mai 2026 (§ 33 Abs 1). Die Funktionen mit einem Tag als Eingabe geben für Tage davor `none`
(`spielhalle` und `giltAlsGenehmigt` haben keinen Tag und setzen die Geltung voraus). Bestehende Stätten gelten unter der
Bedingung des § 33 Abs 3 als genehmigt (`giltAlsGenehmigt`).

## Rechtsprechung

Am 25. Dezember 2026 im RIS gesucht (VwGH, LVwG, VfGH; ‚Salzburger Veranstaltungsgesetz Veranstaltungsstätte‘): keine Rechtssätze.

## Annahmen und Lesarten

1. **Ausnahmen (§ 17 Abs 2):** Ob über den Rahmen des gewöhnlichen Betriebs hinausgehende Vorkehrungen nötig sind und ob von
   Anlagen im Freien Gefahren ausgehen können, sind Wertungen.
2. **Zuständigkeit (§ 17 Abs 4):** Liegt eine Stätte nur für Kleinveranstaltungen zugleich auf dem Gebiet mehrerer Gemeinden, trifft
   sowohl lit a als auch lit b zu; der Text nennt keinen Vorrang: `offen`. Liegt sie in mehreren Bezirken, liegt sie auch auf dem
   Gebiet mehrerer Gemeinden; lit c gilt als die engere Regel (**Lesart**).
3. **500 m (§ 18 Abs 3):** „im Umkreis von 500 m“ sagt nicht, ob genau 500 m dazugehören: `offen`. Die Messweise (Luftlinie,
   Messpunkte) ist nicht modelliert.
4. **Ausnahmen nebeneinander:** `Art` nennt die lit des § 17 Abs 2, die geprüft wird. Treffen mehrere zu (etwa Spielapparate
   in einem Gastgewerbebetrieb), genügt eine, um von der Genehmigung frei zu sein; der Aufrufer prüft jede.
5. **Anmeldefreie Veranstaltungen (§ 19 Abs 1):** Der Text verlangt den Bewilligungsbescheid „bzw“ die Anmeldebescheinigung.
   Bei Veranstaltungen, die nach § 13 Abs 2 oder 3 nicht anzumelden sind, gibt es keine Bescheinigung; ob die Zulassung dann
   verboten ist, sagt der Text nicht: `offen`.
6. **Jugendeinrichtungen (§ 18 Abs 3):** ‚vornehmlich von Kindern oder Jugendlichen besucht‘ wird nur auf die anderen
   Jugendeinrichtungen bezogen, nicht auf Schulen (**Lesart**). Für § 17 Abs 2 lit b ist vorausgesetzt, dass die Betriebsstätte
   nach Bauweise und Ausstattung Veranstaltungen ermöglicht.
   **§ 17 Abs 3:** Der Relativsatz über die betriebstechnischen Einrichtungen für das Umherziehen steht nach der Genehmigung des
   anderen Bundeslandes; ob er auch die der Salzburger Bezirksverwaltungsbehörde einschränkt, ist offen.
7. **Prüffrist (§ 19 Abs 2):** Drei Jahre ab der letzten Prüfung (**Lesart**); ob das Ende auf einen freien Tag verschoben wird,
   sagt der Text nicht: Am Ende hängt eine Handlung, daher nennt die Funktion beide Tage (rechnerisch und verschoben) und
   entscheidet nicht.

## Befunde

* Sportstätten ab 3.000 Besuchern brauchen Lautsprecher, Sektoren erst Stadien über 10.000: Die Grenze für die Lautsprecher ist
  einschließlich, die für die Sektoren ausschließlich.

## Nicht modelliert

* § 18 Abs 2 Satz 1 (Verkehrsgutachten bei Großkinos).
* § 17 Abs 5 bis 8 (Antrag, Vidierung als Ansuchen, Stellungnahme der Landespolizeidirektion, Wechsel der verfügungsberechtigten
  Person); § 18 Abs 5 Satz 1 (Verordnung) und Abs 6 Satz 2 (Verkehrsbedienung bei Großkinos) und Satz 3 (Ausnahmen von der Verordnung).
* § 19 Abs 2 letzter Satz (Vorlage des Prüfberichts), § 20 (Anwesenheit, Vorweisen), § 21 (Feuerpolizei).
* § 33 Abs 3 Satz 2 (nachträgliche Maßnahmen), Abs 4 (Weitergeltung der Veranstaltungsstätten-Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 19 und 33 Salzburger Veranstaltungsgesetz 2026 | `spielapparate_grenze`, `sbgvag_zustaendig_faelle`, `rollstuhlplaetze_mono`

namespace AustrianLawLean.SbgVAG.Staetten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.SbgVAG.Anmeldung (geltungsbeginn)

/-- Die Fälle des § 17 Abs 2. -/
inductive Art where
  /-- lit a: Räume eines Gastgewerbebetriebs. -/
  | gastgewerbe
  /-- lit b: sonstige Betriebsstätte oder Anstalt des öffentlichen Rechts. -/
  | betriebsstaette
  /-- lit c: Spielapparate. -/
  | spielapparate (anzahl : Nat) (imUmherziehenUeblich : Bool)
  /-- lit d: Stätte im Freien ohne gefährliche Anlagen (die Wertung sagt, ob solche vorhanden sind). -/
  | freiluft
  /-- Jede andere Örtlichkeit (§ 17 Abs 1). -/
  | sonstige
  deriving Repr

/-- § 17 Abs 1 und 2: Braucht die Stätte eine Genehmigung? `mehrAufwand` (lit a, b): Vorkehrungen über den Rahmen des gewöhnlichen
Betriebs hinaus; `gefaehrdend` (lit d): besondere Anlagen oder betriebstechnische Einrichtungen, die Gefahren für Leben und
Gesundheit oder eine Gefährdung oder Beeinträchtigung der Umgebung (Lärm, Staub, Abgase, Abfälle, Abwässer) verursachen
können. Treffen mehrere lit zu, genügt eine Ausnahme (Annahme 4). -/
def genehmigungspflichtig (tag : Datum) (a : Art) (mehrAufwand gefaehrdend : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (match a with
      | .gastgewerbe | .betriebsstaette => mehrAufwand
      | .spielapparate n umher => Wertung.ofBool (!(decide (n ≤ 3) || umher))
      | .freiluft => gefaehrdend
      | .sonstige => .ja)
  else none

/-- Die Behörde nach § 17 Abs 4. -/
inductive Behoerde where
  | buergermeister
  | bezirkshauptmannschaft
  | bezirksbehoerdeMitUeberwiegendemTeil
  | oertlicheBezirksbehoerde
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 4: `nurKlein` (nur für Kleinveranstaltungen bestimmt), `umherzieherTechnik` (betriebstechnische Einrichtungen für
Veranstaltungen im Umherziehen; von lit a ausgenommen). Liegt die Stätte in mehreren Bezirken, liegt sie auch auf dem Gebiet
mehrerer Gemeinden; `mehrereBezirke` ohne `mehrereGemeinden` ist eine unmögliche Eingabe (`none`). -/
def zustaendig (tag : Datum) (nurKlein umherzieherTechnik mehrereGemeinden mehrereBezirke : Bool) : Option Behoerde :=
  if Datum.le geltungsbeginn tag && !(mehrereBezirke && !mehrereGemeinden) then
    some (
      if nurKlein && !umherzieherTechnik then
        if mehrereGemeinden || mehrereBezirke then .offen else .buergermeister
      else if mehrereBezirke then .bezirksbehoerdeMitUeberwiegendemTeil
      else if mehrereGemeinden then .bezirkshauptmannschaft
      else .oertlicheBezirksbehoerde)
  else none

/-- § 17 Abs 3 Satz 1: Liegt eine genehmigte Stätte vor, sei es mit eigener Genehmigung (§ 17 Abs 4) oder durch Ersatz?
`eigene` umfasst auch die Fiktion für bestehende Stätten (§ 33 Abs 3, `giltAlsGenehmigt`).
`bvbSalzburg`: Genehmigung einer Salzburger Bezirksverwaltungsbehörde nach diesen Bestimmungen; `anderesLand`: die Wertung, ob
eine gleichartige Genehmigung eines anderen Bundeslandes vorliegt; `umherzieherTechnik`: für betriebstechnische Einrichtungen für
Veranstaltungen im Umherziehen erteilt. Der Ersatz reicht nur „insoweit“; das prüft der Aufrufer. -/
def genehmigungVorhanden (tag : Datum) (eigene bvbSalzburg umherzieherTechnik : Bool) (anderesLand : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (Wertung.oder (Wertung.ofBool eigene)
      (Wertung.oder
        (if bvbSalzburg then (if umherzieherTechnik then .ja else .offen) else .nein)
        (if umherzieherTechnik then anderesLand else .nein)))
  else none

/-- § 18 Abs 2 Satz 2 und 3: Großkino nach dem Fassungsvermögen. Die Plätze mehrerer Säle und, wenn die Bauten eine funktionale
Einheit in räumlichem Naheverhältnis bilden, mehrerer Bauten werden zusammengezählt. -/
def grosskino (tag : Datum) (plaetze : Nat) (stadtSalzburg : Bool) : Option Bool :=
  if Datum.le geltungsbeginn tag then
    some (decide ((if stadtSalzburg then 1000 else 500) < plaetze))
  else none

/-- § 18 Abs 2 Satz 4: Bei einem Großkino ist die Genehmigung auch zu versagen, wenn ein überdurchschnittliches Aufkommen an
motorisiertem Individualverkehr damit verbunden ist. `.nein` heißt nur: nicht nach Satz 4. -/
def grosskinoVersagen (tag : Datum) (plaetze : Nat) (stadtSalzburg : Bool) (ueberdurchschnittlicherVerkehr : Wertung) : Option Wertung :=
  (grosskino tag plaetze stadtSalzburg).map fun g => Wertung.und (Wertung.ofBool g) ueberdurchschnittlicherVerkehr

/-- § 18 Abs 3 Satz 2: Spielhalle bei mehr als drei Spielapparaten. `apparate` zählt nur Apparate, die durch Geldeinwurf in Betrieb
zu setzen sind und einen wenigstens teilweise automatischen Spielablauf bewirken. -/
def spielhalle (apparate : Nat) : Bool := decide (3 < apparate)

/-- § 18 Abs 3 Satz 1: Ist der Ort für eine Spielhalle gesperrt? `abstandMeter` ist der Abstand zur nächsten Schule, zum nächsten
Schülerheim oder Hort oder zu einer anderen Jugendeinrichtung, die vornehmlich von Kindern oder Jugendlichen besucht wird. Ob
einzelne Apparate für sich verboten sind, prüft § 22 (`AustrianLawLean.SbgVAG.Verbote`). -/
def spielhallenVerbot (tag : Datum) (apparate abstandMeter : Nat) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (if !spielhalle apparate then .nein
      else if abstandMeter < 500 then .ja else if 500 < abstandMeter then .nein else .offen)
  else none

/-- § 18 Abs 4 Satz 1 und 2: Ausstattung von Sportstätten. -/
structure Ausstattung where
  /-- Getrennte Zuschauersektoren mit eigenen Zu- und Abgängen. -/
  sektoren : Bool
  /-- Ausreichende Lautsprecheranlage. -/
  lautsprecher : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Sektoren nur für Stadien über 10.000 (Stadion ist die engere Kategorie), Lautsprecher ab 3.000 für Sportstätten. -/
def pflichtAusstattung (tag : Datum) (stadion : Bool) (fassung : Nat) : Option Ausstattung :=
  if Datum.le geltungsbeginn tag then
    some { sektoren := stadion && decide (10000 < fassung), lautsprecher := decide (3000 ≤ fassung) }
  else none

/-- § 18 Abs 5: Mindestzahl der Rollstuhlstellplätze. -/
def rollstuhlplaetze (tag : Datum) (fassung : Nat) : Option Nat :=
  if Datum.le geltungsbeginn tag then some (if 500 < fassung then 2 else 1) else none

/-- § 18 Abs 6 Satz 4 und 5 (nachträgliche Auflagen): `unzureichend` (die Erfordernisse sind trotz der Auflagen nicht gesichert),
`lebensgefahr` (die Auflage ist zur Vermeidung einer Gefahr für Leben oder Gesundheit nötig), `zumutbar` (wirtschaftlich für den
Betrieb). Ergebnis: Ist die Auflage vorzuschreiben? -/
def nachtraeglicheAuflage (tag : Datum) (unzureichend lebensgefahr zumutbar : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (Wertung.und unzureichend (Wertung.oder lebensgefahr zumutbar))
  else none

/-- § 18 Abs 7: Die Genehmigung ist zu entziehen, wenn eine Voraussetzung des Abs 1 nicht mehr erfüllt wird. -/
def genehmigungEntziehen (tag : Datum) (abs1Erfuellt : Wertung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then some (Wertung.nicht abs1Erfuellt) else none

/-- § 19 Abs 1: Steht Abs 1 der Zulassung durch die verfügungsberechtigte Person nicht entgegen? `.ja` heißt nur das; ob die
Veranstaltung untersagt oder verboten ist, ist nicht geprüft. Der Nachweis ist der Bewilligungsbescheid oder die
Anmeldebescheinigung; die Stätte ist genehmigt oder braucht keine Genehmigung (§ 17 Abs 2). Ohne Nachweis bei einer
anmeldefreien Veranstaltung `offen` (Annahme 5). -/
def zulassenNichtGehindert (tag : Datum) (nachweisVorgelegt anmeldefrei : Bool) (genehmigt genehmigungsfrei : Bool) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (Wertung.und (if nachweisVorgelegt then .ja else if anmeldefrei then .offen else .nein)
      (Wertung.ofBool (genehmigt || genehmigungsfrei)))
  else none

/-- Stand der wiederkehrenden Prüfung nach § 19 Abs 2. -/
inductive Pruefung where
  | keinePflicht
  /-- Nächste Prüfung: rechnerischer Tag und Tag nach einer Verschiebung vom freien Tag (§ 33 Abs 2 AVG); ob verschoben wird,
  ist offen (Annahme 7). -/
  | bis (tag verschoben : Datum)
  /-- Die letzte Prüfung liegt vor dem 1. Mai 2026: nicht beurteilt. -/
  | altfall
  deriving DecidableEq, Repr

/-- § 19 Abs 2: nächste wiederkehrende Prüfung, drei Jahre nach der letzten (Annahme 7). -/
def naechstePruefung (gefaehrlich : Bool) (letzte : Datum) : Pruefung :=
  if !gefaehrlich then .keinePflicht
  else if Datum.le geltungsbeginn letzte then .bis (Datum.plusJahre letzte 3) (fristendeAvg33 (Datum.plusJahre letzte 3)) else .altfall

/-- § 33 Abs 3 Satz 1: Eine beim Inkrafttreten bestehende genehmigungspflichtige Stätte gilt als genehmigt, wenn sie § 18 Abs 1
entspricht. -/
def giltAlsGenehmigt (bestandAmInkrafttreten entsprichtAbs1 : Wertung) : Wertung :=
  Wertung.und bestandAmInkrafttreten entsprichtAbs1

/-! ## Beispiele und Sätze -/

/-- Der Tag der Beispiele. -/
def heute : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- § 17 Abs 2 lit c an der Grenze: drei Apparate brauchen keine Genehmigung, vier schon, außer sie stehen in der üblichen Weise im
Umherziehen. -/
theorem spielapparate_grenze :
    genehmigungspflichtig heute (.spielapparate 3 false) .nein .nein = some .nein ∧
    genehmigungspflichtig heute (.spielapparate 4 false) .nein .nein = some .ja ∧
    genehmigungspflichtig heute (.spielapparate 4 true) .nein .nein = some .nein := by
  decide +kernel

/-- § 17 Abs 2 lit a, b und d folgen den Wertungen; andere Örtlichkeiten brauchen die Genehmigung. -/
theorem genehmigungspflicht_faelle :
    genehmigungspflichtig heute .gastgewerbe .offen .nein = some .offen ∧
    genehmigungspflichtig heute .betriebsstaette .nein .ja = some .nein ∧
    genehmigungspflichtig heute .freiluft .ja .nein = some .nein ∧
    genehmigungspflichtig heute .sonstige .nein .nein = some .ja ∧
    genehmigungspflichtig ⟨2026, 4, 30⟩ .sonstige .nein .nein = none := by
  decide +kernel

/-- § 17 Abs 4: die vier Behörden und der offene Vorrang. -/
theorem sbgvag_zustaendig_faelle :
    zustaendig heute true false false false = some .buergermeister ∧
    zustaendig heute true true false false = some .oertlicheBezirksbehoerde ∧
    zustaendig heute true false true false = some .offen ∧
    zustaendig heute false false true false = some .bezirkshauptmannschaft ∧
    zustaendig heute false false true true = some .bezirksbehoerdeMitUeberwiegendemTeil ∧
    zustaendig heute false false false true = none ∧
    zustaendig heute false false false false = some .oertlicheBezirksbehoerde := by
  decide +kernel

/-- § 18 Abs 2: 500 und 501, in der Stadt Salzburg 1.000 und 1.001. -/
theorem grosskino_grenzen :
    grosskino heute 500 false = some false ∧ grosskino heute 501 false = some true ∧
    grosskino heute 1000 true = some false ∧ grosskino heute 1001 true = some true ∧
    grosskinoVersagen heute 501 false .ja = some .ja ∧ grosskinoVersagen heute 501 true .ja = some .nein ∧
    grosskinoVersagen heute 501 false .offen = some .offen := by
  decide +kernel

/-- § 18 Abs 3: erst ab vier Apparaten; 499 m gesperrt, 501 m nicht, 500 m offen. -/
theorem spielhalle_grenzen :
    spielhallenVerbot heute 3 100 = some .nein ∧ spielhallenVerbot heute 4 499 = some .ja ∧
    spielhallenVerbot heute 4 500 = some .offen ∧ spielhallenVerbot heute 4 501 = some .nein := by
  decide +kernel

/-- § 18 Abs 4: Grenzen 3.000 (einschließlich) und 10.000 (ausschließlich), Sektoren nur für Stadien. -/
theorem sbgvag_ausstattung_grenzen :
    pflichtAusstattung heute true 2999 = some ⟨false, false⟩ ∧ pflichtAusstattung heute true 3000 = some ⟨false, true⟩ ∧
    pflichtAusstattung heute true 10000 = some ⟨false, true⟩ ∧ pflichtAusstattung heute true 10001 = some ⟨true, true⟩ ∧
    pflichtAusstattung heute false 20000 = some ⟨false, true⟩ := by
  decide +kernel

/-- § 18 Abs 5: Mehr Plätze verlangen nie weniger Stellplätze, und es ist immer mindestens einer. -/
theorem rollstuhlplaetze_mono (m n a b : Nat) (tag : Datum) (h : m ≤ n)
    (ha : rollstuhlplaetze tag m = some a) (hb : rollstuhlplaetze tag n = some b) : 1 ≤ a ∧ a ≤ b := by
  unfold rollstuhlplaetze at ha hb
  split at ha
  · rename_i ht
    simp only [ht, ↓reduceIte, Option.some.injEq] at ha hb
    subst ha hb
    split <;> split <;> omega
  · simp at ha

example : 1 ≤ 1 ∧ 1 ≤ 2 := rollstuhlplaetze_mono 500 501 1 2 heute (by decide) (by decide +kernel) (by decide +kernel)

/-- § 18 Abs 6 und 7: Nachträgliche Auflagen nur bei Unzulänglichkeit; ohne Lebensgefahr braucht es die Zumutbarkeit. -/
theorem auflagen_und_entzug :
    nachtraeglicheAuflage heute .ja .ja .nein = some .ja ∧ nachtraeglicheAuflage heute .ja .nein .nein = some .nein ∧
    nachtraeglicheAuflage heute .ja .nein .ja = some .ja ∧ nachtraeglicheAuflage heute .nein .ja .ja = some .nein ∧
    nachtraeglicheAuflage heute .ja .nein .offen = some .offen ∧
    genehmigungEntziehen heute .nein = some .ja ∧ genehmigungEntziehen heute .ja = some .nein := by
  decide +kernel

/-- § 19: ohne Nachweis keine Zulassung (anmeldefrei: offen); die Prüfung alle drei Jahre; bestehende Stätten unter der
Bedingung des § 18 Abs 1. -/
theorem obliegenheiten :
    zulassenNichtGehindert heute true false true false = some .ja ∧ zulassenNichtGehindert heute false false true true = some .nein ∧
    zulassenNichtGehindert heute false true true false = some .offen ∧ zulassenNichtGehindert heute false true false false = some .nein ∧
    zulassenNichtGehindert heute true false false false = some .nein ∧ zulassenNichtGehindert heute true false false true = some .ja ∧
    naechstePruefung true ⟨2026, 9, 30⟩ = .bis ⟨2029, 9, 30⟩ ⟨2029, 10, 1⟩ ∧
    naechstePruefung true ⟨2028, 2, 29⟩ = .bis ⟨2031, 2, 28⟩ ⟨2031, 2, 28⟩ ∧
    naechstePruefung false ⟨2027, 1, 1⟩ = .keinePflicht ∧ naechstePruefung true ⟨2026, 4, 30⟩ = .altfall ∧
    giltAlsGenehmigt .ja .ja = .ja ∧ giltAlsGenehmigt .ja .offen = .offen ∧ giltAlsGenehmigt .nein .ja = .nein := by
  decide +kernel

/-- § 17 Abs 3: Ersatz durch die Genehmigung eines anderen Landes nur für Umherzieher-Technik; die Salzburger Genehmigung ohne
diesen Zweck ist offen. -/
theorem ersatzgenehmigung :
    genehmigungVorhanden heute true false false .nein = some .ja ∧
    genehmigungVorhanden heute false true true .nein = some .ja ∧
    genehmigungVorhanden heute false true false .nein = some .offen ∧
    genehmigungVorhanden heute false false true .ja = some .ja ∧
    genehmigungVorhanden heute false false false .ja = some .nein := by
  decide +kernel

/-- Am ersten Tag der Geltung wird schon geantwortet. -/
example : zustaendig geltungsbeginn true false false false = some .buergermeister ∧
    zulassenNichtGehindert geltungsbeginn true false true false = some .ja := by decide +kernel

end AustrianLawLean.SbgVAG.Staetten
