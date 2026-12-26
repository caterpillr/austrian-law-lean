import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bgld. GVG 2007: Fristen, Interessenten, Kaution, Grundbuch, Zwangsversteigerung und Strafen (§§ 6 bis 34)

Fassung: RIS, Burgenländisches Grundverkehrsgesetz 2007 (Bgld. GVG 2007), Gesetzesnummer 20000615, Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 6 (`LBG40007699`), § 7 (`LBG40007700`), § 8 (`LBG40007701`),
§ 9 (`LBG40007702`), § 10 (`LBG40007703`), § 12 (`LBG40015597`), § 14 (`LBG40007707`), § 16 (`LBG40007709`), § 18 (`LBG40015598`),
§ 19 (`LBG40015599`), § 21 (`LBG40015600`), § 22 (`LBG40007715`), § 23 (`LBG40015601`), § 28 (`LBG40007721`),
§ 32 (`LBG40015603`), § 33 (`LBG40007726`).

Zitate:
* **§ 6 Abs 2:** „Liegt der Preis für den Eigentumserwerb erheblich über dem ortsüblichen Verkehrswert, so ist der Erwerb
  ohne weiteres Verfahren nicht zuzulassen.“
* **§ 6 Abs 2:** „diese haben alle Personen, die Interesse für das Rechtsgeschäft haben, innerhalb von sechs Wochen
  namhaft zu machen.“
* **§ 8 Abs 2:** „Die Voraussetzung nach Abs. 1 Z 1 ist jedenfalls erfüllt, wenn in einer Gemeinde der Anteil der Gebäude
  mit Freizeitwohnsitzen an den Gebäuden insgesamt mehr als 15 % beträgt.“
* **§ 9 Abs 3:** „Die Erklärung ist innerhalb von drei Monaten nach Vertragsabschluss abzugeben.“
* **§ 14 Abs 1:** „bis zu 15 % des vereinbarten Entgelts oder, wenn kein Entgelt vereinbart ist, bis zu 72 700 Euro zu
  bemessen.“
* **§ 16 Abs 1:** „Die Parteien sind jedoch an das Rechtsgeschäft gebunden.“
* **§ 16 Abs 2:** „Mit der Versagung der Genehmigung wird das Rechtsgeschäft rückwirkend unwirksam.“
* **§ 21 Abs 3:** „Nach Ablauf von vier Monaten ab Einlangen des Antrags ist eine Versagung der Genehmigung durch die
  Grundverkehrsbehörde nicht mehr zulässig.“
* **§ 22 Abs 2:** „Zwischen Bekanntmachung des neuen Versteigerungstermins und der Versteigerung muss ein Zeitraum von
  mindestens sechs Monaten liegen.“
* **§ 28 Abs 2:** „Besteht der Rechtsgrund in einem Vertrag, so muss innerhalb von drei Monaten nach Vertragsabschluß der
  Antrag auf Genehmigung eingebracht werden.“
* **§ 32 Abs 3:** „In den Fällen des Abs. 1 beginnt eine Verjährung erst mit der Beseitigung des rechtswidrigen Zustands.“

## Geltungsbeginn

§ 33: „Auf die vor Inkrafttreten dieses Gesetzes abgeschlossenen Rechtsgeschäfte sowie auf bereits anhängige Verfahren
sind die Bestimmungen des Grundverkehrsgesetzes 1995, LGBl. Nr. 42/1996, zuletzt geändert durch das Gesetz LGBl.
Nr. 32/2001, anzuwenden.“ Das RIS führt die Bestimmungen ab dem 6. April 2007; die Fristfunktionen geben für frühere
Verträge `none`. §§ 18, 19, 21, 23 und 32 wurden mit 1. Jänner 2014 neu gefasst (LGBl. Nr. 79/2013); die Fassungen der
§§ 21 und 32 von 2008 unterscheiden sich in den hier gerechneten Zahlen und Fristen nicht. §§ 18, 19 und 23 sind in der
früheren Fassung nicht gelesen.
§ 33 knüpft an den Vertragsabschluss: Die Funktionen für Aufforderung, Benachrichtigung, Einlangen oder Bekanntmachung
prüfen nur deren Datum und setzen voraus, dass das Rechtsgeschäft seit dem 6. April 2007 abgeschlossen wurde.

## Lesarten

