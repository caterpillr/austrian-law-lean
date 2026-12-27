import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Fuehrerschein13
import AustrianLawLean.FSG.Meldungen
import AustrianLawLean.FSG.Stichtag

/-!
# Neuer Führerschein (Duplikat) und Umtausch eines EWR-Führerscheins (§ 15 FSG)

Wer den Führerschein verloren hat oder wessen Führerschein unbrauchbar ist, bekommt einen neuen: wann, bei wem, was ist mit dem alten, und wie wird ein Führerschein aus einem anderen EWR-Staat umgetauscht?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 15 (`NOR40277403`) FSG, Gesetzesnummer `10012723`; Vorfassungen `NOR40277340` (bis 31. August 2026) und `NOR40188562` (bis 31. Juli 2022).

Aus § 17a Abs 1 (`NOR40277407`, gerechnet in `FSG/Gueltigkeit17a`) wird hier nur die Dauer von 15 Jahren benützt.

§ 15 Abs 1 FSG: „Ein neuer Führerschein darf unabhängig vom Wohnsitz des Antragstellers auf Antrag von jeder Führerscheinbehörde im Bundesgebiet ausgestellt werden. Hält sich ein Führerscheinbesitzer im Ausland auf ohne dort einen Wohnsitz (§ 5 Abs. 1 Z 1) zu begründen, darf der Antrag auf Ausstellung eines neuen Führerscheines auch bei einer österreichischen Vertretungsbehörde gestellt werden. Hat ein Besitzer eines österreichischen Führerscheines seinen Wohnsitz (§ 5 Abs. 1 Z 1) in einen Nicht-EWR-Staat verlegt, so ist ein neuer Führerschein von der letzten Ausstellungsbehörde auszustellen. Der Antrag auf Ausstellung eines neuen Führerscheines darf auch in diesen Fällen bei der zuständigen österreichischen Vertretungsbehörde gestellt werden. Ein neuer vorläufiger Führerschein darf formlos, kostenfrei und ohne Antrag unabhängig vom Wohnsitz der betreffenden Person von jeder Führerscheinbehörde im Bundesgebiet in den im Abs. 2 genannten Fällen ausgestellt werden. Die Gültigkeitsdauer des neuen vorläufigen Führerscheines darf jedoch nicht länger als die des zuvor ausgestellten vorläufigen Führerscheines sein.“

§ 15 Abs 2 FSG: „Ein neuer Führerschein oder vorläufiger Führerschein ist auszustellen, wenn: 1. das Abhandenkommen des Führerscheines glaubhaft gemacht wurde oder 2. der Führerschein oder vorläufige Führerschein ungültig ist (§ 14 Abs. 4).“

§ 15 Abs 3 FSG: „Der Besitzer einer in einem EWR-Staat erteilten Lenkberechtigung kann unbeschadet des § 23 Abs. 3a die Ausstellung eines neuen Führerscheines beantragen, wenn er seinen Wohnsitz (§ 5 Abs. 1 Z 1) nach Österreich verlegt hat. Anlässlich dieser Neuausstellung ist jedenfalls die Frist gemäß § 17a Abs. 1 vom Zeitpunkt der behördlichen Entscheidung zu berechnen und in den Führerschein einzutragen, die in § 17a Abs. 2 genannten Klassen dürfen nach Wunsch des Antragstellers entweder bis zu dem im ausländischen Führerschein eingetragenen Zeitpunkt befristet werden (§ 20 Abs. 5) oder gemäß § 17a Abs. 2 aufgrund einer Wiederholungsuntersuchung neu berechnet und eingetragen werden. Vor Ausstellung des neuen Führerscheines hat die Behörde im Ausstellungsstaat und in dem Staat, in dem der Antragsteller zuletzt wohnhaft war (Herkunftstaat), anzufragen, ob dort Gründe gegen die Ausstellung vorliegen und allenfalls die Ausstellung zu verweigern, insbesondere dann, wenn keine gültige Lenkberechtigung vorliegt. Wurde der EWR-Führerschein auf Grund einer in einem Nicht-EWR-Staat erteilten Lenkberechtigung ausgestellt, so ist eine Lenkberechtigung nach Maßgabe des § 23 zu erteilen.“

