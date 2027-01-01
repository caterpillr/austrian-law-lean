import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Leistungsfeststellung (§§ 81 bis 90 BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 81 (`NOR40034428`), § 81a (`NOR12107868`), § 82 (`NOR40137667`), § 83 (`NOR40103587`), § 84 (`NOR40030937`),
§ 85 (`NOR12098889`), § 86 (`NOR12107872`), § 87 (`NOR40145321`), § 88 (`NOR40159597`), § 89 (`NOR40230007`), § 90 (`NOR40030939`).
Die Fassungen zum 1. Jänner 2029 lauten gleich; eine Novelle vom Dezember 2026 zu diesen Paragrafen ist nicht kundgemacht.
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter).

Zitate:
* **§ 81 Abs 1 Z 3 BDG:** „trotz zweimaliger nachweislicher Ermahnung, wobei die zweite Ermahnung frühestens drei Monate und spätestens fünf
  Monate nach der ersten zu erfolgen hat, nicht aufgewiesen“
* **§ 83 Abs 4 BDG:** „… nach § 81a Abs. 1 nicht mindestens während 13 Wochen, … nach § 81a Abs. 2 nicht mindestens während sieben Wochen
  Dienst versehen hat.“
* **§ 87 Abs 3 BDG:** „… binnen zwei Wochen nach Zustellung dieser Mitteilung an den Beamten bei der Leistungsfeststellungskommission die
  Leistungsfeststellung zu beantragen.“
* **§ 87 Abs 5 BDG:** „Die Leistungsfeststellungskommission hat über Anträge auf Leistungsfeststellung binnen sechs Wochen mit Bescheid zu
  erkennen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §87" --gericht Vwgh --text` (188 Treffer, die ersten zehn gezeigt, vier gelesen).
* **VwGH 2004/09/0211 (ECLI:AT:VWGH:2006:2004090211.X04, Stammrechtssatz):** Die Frist des § 87 Abs 5 tritt an die Stelle der sonst
  anwendbaren Frist des § 73 Abs 1 AVG.
Zu §§ 81 bis 86 und 88 bis 90 nicht abgefragt.

## Annahmen und Lesarten

* § 81 Abs 1 Z 3: Der Abstand der Ermahnungen wird nach Monaten mit Klemmregel gerechnet; beide Grenzen gehören dazu.
* § 85 Abs 1, § 86 Abs 1 und 2, § 87 Abs 3 und 4: Fristen für Handlungen gegenüber der Behörde rücken nach § 33 Abs 2 AVG (§ 1 DVG); § 87 Abs 1 und 5
  (Fristen der Behörde) werden nicht verschoben, ihre Überschreitung berechnet § 87 Abs 4 vom rechnerischen Ende.

## Nicht modelliert

* Der Arbeitserfolg selbst, die näheren Merkmale nach § 81 Abs 2 (Verordnungen der Bundesministerien, nicht gelesen) und die Wertung, ob ein
  Bericht zutrifft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 90 BDG (Leistungsfeststellung, Verfahren, Kommission), VwGH 2004/09/0211 | `bdg_mindestdienstzeit_beurteilungszeitraum`, `bdg_zweite_ermahnung_fenster`, `bdg_kommission_antrag_zwei_wochen`

namespace AustrianLawLean.BDG.Leistungsfeststellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)

/-! ## Gegenstand und Zeitraum (§§ 81 bis 82) -/

/-- Die drei Ergebnisse des § 81 Abs 1. -/
inductive Ergebnis where
  /-- Z 1: durch besondere Leistungen erheblich überschritten. -/
  | erheblichUeberschritten
  /-- Z 2: aufgewiesen. -/
  | aufgewiesen
  /-- Z 3: trotz zweimaliger Ermahnung nicht aufgewiesen. -/
  | nichtAufgewiesen
  deriving DecidableEq, Repr

/-- § 81 Abs 3: Ohne andere Feststellung gilt „aufgewiesen“.
    @key p81/abs3 @key p81/abs1/s1/satz1 -/
def geltendesErgebnis (f : Option Ergebnis) : Ergebnis := f.getD .aufgewiesen

