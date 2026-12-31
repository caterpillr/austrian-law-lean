import AustrianLawLean.SeilbG.Anlage
import AustrianLawLean.Grundlagen.Datum

/-!
# Konzession, genehmigungsfreie Vorhaben, Bauverbots- und Gefährdungsbereich (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 22. Dezember 2026.
Dokumentnummern: § 18 `NOR40209214`, § 19 `NOR40046147`, § 20 `NOR40209215`, § 22 `NOR40209216`, § 23 `NOR40209217`,
§ 24 `NOR40209218`, § 38 `NOR40209230`, § 43 `NOR40209233`, § 53 `NOR40209239`, § 54 `NOR40209240`, § 56 `NOR40209241`.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 18 Abs 1:** „Für nicht umfangreiche Zu- und Umbauten, für nicht weitreichende Änderungen der Nutzung sowie für nicht umfangreiche Abtragungsmaßnahmen sind eine Baugenehmigung und eine Betriebsbewilligung nicht erforderlich“
* **§ 19:** „Voraussetzung für die Genehmigungsfreiheit von Baumaßnahmen gemäß § 18 ist weiters, dass“ die allgemein anerkannten Regeln der Technik beachtet, Rechte Dritter nicht berührt werden und „Arbeitnehmerschutzbestimmungen nicht entgegenstehen.“
* **§ 20 Abs 1 Z 2:** „in der Dauer von mindestens zwei Jahren“
* **§ 22 Abs 2 Z 1:** „zu einer mehr als einjährigen Freiheitsstrafe verurteilt wurde, solange die Verurteilung weder getilgt ist, noch der Beschränkung der Auskunft aus dem Strafregister unterliegt“
* **§ 22 Abs 2 Z 2:** „ein rechtskräftiges Straferkenntnis wegen eines oder mehrerer schwerwiegender Verstöße gegen dieses Bundesgesetz erlassen worden ist.“
* **§ 23 Abs 1:** „Die Konzession ist zu erteilen, wenn auf Grund des Ergebnisses des Ermittlungsverfahrens öffentliche Interessen nicht entgegenstehen oder wenn das öffentliche Interesse an der Errichtung und dem Betrieb der Seilbahn die entgegenstehenden Interessen überwiegt sowie keine Bedenken gegen die Zuverlässigkeit des Konzessionswerbers bestehen.“
* **§ 23 Abs 2:** „innerhalb einer angemessenen, höchstens jedoch dreiwöchigen Frist Gelegenheit zur Stellungnahme zu geben.“
* **§ 24 Abs 1 Z 10:** „deren Ausstellungsdatum nicht länger als drei Monate zurückliegen darf“
* **§ 38:** „Der Bauentwurf ist vor der Bauverhandlung mindestens zwei Wochen in den Gemeinden, deren örtlicher Wirkungsbereich durch die geplante Seilbahn berührt wird, zur allgemeinen Einsicht aufzulegen. Die Behörde kann diese Frist bis auf höchstens sieben Tage abkürzen, wenn dies aus öffentlichen Interessen geboten ist.“
* **§ 53:** „in einer Entfernung bis zwölf Meter beiderseits des äußeren Seilstranges, bei Standseilbahnen bis zwölf Meter beiderseits der äußeren Schienen, sowie bis zwölf Meter von jedem Stationsobjekt ist verboten (Bauverbotsbereich).“
* **§ 54:** „Eine solche Bewilligung ist nicht erforderlich, wenn es über die Errichtung der seilbahnfremden Bauwerke oder Anlagen zwischen dem Seilbahnunternehmen und dem Anrainer zu einer Einigung gekommen ist und die Sicherheit und Ordnung des Seilbahnbetriebes und Seilbahnverkehrs durch das Seilbahnunternehmen bestätigt wird.“

## Geltungsbeginn

Modelliert ist der Text ab dem 1. Dezember 2018 (BGBl. I Nr. 79/2018). Gelesene Unterschiede der früheren Fassungen: § 22 in
der Fassung 2007 bis 2018 (`NOR40092124`) enthielt die beiden Fälle der Unzuverlässigkeit nicht; § 56 Abs 1 (`NOR40046184`)
verlangte für das Entfallen der Bewilligung keine fachkundige Beurteilung; § 53 (`NOR40046181`) hatte denselben Abstand von
zwölf Metern, nannte aber nur ‚Anlagen‘, nicht auch ‚Bauwerke‘. `gefaehrdungsbereichZum` rechnet die alte Fassung des § 56, `bedenkenZum` gibt vorher `none`. Für die §§ 18,
20, 23, 24 und 38 sind die früheren Fassungen nicht gelesen.