§ 15 Abs 4 FSG: „Mit der Zustellung oder Ausfolgung des neuen Führerscheines verliert der alte Führerschein seine Gültigkeit und ist, falls dies möglich ist, der Behörde abzuliefern oder von der Behörde einzuziehen. Führerscheine, die in einem EWR-Staat ausgestellt wurden, sind von der Behörde an die Ausstellungsbehörde zurückzustellen. Die Ablieferung oder das Einziehen eines ungültig gewordenen vorläufigen Führerscheines bei oder durch die Behörde ist nicht erforderlich.“

§ 17a Abs 1 FSG (Satz 1): „Ein Führerschein, der für eine Lenkberechtigung für die Klasse AM, A1, A2, A, B und/oder BE ausgestellt wurde, darf nur für eine Dauer von 15 Jahren ausgestellt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Fassungen

§ 15 Abs 1 gilt in der Fassung BGBl. I Nr. 18/2026 ab 1. September 2026 (§ 43 Abs 36). Erst seit ihr gibt es den Antrag bei der Vertretungsbehörde (Satz 2 und 4); für frühere Anträge sagt das Modell dazu nichts. Vor dem 1. August 2022
(`NOR40188562`, § 43 Abs 33) stand in Satz 1 „in den im Abs. 2 genannten Fällen“; das Modell antwortet ab diesem Tag.

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §15“ (2 Treffer, beide gelesen), LVwG zur selben Norm (25 Treffer, die hier genannten gelesen), VfGH „FührerscheinG §15“ und „FSG §15“ (je 0 Treffer in den Rechtssätzen), OGH „FSG §15“ (2 Treffer, einer
betrifft das FSG).

* LVwG NÖ 2019 (ECLI:AT:LVWGNI:2019:LVwG.AV.276.001.2019) zu Abs 2 Z 1: »Weitere Voraussetzungen (insbesondere die gesundheitliche Eignung zum Lenken von Kraftfahrzeugen) sind in einem Verfahren nach § 15 FSG nicht zu prüfen.«
* LVwG NÖ 2019 (ECLI:AT:LVWGNI:2019:LVwG.AV.276.001.2019): »Bei Negativverfahren (wie Entziehung der Lenkberechtigung) bleibt die Zuständigkeit der Wohnsitzbehörde bestehen«
* LVwG NÖ 2020 (ECLI:AT:LVWGNI:2020:LVwG.AV.212.001.2020), zu Abs 1 in der Fassung vor dem 1. August 2022: »besteht eine Zuständigkeit „unabhängig vom Wohnsitz“ des Antragstellers nur in den zwei in Abs 2 genannten Fällen« (ebenso
  ECLI:AT:LVWGNI:2020:LVwG.AV.724.001.2020). Seither fehlen die Worte ‚in den im Abs 2 genannten Fällen‘ in Satz 1; die Rechtssätze werden nicht auf die geltende Fassung übertragen.