example : geltendesErgebnis none = .aufgewiesen ∧ geltendesErgebnis (some .nichtAufgewiesen) = .nichtAufgewiesen := by decide

/-- § 81 Abs 1 Z 3: Liegt die zweite Ermahnung frühestens drei und spätestens fünf Monate nach der ersten?
    @key p81/abs1/z3 -/
def zweiteErmahnungImFenster (erste zweite : Datum) : Bool :=
  Datum.le (Datum.plusMonate erste 3) zweite && Datum.le zweite (Datum.plusMonate erste 5)

/-- Befund: Vor drei und nach fünf Monaten zählt die zweite Ermahnung nicht. -/
theorem bdg_zweite_ermahnung_fenster : zweiteErmahnungImFenster ⟨2027, 1, 10⟩ ⟨2027, 4, 9⟩ = false ∧
    zweiteErmahnungImFenster ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = true ∧ zweiteErmahnungImFenster ⟨2027, 1, 10⟩ ⟨2027, 6, 10⟩ = true ∧
    zweiteErmahnungImFenster ⟨2027, 1, 10⟩ ⟨2027, 6, 11⟩ = false := by decide +kernel

/-- § 81a Abs 2: Beurteilungszeitraum für Z 3: von der ersten Ermahnung bis drei Monate nach der zweiten (Anfang und Ende).
    @key p81a/abs2 -/
def zeitraumZ3 (erste zweite : Datum) : Datum × Datum := (erste, Datum.plusMonate zweite 3)

/-- § 81a Abs 1: Für Z 1 und 2 das vorangegangene Kalenderjahr.
    @key p81a/abs1 -/
def beurteilungsjahr (jahrDerFeststellung : Nat) : Nat := jahrDerFeststellung - 1

example : zeitraumZ3 ⟨2027, 1, 10⟩ ⟨2027, 4, 30⟩ = (⟨2027, 1, 10⟩, ⟨2027, 7, 30⟩) ∧ beurteilungsjahr 2028 = 2027 := by decide +kernel

/-- § 82 Abs 2: Nach Z 3 ist für den anschließenden Zeitraum von sechs Monaten neu festzustellen (Anfang und Ende).
    @key p82/abs2 -/
def neuerZeitraumNachZ3 (endeBeurteilung : Datum) : Datum × Datum :=
  (Datum.folgetag endeBeurteilung, Datum.plusMonate endeBeurteilung 6)

example : neuerZeitraumNachZ3 ⟨2027, 7, 30⟩ = (⟨2027, 7, 31⟩, ⟨2028, 1, 30⟩) := by decide +kernel

/-- § 82 Abs 1 und 3: Was gilt? Z 1 und 2 bis zur neuerlichen Feststellung; nach Versetzung oder Verwendungsänderung wegen Z 3 gilt Z 2.
    @key p82/abs1 @key p82/abs3 -/
def wirksam (alt : Ergebnis) (neuFestgestellt : Option Ergebnis) (versetztWegenZ3 : Bool) : Ergebnis :=
  match neuFestgestellt with
  | some e => e
  | none => if versetztWegenZ3 && alt == .nichtAufgewiesen then .aufgewiesen else alt

example : wirksam .erheblichUeberschritten none false = .erheblichUeberschritten ∧
    wirksam .aufgewiesen (some .erheblichUeberschritten) false = .erheblichUeberschritten ∧
    wirksam .nichtAufgewiesen none true = .aufgewiesen ∧ wirksam .nichtAufgewiesen none false = .nichtAufgewiesen ∧
    wirksam .erheblichUeberschritten none true = .erheblichUeberschritten := by decide

/-! ## Zulässigkeit (§ 83) -/

/-- Grund nach § 83 Abs 1. -/
inductive Grund where
  /-- Z 1: Einfluss auf Bezüge oder dienst- und besoldungsrechtliche Stellung möglich. -/
  | einfluss
  /-- Z 2: Ernennung in die Dienstklasse IV in den Verwendungsgruppen B, C, W 1, W 2, H 2. -/
  | ernennungDklIV
  /-- Z 3: Fall des § 82 Abs 2. -/
  | nachZ3
  /-- Keiner. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 83 Abs 4: Genug Dienst im Beurteilungszeitraum? 13 Wochen beim Kalenderjahr, sieben bei Z 3; ohne Mindestzeit nach § 82 Abs 2.
    @key p83/abs4/satz1 @key p83/abs4/z1 @key p83/abs4/z2 @key p83/abs4/s1/satz1 @key p83/abs4/s1/satz2 -/