## Rechtsprechung

VwGH, Normsuche ‚SeilbG 2003 §‘ 22, 53 und 56 (28. Dezember 2026): keine Treffer; Volltextsuche ‚Bauverbotsbereich Seilbahn‘:
sechs Treffer, Texte nicht gelesen (eine Rechtssatzsuche dazu ohne Treffer). Zu den §§ 18 bis 20, 23, 24, 38 und 43 nicht gesucht.

## Befunde

* **Zwölf Meter zählen mit (`bauverbot_grenzen`):** Der Bauverbotsbereich reicht ‚bis zwölf Meter‘; das Modell zählt zwölf Meter
  noch dazu (Lesart von ‚bis‘).
* **Einigung allein reicht nicht (`ausnahme_einigung_ohne_bestaetigung`):** Nach § 54 entfällt die Bewilligung nur, wenn
  Seilbahnunternehmen und Anrainer sich geeinigt haben und das Unternehmen Sicherheit und Ordnung bestätigt.
* **Zuverlässigkeit ist nicht aus dem Fehlen beider Fälle zu folgern (`bedenken_nur_hinreichend`):** § 22 Abs 2 sagt ‚insbesondere‘.
  Ohne die zwei genannten Fälle ist die Zuverlässigkeit nicht entschieden.

## Nicht modelliert

* Die Verordnung nach § 18 Abs 2, welche Maßnahmen genehmigungsfrei sind: Die Einordnung als nicht umfangreich ist eine Eingabe.
* Die Unterlagen des Konzessionsantrags nach § 24 außer Z 10, das Verfahren der Baugenehmigung (§§ 32 bis 37, 39 bis 42, 44 bis 48a),
  die Verzeichnisse nach § 20 Abs 1 (Führung durch den Bundesminister), § 29 (Neuerteilung).
* Die Ausnahme vom Bauverbot nach § 54 Satz 1 (Ermessen: ‚kann‘) ist nur als Befugnis der Behörde geführt.
* Die Verletzung von § 55 (Gefährdungsbereich ohne bezifferten Abstand) ist Tatfrage.
* Die älteren Fassungen außer § 56 (siehe ‚Geltungsbeginn‘).
* Erleichterungen nach § 111 durch Verordnung für nicht öffentliche Seilbahnen (§ 53) und Schlepplifte (§§ 17, 18, 36): nicht
  gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 20, 22 Abs 2, 23, 24 Abs 1 Z 10, 38, 43 Abs 1, 53, 54, 56 Abs 1 SeilbG | `bauverbot_grenzen`, `genehmigungsfrei_gdw`, `bedenken_nur_hinreichend`

namespace AustrianLawLean.SeilbG.Genehmigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SeilbG.Anlage

/-! ## Genehmigungsfreie Vorhaben (§§ 18 bis 20) -/

/-- § 19 Z 1 bis 3: die Voraussetzungen, die zu § 18 hinzukommen. `dritteBeruehrt` meint Rechte und Interessen Dritter, deren
Zustimmung nicht vorliegt. -/
structure Vorhaben where
  /-- § 18 Abs 1: nicht umfangreich bzw. nicht weitreichend (nach der Verordnung nach Abs 2). -/
  nichtUmfangreich : Wertung
  /-- § 18 Abs 1 Z 1: unter Leitung einer Person nach § 20. -/
  unterLeitungP20 : Bool
  /-- § 18 Abs 1 Z 2: für die Maßnahme ist eine solche Person nicht erforderlich. -/
  leitungNichtErforderlich : Bool
  /-- § 19 Z 1. -/
  regelnDerTechnik : Bool
  /-- § 19 Z 2. -/
  dritteBeruehrt : Bool
  /-- § 19 Z 3. -/
  arbeitnehmerschutzEntgegen : Bool

/-- § 19 Z 1 bis 3. -/
def p19 (v : Vorhaben) : Bool :=
  v.regelnDerTechnik && !v.dritteBeruehrt && !v.arbeitnehmerschutzEntgegen