* Die Antrags- und Erklärungsfristen rechnet `Grundlagen.GrundverkehrFrist.antragsfrist` (Ende am freien Tag nach § 33
  Abs 2 AVG oder Art 5 EuFrÜb, sonst `offen`).
* Bei den Fristen der Behörde (§§ 21 bis 23) ist offen, ob ein Ende am freien Tag verschoben wird: zwischen rechnerischem
  und verschobenem Tag `offen`.
* Frühjahr 2020 (§§ 1, 2 und 6 COVID-19-VwBG): Berührt eine Frist den Zeitraum, ist das Ergebnis bis zum spätesten
  verlängerten Ende `offen` (Kopf von `Grundlagen.GrundverkehrFrist`).
* § 8 Abs 2 sagt nur, wann die Voraussetzung „jedenfalls“ erfüllt ist: Bis 15 % ist sie nicht schon verneint (`offen`).
  Die Freizeitwohnsitze in ausgewiesenen Erholungs- und Fremdenverkehrsgebieten sind vorher abgezogen (Eingabe).

## Nicht modelliert

Inzwischen abgebildet, auch wenn unten noch genannt: `BglGVG.Zwangsversteigerung` (§ 22 Abs 5 bis 7).

* § 13 (Auflagen), § 15 (Rechtsnachfolge), § 17 (Beilagen zum Grundbuchsgesuch), § 20 (Verständigungen), § 24 (Feilbietung),
  §§ 25 bis 27, 29 bis 31 (Behörden, Kommissionen, Abgaben), §§ 11 und 12 (ausländische Staatsangehörige).
* § 22 Abs 3 und 5 bis 7 (geringstes Gebot, Ausfall des neuen Termins, Wiederversteigerung), § 32 Abs 4 und 5 (Tat außerhalb
  des Landes, Versuch).
* Die Verjährungsfrist selbst (§ 31 VStG) und die Tilgung.
* Die Ausnahmen des § 32 Abs 1 Z 2 (Fälle des § 33 Abs 2 VStG) und Z 3 (Tat gerichtlich strafbar).
* Rechtsprechung: Die VwGH-Abfragen nach der Norm ergaben für die modellierten Fristen und Strafen keinen Rechtssatz;
  LVwG und OGH nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 34 Bgld. GVG 2007 (Fristen, Zwangsversteigerung, Strafen) | `interessenten_nur_bei_eintritt`, `versagung_nach_vier_monaten_unzulaessig`

namespace AustrianLawLean.BglGVG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist antragsfristAnhaengig behoerdenfrist covidNeubeginn)

/-- Ab diesem Tag führt das RIS das Gesetz (§ 33: für frühere Verträge gilt das Grundverkehrsgesetz 1995). -/
def inKraft : Datum := ⟨2007, 4, 6⟩

/-! ## Erklärung und Antrag (§§ 9, 10, 28) -/

/-- § 9 Abs 3 und § 28 Abs 2: Antrag oder Erklärung innerhalb von drei Monaten nach Vertragsabschluss; `none` für
    Verträge vor dem Inkrafttreten (§ 33). -/
def binnenDreiMonaten (vertrag tag : Datum) : Option Wertung :=
  if Datum.lt vertrag inKraft then none
  else some (antragsfrist vertrag (Datum.plusMonate vertrag 3) tag)

/-- Ein Vertrag vom 12. Jänner 2026: der 12. April 2026 ist ein Sonntag; der 13. April ist `ja` (beide Regeln
    verschieben), der 14. April `nein`; ein Vertrag von 2006 ist nicht geregelt. -/
example : binnenDreiMonaten ⟨2026, 1, 12⟩ ⟨2026, 4, 13⟩ = some .ja
    ∧ binnenDreiMonaten ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ = some .nein
    ∧ binnenDreiMonaten ⟨2006, 1, 12⟩ ⟨2006, 2, 1⟩ = none := by
  decide +kernel

/-- Gründe nach § 10 Abs 1, aus denen keine Erklärung nötig ist. -/
structure Erklaerungsausnahme where
  /-- Z 1: Voraussetzungen nach § 5 Abs 1 Z 1, 2, 3, 6 oder 8. -/
  paragraph5 : Bool
  /-- Z 2: ausgewiesenes Baugebiet für Erholungs- oder Fremdenverkehrseinrichtungen. -/
  erholungsgebiet : Bool
  /-- Z 3: das Grundstück wurde innerhalb der letzten fünf Jahre als Freizeitwohnsitz genutzt. -/
  freizeitwohnsitzZuvor : Bool
  /-- Z 4: soziale, volkswirtschaftliche oder kulturelle Interessen sprechen dafür. -/
  interessen : Wertung