def genugDienst (z3Zeitraum nachParagraf82Abs2 : Bool) (wochen : Nat) : Bool :=
  nachParagraf82Abs2 || decide ((if z3Zeitraum then 7 else 13) ≤ wochen)

/-- Befund: 13 Wochen Dienst für das Kalenderjahr, sieben Wochen für die Feststellung nach Ermahnungen. -/
theorem bdg_mindestdienstzeit_beurteilungszeitraum : genugDienst false false 13 = true ∧ genugDienst false false 12 = false ∧
    genugDienst true false 7 = true ∧ genugDienst true false 6 = false ∧ genugDienst true true 0 = true := by decide

/-- § 83 Abs 1: Zulässigkeit der Feststellung nach § 81 Abs 1 Z 1 oder 2 (Z 3 hat ihr eigenes Verfahren).
    @key p83/abs1/satz1 @key p83/abs1/z1 @key p83/abs1/z2 @key p83/abs1/z3 -/
def zulaessig83 (g : Grund) (genug : Bool) : Bool := g != .keiner && genug

example : zulaessig83 .einfluss true = true ∧ zulaessig83 .ernennungDklIV true = true ∧ zulaessig83 .nachZ3 true = true ∧
    zulaessig83 .keiner true = false ∧ zulaessig83 .einfluss false = false := by decide

/-- § 83 Abs 2: Jahr der Feststellung nach Z 1 bei Einfluss im Jahr `einflussjahr`: das Vorjahr, oder das Einflussjahr selbst, wenn sie noch
    wirken kann.
    @key p83/abs2/satz1 @key p83/abs2/satz2 -/
def jahrZulaessig83Z1 (jahr einflussjahr : Nat) (kannNochWirken : Bool) : Bool :=
  decide (jahr + 1 = einflussjahr) || (kannNochWirken && decide (jahr = einflussjahr))

example : jahrZulaessig83Z1 2027 2028 false = true ∧ jahrZulaessig83Z1 2028 2028 true = true ∧ jahrZulaessig83Z1 2028 2028 false = false ∧
    jahrZulaessig83Z1 2026 2028 true = false := by decide

/-- § 83 Abs 3: Jahr der Feststellung nach Z 2: das Jahr nach der Ernennung; ist sie dann nach Abs 4 unzulässig, das erste spätere zulässige Jahr,
    wenn sie noch auf die Beförderung in die Dienstklasse V wirken kann.
    @key p83/abs3/satz1 @key p83/abs3/satz2 -/
def jahrZulaessig83Z2 (jahr ernennungsjahr : Nat) (imFolgejahrUnzulaessig erstesWiederZulaessiges kannAufDklVWirken : Bool) : Bool :=
  decide (jahr = ernennungsjahr + 1) && !imFolgejahrUnzulaessig
    || (imFolgejahrUnzulaessig && erstesWiederZulaessiges && decide (ernennungsjahr + 1 < jahr) && kannAufDklVWirken)

example : jahrZulaessig83Z2 2028 2027 false false false = true ∧ jahrZulaessig83Z2 2028 2027 true false true = false ∧
    jahrZulaessig83Z2 2029 2027 true true true = true ∧ jahrZulaessig83Z2 2029 2027 true true false = false ∧
    jahrZulaessig83Z2 2029 2027 false true true = false ∧ jahrZulaessig83Z2 2029 2027 true false true = false ∧
    jahrZulaessig83Z2 2028 2027 true true true = false := by decide

/-! ## Bericht und Antrag (§§ 84 bis 86, 90) -/