/-- §§ 18 Abs 1 und 19: genehmigungsfrei. -/
def genehmigungsfrei (v : Vorhaben) : Wertung :=
  if p19 v && (v.unterLeitungP20 || v.leitungNichtErforderlich) then v.nichtUmfangreich else .nein

/-- §§ 18 Abs 1 und 19: genau dann frei, wenn alle drei Punkte des § 19 erfüllt sind, die Leitung stimmt und das Vorhaben nicht
umfangreich ist. -/
theorem genehmigungsfrei_gdw (v : Vorhaben) :
    genehmigungsfrei v = .ja ↔ p19 v = true ∧ (v.unterLeitungP20 = true ∨ v.leitungNichtErforderlich = true) ∧
      v.nichtUmfangreich = .ja := by
  unfold genehmigungsfrei
  cases hp : p19 v <;> cases h1 : v.unterLeitungP20 <;> cases h2 : v.leitungNichtErforderlich <;> simp

/-- Muster: kleiner Zubau unter Leitung einer Person nach § 20, alles erfüllt. -/
def musterVorhaben : Vorhaben :=
  { nichtUmfangreich := .ja, unterLeitungP20 := true, leitungNichtErforderlich := false,
    regelnDerTechnik := true, dritteBeruehrt := false, arbeitnehmerschutzEntgegen := false }

/-- Jede Voraussetzung einzeln kippt das Ergebnis; ein umfangreiches Vorhaben ist nie frei. -/
theorem genehmigungsfrei_faelle :
    genehmigungsfrei musterVorhaben = .ja ∧
    genehmigungsfrei { musterVorhaben with regelnDerTechnik := false } = .nein ∧
    genehmigungsfrei { musterVorhaben with dritteBeruehrt := true } = .nein ∧
    genehmigungsfrei { musterVorhaben with arbeitnehmerschutzEntgegen := true } = .nein ∧
    genehmigungsfrei { musterVorhaben with unterLeitungP20 := false } = .nein ∧
    genehmigungsfrei { musterVorhaben with unterLeitungP20 := false, leitungNichtErforderlich := true } = .ja ∧
    genehmigungsfrei { musterVorhaben with nichtUmfangreich := .nein } = .nein ∧
    genehmigungsfrei { musterVorhaben with nichtUmfangreich := .offen } = .offen := by decide

/-- § 18 Abs 3: Die Änderung eines Sicherheitsbauteiles ist frei, wenn die Analyse einer Person nach § 20 die vier Punkte der Z 1
bestätigt, die Behörde informiert ist (Z 2) und die Leitung stimmt (Z 3). `behoerdeVerlangtVerfahren`: Die Behörde hat nach Z 2
ein Genehmigungsverfahren verlangt. `p19Erfuellt`: die weiteren Voraussetzungen des § 19 (für Baumaßnahmen nach § 18). -/
def sicherheitsbauteilFrei (p19Erfuellt erfuelltUnion beschraenkt keineRueckwirkung keinBrandschutz analyseP20 informiert
    behoerdeVerlangtVerfahren leitungP20 : Bool) : Bool :=
  p19Erfuellt && analyseP20 && erfuelltUnion && beschraenkt && keineRueckwirkung && keinBrandschutz && informiert &&
    !behoerdeVerlangtVerfahren && leitungP20

/-- § 18 Abs 3: alles muss erfüllt sein; die Behörde kann die Maßnahme einem Verfahren unterwerfen. -/
theorem sicherheitsbauteil_faelle :
    sicherheitsbauteilFrei true true true true true true true false true = true ∧
    sicherheitsbauteilFrei false true true true true true true false true = false ∧
    sicherheitsbauteilFrei true true true true false true true false true = false ∧
    sicherheitsbauteilFrei true true true false true true true false true = false ∧
    sicherheitsbauteilFrei true true false true true true true false true = false ∧
    sicherheitsbauteilFrei true false true true true true true false true = false ∧
    sicherheitsbauteilFrei true true true true true false true false true = false ∧
    sicherheitsbauteilFrei true true true true true true false false true = false ∧
    sicherheitsbauteilFrei true true true true true true true true true = false ∧
    sicherheitsbauteilFrei true true true true true true true false false = false := by decide