/-- § 10 Abs 1: Entfällt die Erklärung nach § 9 Abs 2? Eine Tatsache der Z 1 bis 3 genügt; sonst entscheidet Z 4. -/
def erklaerungEntfaellt (a : Erklaerungsausnahme) : Wertung :=
  if a.paragraph5 || a.erholungsgebiet || a.freizeitwohnsitzZuvor then .ja else a.interessen

/-- Jede der Tatsachen der Z 1 bis 3 lässt die Erklärung entfallen, auch wenn die Interessen verneint sind. -/
theorem erklaerung_entfaellt_bei_tatsache (a : Erklaerungsausnahme)
    (h : a.paragraph5 = true ∨ a.erholungsgebiet = true ∨ a.freizeitwohnsitzZuvor = true) :
    erklaerungEntfaellt a = .ja := by
  unfold erklaerungEntfaellt
  rcases h with h | h | h <;> simp [h]

example : erklaerungEntfaellt ⟨false, false, true, .nein⟩ = .ja
    ∧ erklaerungEntfaellt ⟨false, false, false, .nein⟩ = .nein := by decide

/-! ## Vorbehaltsgemeinde (§§ 7, 8) -/

/-- § 8 Abs 2: Voraussetzung des Abs 1 Z 1 jedenfalls erfüllt bei mehr als 15 % Gebäuden mit Freizeitwohnsitz;
    darunter entscheidet der Vergleich mit dem Landesdurchschnitt (nicht modelliert: `offen`). -/
def freizeitAnteilErfuellt (mitFreizeitwohnsitz gebaeude : Nat) : Wertung :=
  if 15 * gebaeude < 100 * mitFreizeitwohnsitz then .ja else .offen

/-- Genau 15 % (15 von 100) genügen nicht für „jedenfalls“, 16 von 100 schon. -/
example : freizeitAnteilErfuellt 15 100 = .offen ∧ freizeitAnteilErfuellt 16 100 = .ja := by decide

/-- § 7 Z 4: Bestandnahme oder Überlassung zu Wohnzwecken ist erfasst, wenn sie der Begründung eines
    Freizeitwohnsitzes auf eine Dauer von über drei Jahren dient. `beginn` ist der erste, `letzterTag` der letzte Tag
    der Überlassung. -/
def bestandErfasst (freizeitwohnsitz : Bool) (beginn letzterTag : Datum) : Bool :=
  freizeitwohnsitz && Datum.le (Datum.plusJahre beginn 3) letzterTag

/-- Vom 1. Jänner 2023 bis 31. Dezember 2025 sind es genau drei Jahre, bis 1. Jänner 2026 mehr. -/
example : bestandErfasst true ⟨2023, 1, 1⟩ ⟨2025, 12, 31⟩ = false ∧ bestandErfasst true ⟨2023, 1, 1⟩ ⟨2026, 1, 1⟩ = true
    ∧ bestandErfasst false ⟨2016, 1, 1⟩ ⟨2026, 1, 1⟩ = false := by decide +kernel

/-! ## Unabwendbarkeit und Interessenten (§ 6) -/

/-- § 6 Abs 2 und 4: Lage beim Kauf an eine nach § 4 ungeeignete Person. -/
structure Kauf where
  /-- § 6 Abs 2 Satz 1: Preis erheblich über dem ortsüblichen Verkehrswert. -/
  preisErheblichUeber : Wertung
  /-- § 6 Abs 4: eine fristgerecht namhaft gemachte Person erfüllt die Voraussetzungen des § 4 und erklärt, zu gleichen
      Bedingungen oder zumindest zum ortsüblichen Preis einzutreten. -/
  eintrittsbereit : Bool
  /-- § 6 Abs 4: die Erwerberin oder der Erwerber ist im Sinn des § 4 ungeeignet. -/
  ungeeignet : Wertung

