import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Landpachtgesetz: Richtpachtzeiten, Verlängerung der Pacht, Antragsfristen und Pachtzins (§§ 5 bis 7, 10, 11, 17 LPachtG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landpachtgesetz, BGBl. Nr. 451/1969, Gesetzesnummer 10010330, Fassung vom 28. Dezember 2026. Dokumentnummern der
modellierten Bestimmungen: § 5 `NOR12131358`, § 6 `NOR12131359`, § 7 `NOR12131360`, § 10 `NOR12131363`, § 11 `NOR12131364`,
§ 17 `NOR12131370`; § 1 `NOR12131354` (Anwendungsbereich, nur als Eingabe); Inkrafttreten § 19 Abs 1 (1. Jänner 1970) `NOR12131372`.
Die Fassung des § 12 (`NOR40204980`, 1. August 2018) ist nicht modelliert. Rechtsprechung: Abschnitt `## Rechtsprechung`.

## Geltungsbeginn

* Die Bestimmungen gelten nach § 19 Abs 1 ab dem 1. Jänner 1970. Nach § 17 Abs 2 gilt das Gesetz ohne Einschränkung für Verträge, die
  nach dem 1. Juli 1969 geschlossen wurden; vor dem 1. Juli 1969 geschlossene Verträge (§ 17 Abs 1) unterliegen den Einschränkungen.
  Verträge, die am 1. Juli 1969 selbst geschlossen wurden, nennt der Text in keiner der beiden Vorschriften: `uneingeschraenkt` ist dort `offen`.
* Verträge nach § 16 (langjährige Verträge vor dem 1. Juli 1969) sind nicht modelliert; die Eingabe `altvertrag` darf für sie nicht `true`
  sein, solange das Modell sie nicht kennt.
* Das Modell kennt keine früheren Fassungen der §§ 5 bis 11 und prüft keine Änderung dieser Paragraphen seit 1970; der Wortlaut ist der des
  RIS vom Abrufstag. Die Beträge sind Eingaben (Cent je Jahr); das Gesetz nennt keine Beträge.
* Die Kalenderrechnung der Antragsfristen gilt ab dem Jahr 2000 (Feiertagskalender); für frühere Ablaufdaten und Anträge liefern die
  Antragsfunktionen `offen`.

## Was modelliert ist

* **Die Richtpachtzeit (§ 5 Abs 1):** `richtpacht` aus Gegenstand (Betrieb oder einzelnes Grundstück) und Nutzung (vorwiegend
  Erwerbsgartenbau, Weinbau oder Obstbau: ‚Sonderkultur‘, sonst ‚andere‘). Ergebnis 15, 10 oder 5 Jahre (`Richtpacht.monate`).
* **Die Verlängerungsdauer (§ 7 Abs 1):** `Richtpacht.verlaengerungMonate`: 4, 3 oder 2 Jahre, je zur Richtpachtzeit Z1, Z2, Z3.
* **Die Sperren des § 6 Abs 3 und Abs 4:** `befristungSperrt` (Abs 3: ausdrücklich vereinbarte Dauer mindestens gleich der Richtpachtzeit)
  und `weitereVerlaengerung` (Abs 4: weitere Verlängerung nach einer früheren). Für Altverträge (§ 17 Abs 1) entfällt Abs 3 ganz und
  Abs 4 Z 1 (siehe Lesarten).
* **Die Gesamtwertung (§ 6 Abs 1, Abs 2):** `verlaengerungZulaessig`: `nein`, wenn eine Sperre nach Abs 3 feststeht oder ein Fall des
  Abs 2 Z 1 bis 5 vorliegt (Eingabe); sonst die Wertung des Abs 4, verbunden mit `offen` für die Interessenabwägung.
* **Die Antragsfristen (§ 10 Abs 1 Z 1 und Z 2):** `antragZ1` (zwei Monate vor dem Ablauf, rückwärts) und `antragZ2` (14 Tage nach der
  Zustellung, mit der Fristfunktion als Parameter).
* **Die Pachtzinsanpassung (§ 11 Abs 1):** `anpassungVoraussetzung`. Ohne Antrag `nein`; sonst `ja`, wenn der Pachtzins den Ertrag übersteigt
  oder um mehr als die Hälfte vom angemessenen Pachtzins abweicht; sonst `nein`.
* **Das Geltungsdatum (§ 17):** `uneingeschraenkt` (Abschluss vor, nach oder am 1. Juli 1969).

## Lesarten

* **Richtpachtzeit und Verlängerung als Obergrenze (§ 7 Abs 1, Abs 2).** § 7 Abs 2 sagt, dass die Fristen „nicht auszuschöpfen“ sind.
  Das Modell rechnet die Verlängerungsdauer als Obergrenze, nicht als festen Zeitraum.
* **Befristung ‚entspricht oder übersteigt‘ (§ 6 Abs 3).** Der Text verlangt, dass die Befristung der Richtpachtzeit entspricht oder sie
  übersteigt. Das Modell vergleicht die Monate der ausdrücklichen Befristung mit der Richtpachtzeit in Monaten (`≤`, also Gleichheit sperrt).
* **Abs 4 als Verbindung (§ 6 Abs 4).** Die Nummern 1 und 2 stehen ohne Verbindungswort. Das Modell liest sie als zusammen erforderlich
  (befristet und Richtpachtzeit erreicht). Trifft nur eine von beiden zu, ist das Ergebnis `offen`. Für die Gegenlesart (jede für sich
  sperrt, dann `nein`) spricht § 17 Abs 1 Z 1: Er nimmt Altverträge nur von der Nummer 1 aus, was bei einer kumulativen Lesart die
  Sperre für sie erweitern würde. Das Modell entscheidet die Frage nicht.
* **Altverträge (§ 17 Abs 1 Z 1).** § 6 Abs 3 ist für sie „nicht anzuwenden“; von Abs 4 entfällt die Nummer 1 („nicht anzuwenden“), sodass
  nur Nummer 2 (tatsächliche Dauer erreicht) übrig bleibt. Für einen einmal verlängerten Altvertrag mit erreichter Richtpachtzeit ist die weitere
  Verlängerung darum `nein`.
* **Zählweise der Frist (§ 10 Abs 1 Z 1).** „Spätestens zwei Monate vor dem Ablauf der Vertragsdauer“: Annahme des Modells ist die
  Kalenderrechnung, gleicher Tag zwei Monate früher; fehlt der Tag im Zielmonat, dessen letzter Tag. Endet die Pacht am Monatsletzten, ist
  nach einer zweiten Zählweise (Monatsletzter zu Monatsletztem) auch noch der Letzte des zweiten Monats davor rechtzeitig; dazwischen ist das
  Ergebnis `offen` (Ende 30. September: 30. Juli sicher, 31. Juli offen). Der Text regelt die Zählweise nicht. Ob ein Wochenend- oder
  Feiertagsende verschoben wird, sagt der Text auch nicht; das Ende ist darum `offen` zwischen dem rechnerischen Tag und dem vorangehenden
  Werktag (`Fristfunktion.rueckwaerts`).
* **Frühjahr 2020 (§ 2 1. COVID-19-Justiz-Begleitgesetz).** Die Zeit vom 22. März bis 30. April 2020 wird in Fristen für Anträge bei Gericht
  nicht eingerechnet (`Grundlagen.HemmungFruehjahr2020`). Für die 14 Tage nach Z 2 ist offen, ob ein Antrag nach dem ungehemmten und bis zum
  gehemmten Ende noch rechtzeitig ist. Für die rückwärts gerechnete Frist der Z 1 sagt der Text nicht, ob und in welche Richtung sie sich
  verschiebt; ein Ergebnis steht nur, wenn es um 40 Tage in beide Richtungen gleich bleibt, sonst `offen`.
* **Vorwärts berechnete Frist (§ 10 Abs 1 Z 2).** „innerhalb von 14 Tagen nach der Zustellung“: der Tag der Zustellung zählt nicht mit; das
  Ende ist der 14. Tag danach (Annahme). Die Verschiebung ist ein Parameter (`Fristfunktion`), keine feste Regel.
* **„insbesondere dann nicht“ (§ 6 Abs 2 Satz 2).** Liegt ein Fall der Z 1 bis 5 vor, überwiegen die Interessen des Pächters nach dem
  Wortlaut nicht, die Verlängerung scheidet aus. ‚Insbesondere‘ heißt, dass die Aufzählung nicht abschließend ist: Ohne einen dieser
  Fälle bleibt die Abwägung offen. Ob ein Fall vorliegt, prüft das Modell nicht (Eingabe).
* **Der Abweichungsmaßstab (§ 11 Abs 1).** „Um mehr als die Hälfte“ wird auf den angemessenen Pachtzins (§ 4) bezogen:
  2 × |Zins − angemessen| > angemessen. Das ist die naheliegende Lesart des Satzbaus, aber kein Satz des Gesetzes.

## Rechtsprechung

* OGH 8. April 1976, 7 Ob 565/76 (SZ 49/54), ECLI:AT:OGH0002:1976:0070OB00565.76.0408.000: Die Entscheidung zu § 11 setzt den Pachtzins
  »immer in einer absoluten Größe« fest. Die Entscheidung gibt den damaligen Wortlaut des § 11 wieder; er entspricht dem heutigen. Das Modell rechnet darum mit Beträgen in Cent. Die
  Entscheidung enthält keinen Rechtssatz mit RS-Nummer; ein Theorem dazu gibt es nicht.
* Suche (28. Dezember 2026, RIS, Justiz): Rechtssätze zu ‚LPachtG § 5‘, ‚§ 6‘, ‚§ 7‘, ‚§ 10‘, ‚§ 11‘ und ‚Landpachtgesetz‘ ergeben keinen
  Treffer; Entscheidungstexte zu ‚Landpachtgesetz‘ ergeben die eine Entscheidung oben. Zu § 6 Abs 3 und Abs 4 und zu § 10 gibt es darum
  keine Rechtsprechung im Abrufbestand; die Lesarten dazu sind ohne Gericht.

## Befunde

* **Die Sperre wirkt, wo die Befristung die Richtpachtzeit erreicht.** Ein Vertrag, der auf die Richtpachtzeit befristet ist, kann nicht mehr
  verlängert werden (§ 6 Abs 3). Für eine kürzere Befristung bleibt die Verlängerung in der Abwägung offen; das Modell entscheidet sie nicht.
* **Am Monatsletzten gibt es zwei Zählweisen.** Für ein Vertragsende am 30. September ist der 31. Juli offen (`landpacht_antrag_monatsletzter`).
* **Der Antrag muss spätestens zwei Monate vor dem Ablauf gestellt sein.** Für das Vertragsende 31. März 2027 liegt die Grenze beim
  30. Jänner 2027 (Samstag); am Sonntag, dem 31. Jänner, ist es offen, am 1. Februar zu spät (`antragZ1`, Beispiel).
* **Altverträge verlieren die Befristungssperre, nicht die Sperre nach Abs 4.** Für einen einmal verlängerten Altvertrag mit erreichter
  Richtpachtzeit ist die weitere Verlängerung nach der Lesart ausgeschlossen (`nein`).

## Nicht modelliert

* § 1 Abs 1 bis 3 (Anwendungsbereich: Verträge „vorwiegend zur landwirtschaftlichen Nutzung“, Teichgrundstücke, Kleingärten): die Einordnung
  des Vertrags ist eine Tatfrage und fehlt als Eingabe.
* § 2 (Unabdingbarkeit, Schiedsverbot), § 3 (Wirkung der gerichtlichen Anordnungen), § 4 (angemessener Pachtzins): die Angemessenheit ist eine
  Wertung des Gerichts; im Modell ist sie Eingabe.
* § 5 Abs 2 (Zeiten des Vormanns): als Eingabe in `tatsaechlichMonate` und `befristetMonate` einzurechnen; das Modell rechnet sie nicht selbst.
* § 6 Abs 1 und Abs 2: die Interessenabwägung im Einzelnen und die Prüfung, ob ein Fall der Z 1 bis 5 vorliegt (Eingabe `grundAbs2`).
* § 7 Abs 2 (Fristen „nicht auszuschöpfen“, Zusammenhang mit dem Bewirtschaftungsjahr): die Obergrenze gilt ohne Kürzung.
* § 8 und § 9 (Teilverlängerung, Verzicht, Erklärungsfrist von 14 Tagen nach Rechtskraft), § 10 Abs 2 (Beginn der Verlängerungsdauer).
* § 11 Abs 1 (Wirkung ab dem Zinstermin nach der Antragstellung), Abs 2 und Abs 3 (Festsetzung bei Teilverlängerung).
* § 12 (Verfahren vor dem Bezirksgericht, Vertretung, Rekurs- und Revisionsrekursfristen von vier Wochen, Landwirtschaftskammer).
* § 13 bis § 15 (Unterbrechung von Zivilprozessen und außerstreitigen Verfahren, Hemmung von Aufkündigungsfristen).
* § 16 (Verlängerung langjähriger Verträge, die am 1. Juli 1969 mindestens zehn Jahre bestanden) und § 17 Abs 1 Z 2 (Zählung der vor dem
  1. Juli 1969 angeordneten Verlängerungen): ohne Modell; die Eingabe `einmalVerlaengert` muss diese Zählung schon berücksichtigen.
* § 18 (anhängige Verfahren), § 19 Abs 2 und Abs 3 (Aufhebung älterer Vorschriften), § 20 (Vollziehung).
* Art 10 § 2 BGBl. I Nr. 113/2003 (Verfahren über Rechtsmittel und Vertretung nach dem 31. Dezember 2004): kein Pachtzins- oder Fristsatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6 Abs 3 und 4, 7, 10 Abs 1, 11 Abs 1, 17 Abs 1 LPachtG, OGH 7 Ob 565/76 | `richtpacht_beispiele`, `befristungsperre_gleich`, `landpacht_zwei_monate`, `landpacht_antrag_monatsletzter`, `landpacht_antrag_fruehjahr_2020`, `pachtzins_anpassung`

namespace AustrianLawLean.LPachtG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion Regel argKalender)