/-- § 20 Abs 1 und 2: die Voraussetzungen für das Verzeichnis. `praxisMonate`: Erfahrung bei Projektierung, Bau oder Betrieb
von Seilbahnen nach § 2 Abs 2 Z 1 und 2 bei einem inländischen Unternehmen oder einem gleichzuhaltenden (EU, EWR, Schweiz mit
gleichwertigem Sicherheitsstandard), mindestens zwei Jahre (Z 2). Ziviltechniker einschlägiger Fachgebiete erfüllen die
Voraussetzungen des Abs 1 jedenfalls; Bedenken gegen Verlässlichkeit oder Eignung bleiben auch bei ihnen zu prüfen (Lesart:
‚Voraussetzungen‘ meint Z 1 bis 3). -/
def erfuelltP20 (ziviltechnikerEinschlaegig studium : Bool) (praxisMonate : Nat) (vorschriftenkenntnis : Bool)
    (bedenken : Wertung) : Wertung :=
  if ziviltechnikerEinschlaegig || (studium && decide (24 ≤ praxisMonate) && vorschriftenkenntnis) then bedenken.nicht
  else .nein

/-- § 20 Abs 1 Z 2: die Grenze liegt bei 24 Monaten. -/
theorem p20_grenzen :
    erfuelltP20 false true 24 true .nein = .ja ∧ erfuelltP20 false true 23 true .nein = .nein ∧
    erfuelltP20 false false 60 true .nein = .nein ∧ erfuelltP20 false true 24 false .nein = .nein ∧
    erfuelltP20 false true 24 true .ja = .nein ∧ erfuelltP20 false true 24 true .offen = .offen ∧
    erfuelltP20 true false 0 false .nein = .ja ∧ erfuelltP20 true false 0 false .ja = .nein := by decide

/-! ## Konzession (§§ 22, 23, 24) -/

/-- Eine Verurteilung eines zur Vertretung nach außen befugten Organs. -/
structure Verurteilung where
  /-- Gericht, rechtskräftig, mit Vorsatz begangene Handlung. -/
  rechtskraeftigVorsatz : Bool
  /-- Verhängte Freiheitsstrafe in Monaten. -/
  freiheitsstrafeMonate : Nat
  /-- Getilgt oder der Beschränkung der Auskunft unterliegend. -/
  getilgtOderBeschraenkt : Bool

/-- § 22 Abs 2 Z 1: ‚mehr als einjährige‘ Freiheitsstrafe, weder getilgt noch beschränkt. -/
def bedenkenAusVerurteilung (u : Verurteilung) : Bool :=
  u.rechtskraeftigVorsatz && decide (12 < u.freiheitsstrafeMonate) && !u.getilgtOderBeschraenkt

/-- § 22 Abs 2: Bedenken gegen die Zuverlässigkeit. Liegen die genannten Fälle nicht vor, bleibt die Frage offen
(‚insbesondere‘). -/
def bedenken (urteile : List Verurteilung) (schwererVerstossErkenntnis : Bool) (sonstige : Wertung) : Wertung :=
  if urteile.any bedenkenAusVerurteilung || schwererVerstossErkenntnis then .ja else sonstige

/-- § 22 Abs 2: die zwei genannten Fälle genügen. -/
theorem bedenken_genannt (urteile : List Verurteilung) (u : Verurteilung) (h : u ∈ urteile)
    (hu : bedenkenAusVerurteilung u = true) (w : Wertung) : bedenken urteile false w = .ja := by
  have : urteile.any bedenkenAusVerurteilung = true := List.any_eq_true.2 ⟨u, h, hu⟩
  simp [bedenken, this]

/-- § 22 Abs 2 ‚insbesondere‘: Ohne die genannten Fälle folgt nichts; die sonstige Wertung entscheidet. -/
theorem bedenken_nur_hinreichend (w : Wertung) : bedenken [] false w = w := by simp [bedenken]

/-- § 22 Abs 2 Z 1: genau zwölf Monate sind nicht mehr als ein Jahr. -/
theorem verurteilung_grenzen :
    bedenkenAusVerurteilung ⟨true, 13, false⟩ = true ∧ bedenkenAusVerurteilung ⟨true, 12, false⟩ = false ∧
    bedenkenAusVerurteilung ⟨true, 13, true⟩ = false ∧ bedenkenAusVerurteilung ⟨false, 36, false⟩ = false := by decide