/-- Ausgang des Verfahrens nach § 6 Abs 2 und 4. -/
inductive Zulassung where
  /-- § 6 Abs 2 Satz 1: ohne weiteres Verfahren nicht zuzulassen. -/
  | nichtWegenPreis
  /-- § 6 Abs 4: nicht zuzulassen, weil eine geeignete Person eintritt. -/
  | nichtWegenInteressent
  /-- Aus diesen beiden Gründen nicht versagt; die Genehmigung nach § 4 ist gesondert zu prüfen. -/
  | keinHindernis
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 4: zuerst der Preis, dann die Interessenten. -/
def zulassung (k : Kauf) : Zulassung :=
  match k.preisErheblichUeber with
  | .ja => .nichtWegenPreis
  | .nein =>
    if !k.eintrittsbereit then .keinHindernis
    else match k.ungeeignet with
      | .ja => .nichtWegenInteressent
      | .nein => .keinHindernis
      | .offen => .offen
  | .offen =>
    if k.eintrittsbereit && k.ungeeignet = .ja then .nichtWegenInteressent else .offen

/-- Ohne eintrittsbereite Person scheitert der Erwerb nie an § 6 Abs 4. -/
theorem interessenten_nur_bei_eintritt (k : Kauf) (h : k.eintrittsbereit = false) :
    zulassung k ≠ .nichtWegenInteressent := by
  unfold zulassung
  cases k.preisErheblichUeber <;> simp [h]

/-- Jeder Ausgang wird erreicht. -/
example : zulassung ⟨.ja, false, .nein⟩ = .nichtWegenPreis ∧ zulassung ⟨.nein, true, .ja⟩ = .nichtWegenInteressent
    ∧ zulassung ⟨.nein, true, .nein⟩ = .keinHindernis ∧ zulassung ⟨.offen, true, .ja⟩ = .nichtWegenInteressent
    ∧ zulassung ⟨.offen, true, .nein⟩ = .offen := by decide

/-- § 6 Abs 1 mit Abs 2 und 4: Der Kauf ist trotz § 4 zu genehmigen (`ja`), wenn die Übertragung aus
    berücksichtigungswürdigen Gründen auf Seiten der Veräußerin oder des Veräußerers erforderlich ist und weder der Preis
    noch eine eintretende Person entgegensteht; steht eines davon entgegen, `nein`. Sonst sagt § 6 nichts (`offen`). -/
def genehmigungWegenUnabwendbarkeit (kauf : Bool) (erforderlich : Wertung) (k : Kauf) : Wertung :=
  if kauf then
    match zulassung k with
    | .nichtWegenPreis => .nein
    | .nichtWegenInteressent => .nein
    | .keinHindernis => if erforderlich = .ja then .ja else .offen
    | .offen => .offen
  else .offen

/-- Ein erheblich überhöhter Preis schließt die Genehmigung auch bei Unabwendbarkeit aus. -/
theorem preis_sperrt_unabwendbarkeit (w : Wertung) (i : Bool) (u : Wertung) :
    genehmigungWegenUnabwendbarkeit true w ⟨.ja, i, u⟩ = .nein := rfl

example : genehmigungWegenUnabwendbarkeit true .ja ⟨.nein, false, .nein⟩ = .ja
    ∧ genehmigungWegenUnabwendbarkeit false .ja ⟨.nein, false, .nein⟩ = .offen
    ∧ genehmigungWegenUnabwendbarkeit true .nein ⟨.nein, false, .nein⟩ = .offen
    ∧ genehmigungWegenUnabwendbarkeit true .ja ⟨.nein, true, .ja⟩ = .nein := by decide

/-- § 6 Abs 2: Frist von sechs Wochen (42 Tage) zum Namhaftmachen ab der Benachrichtigung (Frist in einem anhängigen
    Verfahren). -/
def interessentRechtzeitig (benachrichtigung tag : Datum) : Option Wertung :=
  if Datum.lt benachrichtigung inKraft then none
  else some (antragsfristAnhaengig benachrichtigung (Datum.plusTage benachrichtigung 42)
    (Datum.plusTage covidNeubeginn 42) tag)

/-- Benachrichtigung am 5. Oktober 2026: der 16. November ist der 42. Tag, der 17. November ist verspätet. -/
example : interessentRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 11, 16⟩ = some .ja
    ∧ interessentRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 11, 17⟩ = some .nein := by decide +kernel

/-! ## Kaution (§ 14) -/

/-- § 14 Abs 1: Höchstbetrag der Kaution in Cent; `entgeltCent = none`, wenn kein Entgelt vereinbart ist. -/
def kautionHoechstCent (entgeltCent : Option Nat) : Nat :=
  match entgeltCent with
  | some e => e * 15 / 100
  | none => 7270000