/-- Gegenstand der Pacht (§ 5 Abs 1): ein Betrieb oder ein einzelnes Grundstück. -/
inductive Gegenstand where
  | betrieb
  | grundstueck
  deriving DecidableEq, Repr

/-- Nutzung (§ 5 Abs 1 Z 1 und 2): `sonderkultur` heißt, der Betrieb oder das Grundstück dient vorwiegend dem Erwerbsgartenbau, dem Weinbau
    oder dem Obstbau (oder soll nach dem Vertrag vorwiegend so genutzt werden). Eingabe. -/
inductive Nutzung where
  | sonderkultur
  | andere
  deriving DecidableEq, Repr

/-- Die Richtpachtzeit des § 5 Abs 1 Z 1 bis 3. -/
inductive Richtpacht where
  | z1
  | z2
  | z3
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Betrieb und Sonderkultur 15 Jahre (Z 1); Betrieb anderer Art und einzelnes Grundstück mit Sonderkultur 10 Jahre (Z 2);
    alle übrigen Fälle 5 Jahre (Z 3). -/
def richtpacht : Gegenstand → Nutzung → Richtpacht
  | .betrieb, .sonderkultur => .z1
  | .betrieb, .andere => .z2
  | .grundstueck, .sonderkultur => .z2
  | .grundstueck, .andere => .z3