* LVwG NÖ 2015 (ECLI:AT:LVWGNI:2015:LVwG.S.49.001.2014) zu § 14 Abs 4 und § 15 Abs 2: »Der Vorwurf, dass das Foto im Führerschein veraltet sei, stimmt nicht mit dem gesetzlich normierten Tatbestandsmerkmal überein«
* VwGH 25. 2. 2004, 2001/03/0420 (ECLI:AT:VWGH:2004:2001030420.X01), **Analogie** (Taxilenkerausweis): Ein neuer Ausweis kommt ‚vor dem Hintergrund‘ von § 15 Abs 1, Abs 2 Z 1 und Abs 4 FSG in Betracht, wenn Verlust oder Diebstahl glaubhaft gemacht sind.
* VwGH 28. 6. 2001, 2001/11/0026 (ECLI:AT:VWGH:2001:2001110026.X02), zu § 23 Abs 3 (nach § 15 Abs 3 Satz 4 maßgeblich für Nicht-EWR-Berechtigungen): »Ob die im § 6 FSG 1997 festgelegten Altersgrenzen vorliegen, ist bei Erteilung der Lenkberechtigung gemäß § 23 Abs. 3 FSG 1997 nicht zu prüfen.«
* OGH 2000 (ECLI:AT:OGH0002:2000:RS0112902): »Die Vorlage eines unter Verwendung gefälschter Urkunden erhaltenen belgischen Führerscheins, um sich gemäß § 15 Abs 3 FSG einen österreichischen Führerschein ausstellen zu lassen, stellt keine Beurkundung der Echtheit oder Gültigkeit der belgischen Lenkberechtigung dar.«
* LVwG Wien 23. 3. 2026, VGW-131/036/14330/2025 (ECLI:AT:LVWGWI:2026:VGW.131.036.14330.2025): Ein mit einer neuen Auflage neu ausgestellter Führerschein macht den alten nach Abs 4 ungültig; er wird nicht wieder ausgefolgt (Volltext gelesen).
* LVwG Steiermark 7. 4. 2025, 42.11-4245/2024 (ECLI:AT:LVWGST:2025:LVwG.42.11.4245.2024): Umtausch eines alten deutschen Führerscheins nach Abs 3, die Klassen C1 und C1E wurden wegen der Frist des § 20 Abs 5 nicht ausgestellt; die ordentliche Revision wurde zugelassen
  (ob sie erhoben wurde, ist nicht geprüft).
* LVwG Kärnten 23. 7. 2019, KLVwG-1036/5/2019 (ECLI:AT:LVWGKA:2019:KLVwG.1036.5.2019): Nach dem Ablauf der Frist des § 20 Abs 5 gibt es für C und C1 keinen Umtausch.
* LVwG Tirol 16. 11. 2021, LVwG-2021/20/2711-1 (ECLI:AT:LVWGTI:2021:LVwG.2021.20.2711.1): Während einer Entziehung der Lenkberechtigung wird nach Abs 3 nicht ausgestellt.

## Befunde

**Befund:** Bei Wohnsitz in einem anderen EWR-Staat nennt § 15 Abs 1 die Vertretungsbehörde nicht; ob dort ein Antrag gestellt werden kann, ist offen (`fsg_antrag_vertretungsbehoerde`). Ausstellen darf nach Satz 1 jede Führerscheinbehörde im Bundesgebiet.

**Befund:** Der alte Führerschein verliert die Gültigkeit erst mit Zustellung oder Ausfolgung des neuen, nicht schon mit dem Antrag (`fsg_alter_erst_mit_neuem`).

## Annahmen

‚Wohnsitz‘ im Sinn des § 5 Abs 1 Z 1 wird vorausgesetzt (gerechnet in `FSG/Antrag5`). Die Tage der Zustellung und der Ausfolgung sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10012723/p15/abs5: Verordnungsermächtigung zum Umfang der Umschreibung ausländischer Führerscheine.

Die Anfrage der Behörde in Abs 3 Satz 3 wird in der Verweigerung mitgerechnet. Die Frist des § 17a Abs 2, die Wirkung des § 20 Abs 5, die Befristung nach § 23 und der Kostenersatz sind nicht Teil dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 FSG (Duplikat, Umtausch eines EWR-Führerscheins) | `fsg_antrag_vertretungsbehoerde`, `fsg_neuer_fuehrerschein_faelle`, `fsg_alter_erst_mit_neuem`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Duplikat15

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wo lebt die Person? -/
inductive Wohnlage where
  /-- Wohnsitz in Österreich, ohne Besonderheit. -/
  | inland
  /-- Aufenthalt im Ausland ohne dort begründeten Wohnsitz. -/
  | auslandOhneWohnsitz
  /-- Wohnsitz in einen Nicht-EWR-Staat verlegt. -/
  | wohnsitzNichtEwr
  /-- Wohnsitz in einem anderen EWR-Staat. -/
  | wohnsitzAndererEwr
  deriving DecidableEq, Repr