/-- Bei 200 000 Euro Entgelt höchstens 30 000 Euro; ohne Entgelt höchstens 72 700 Euro. -/
example : kautionHoechstCent (some 20000000) = 3000000 ∧ kautionHoechstCent none = 7270000 := by decide

/-- § 14 Abs 3: Die Kaution verfällt nur bei vorsätzlicher oder grob fahrlässiger Nichterfüllung; sie ist frei, wenn die
    Auflage erfüllt oder aufgehoben ist. -/
def kautionVerfaellt (erfuellt aufgehoben : Bool) (vorsatzOderGrob : Wertung) : Wertung :=
  if erfuellt || aufgehoben then .nein else vorsatzOderGrob

theorem kaution_frei_bei_erfuellung (a : Bool) (w : Wertung) : kautionVerfaellt true a w = .nein := by
  simp [kautionVerfaellt]

example : kautionVerfaellt false false .ja = .ja ∧ kautionVerfaellt false true .ja = .nein := by decide

/-! ## Grundbuch und Unwirksamkeit (§§ 16, 18, 19) -/

/-- Stand der Genehmigung oder Erklärung. -/
inductive Stand where
  /-- Noch nicht vorhanden. -/
  | ausstehend
  /-- Genehmigung erteilt oder Erklärung bestätigt. -/
  | erteilt
  /-- Genehmigung versagt. -/
  | versagt
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Die Parteien sind gebunden, solange nicht versagt ist. Das Ende der Bindung durch Fristversäumnis erfasst die Funktion nicht; sie setzt voraus, dass
    keines vorliegt. -/
def gebunden (s : Stand) : Bool := s != .versagt

/-- § 16 Abs 1: Durchführung, insbesondere die Eintragung, erst mit Genehmigung oder Erklärung. -/
def eintragungZulaessig (s : Stand) : Bool := s == .erteilt

/-- Vor der Entscheidung sind die Parteien gebunden, die Eintragung aber unzulässig. -/
theorem bglgvg_schwebezustand : gebunden .ausstehend = true ∧ eintragungZulaessig .ausstehend = false := by decide

/-- § 16 Abs 2, § 18 Abs 4: Frist von vier Wochen (28 Tage) nach Aufforderung oder Rechtskraft des Bescheids. -/
def binnenVierWochen (ereignis tag : Datum) : Option Wertung :=
  if Datum.lt ereignis inKraft then none
  else some (antragsfristAnhaengig ereignis (Datum.plusTage ereignis 28) (Datum.plusTage covidNeubeginn 28) tag)

example : binnenVierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja
    ∧ binnenVierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

/-- § 16 Abs 2 Satz 2: Unwirksam, wenn nach der Aufforderung der Behörde nicht binnen vier Wochen die Genehmigung beantragt
    oder die Erklärung nachgeholt wird. `ja`: bis zum Tag `tag` ist nichts eingebracht worden und die Frist ist vorbei.
    Vorausgesetzt ist, dass nichts eingebracht wurde. -/
def unwirksamNachAufforderung (aufforderung tag : Datum) : Option Wertung :=
  (binnenVierWochen aufforderung tag).map Wertung.nicht

example : unwirksamNachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .nein
    ∧ unwirksamNachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .ja := by decide +kernel

/-- § 19 Abs 2: Die Veräußerin oder der Veräußerer kann die Rückabwicklung verweigern, „sofern sie oder er weder wusste
    noch wissen musste, dass der Rechtsvorgang einer Genehmigung oder einer Erklärung bedurfte, oder dass die
    Voraussetzungen für die Genehmigung oder die Abgabe der Erklärung nicht vorlagen“. Die Parameter sagen, ob die Person
    das Erfordernis bzw. das Fehlen der Voraussetzungen kannte oder kennen musste. Kannte oder musste sie nur eines von
    beiden kennen, ist offen, ob das „oder“ eine Unkenntnis genügen lässt oder beide verlangt. Vorausgesetzt ist, dass das
    Eigentum schon übertragen und das Geschäft durch Versagung oder Fristablauf unwirksam geworden ist. -/
def rueckabwicklungVerweigerbar (kannteOderMussteKennenErfordernis kannteOderMussteKennenFehlen : Bool) : Wertung :=
  match kannteOderMussteKennenErfordernis, kannteOderMussteKennenFehlen with
  | false, false => .ja
  | true, true => .nein
  | _, _ => .offen