/-- Die Richtpachtzeit in Monaten (15, 10 und 5 Jahre). -/
def Richtpacht.monate : Richtpacht → Nat
  | .z1 => 180
  | .z2 => 120
  | .z3 => 60

/-- Die Dauer einer Verlängerung nach § 7 Abs 1 in Monaten (Obergrenze; 4, 3 und 2 Jahre). -/
def Richtpacht.verlaengerungMonate : Richtpacht → Nat
  | .z1 => 48
  | .z2 => 36
  | .z3 => 24

/-- Tatsachen eines Landpachtvertrags. Alle Felder sind Eingaben ohne Voreinstellung. -/
structure Vertrag where
  /-- Richtpachtzeit nach § 5 Abs 1 (aus Gegenstand und Nutzung). -/
  richtpacht : Richtpacht
  /-- Ausdrücklich vereinbarte Dauer in Monaten; `none`, wenn der Vertrag nicht befristet ist. -/
  befristetMonate : Option Nat
  /-- Der Vertrag fällt unter § 17 Abs 1 (vor dem 1. Juli 1969 geschlossen, nicht unter § 16). Für langjährige Verträge nach § 16 darf
      die Eingabe nicht `true` sein; das Modell kennt sie nicht. -/
  altvertrag : Bool
  /-- Die Dauer wurde schon einmal nach § 6 Abs 1 verlängert; vor dem 1. Juli 1969 angeordnete Verlängerungen zählen nicht (§ 17 Abs 1 Z 2),
      die Eingabe muss das berücksichtigen. -/
  einmalVerlaengert : Bool
  /-- Tatsächliche Dauer des Vertrags im Zeitpunkt der Antragstellung in Monaten (§ 6 Abs 4 Z 2), einschließlich der Zeiten des Vormanns (§ 5 Abs 2). -/
  tatsaechlichMonate : Nat