/-- § 84 Abs 1 und 2: Muss der Vorgesetzte berichten? Z 1, wenn er meint, die zuletzt maßgebende Feststellung trifft nicht mehr zu, außer bei
    unverschuldeter vorübergehender Leistungsminderung; Z 2 im Fall des § 82 Abs 2.
    @key p84/abs1/satz1 @key p84/abs1/z1 @key p84/abs1/z2 @key p84/abs2 -/
def berichtspflicht (meintTrifftNichtZu voraussetzung82Abs2 : Bool) (unverschuldeteMinderung : Wertung) : Wertung :=
  if voraussetzung82Abs2 then .ja
  else if meintTrifftNichtZu then unverschuldeteMinderung.nicht else .nein

example : berichtspflicht true false .nein = .ja ∧ berichtspflicht true false .ja = .nein ∧ berichtspflicht true false .offen = .offen ∧
    berichtspflicht false false .nein = .nein ∧ berichtspflicht false true .ja = .ja := by decide

/-- § 84 Abs 1 Schlussteil: Bericht nach Z 2 innerhalb des ersten Monats nach Ablauf des Beurteilungszeitraums.
    @key p84/abs1/s1 -/
def berichtZ2Bis (endeBeurteilung : Datum) : Datum := Datum.plusMonate endeBeurteilung 1

/-- § 85 Abs 1 Satz 2 und § 86 Abs 2: Stellungnahme binnen zwei Wochen (§ 33 Abs 2 AVG); gilt für die Frist zu den Äußerungen (§ 85 Abs 2
    Satz 3) ebenso.
    @key p85/abs1/satz2 @key p85/abs2/satz3 @key p86/abs2 @key p86/abs3/satz2 -/
def stellungnahmeBis (beginn : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage beginn 14)

example : berichtZ2Bis ⟨2027, 7, 30⟩ = ⟨2027, 8, 30⟩ ∧ stellungnahmeBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    stellungnahmeBis ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- § 86 Abs 1: Antrag des Beamten auf Feststellung „erheblich überschritten“ im Jänner über das Vorjahr (Ende am 31. Jänner,
    verschoben nach § 33 Abs 2 AVG), wenn er dieser Meinung ist und sie nach
    § 83 nicht ausgeschlossen ist.
    @key p86/abs1 -/
def antrag86Zulaessig (meintUeberschritten nach83Ausgeschlossen : Bool) (antrag : Datum) (jahrBeurteilt : Nat) : Bool :=
  meintUeberschritten && !nach83Ausgeschlossen && Datum.le ⟨jahrBeurteilt + 1, 1, 1⟩ antrag
    && Datum.le antrag (Fristende.fristendeAvg33 ⟨jahrBeurteilt + 1, 1, 31⟩)

example : antrag86Zulaessig true false ⟨2029, 1, 31⟩ 2028 = true ∧ antrag86Zulaessig true false ⟨2027, 12, 31⟩ 2027 = false ∧
    antrag86Zulaessig true false ⟨2027, 2, 1⟩ 2026 = true ∧ antrag86Zulaessig true false ⟨2027, 2, 2⟩ 2026 = false ∧
    antrag86Zulaessig true false ⟨2028, 1, 1⟩ 2027 = true ∧ antrag86Zulaessig true false ⟨2028, 1, 31⟩ 2027 = true ∧ antrag86Zulaessig true false ⟨2028, 2, 1⟩ 2027 = false ∧
    antrag86Zulaessig true false ⟨2027, 1, 5⟩ 2027 = false ∧ antrag86Zulaessig false false ⟨2028, 1, 2⟩ 2027 = false ∧
    antrag86Zulaessig true true ⟨2028, 1, 2⟩ 2027 = false := by decide +kernel

/-- § 90: Bericht vor der Definitivstellung, ob der provisorische Beamte den zu erwartenden Arbeitserfolg aufweist.
    @key p90/t1 -/
def berichtVorDefinitivstellung (provisorisch definitivstellungSteht : Bool) : Bool := provisorisch && definitivstellungSteht

example : berichtVorDefinitivstellung true true = true ∧ berichtVorDefinitivstellung false true = false ∧
    berichtVorDefinitivstellung true false = false := by decide

/-! ## Mitteilung und Kommission (§ 87) -/