/-- Nur wer weder das eine noch das andere wusste oder wissen musste, kann sicher verweigern. -/
theorem verweigern_gdw (a b : Bool) : rueckabwicklungVerweigerbar a b = .ja ↔ a = false ∧ b = false := by
  cases a <;> cases b <;> decide

example : rueckabwicklungVerweigerbar true false = .offen ∧ rueckabwicklungVerweigerbar true true = .nein := by decide

/-! ## Zwangsversteigerung (§§ 21 bis 23) -/

/-- Was in den vier Monaten beim Exekutionsgericht einlangt (§ 21 Abs 2). -/
inductive Bescheid where
  /-- Die Behörde entscheidet, dass keine Genehmigung oder Erklärung nötig ist. -/
  | nichtNoetig
  /-- Die Behörde erteilt die Genehmigung. -/
  | erteilt
  /-- Die Behörde versagt die Genehmigung, rechtskräftig. -/
  | versagtRechtskraeftig
  /-- Die Behörde versagt die Genehmigung, die Versagung ist noch nicht rechtskräftig. -/
  | versagtNichtRechtskraeftig
  /-- Kein Bescheid innerhalb der Frist. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 21 Abs 2 und 4: Wird der Zuschlag wirksam (`some true`) oder ist neu zu versteigern (`some false`)?
    `antragFristgerecht` meint den Antrag oder die Erklärung in der vom Gericht gesetzten Frist. Abs 4 verlangt bei der
    Versagung, dass sie „rechtskräftig“ wird: Solange sie es nicht ist, gibt es keine der beiden Folgen (`none`, noch nicht
    entschieden). -/
def zuschlagWirksam (antragFristgerecht : Bool) (b : Bescheid) : Option Bool :=
  if !antragFristgerecht then some false
  else match b with
    | .versagtRechtskraeftig => some false
    | .versagtNichtRechtskraeftig => none
    | _ => some true

/-- Ohne fristgerechten Antrag wird der Zuschlag nie wirksam. -/
theorem bglgvg_ohne_antrag_neu (b : Bescheid) : zuschlagWirksam false b = some false := rfl

/-- Schweigt die Behörde vier Monate, wird der Zuschlag wirksam. -/
theorem schweigen_genehmigt : zuschlagWirksam true .keiner = some true := by decide

example : zuschlagWirksam true .versagtNichtRechtskraeftig = none := rfl

/-- § 21 Abs 3: Nach vier Monaten ab Einlangen des Antrags ist eine Versagung nicht mehr zulässig. `ja`: an diesem Tag
    noch zulässig. -/