example : bedenken [⟨true, 18, false⟩] false .offen = .ja := by
  exact bedenken_genannt _ ⟨true, 18, false⟩ (by simp) (by decide) _

/-- § 23 Abs 1: Die Konzession ist zu erteilen, wenn öffentliche Interessen nicht entgegenstehen oder das Interesse an der Bahn
überwiegt, und keine Bedenken gegen die Zuverlässigkeit bestehen. Lesart: Die Bedenken gegen die Zuverlässigkeit werden auf beide Fälle des § 23 Abs 1 angewandt. -/
def konzessionZuErteilen (interessenEntgegen interesseUeberwiegt zuverlaessigkeitBedenken : Wertung) : Wertung :=
  Wertung.und (Wertung.oder interessenEntgegen.nicht interesseUeberwiegt) zuverlaessigkeitBedenken.nicht

/-- § 23 Abs 1: Bedenken gegen die Zuverlässigkeit schließen die Konzession aus, auch bei überwiegendem Interesse. -/
theorem konzession_bedenken (e u : Wertung) : konzessionZuErteilen e u .ja = .nein := by
  cases e <;> cases u <;> decide

example : konzessionZuErteilen .nein .nein .nein = .ja ∧ konzessionZuErteilen .ja .ja .nein = .ja ∧
    konzessionZuErteilen .ja .nein .nein = .nein ∧ konzessionZuErteilen .nein .offen .offen = .offen := by decide

/-- § 23 Abs 2: die Frist zur Stellungnahme in Tagen ist höchstens drei Wochen (21 Tage). Ob sie angemessen ist, sagt die Zahl
allein nicht. -/
def stellungnahmefristBisDreiWochen (tage : Nat) : Bool := decide (tage ≤ 21)

example : stellungnahmefristBisDreiWochen 21 = true ∧ stellungnahmefristBisDreiWochen 22 = false := by decide

/-- § 24 Abs 1 Z 10: Die Strafregisterbescheinigung darf höchstens drei Monate alt sein. `antrag` ist der Tag des Antrags
(Lesart: auf ihn bezieht sich ‚zurückliegen‘). Es ist ein Alter, keine Handlungsfrist: Der Tag rückt nicht. -/
def bescheinigungAktuell (ausgestellt antrag : Datum) : Bool :=
  Datum.le ausgestellt antrag && Datum.le antrag (ausgestellt.plusMonate 3)

/-- § 24 Abs 1 Z 10: am Tag drei Monate danach noch, einen Tag später nicht. -/
theorem bescheinigung_grenzen :
    bescheinigungAktuell ⟨2030, 1, 15⟩ ⟨2030, 4, 15⟩ = true ∧ bescheinigungAktuell ⟨2030, 1, 15⟩ ⟨2030, 4, 16⟩ = false ∧
    bescheinigungAktuell ⟨2029, 11, 30⟩ ⟨2030, 2, 28⟩ = true ∧ bescheinigungAktuell ⟨2029, 11, 30⟩ ⟨2030, 3, 1⟩ = false := by
  decide +kernel

/-! ## Bauverfahren (§§ 38, 43 Abs 1) -/

/-- § 38: Auflagedauer des Bauentwurfes in Tagen: mindestens 14; hat die Behörde aus öffentlichen Interessen abgekürzt (‚kann‘),
mindestens 7. -/
def auflageAusreichend (tage : Nat) (abkuerzungGeboten behoerdeHatAbgekuerzt : Bool) : Bool :=
  decide (14 ≤ tage) || (abkuerzungGeboten && behoerdeHatAbgekuerzt && decide (7 ≤ tage))

/-- § 38: beide Untergrenzen; ohne tatsächliche Abkürzung bleiben 14 Tage. -/
theorem auflage_grenzen :
    auflageAusreichend 14 false false = true ∧ auflageAusreichend 13 false false = false ∧
    auflageAusreichend 7 true true = true ∧ auflageAusreichend 6 true true = false ∧
    auflageAusreichend 7 true false = false ∧ auflageAusreichend 7 false true = false := by decide

/-- § 43 Abs 1: Bauarbeiten vor Erteilung der Baugenehmigung sind unzulässig. `genehmigt` ist der Tag der Erteilung;
`genehmigungsfreiP18` sind Vorhaben, die keine Baugenehmigung brauchen (§§ 17, 18). -/
def baubeginnZulaessig (genehmigungsfreiP18 : Bool) (genehmigt : Option Datum) (beginn : Datum) : Bool :=
  genehmigungsfreiP18 ||
    match genehmigt with
    | none => false
    | some g => Datum.le g beginn