/-- § 87 Abs 1: Frist der Dienstbehörde: vier Wochen ab Einlangen des Berichts oder Antrags (nicht verschoben).
    @key p87/abs1/satz1 @key p87/abs1/satz2 -/
def mitteilungBis (einlangen : Datum) : Datum := Datum.plusTage einlangen 28

example : mitteilungBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

/-- § 87 Abs 2: Wird das mitgeteilte Ergebnis endgültig? Es ist kein Bescheid; es gilt als Leistungsfeststellung, wenn es dem Antrag entspricht,
    der Beamte schriftlich zustimmt oder niemand fristgerecht die Kommission anruft (`angerufenBisher`: eine Seite hat angerufen;
    `fristAbgelaufen`).
    @key p87/abs2/satz1 @key p87/abs2/satz2 @key p87/abs2/z1 @key p87/abs2/z2/satz1 @key p87/abs2/z2/lita @key p87/abs2/z2/litb -/
def endgueltig (traegtAntragRechnung schriftlichZugestimmt angerufenFristgerecht fristAbgelaufen : Bool) : Bool :=
  traegtAntragRechnung || schriftlichZugestimmt || (!angerufenFristgerecht && fristAbgelaufen)

example : endgueltig true false true false = true ∧ endgueltig false true false false = true ∧ endgueltig false false false true = true ∧
    endgueltig false false true true = false ∧ endgueltig false false false false = false := by decide

/-- § 87 Abs 3: Antrag bei der Kommission binnen zwei Wochen nach Zustellung an den Beamten (§ 33 Abs 2 AVG), Beamter und Dienstbehörde.
    @key p87/abs3 -/
def antragKommissionBis (zustellung : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage zustellung 14)

/-- Befund: Zwei Wochen ab Zustellung; ein Ende am Wochenende rückt auf den nächsten Werktag. -/
theorem bdg_kommission_antrag_zwei_wochen : antragKommissionBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    antragKommissionBis ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- § 87 Abs 4: Versäumt die Dienstbehörde die Frist des Abs 1, kann der Beamte binnen zwei Wochen nach ihrem Ablauf die Kommission anrufen.
    @key p87/abs4 -/
def antragNachSaeumnisBis (einlangen : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage (mitteilungBis einlangen) 14)

example : antragNachSaeumnisBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 12⟩ := by decide +kernel

/-- § 87 Abs 5: Die Kommission erkennt binnen sechs Wochen ab Einlangen mit Bescheid; bei Säumnis ist § 73 Abs 2 und 3 AVG nicht anzuwenden.
    @key p87/abs5/satz1 @key p87/abs5/satz2 -/
def kommissionBis (einlangen : Datum) : Datum := Datum.plusTage einlangen 42

example : kommissionBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 12⟩ := by decide +kernel

/-- § 87 Abs 7: Aufhebung oder Abänderung von Bescheiden der Kommission nach § 13 Abs 1 DVG und § 68 Abs 2 AVG obliegt der Kommission, die den
    Bescheid erlassen hat.
    @key p87/abs7/satz1 @key p87/abs7/z1 @key p87/abs7/z2 @key p87/abs7/s1 -/
def kommissionFuerAbaenderungZustaendig (erlassendeKommission : Bool) (paragraf13DVGOder68Avg : Bool) : Wertung :=
  if paragraf13DVGOder68Avg then Wertung.ofBool erlassendeKommission else .offen

example : kommissionFuerAbaenderungZustaendig true true = .ja ∧ kommissionFuerAbaenderungZustaendig false true = .nein ∧
    kommissionFuerAbaenderungZustaendig true false = .offen := by decide

/-! ## Kommission (§§ 88, 89) -/

/-- § 88 Abs 2 Satz 2: Dauer der Bestellung in Jahren, mit Wirkung vom 1. Jänner.
    @key p88/abs2/satz2 -/
def bestellungsjahre : Nat := 5

/-- § 88 Abs 3: Bestellt der Zentralausschuss binnen eines Monats nach Aufforderung keine oder zu wenige, bestellt die Dienstbehördenleitung.
    @key p88/abs3 -/
def leitungBestellt (aufforderung tag : Datum) (genugBestellt : Bool) : Bool :=
  !genugBestellt && Datum.lt (Datum.plusMonate aufforderung 1) tag