def versagungZulaessig (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen inKraft then none
  else some (behoerdenfrist einlangen (Datum.plusMonate einlangen 4) tag)

/-- Antrag am 2. März 2026 eingelangt: am 2. Juli 2026 noch zulässig, am 3. Juli nicht mehr. -/
theorem versagung_nach_vier_monaten_unzulaessig :
    versagungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja
    ∧ versagungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = some .nein := by decide +kernel

/-- § 22 Abs 2: Zwischen Bekanntmachung und neuem Versteigerungstermin mindestens sechs Monate. **Lesart:** Der Termin genau sechs Monate nach der Bekanntmachung genügt. -/
def terminAbstandGenuegt (bekanntmachung termin : Datum) : Bool :=
  Datum.le (Datum.plusMonate bekanntmachung 6) termin

example : terminAbstandGenuegt ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = true
    ∧ terminAbstandGenuegt ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ = false := by decide +kernel

/-- § 22 Abs 4: Antrag oder Erklärung innerhalb von vier Wochen nach Bekanntmachung des neuen Termins. -/
def antragNeuerTermin (bekanntmachung tag : Datum) : Option Wertung := binnenVierWochen bekanntmachung tag

/-- § 22 Abs 4 Satz 2: Die Behörde entscheidet innerhalb von acht Wochen (56 Tage) ab Einlangen. -/
def entscheidungRechtzeitig (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen inKraft then none
  else some (behoerdenfrist einlangen (Datum.plusTage einlangen 56) tag)

example : entscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 27⟩ = some .ja
    ∧ entscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .nein := by decide +kernel

/-- § 22 Abs 1: Wer im neuen Termin bieten darf: wer einen rechtskräftigen Genehmigungsbescheid (Z 1), einen
    rechtskräftigen Bescheid oder eine Bestätigung nach § 5 Abs 2, § 10 Abs 2 oder § 12 Abs 2 (Z 2) oder eine nach § 9
    Abs 5 bestätigte Erklärung (Z 3) vorweist. -/
def bietberechtigt (genehmigungRechtskraeftig negativbescheidRechtskraeftigOderBestaetigung erklaerungBestaetigt : Bool) :
    Bool :=
  genehmigungRechtskraeftig || negativbescheidRechtskraeftigOderBestaetigung || erklaerungBestaetigt

example : bietberechtigt false false false = false ∧ bietberechtigt false false true = true := by decide

/-- § 23 Abs 3: Ein Überbot ist zurückzuweisen ohne fristgerechten Antrag oder bei rechtskräftiger Versagung; `none`,
    solange die Versagung nicht rechtskräftig ist. -/
def ueberbotZurueckweisen (antragFristgerecht : Bool) (b : Bescheid) : Option Bool :=
  (zuschlagWirksam antragFristgerecht b).map (!·)

example : ueberbotZurueckweisen true .versagtRechtskraeftig = some true ∧ ueberbotZurueckweisen true .erteilt = some false
    ∧ ueberbotZurueckweisen true .versagtNichtRechtskraeftig = none := by
  decide

/-! ## Strafen (§ 32) -/

/-- Die Verwaltungsübertretungen des § 32. -/
inductive Uebertretung where
  /-- Abs 1 Z 1: Auflage nicht erfüllt. -/
  | auflage
  /-- Abs 1 Z 2: Auskunft verweigert. -/
  | auskunft
  /-- Abs 1 Z 3: unwahre oder unvollständige Angaben zur Umgehung. -/
  | angaben
  /-- Abs 1 Z 4: Umgehung auf andere Weise, Anstiftung, Mitwirkung. -/
  | umgehung
  /-- Abs 2: Erklärung oder Antrag nicht in der Frist. -/
  | fristversaeumnis
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 2: Höchststrafe in Euro. Nicht gerechnet sind die Ausnahmen des Abs 1: Z 2 gilt nicht in den Fällen
    des § 33 Abs 2 VStG, Z 3 nicht, wenn die Tat gerichtlich strafbar ist. -/
def hoechststrafeEuro : Uebertretung → Nat
  | .fristversaeumnis => 730
  | _ => 36000

/-- § 32 Abs 3: Wann beginnt die Verjährung? Abs 1: mit der Beseitigung des rechtswidrigen Zustands; Abs 2: mit der
    Einbringung des Antrags oder der Abgabe der Erklärung. `none`: noch nicht begonnen. -/
def verjaehrungsBeginn (u : Uebertretung) (zustandBeseitigt nachgeholt : Option Datum) : Option Datum :=
  match u with
  | .fristversaeumnis => nachgeholt
  | _ => zustandBeseitigt

/-- Solange der rechtswidrige Zustand besteht, verjährt eine Übertretung nach Abs 1 nicht. -/
theorem dauerzustand_verjaehrt_nicht (u : Uebertretung) (n : Option Datum) (h : u ≠ .fristversaeumnis) :
    verjaehrungsBeginn u none n = none := by
  cases u <;> first | rfl | exact absurd rfl h

/-- Die Fristversäumnis ist mit höchstens 730 Euro bedroht, alles andere mit höchstens 36 000 Euro. -/
example : hoechststrafeEuro .fristversaeumnis = 730 ∧ hoechststrafeEuro .umgehung = 36000 := by decide

/-- Fristende unter der Woche und Neubeginn 2020; die Genehmigung allein berechtigt zum Bieten. -/
example : binnenVierWochen ⟨2026, 6, 10⟩ ⟨2026, 7, 8⟩ = some .ja ∧ binnenVierWochen ⟨2026, 6, 10⟩ ⟨2026, 7, 9⟩ = some .nein
    ∧ binnenVierWochen ⟨2020, 3, 10⟩ ⟨2020, 5, 29⟩ = some .offen ∧ binnenVierWochen ⟨2020, 3, 10⟩ ⟨2020, 6, 1⟩ = some .nein
    ∧ interessentRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 7, 22⟩ = some .ja ∧ interessentRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 7, 23⟩ = some .nein
    ∧ interessentRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 6, 12⟩ = some .offen ∧ interessentRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 6, 15⟩ = some .nein
    ∧ bietberechtigt true false false = true ∧ bietberechtigt false true false = true := by
  decide +kernel

end AustrianLawLean.BglGVG.Verfahren