example : baubeginnZulaessig false (some ⟨2030, 5, 1⟩) ⟨2030, 5, 1⟩ = true ∧
    baubeginnZulaessig false (some ⟨2030, 5, 1⟩) ⟨2030, 4, 30⟩ = false ∧
    baubeginnZulaessig false none ⟨2030, 5, 1⟩ = false ∧ baubeginnZulaessig true none ⟨2030, 5, 1⟩ = true := by decide +kernel

/-! ## Bauverbots- und Gefährdungsbereich (§§ 53, 54, 56) -/

/-- § 53: Liegt ein seilbahnfremdes Bauwerk im Bauverbotsbereich? `abstandCm` ist die kleinste Entfernung zum äußeren Seilstrang
(Standseilbahn: zur äußeren Schiene) oder zu einem Stationsobjekt in Zentimetern. -/
def imBauverbotsbereich (abstandCm : Nat) : Bool := decide (abstandCm ≤ 1200)

/-- § 53: zwölf Meter gehören dazu (Lesart von ‚bis‘). -/
theorem bauverbot_grenzen : imBauverbotsbereich 1200 = true ∧ imBauverbotsbereich 1201 = false ∧ imBauverbotsbereich 0 = true := by
  decide

/-- Ergebnis nach §§ 53, 54. -/
inductive Bauverbot where
  /-- Außerhalb des Bereichs: § 53 verbietet nicht. -/
  | nichtBetroffen
  /-- § 54 Satz 2: Einigung und Bestätigung, keine Ausnahmebewilligung vom Bauverbot nötig; eine Bewilligung nach § 56 im
  Gefährdungsbereich oder nach anderen Gesetzen bleibt davon unberührt. -/
  | ohneBewilligungZulaessig
  /-- § 54 Satz 1: mit Bewilligung der Behörde. -/
  | zulaessigMitBewilligung
  /-- § 53: verboten. -/
  | verboten
  deriving DecidableEq, Repr

/-- §§ 53, 54: `einigung` zwischen Unternehmen und Anrainer, `sicherheitBestaetigt` durch das Unternehmen. -/
def bauverbot (abstandCm : Nat) (einigung sicherheitBestaetigt bewilligung : Bool) : Bauverbot :=
  if !imBauverbotsbereich abstandCm then .nichtBetroffen
  else if einigung && sicherheitBestaetigt then .ohneBewilligungZulaessig
  else if bewilligung then .zulaessigMitBewilligung
  else .verboten

/-- § 54 Satz 2: Einigung ohne Bestätigung reicht nicht. -/
theorem ausnahme_einigung_ohne_bestaetigung (cm : Nat) (h : cm ≤ 1200) :
    bauverbot cm true false false = .verboten := by
  simp [bauverbot, imBauverbotsbereich, h]

example : bauverbot 500 true false false = .verboten := ausnahme_einigung_ohne_bestaetigung _ (by decide)
example : bauverbot 500 true true false = .ohneBewilligungZulaessig ∧ bauverbot 500 false true true = .zulaessigMitBewilligung ∧
    bauverbot 500 false true false = .verboten ∧ bauverbot 1500 false false false = .nichtBetroffen := by decide

/-- § 56 Abs 1 Satz 2: Die Bewilligung im Gefährdungsbereich entfällt, wenn (1) nach einer anderen Vorschrift bewilligt wurde,
(2) das Seilbahnunternehmen Partei oder Beteiligte war, (3) seinen Einwendungen wegen Gefährdung Rechnung getragen wurde und
(4) eine fachkundige Beurteilung erfolgte. Die Ausnahme gilt nur für ein Bauwerk oder eine andere Anlage, nicht für die Lagerung
oder Verarbeitung explosiver oder brennbarer Stoffe. -/
def bewilligungGefaehrdungsbereichNoetig (bauwerkOderAnlage gefaehrdungMoeglich andereBewilligung parteistellung
    einwendungenBeruecksichtigt fachkundigBeurteilt : Bool) : Bool :=
  gefaehrdungMoeglich &&
    !(bauwerkOderAnlage && andereBewilligung && parteistellung && einwendungenBeruecksichtigt && fachkundigBeurteilt)