/-- § 6 Abs 3: Die Verlängerung ist unzulässig, wenn die ausdrücklich vereinbarte Dauer der maßgebenden Richtpachtzeit entspricht oder sie
    übersteigt. Für Altverträge nicht anzuwenden (§ 17 Abs 1 Z 1). Wahr heißt: gesperrt. -/
def befristungSperrt (v : Vertrag) : Bool :=
  !v.altvertrag && match v.befristetMonate with
    | some m => decide (v.richtpacht.monate ≤ m)
    | none => false

/-- § 6 Abs 4 für die weitere Verlängerung nach einer früheren Verlängerung. Lesart (siehe Kopf): Die Nummern 1 und 2 gelten zusammen.
    Für einen Altvertrag bleibt nur Nummer 2 (§ 17 Abs 1 Z 1). Ergebnis: `nein` bei Sperre; `offen`, wenn nur eine der Nummern zutrifft (die
    andere Lesart sperrt dann); sonst `ja`. Ohne frühere Verlängerung ist Abs 4 nicht berührt: `ja`. -/
def weitereVerlaengerung (v : Vertrag) : Wertung :=
  if !v.einmalVerlaengert then .ja
  else if v.altvertrag then
    (if decide (v.richtpacht.monate ≤ v.tatsaechlichMonate) then .nein else .ja)
  else
    let zeitErreicht := decide (v.richtpacht.monate ≤ v.tatsaechlichMonate)
    let befristet := v.befristetMonate.isSome
    if zeitErreicht && befristet then .nein
    else if zeitErreicht || befristet then .offen
    else .ja