/-- Welche Führerscheinbehörde im Bundesgebiet? -/
inductive Behoerde where
  | beliebige
  | letzteAusstellungsbehoerde
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Satz 1 und 3: Darf diese Behörde den neuen Führerschein ausstellen? Jede, unabhängig vom Wohnsitz; bei Wohnsitz in einem Nicht-EWR-Staat nur die letzte Ausstellungsbehörde.

* @key 10012723/p15/abs1/satz1
* @key 10012723/p15/abs1/satz3 -/
def darfAusstellen (lage : Wohnlage) (behoerde : Behoerde) (antragstag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 8, 1⟩ antragstag (if lage = .wohnsitzNichtEwr ∧ behoerde = .beliebige then .nein else .ja)

/-- § 15 Abs 1 Satz 2 und 4: Darf der Antrag bei der österreichischen Vertretungsbehörde gestellt werden? Bei Aufenthalt im Ausland ohne Wohnsitz und bei Wohnsitz in einem Nicht-EWR-Staat; sonst sagt
der Absatz nichts.

* @key 10012723/p15/abs1/satz2
* @key 10012723/p15/abs1/satz4 -/
def antragBeiVertretung (lage : Wohnlage) (antragstag : Datum) : Wertung :=
  Stichtag.seit ⟨2026, 9, 1⟩ antragstag
    (if lage = .auslandOhneWohnsitz ∨ lage = .wohnsitzNichtEwr then .ja else .offen)

/-- Ist das Abhandenkommen glaubhaft? Wird der Führerschein im Ausland wegen einer bestimmten Tatsache abgenommen, ist das kein Abhandenkommen (§ 14 Abs 3, `FSG/Fuehrerschein13`). -/
def abhandenGlaubhaft (glaubhaft : Wertung) (imAuslandAbgenommen wegenBestimmterTatsache : Bool) : Wertung :=
  if Fuehrerschein13.giltAlsAbhandengekommen imAuslandAbgenommen wegenBestimmterTatsache = .nein then .nein else glaubhaft

/-- § 15 Abs 2 mit Abs 1 Satz 1: Muss auf Antrag ein neuer Führerschein ausgestellt werden? Ja, wenn das Abhandenkommen glaubhaft gemacht ist oder der Führerschein nach § 14 Abs 4 ungültig ist. Ohne diese Fälle oder ohne Antrag sagt der Absatz nichts (etwa
Änderungen nach § 13).

* @key 10012723/p15/abs2/satz1
* @key 10012723/p15/abs2/z1
* @key 10012723/p15/abs2/z2 -/
def neuAuszustellen (antrag : Bool) (abhanden ungueltig : Wertung) (antragstag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 8, 1⟩ antragstag (if antrag && (abhanden.oder ungueltig == .ja) then .ja else .offen)

/-- § 15 Abs 1 Satz 5 und Abs 2: Kommt ein neuer vorläufiger Führerschein in Betracht? Nach Abs 2 ist in den zwei Fällen ein neuer Führerschein oder ein vorläufiger auszustellen; nach Abs 1 Satz 5
darf jede Behörde den vorläufigen dabei auch ohne Antrag, formlos und kostenlos ausstellen.

* @key 10012723/p15/abs1/satz5 -/
def vorlaeufigerAuszustellen (abhanden ungueltig : Wertung) (tag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 8, 1⟩ tag (if abhanden.oder ungueltig == .ja then .ja else .offen)

/-- § 15 Abs 1 Satz 6: Wie lange darf der neue vorläufige Führerschein gelten? Nicht länger als der frühere vorläufige, und wie jeder vorläufige höchstens vier Wochen (§ 13 Abs 2). Verglichen wird die
Dauer in Tagen, nicht das Enddatum.

* @key 10012723/p15/abs1/satz6 -/
def vorlaeufigDauerZulaessig (alteDauerTage neueDauerTage : Nat) : Bool :=
  decide (neueDauerTage ≤ alteDauerTage) && decide (neueDauerTage ≤ 28)

/-- § 15 Abs 3 Satz 1: Kann der Umtausch eines EWR-Führerscheins beantragt werden? Wer die Lenkberechtigung in einem EWR-Staat hat und den Wohnsitz nach Österreich verlegt hat. Ein ‚kann‘, keine Pflicht aus diesem Satz; § 23 Abs 3a bleibt unberührt.

* @key 10012723/p15/abs3/satz1 -/
def umtauschBeantragbar (ewrLenkberechtigung : Bool) (wohnsitzVerlegt : Wertung) (antragstag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 8, 1⟩ antragstag (if ewrLenkberechtigung && wohnsitzVerlegt == .ja then .ja else .offen)

/-- Nach welchem Verfahren? -/
inductive Verfahren where
  | neuausstellungAbs3
  | erteilungNachParagraf23
  deriving DecidableEq, Repr

/-- § 15 Abs 3 Satz 4: Beruht der EWR-Führerschein auf einer Lenkberechtigung eines Nicht-EWR-Staats, gilt § 23.

* @key 10012723/p15/abs3/satz4 -/
def verfahren (ausNichtEwrBerechtigung : Bool) : Verfahren :=
  if ausNichtEwrBerechtigung then .erteilungNachParagraf23 else .neuausstellungAbs3

/-- § 15 Abs 3 Satz 3: Ist die Ausstellung zu verweigern? Ohne gültige Lenkberechtigung oder bei Gründen aus den Anfragen im Ausstellungs- und Herkunftsstaat; die Aufzählung ist nicht abschließend (‚insbesondere‘), sonst `offen`.

* @key 10012723/p15/abs3/satz3 -/
def verweigern (gueltigeLenkberechtigung gruendeDagegen : Wertung) : Wertung :=
  if gueltigeLenkberechtigung = .nein ∨ gruendeDagegen = .ja then .ja else .offen

/-- Was der Antragsteller für die Klassen des § 17a Abs 2 wählt. -/
inductive Wahl where
  | auslaendischesDatum
  | wiederholungsuntersuchung
  deriving DecidableEq, Repr

/-- Woraus die Befristung im neuen Führerschein kommt. -/
inductive Fristweg where
  | fuenfzehnJahreAbEntscheidung
  | datumImAuslaendischenFuehrerschein
  | neuNachUntersuchung
  deriving DecidableEq, Repr

/-- § 15 Abs 3 Satz 2: Welche Frist wird eingetragen? Für die übrigen Klassen die 15 Jahre ab der Entscheidung (§ 17a Abs 1); für die Klassen des § 17a Abs 2 nach Wahl das ausländische Datum (§ 20 Abs 5 begrenzt es) oder die neue Berechnung nach Untersuchung.

* @key 10012723/p15/abs3/satz2 -/
def fristweg (klasseNachAbs2 : Bool) (wahl : Wahl) : Fristweg :=
  if !klasseNachAbs2 then .fuenfzehnJahreAbEntscheidung
  else match wahl with
    | .auslaendischesDatum => .datumImAuslaendischenFuehrerschein
    | .wiederholungsuntersuchung => .neuNachUntersuchung

/-- § 15 Abs 3 Satz 2 mit § 17a Abs 1: der Tag 15 Jahre nach der behördlichen Entscheidung. -/
def endeNach15Jahren (entscheidung : Datum) : Datum := entscheidung.plusJahre 15

/-- § 15 Abs 4 Satz 1: Ist der alte Führerschein am Tag `tag` durch den neuen ungültig geworden? Erst mit Zustellung oder Ausfolgung des neuen (was zuerst geschieht), nicht schon mit dem Antrag.

* @key 10012723/p15/abs4/satz1 -/
def durchNeuenUngueltig (tag : Datum) (zugestellt ausgefolgt : Option Datum) : Bool :=
  (zugestellt.any fun d => Datum.le d tag) || (ausgefolgt.any fun d => Datum.le d tag)

/-- Welcher alte Führerschein? -/
inductive AltesDokument where
  | oesterreichisch
  | ausEwrStaat
  | vorlaeufig
  deriving DecidableEq, Repr

/-- Was mit dem alten geschieht. -/
inductive Behandlung where
  | abzuliefernOderEinzuziehen
  | abzuliefernUndAnAusstellungsbehoerde
  | nichtMoeglich
  | nichtErforderlich
  deriving DecidableEq, Repr

/-- § 15 Abs 4: Der alte ist abzuliefern oder einzuziehen, falls möglich; ein EWR-Führerschein geht zurück an die Ausstellungsbehörde; beim vorläufigen ist nichts nötig.

* @key 10012723/p15/abs4/satz2
* @key 10012723/p15/abs4/satz3 -/
def altesDokumentBehandlung (art : AltesDokument) (moeglich : Bool) : Behandlung :=
  match art with
  | .vorlaeufig => .nichtErforderlich
  | .oesterreichisch => if moeglich then .abzuliefernOderEinzuziehen else .nichtMoeglich
  | .ausEwrStaat => if moeglich then .abzuliefernUndAnAusstellungsbehoerde else .nichtMoeglich

/-- Wer nicht in einen Nicht-EWR-Staat gezogen ist, bekommt den neuen Führerschein bei jeder Behörde; sonst nur bei der letzten Ausstellungsbehörde. -/
theorem fsg_duplikat_stelle :
    darfAusstellen .inland .beliebige ⟨2026, 12, 1⟩ = .ja ∧ darfAusstellen .wohnsitzAndererEwr .beliebige ⟨2026, 12, 1⟩ = .ja ∧
    darfAusstellen .auslandOhneWohnsitz .beliebige ⟨2026, 12, 1⟩ = .ja ∧ darfAusstellen .wohnsitzNichtEwr .beliebige ⟨2026, 12, 1⟩ = .nein ∧
    darfAusstellen .wohnsitzNichtEwr .letzteAusstellungsbehoerde ⟨2026, 12, 1⟩ = .ja ∧
    darfAusstellen .inland .beliebige ⟨2022, 8, 1⟩ = .ja ∧ darfAusstellen .inland .beliebige ⟨2022, 7, 31⟩ = .offen := by
  decide

/-- Die Vertretungsbehörde nimmt den Antrag bei Aufenthalt ohne Wohnsitz und bei Wohnsitz außerhalb des EWR entgegen, seit 1. September 2026. -/
theorem fsg_antrag_vertretungsbehoerde :
    antragBeiVertretung .auslandOhneWohnsitz ⟨2026, 9, 1⟩ = .ja ∧ antragBeiVertretung .wohnsitzNichtEwr ⟨2026, 9, 1⟩ = .ja ∧
    antragBeiVertretung .wohnsitzAndererEwr ⟨2026, 9, 1⟩ = .offen ∧ antragBeiVertretung .inland ⟨2026, 9, 1⟩ = .offen ∧
    antragBeiVertretung .wohnsitzNichtEwr ⟨2026, 8, 31⟩ = .offen := by
  decide

/-- Verlust oder Ungültigkeit genügt je für sich; ohne Antrag oder ohne beides keine Antwort, nie `nein`. Die Abnahme im Ausland wegen einer bestimmten Tatsache ist kein Verlust. -/
theorem fsg_neuer_fuehrerschein_faelle :
    neuAuszustellen true .ja .nein ⟨2026, 12, 1⟩ = .ja ∧ neuAuszustellen true .nein .ja ⟨2026, 12, 1⟩ = .ja ∧
    neuAuszustellen true .offen .nein ⟨2026, 12, 1⟩ = .offen ∧ neuAuszustellen true .nein .nein ⟨2026, 12, 1⟩ = .offen ∧
    neuAuszustellen false .ja .ja ⟨2026, 12, 1⟩ = .offen ∧ neuAuszustellen true .ja .ja ⟨2022, 7, 31⟩ = .offen ∧
    vorlaeufigerAuszustellen .ja .nein ⟨2026, 12, 1⟩ = .ja ∧ vorlaeufigerAuszustellen .nein .ja ⟨2026, 12, 1⟩ = .ja ∧
    vorlaeufigerAuszustellen .nein .nein ⟨2026, 12, 1⟩ = .offen ∧ vorlaeufigerAuszustellen .ja .ja ⟨2022, 7, 31⟩ = .offen ∧
    abhandenGlaubhaft .ja true true = .nein ∧ abhandenGlaubhaft .ja true false = .ja ∧ abhandenGlaubhaft .offen false false = .offen ∧
    neuAuszustellen true .ja .nein ⟨2022, 8, 1⟩ = .ja ∧ vorlaeufigerAuszustellen .ja .nein ⟨2022, 8, 1⟩ = .ja := by
  decide

/-- Der neue vorläufige Führerschein darf so lange gelten wie der frühere, höchstens vier Wochen, auch wenn er erst Monate später ausgestellt wird. -/
theorem fsg_vorlaeufig_dauer_grenze :
    vorlaeufigDauerZulaessig 28 28 = true ∧ vorlaeufigDauerZulaessig 28 29 = false ∧ vorlaeufigDauerZulaessig 14 14 = true ∧
    vorlaeufigDauerZulaessig 14 15 = false ∧ vorlaeufigDauerZulaessig 40 29 = false := by
  decide

/-- Umtausch: Ein EWR-Führerschein nach einem Zuzug kann umgetauscht werden; aus einem Nicht-EWR-Staat gilt § 23; verweigert wird bei fehlender Lenkberechtigung oder Gründen, nie auf `nein` entschieden. -/
theorem fsg_umtausch_faelle :
    umtauschBeantragbar true .ja ⟨2026, 12, 1⟩ = .ja ∧ umtauschBeantragbar false .ja ⟨2026, 12, 1⟩ = .offen ∧ umtauschBeantragbar true .nein ⟨2026, 12, 1⟩ = .offen ∧
    umtauschBeantragbar true .ja ⟨2022, 7, 31⟩ = .offen ∧ umtauschBeantragbar true .ja ⟨2022, 8, 1⟩ = .ja ∧ verfahren true = .erteilungNachParagraf23 ∧ verfahren false = .neuausstellungAbs3 ∧
    verweigern .nein .offen = .ja ∧ verweigern .ja .ja = .ja ∧ verweigern .ja .nein = .offen ∧ verweigern .offen .offen = .offen := by
  decide

/-- Die Befristung: andere Klassen 15 Jahre ab Entscheidung, C und D nach Wahl. -/
theorem fsg_umtausch_befristung :
    fristweg false .auslaendischesDatum = .fuenfzehnJahreAbEntscheidung ∧ fristweg false .wiederholungsuntersuchung = .fuenfzehnJahreAbEntscheidung ∧
    fristweg true .auslaendischesDatum = .datumImAuslaendischenFuehrerschein ∧ fristweg true .wiederholungsuntersuchung = .neuNachUntersuchung ∧
    endeNach15Jahren ⟨2026, 12, 1⟩ = ⟨2041, 12, 1⟩ := by
  decide

/-- Der alte Führerschein gilt trotz Antrag weiter, bis der neue zugestellt oder ausgefolgt ist. -/
theorem fsg_alter_erst_mit_neuem :
    durchNeuenUngueltig ⟨2026, 12, 9⟩ (some ⟨2026, 12, 10⟩) none = false ∧ durchNeuenUngueltig ⟨2026, 12, 10⟩ (some ⟨2026, 12, 10⟩) none = true ∧
    durchNeuenUngueltig ⟨2026, 12, 10⟩ none (some ⟨2026, 12, 10⟩) = true ∧ durchNeuenUngueltig ⟨2027, 1, 1⟩ none none = false ∧
    durchNeuenUngueltig ⟨2026, 12, 9⟩ none (some ⟨2026, 12, 10⟩) = false := by
  decide

/-- Was mit dem alten Dokument geschieht. -/
theorem fsg_altes_dokument :
    altesDokumentBehandlung .vorlaeufig true = .nichtErforderlich ∧ altesDokumentBehandlung .oesterreichisch true = .abzuliefernOderEinzuziehen ∧
    altesDokumentBehandlung .oesterreichisch false = .nichtMoeglich ∧ altesDokumentBehandlung .ausEwrStaat true = .abzuliefernUndAnAusstellungsbehoerde ∧
    altesDokumentBehandlung .ausEwrStaat false = .nichtMoeglich := by
  decide

end AustrianLawLean.FSG.Duplikat15