/-- § 56 Abs 1: alle vier Bedingungen sind nötig; das Lagern fällt nie unter die Ausnahme. -/
theorem gefaehrdungsbereich_faelle :
    bewilligungGefaehrdungsbereichNoetig true true true true true true = false ∧
    bewilligungGefaehrdungsbereichNoetig true true false true true true = true ∧
    bewilligungGefaehrdungsbereichNoetig true true true false true true = true ∧
    bewilligungGefaehrdungsbereichNoetig true true true true false true = true ∧
    bewilligungGefaehrdungsbereichNoetig true true true true true false = true ∧
    bewilligungGefaehrdungsbereichNoetig false true true true true true = true ∧
    bewilligungGefaehrdungsbereichNoetig false false false false false false = false := by decide

/-! ## Geltungsbeginn -/

/-- § 18 Abs 1 und § 19 am Stichtag. -/
def genehmigungsfreiZum (stichtag : Datum) (v : Vorhaben) : Option Wertung :=
  if geltend stichtag then some (genehmigungsfrei v) else none

/-- § 22 Abs 2 am Stichtag: vor dem 1. Dezember 2018 stand der Fall nicht im Gesetz. -/
def bedenkenZum (stichtag : Datum) (urteile : List Verurteilung) (schwererVerstossErkenntnis : Bool) (sonstige : Wertung) :
    Option Wertung :=
  if geltend stichtag then some (bedenken urteile schwererVerstossErkenntnis sonstige) else none

/-- § 23 Abs 1 am Stichtag. -/
def konzessionZum (stichtag : Datum) (e u z : Wertung) : Option Wertung :=
  if geltend stichtag then some (konzessionZuErteilen e u z) else none

/-- § 24 Abs 1 Z 10 am Antragstag. -/
def bescheinigungZum (ausgestellt antrag : Datum) : Option Bool :=
  if geltend antrag then some (bescheinigungAktuell ausgestellt antrag) else none

/-- § 38 am Stichtag. -/
def auflageZum (stichtag : Datum) (tage : Nat) (abkuerzungGeboten behoerdeHatAbgekuerzt : Bool) : Option Bool :=
  if geltend stichtag then some (auflageAusreichend tage abkuerzungGeboten behoerdeHatAbgekuerzt) else none

/-- § 56 Abs 1 am Stichtag (Tag der Bauausführung oder Lagerung): vom 22. November 2003 bis 30. November 2018 ohne die
Bedingung der fachkundigen Beurteilung (`NOR40046184`); davor `none`. -/
def gefaehrdungsbereichZum (stichtag : Datum) (bauwerkOderAnlage gefaehrdungMoeglich andereBewilligung parteistellung
    einwendungenBeruecksichtigt fachkundigBeurteilt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2003, 11, 22⟩ then none
  else some (bewilligungGefaehrdungsbereichNoetig bauwerkOderAnlage gefaehrdungMoeglich andereBewilligung parteistellung
    einwendungenBeruecksichtigt (fachkundigBeurteilt || !geltend stichtag))

/-- Die Grenze liegt am 1. Dezember 2018. -/
theorem geltung_grenzen :
    gefaehrdungsbereichZum ⟨2018, 11, 30⟩ true true true true true false = some false ∧
    gefaehrdungsbereichZum ⟨2018, 12, 1⟩ true true true true true false = some true ∧
    gefaehrdungsbereichZum ⟨2003, 11, 21⟩ true true true true true false = none ∧
    bedenkenZum ⟨2018, 11, 30⟩ [] true .offen = none ∧ bedenkenZum ⟨2018, 12, 1⟩ [] true .offen = some .ja ∧
    genehmigungsfreiZum ⟨2018, 11, 30⟩ musterVorhaben = none ∧ genehmigungsfreiZum ⟨2030, 1, 1⟩ musterVorhaben = some .ja ∧
    konzessionZum ⟨2018, 11, 30⟩ .nein .nein .nein = none ∧ auflageZum ⟨2030, 1, 1⟩ 14 false false = some true ∧
    bescheinigungZum ⟨2018, 10, 1⟩ ⟨2018, 11, 30⟩ = none := by decide +kernel

end AustrianLawLean.SeilbG.Genehmigung