/-- Ist die Verlängerung eines Landpachtvertrags zulässig? `grundAbs2`: Es liegt ein Fall des § 6 Abs 2 Z 1 bis 5 vor (dann
    überwiegen die Interessen des Pächters nach dem Wortlaut nicht; Eingabe). Die übrige Interessenabwägung nach Abs 1 und 2 ist eine
    Wertung des Gerichts und wird nicht berechnet. Sperre nach Abs 3 oder ein Fall des Abs 2: `nein`; sonst die Wertung des Abs 4,
    verbunden mit `offen` für die Abwägung. -/
def verlaengerungZulaessig (v : Vertrag) (grundAbs2 : Wertung) : Wertung :=
  if befristungSperrt v || grundAbs2 == .ja then .nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.und (weitereVerlaengerung v) .offen

/-- § 10 Abs 1 Z 1: „spätestens zwei Monate vor dem Ablauf der Vertragsdauer“. Annahme des Modells: gleicher Tag zwei Monate früher; fehlt er im
    Zielmonat, dessen letzter Tag (siehe Kopf). Monatsrechnung in Monaten seit Jahr 0. -/
def zweiMonateVor (e : Datum) : Datum :=
  let gm := e.jahr * 12 + (e.monat - 1) - 2
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min e.tag (Datum.tageImMonat j m)⟩

/-- Die zweite Zählweise am Monatsende: Endet die Pacht am Monatsletzten, der Letzte des zweiten Monats davor; sonst wie `zweiMonateVor`. -/
def zweiMonateVorSpaet (e : Datum) : Datum :=
  let z := zweiMonateVor e
  if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩ else z

/-- Kann die Hemmung vom 22. März bis 30. April 2020 die rückwärts gerechnete Frist berühren? Ja, wenn die Pacht am 22. März 2020 noch nicht
    abgelaufen war und die Frist höchstens 40 Tage nach dem 30. April endet. -/