example : bestellungsjahre = 5 ∧ leitungBestellt ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ false = false ∧
    leitungBestellt ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ false = true ∧ leitungBestellt ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ true = false := by decide +kernel

/-- § 88 Abs 5, 6 und 9: Senat aus Vorsitz (oder Stellvertretung) und zwei weiteren Mitgliedern, eines davon vom Zentralausschuss; wer bei der
    Berichterstattung mitgewirkt hat, enthält sich.
    @key p88/abs5/satz2 @key p88/abs6/satz2 @key p88/abs9 -/
def senatOrdnungsgemaess (vorsitz : Bool) (weitere vomZentralausschuss : Nat) (alsBerichterstatterMitgewirkt : Bool) : Bool :=
  vorsitz && decide (weitere = 2) && decide (1 ≤ vomZentralausschuss) && !alsBerichterstatterMitgewirkt

example : senatOrdnungsgemaess true 2 1 false = true ∧ senatOrdnungsgemaess false 2 1 false = false ∧ senatOrdnungsgemaess true 3 1 false = false ∧
    senatOrdnungsgemaess true 2 0 false = false ∧ senatOrdnungsgemaess true 2 1 true = false := by decide

/-- § 88 Abs 8: Beschluss mit Stimmenmehrheit ohne Enthaltung.
    @key p88/abs8/satz1 @key p88/abs8/satz2 -/
def beschlossen (ja nein enthaltungen : Nat) : Bool := decide (enthaltungen = 0) && decide (nein < ja)

example : beschlossen 2 1 0 = true ∧ beschlossen 1 2 0 = false ∧ beschlossen 2 0 1 = false ∧ beschlossen 1 1 0 = false := by decide

/-- § 89 Abs 1 und 2: Bestellbar sind Beamte des Dienststandes ohne anhängiges Disziplinarverfahren.
    @key p89/abs1 -/
def bestellbar (dienststand disziplinarverfahrenAnhaengig : Bool) : Bool := dienststand && !disziplinarverfahrenAnhaengig

example : bestellbar true false = true ∧ bestellbar true true = false ∧ bestellbar false false = false := by decide

/-- Anlässe des Ruhens und Endens der Mitgliedschaft (§ 89 Abs 3 und 4). -/
inductive Anlass89 where
  | disziplinarverfahren
  | suspendierung
  | ausserdienststellung
  /-- Urlaub oder Karenz von mehr als drei Monaten. -/
  | urlaubOderKarenzUeberDrei
  | dienstzuteilungAnderesRessort
  | wehrOderZivildienst
  | bestellungsdauerAbgelaufen
  | disziplinarstrafeRechtskraeftig
  | versetzungInsAusland
  | ausscheiden
  deriving DecidableEq, Repr

/-- Wirkung eines Anlasses auf die Mitgliedschaft. -/
inductive Wirkung where
  | ruht
  | endet
  deriving DecidableEq, Repr

/-- § 89 Abs 3 und 4: Ruht oder endet die Mitgliedschaft?
    @key p89/abs3 @key p89/abs4 -/
def mitgliedschaft : Anlass89 → Wirkung
  | .disziplinarverfahren | .suspendierung | .ausserdienststellung | .urlaubOderKarenzUeberDrei | .dienstzuteilungAnderesRessort
  | .wehrOderZivildienst => .ruht
  | _ => .endet

example : mitgliedschaft .disziplinarverfahren = .ruht ∧ mitgliedschaft .suspendierung = .ruht ∧
    mitgliedschaft .ausserdienststellung = .ruht ∧ mitgliedschaft .urlaubOderKarenzUeberDrei = .ruht ∧
    mitgliedschaft .dienstzuteilungAnderesRessort = .ruht ∧ mitgliedschaft .wehrOderZivildienst = .ruht ∧
    mitgliedschaft .bestellungsdauerAbgelaufen = .endet ∧ mitgliedschaft .disziplinarstrafeRechtskraeftig = .endet ∧
    mitgliedschaft .versetzungInsAusland = .endet ∧ mitgliedschaft .ausscheiden = .endet := by decide