def hemmungMoeglichZ1 (ablauf : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ ablauf && Datum.le (zweiMonateVor ablauf) ⟨2020, 6, 9⟩

/-- Das Ende des Antrags nach § 10 Abs 1 Z 1: rückwärts vom zweiten Monat vor dem Ablauf (`Fristfunktion.rueckwaerts`; offen zwischen dem
    rechnerischen Tag und dem vorangehenden Werktag, am Monatsletzten bis zum Letzten des Zielmonats). Im Frühjahr 2020 in beide Richtungen
    um die 40 nicht eingerechneten Tage offen (§ 2 1. COVID-19-JuBG). Vor dem Jahr 2000 nicht gerechnet (`none`). -/
def fristZ1 (ablauf : Datum) : Option Ende :=
  if ablauf.jahr < 2000 then none
  else
    let frueh := (Fristfunktion.rueckwaerts.ende (argKalender) (Datum.toTag (zweiMonateVor ablauf))).frueh
    let spaet := (Fristfunktion.rueckwaerts.ende (argKalender) (Datum.toTag (zweiMonateVorSpaet ablauf))).spaet
    some (if hemmungMoeglichZ1 ablauf then Ende.aus (frueh - 40) (spaet + 40) else Ende.aus frueh spaet)

/-- Ist der Antrag nach § 10 Abs 1 Z 1 rechtzeitig? `offen`, wo das Modell nicht rechnet (vor 2000). -/
def antragZ1 (ablauf antrag : Datum) : Wertung :=
  match fristZ1 ablauf with
  | none => .offen
  | some e => if antrag.jahr < 2000 then .offen else e.rechtzeitig (Datum.toTag antrag)

/-- § 10 Abs 1 Z 2: „innerhalb von 14 Tagen nach der Zustellung“. Das Ende ist der vierzehnte Tag nach der Zustellung (der Zustellungstag zählt
    nicht; Annahme). Die Verschiebung ist ein Parameter `f` (Handlung mit einer Regel oder Zeitablauf). Reicht die Frist in die Zeit vom
    22. März bis 30. April 2020, liegt das späteste Ende um die nach § 2 1. COVID-19-JuBG nicht eingerechneten Tage später; dazwischen offen.
    Vor dem Jahr 2000 nicht gerechnet. -/
def fristZ2 (f : Fristfunktion) (zustellung : Datum) : Option Ende :=
  if zustellung.jahr < 2000 then none
  else
    let letzter := Datum.toTag (Datum.plusTage zustellung 14)
    let basis := f.ende (argKalender) letzter
    let n := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht argKalender false true (Datum.toTag zustellung) letzter
    some (if n == 0 then basis else Ende.aus basis.frueh (f.ende (argKalender) (letzter + n)).spaet)

/-- Ist der Antrag nach § 10 Abs 1 Z 2 rechtzeitig? `offen`, wo das Modell nicht rechnet. -/
def antragZ2 (f : Fristfunktion) (zustellung antrag : Datum) : Wertung :=
  match fristZ2 f zustellung with
  | none => .offen
  | some e => if antrag.jahr < 2000 then .offen else e.rechtzeitig (Datum.toTag antrag)

/-- Gilt das Gesetz für einen Vertrag ohne Einschränkung? `stichtag` ist der Tag des Vertragsabschlusses. § 17 Abs 2: nach dem 1. Juli 1969
    geschlossen: `ja`. § 17 Abs 1: vor dem 1. Juli 1969 geschlossen: `nein` (Einschränkungen). Am 1. Juli 1969 selbst fehlt der Text in beiden
    Vorschriften: `offen`. Vor dem Inkrafttreten (1. Jänner 1970) gilt die Fassung nicht; das Modell rechnet solche Fälle als Lesart. -/
def uneingeschraenkt (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨1969, 7, 1⟩ then .nein
  else if Datum.lt ⟨1969, 7, 1⟩ stichtag then .ja
  else .offen

/-- Der Pachtzins und seine Vergleichsgrößen, in Cent je Jahr (Eingaben). `angemessen` ist die Wertung des Gerichts nach § 4. -/
structure Pachtzins where
  /-- Vereinbarter Pachtzins. -/
  zins : Nat
  /-- Erzielbarer Ertrag bei ordnungsgemäßer Bewirtschaftung. -/
  ertrag : Nat
  /-- Angemessener Pachtzins (§ 4). -/
  angemessen : Nat
  /-- Antrag auf Anpassung ist gestellt. -/
  antrag : Bool

/-- Abstand zweier Beträge. -/
def abstand (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- § 11 Abs 1: Auf Antrag ist der Zins zu mindern oder zu erhöhen, wenn er den Ertrag übersteigt oder um mehr als die Hälfte vom
    angemessenen Pachtzins abweicht (Lesart für „die Hälfte“, siehe Kopf). Ohne Antrag: `nein`. -/
def anpassungVoraussetzung (p : Pachtzins) : Wertung :=
  if !p.antrag then .nein
  else if p.ertrag < p.zins || decide (p.angemessen < 2 * abstand p.zins p.angemessen) then .ja
  else .nein

/-! ## Sätze -/

/-- Beispiel: Ein Betrieb mit Obstbau hat 15 Jahre Richtpachtzeit und 4 Jahre Verlängerung; ein einzelnes Grundstück mit anderer Nutzung 5 Jahre und 2 Jahre. -/
theorem richtpacht_beispiele :
    (richtpacht .betrieb .sonderkultur).monate = 180 ∧
    (richtpacht .betrieb .sonderkultur).verlaengerungMonate = 48 ∧
    (richtpacht .grundstueck .andere).monate = 60 ∧
    (richtpacht .grundstueck .andere).verlaengerungMonate = 24 := by
  decide

/-- Gleichheit sperrt (§ 6 Abs 3 ‚entspricht oder übersteigt‘): Eine Befristung auf 60 Monate bei 5 Jahren Richtpachtzeit ist gesperrt,
    59 Monate nicht. Ein Altvertrag ist nach § 17 Abs 1 Z 1 nicht gesperrt. -/
theorem befristungsperre_gleich :
    befristungSperrt ⟨.z3, some 60, false, false, 0⟩ = true ∧
    befristungSperrt ⟨.z3, some 59, false, false, 0⟩ = false ∧
    befristungSperrt ⟨.z3, some 60, true, false, 0⟩ = false := by
  decide

/-- Zählweise an Grenzfällen (Annahme, siehe Kopf): Der Stichtag ist der gleiche Tag zwei Monate früher; im Zielmonat ohne diesen Tag der letzte. -/
theorem landpacht_zwei_monate :
    zweiMonateVor ⟨2027, 3, 31⟩ = ⟨2027, 1, 31⟩ ∧
    zweiMonateVor ⟨2027, 4, 30⟩ = ⟨2027, 2, 28⟩ ∧
    zweiMonateVor ⟨2027, 2, 15⟩ = ⟨2026, 12, 15⟩ := by
  decide

/-- Der Antrag zu einem Vertragsende am 31. März 2027: Am Samstag, 30. Jänner, ist er rechtzeitig (`ja`), am Sonntag, 31. Jänner, `offen`,
    am 1. Februar `nein`. Zustellung am Sonntag, 10. Jänner 2027: ohne Verschiebung (`keine`) ist ein Antrag am 25. Jänner zu spät; mit
    Art 5 EuFrÜb als Parameter rückt das Ende auf den 25. Jänner und der Antrag ist rechtzeitig. Vor 2000 liefert das Modell `offen`. -/
theorem landpacht_antrag_beispiele :
    antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 30⟩ = .ja ∧
    antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 31⟩ = .offen ∧
    antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 2, 1⟩ = .nein ∧
    antragZ2 (.handlung .keine) ⟨2027, 1, 10⟩ ⟨2027, 1, 25⟩ = .nein ∧
    antragZ2 (.handlung .zivilrecht) ⟨2027, 1, 10⟩ ⟨2027, 1, 25⟩ = .ja ∧
    antragZ1 ⟨1999, 3, 31⟩ ⟨1999, 1, 30⟩ = .offen := by
  decide

/-- Am Monatsletzten: Ende 30. September 2026 (30. Juli sicher, 31. Juli offen, 1. August zu spät), 28. Februar 2027 (28. Dezember 2026
    sicher, bis 31. Dezember offen), 29. Februar 2028 (29. Dezember 2027 sicher, danach offen bis 31. Dezember). Mitten im Monat, Ende
    15. September 2026: 15. Juli sicher, 16. Juli zu spät. -/
theorem landpacht_antrag_monatsletzter :
    antragZ1 ⟨2026, 9, 30⟩ ⟨2026, 7, 30⟩ = .ja ∧ antragZ1 ⟨2026, 9, 30⟩ ⟨2026, 7, 31⟩ = .offen ∧
    antragZ1 ⟨2026, 9, 30⟩ ⟨2026, 8, 1⟩ = .nein ∧
    antragZ1 ⟨2027, 2, 28⟩ ⟨2026, 12, 28⟩ = .ja ∧ antragZ1 ⟨2027, 2, 28⟩ ⟨2026, 12, 31⟩ = .offen ∧
    antragZ1 ⟨2027, 2, 28⟩ ⟨2027, 1, 1⟩ = .nein ∧
    antragZ1 ⟨2028, 2, 29⟩ ⟨2027, 12, 29⟩ = .ja ∧ antragZ1 ⟨2028, 2, 29⟩ ⟨2027, 12, 30⟩ = .offen ∧
    antragZ1 ⟨2028, 2, 29⟩ ⟨2028, 1, 1⟩ = .nein ∧
    antragZ1 ⟨2026, 9, 15⟩ ⟨2026, 7, 15⟩ = .ja ∧ antragZ1 ⟨2026, 9, 15⟩ ⟨2026, 7, 16⟩ = .nein := by
  decide +kernel

/-- Frühjahr 2020: Zustellung am 10. März 2020 (14 Tage bis 24. März): Am 24. März sicher rechtzeitig, am 25. März offen, am 5. Mai zu
    spät. Ein Vertragsende am 30. Juni 2020 lässt den Antrag am 30. April 2020 offen. -/
theorem landpacht_antrag_fruehjahr_2020 :
    antragZ2 (.handlung .zivilrecht) ⟨2020, 3, 10⟩ ⟨2020, 3, 24⟩ = .ja ∧
    antragZ2 (.handlung .zivilrecht) ⟨2020, 3, 10⟩ ⟨2020, 3, 25⟩ = .offen ∧
    antragZ2 (.handlung .zivilrecht) ⟨2020, 3, 10⟩ ⟨2020, 5, 5⟩ = .nein ∧
    antragZ1 ⟨2020, 6, 30⟩ ⟨2020, 4, 30⟩ = .offen := by
  decide +kernel

/-- Die Grenzen der Rechnung: ab dem Jahr 2000; die Hemmung des Frühjahrs 2020 kommt für ein Pachtende vom 22. März bis 9. August 2020 in
    Betracht. -/
theorem landpacht_grenzen :
    fristZ1 ⟨1999, 12, 31⟩ = none ∧ (fristZ1 ⟨2000, 1, 31⟩).isSome = true ∧
    fristZ2 (.handlung .keine) ⟨1999, 12, 31⟩ = none ∧ (fristZ2 (.handlung .keine) ⟨2000, 1, 1⟩).isSome = true ∧
    antragZ1 ⟨2000, 3, 31⟩ ⟨1999, 12, 30⟩ = .offen ∧ antragZ1 ⟨2000, 3, 31⟩ ⟨2000, 1, 28⟩ = .ja ∧
    hemmungMoeglichZ1 ⟨2020, 3, 21⟩ = false ∧ hemmungMoeglichZ1 ⟨2020, 3, 22⟩ = true ∧
    hemmungMoeglichZ1 ⟨2020, 8, 9⟩ = true ∧ hemmungMoeglichZ1 ⟨2020, 8, 10⟩ = false := by
  decide +kernel

/-- Vierzig Tage in beide Richtungen: Pachtende 30. Juni 2020 (zwei Monate davor: 30. April). Bis zum 21. März sicher rechtzeitig, ab dem
    22. März offen, nach dem 9. Juni zu spät. Zustellung am 7. März 2020 (14. Tag ein Samstag): am 25. März noch offen. -/
theorem landpacht_hemmung_grenzen :
    antragZ1 ⟨2020, 6, 30⟩ ⟨2020, 3, 21⟩ = .ja ∧ antragZ1 ⟨2020, 6, 30⟩ ⟨2020, 3, 22⟩ = .offen ∧
    antragZ1 ⟨2020, 6, 30⟩ ⟨2020, 6, 9⟩ = .offen ∧ antragZ1 ⟨2020, 6, 30⟩ ⟨2020, 6, 10⟩ = .nein ∧
    antragZ2 (.handlung .zivilrecht) ⟨2020, 3, 7⟩ ⟨2020, 3, 25⟩ = .offen ∧
    antragZ2 (.handlung .zivilrecht) ⟨2020, 4, 29⟩ ⟨2020, 5, 14⟩ = .offen := by
  decide +kernel

/-- Ohne Antrag ist die Anpassung für jede Eingabe `nein`. -/
theorem landpacht_ohne_antrag_nein (p : Pachtzins) (h : p.antrag = false) : anpassungVoraussetzung p = .nein := by
  unfold anpassungVoraussetzung
  simp [h]

/-- Zins 1 200 000 Cent über einem Ertrag von 900 000 Cent: Anpassung (`ja`). Zins 1 500 000 Cent, Ertrag 1 600 000 Cent, angemessen
    1 000 000 Cent: die Abweichung ist genau die Hälfte und nicht mehr (`nein`); 1 500 001 Cent (`ja`). -/
theorem pachtzins_anpassung :
    anpassungVoraussetzung ⟨1200000, 900000, 1000000, true⟩ = .ja ∧
    anpassungVoraussetzung ⟨1500000, 1600000, 1000000, true⟩ = .nein ∧
    anpassungVoraussetzung ⟨1500001, 1600000, 1000000, true⟩ = .ja ∧
    anpassungVoraussetzung ⟨2100000, 2500000, 1000000, true⟩ = .ja := by
  decide

/-- Die weitere Verlängerung und die Zulässigkeit an Beispielen: Altvertrag mit erreichter Zeit `nein`; befristet unter der Richtpachtzeit
    und einmal verlängert `offen` (nur eine Nummer trifft zu); ohne Befristung und ohne Zeit `ja`. -/
theorem weitere_und_zulaessig :
    weitereVerlaengerung ⟨.z3, some 60, true, true, 60⟩ = .nein ∧
    weitereVerlaengerung ⟨.z3, some 60, false, true, 60⟩ = .nein ∧
    weitereVerlaengerung ⟨.z3, some 48, false, true, 48⟩ = .offen ∧
    weitereVerlaengerung ⟨.z3, none, false, true, 60⟩ = .offen ∧
    weitereVerlaengerung ⟨.z3, none, false, true, 0⟩ = .ja ∧
    verlaengerungZulaessig ⟨.z3, some 60, false, false, 0⟩ .offen = .nein ∧
    verlaengerungZulaessig ⟨.z3, none, false, false, 0⟩ .offen = .offen ∧
    verlaengerungZulaessig ⟨.z3, none, false, false, 0⟩ .nein = .offen ∧
    verlaengerungZulaessig ⟨.z3, none, false, false, 0⟩ .ja = .nein := by
  decide

/-- Der Geltungszeitpunkt an den Grenzen: vor dem 1. Juli 1969 mit Einschränkung (`nein`), am Stichtag selbst fehlt der Text (`offen`), danach
    ohne Einschränkung (`ja`). -/
theorem uneingeschraenkt_grenze :
    uneingeschraenkt ⟨1969, 6, 30⟩ = .nein ∧
    uneingeschraenkt ⟨1969, 7, 1⟩ = .offen ∧
    uneingeschraenkt ⟨1969, 7, 2⟩ = .ja := by
  decide

end AustrianLawLean.LPachtG