/-- § 89 Abs 5: Abberufung ist Pflicht bei dauernder gesundheitlicher Unfähigkeit oder grober Verletzung oder dauernder Vernachlässigung der Pflichten.
    @key p89/abs5/satz1 @key p89/abs5/z1 @key p89/abs5/z2 -/
def abzuberufen (dauerndUnfaehig pflichtenGrobVerletztOderVernachlaessigt : Wertung) : Wertung :=
  dauerndUnfaehig.oder pflichtenGrobVerletztOderVernachlaessigt

example : abzuberufen .ja .nein = .ja ∧ abzuberufen .nein .ja = .ja ∧ abzuberufen .nein .nein = .nein ∧ abzuberufen .offen .nein = .offen := by
  decide

example : antragNachSaeumnisBis ⟨2027, 3, 3⟩ = ⟨2027, 4, 14⟩ := by decide +kernel

/-! ## Nicht gerechnet

@nicht-modelliert p83/abs1/z4: Anmerkung des RIS (Z 4 aufgehoben), kein Normsatz
@nicht-modelliert p81/abs1/satz1: Begriff der Leistungsfeststellung; die Ergebnisse stehen als Aufzählung im Typ
@nicht-modelliert p81/abs1/z1: Ergebnis der Aufzählung
@nicht-modelliert p81/abs1/z2: Ergebnis der Aufzählung
@nicht-modelliert p81/abs1/s1/satz2: Umfang und Wertigkeit der Leistungen maßgebend: Beurteilungsvorgabe
@nicht-modelliert p81/abs2/satz1: Verordnungsermächtigung für Merkmale der Beurteilung (Verordnungen nicht gelesen)
@nicht-modelliert p81/abs2/satz2: Vorgabe für die Verordnung
@nicht-modelliert p84/abs3: Begriff des Vorgesetzten (Dienstaufsicht oder Bestimmung durch die Dienstbehörde)
@nicht-modelliert p85/abs1/satz1: Mitteilung und Besprechung vor dem Bericht: Verfahrensgebot ohne Rechtsfolge
@nicht-modelliert p85/abs2/satz1: Weiterleitung im Dienstweg
@nicht-modelliert p85/abs2/satz2: Äußerung abweichender Meinung im Dienstweg
@nicht-modelliert p86/abs3/satz1: Weiterleitung im Dienstweg
@nicht-modelliert p87/abs5/satz3: Rechtsfolgenverweis: Devolution und Säumnisbeschwerde nach § 73 Abs 2 und 3 AVG sind ausgeschlossen
@nicht-modelliert p87/abs6: Anmerkung des RIS (aufgehoben), kein Normsatz
@nicht-modelliert p88/abs1: Einrichtung der Kommission bei jeder obersten Dienstbehörde
@nicht-modelliert p88/abs2/satz1: Zusammensetzung aus Vorsitz, Stellvertretung und Mitgliedern, ohne Zahl
@nicht-modelliert p88/abs2/satz3: Bestellung der zweiten Hälfte durch den Zentralausschuss
@nicht-modelliert p88/abs4: Unabhängigkeit der Mitglieder
@nicht-modelliert p88/abs5/satz1: Entscheidung in Senaten
@nicht-modelliert p88/abs5/satz3: Mehrfache Senatsmitgliedschaft zulässig
@nicht-modelliert p88/abs6/satz1: Soll-Vorschrift zu besonderen Fachkenntnissen
@nicht-modelliert p88/abs7/satz1: Senatsbildung durch den Vorsitz
@nicht-modelliert p88/abs7/satz2: Änderung der Senate nur bei unbedingtem Bedarf
@nicht-modelliert p88/abs8/satz3: Reihenfolge der Stimmabgabe
@nicht-modelliert p88/abs10: Sacherfordernisse und Kanzlei trägt die oberste Dienstbehörde
@nicht-modelliert p89/abs2: Pflicht, der Bestellung Folge zu leisten
@nicht-modelliert p89/abs6: Ergänzung durch Neubestellung im Bedarfsfall
-/

end AustrianLawLean.BDG.Leistungsfeststellung
