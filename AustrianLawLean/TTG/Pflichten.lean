import AustrianLawLean.TTG.Transport
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Tiertransportgesetz 2007: Zulassung, Kontrollfolgen, Seuchenschutz, Flug- und Bahntransporte

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, geltende Fassung vom 25. Dezember 2026, Tiertransportgesetz 2007 (Gesetzesnummer 20005398), § 5
`NOR40245956`, § 10 `NOR40089259`, § 11 `NOR40089260`, § 12
`NOR40089261`, § 15 `NOR40089264`, § 16 `NOR40089265`, § 17 `NOR40089266`, § 20
`NOR40089269`, § 24 `NOR40245960`.

## Geltungsbeginn

Das Gesetz gilt seit 1. August 2007 (§ 24 Abs 1). §§ 10, 11, 12, 15, 16, 17 und 20 sind seither unverändert. § 5 Abs 6 gilt erst seit
1. September 2022 (§ 24 Abs 10; die frühere Fassung `NOR40089254` endet mit Abs 5). § 5 Abs 5 ist seit 2007 gleich.

## Modellierte Bestimmungen

* **§ 5 Abs 5:** Mitteilung über Mängel „1. bei innerösterreichischen Transporten der Behörde, die den Zulassungsnachweis für den
  Transportunternehmer oder das Transportmittel oder den Befähigungsnachweis ausgestellt hat, 2. in allen anderen Fällen der Kontaktstelle
  gemäß § 8“.
* **§ 5 Abs 6:** „Wer als Auftraggeber einen Langstreckentransport in Drittstaaten von Österreich aus durchführen lässt, hat dafür zu sorgen,
  dass die für Retrospektivkontrollen notwendigen Daten … nach Abschluss des Transportes innerhalb eines Monats der zuständigen Behörde am
  Versandort übermittelt werden. Werden diese Daten und Aufzeichnungen nicht innerhalb der oben genannten Frist beigebracht, sind weitere
  Transporte für diesen Auftraggeber erst nach Vorlage der genannten Daten abzufertigen.“
* **§ 10 Abs 2:** „Eine Verlängerung der Zulassung um jeweils weitere fünf Jahre ist zu erteilen, wenn der Transportunternehmer spätestens
  drei Monate und längstens sechs Monate vor Ablauf der Zulassung eine entsprechende Meldung an die zuständigen Behörde erstattet,
  vorausgesetzt, dass die für die Zulassung maßgeblichen Voraussetzungen weiterhin vorliegen und keine Umstände eingetreten sind, die eine
  Verlängerung ausschließen würden.“ § 11 Abs 1 Satz 3 („Hinsichtlich einer Verlängerung gilt § 10 Abs. 2“) wendet das auf die Zulassung für
  lange Beförderungen an.
* **§ 10 Abs 3:** Entzug „bis zur Herstellung des gesetzmäßigen Zustandes, oder wenn dies nicht möglich ist, dauernd“, wenn festgestellt ist,
  dass die Voraussetzungen nicht mehr vorliegen und die Mängel „nicht innerhalb der von der Behörde festgelegten, angemessenen Frist behoben“
  werden; § 11 Abs 1 Satz 3 und Abs 2 Satz 2 verweisen darauf.
* **§ 12 Abs 4:** Ein Befähigungsnachweis eines Fahrers oder Betreuers ist „befristet oder dauernd zu entziehen“, wenn der Verstoß so ist,
  „dass anzunehmen ist, dass die erforderlichen Kenntnisse und Informationen für den Transport von Tieren fehlen“.
* **§ 15 Abs 1 und 3:** nur Tiere ohne Verdacht auf eine anzeigepflichtige Seuche; Tiere im selben Transportmittel „sofern sie nicht direkt in
  einen Schlachthof verbracht werden“ mit demselben Gesundheitsstatus; „Einhufer, Wiederkäuer, Schweine oder Geflügel, die mittels
  Schienenfahrzeug, Schiff oder Luftfahrzeug befördert werden, sind vor der Verladung … von einem hiezu vom Landeshauptmann bestellten Tierarzt
  klinisch zu untersuchen.“
* **§ 16 Abs 6 und 7, § 17:** Erkrankte oder verletzte Tiere sind von der Begleitperson unverzüglich einem Tierarzt vorzuführen; unbegleitet am
  Bestimmungsflugplatz der Empfänger, „wenn jedoch dieser unerreichbar ist, der Transportunternehmer“, sonst der weitere Transportunternehmer.
  Nach Ankunft ist bei einem Weitertransport „über einen länger als sechs Stunden andauernden Zeitraum“ eine neuerliche Bestätigung der
  Transportfähigkeit zu veranlassen, „wenn nicht schon nach anderen gesetzlichen Bestimmungen eine tierärztliche Untersuchung notwendig ist“.
  § 17 wendet § 16 sinngemäß auf Schienenfahrzeuge an (Bahnhof statt Flugplatz).
* **§ 20:** Ein befristetes Beförderungsverbot „kann“ der Bundesminister gegen einen nicht in Österreich zugelassenen Transportunternehmer
  aussprechen, der „wiederholt oder ernsthaft“ gegen die Verordnung verstoßen hat, wenn alle Mittel des Informationsaustausches ausgeschöpft sind.

## Lesarten

* **Ablauf der Zulassung:** Eingabe ist der Tag, an dem die Zulassung abläuft. „Spätestens drei Monate“ und „längstens sechs Monate vor
  Ablauf“ werden um Monate zurückgerechnet (`DatumZurueck.monateZurueck`); fällt ein solcher Tag auf einen nach § 33 Abs 2 AVG freien Tag, ist
  zwischen ihm und dem vorangehenden Werktag `offen` (Fristfunktion `rueckwaertsBehoerde`), für die späteste und die früheste Meldung.
  Als Meldetag ist der nach § 33 Abs 3 AVG maßgebliche Tag (Aufgabe zur Post oder Einlangen) einzugeben.
* **Monatsfrist des § 5 Abs 6:** „innerhalb eines Monats“ nach Abschluss, mit Verschiebung des letzten Tages nach § 33 Abs 2 AVG
  (Lesart: Verfahrensfrist). Ebenso vertretbar ist eine materielle Frist ohne diese Verschiebung; zwischen dem rechnerischen und dem
  verschobenen Ende ist die Sperre `offen`. Sie besteht nach dem Ende der Frist, bis die Daten vorliegen.
* **Frühjahr 2020:** § 2 Abs 1 Z 1 COVID-19-VwBG (BGBl. I Nr. 16/2020, `NOR40222503`) rechnet die Zeit vom 22. März bis 30. April 2020 nicht in
  Fristen für verfahrenseinleitende Anträge ein. Ob die Meldung nach § 10 Abs 2 ein solcher Antrag ist und wie das bei einer rückwärts
  gerechneten Frist wirkt, ist nicht geklärt: Berührt das Meldefenster diese Zeit, ist eine Meldung nach dem Dreimonatstag `offen`,
  solange sie höchstens 40 Tage (so lang ist die ausgenommene Zeit) danach liegt, an einem freien Tag auf den nächsten Werktag
  gerückt. Später reicht auch die volle Nichteinrechnung nicht: `nein`.
* **„wiederholt oder ernsthaft“:** zwei Wertungen; eine genügt.

## Rechtsprechung

`ris.py judikatur "TTG 2007 §5"`, `"… §10"`, `"… §15"`, `"… §16"` (Verwaltungsgerichtshof) und `"… §11"` (Landesverwaltungsgerichte) am
25. Dezember 2026: keine Rechtssätze.

## Befunde

* **Mehr als sechs Monate vor Ablauf ist zu früh, weniger als drei Monate zu spät (`zulassung_fenster_beispiel`):** Die Meldung nach § 10 Abs 2
  hat ein Fenster (die Grenztage hängen am Ablauf, zum Beispiel); außerhalb gibt es keinen Anspruch auf Verlängerung. Was dann gilt, sagt die Norm nicht (eine neue Zulassung bleibt
  möglich).
* **Die Sperre nach § 5 Abs 6 endet mit der Vorlage (`sperre_endet_mit_vorlage`),** auch wenn sie nach Fristende erfolgt.
* **Ein Weitertransport von genau sechs Stunden braucht keine neue Bestätigung (`sechs_stunden_grenze`).**

## Nicht modelliert

* § 5 Abs 1 bis 4 (Kontrollrecht, Anordnungen, Sofortmaßnahmen auf Kosten des Unternehmers) und die Aufbewahrung der Meldungen (§ 5 Abs 5
  letzter Satz: der Beginn der fünf Jahre ist nicht bestimmt).
* §§ 1 bis 4, 6 bis 9, § 12 Abs 1 bis 3 und 5 (Lehrgänge, Ausstellung), 13, 14, 18, 19, 20b, 22a, 23 und 25 (soweit nicht in `TTG.Transport` und `TTG.Tatbestaende`): Behörden,
  Kontrollpläne, Berichte, Verordnungsermächtigungen, Datenschutz.
* § 10 Abs 1 und 4, § 11 Abs 1 Satz 1, 2 und Abs 3 (Zulassungsnummern, Sachverständige, Evidenz, Veröffentlichung).
* § 16 Abs 1 bis 5 und 8 (Räumlichkeiten, Entladen, Zollabfertigung, Versorgung): Sachpflichten ohne Zahl.
* § 15 Abs 2 und 4 (Verordnungsermächtigung, Vorbehalt).
* @nicht-modelliert 20005398/p5/abs1: Kontrollrecht der Behörde und der Organe, ohne Zahl oder Frist.
* @nicht-modelliert 20005398/p5/abs2: Duldungs- und Mitwirkungspflicht bei Kontrollen; die Strafe nach § 21 Abs 1 Z 22 rechnet `TTG.Tatbestaende.z22Erfuellt`.
* @nicht-modelliert 20005398/p5/abs3: Sofortmaßnahmen nach Art. 23 der Verordnung (EG) Nr. 1/2005 binnen angemessener Frist: Ermessen und Unionsrecht.
* @nicht-modelliert 20005398/p5/abs4: Vorschreibung der Kosten mit Bescheid: Verfahren.
* @nicht-modelliert 20005398/p10/abs1: Erteilung bei Vorliegen der Voraussetzungen des Anhangs III der Verordnung (EG) Nr. 1/2005 (Unionsrecht) und Zulassungsnummern.
* @nicht-modelliert 20005398/p10/abs4: Erfassung der Zulassungen: Behördenorganisation.
* @nicht-modelliert 20005398/p11/abs1/satz1-2: Erteilung nach Anhang III Kapitel II der Verordnung (EG) Nr. 1/2005 und Zulassungsnummern.
* @nicht-modelliert 20005398/p11/abs2/satz1: Beiziehung von Sachverständigen.
* @nicht-modelliert 20005398/p11/abs3: Erfassung, Meldung und Veröffentlichung: Behördenorganisation.
* @nicht-modelliert 20005398/p12/abs1: Träger der Lehrgänge.
* @nicht-modelliert 20005398/p12/abs2: Verordnungsauftrag.
* @nicht-modelliert 20005398/p12/abs3: Berechtigung der Lehrgangsstellen zur Ausstellung.
* @nicht-modelliert 20005398/p12/abs5: Verordnungsauftrag.
* @nicht-modelliert 20005398/p15/abs1/z3: Reinigungspflicht ohne Zahl oder Frist.
* @nicht-modelliert 20005398/p15/abs2: Verordnungsermächtigung.
* @nicht-modelliert 20005398/p15/abs4: Vorbehalt anderer tierseuchenrechtlicher Bestimmungen.
* @nicht-modelliert 20005398/p16/abs1: Räume am Flugplatz: Sachpflicht.
* @nicht-modelliert 20005398/p16/abs2: Entladen und Unterbringung bei Verzögerung: Sachpflichten ohne Zahl.
* @nicht-modelliert 20005398/p16/abs3: Vorrang bei der Zollabfertigung.
* @nicht-modelliert 20005398/p16/abs4: Versorgung und Klima am Aufenthaltsflugplatz: Sachpflichten.
* @nicht-modelliert 20005398/p16/abs5: Versorgung am Umladeflugplatz: Sachpflichten.
* @nicht-modelliert 20005398/p16/abs8: Unterbringung bei Nichtabholung: Sachpflicht ohne Frist.
-/

-- Modultabelle: §§ 5, 10, 11, 12, 15, 16, 17, 20 TTG 2007 | `sperre_endet_mit_vorlage`, `sechs_stunden_grenze`

namespace AustrianLawLean.TTG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TTG

/-! ## Kontrollfolgen (§ 5 Abs 5 und 6) -/

/-- Empfänger der Mängelmitteilung nach § 5 Abs 5. -/
inductive Empfaenger where
  /-- Die Behörde, die Zulassungs- oder Befähigungsnachweis ausgestellt hat. -/
  | ausstellendeBehoerde
  /-- Die Kontaktstelle nach § 8 (das Bundesministerium). -/
  | kontaktstelle
  deriving DecidableEq, Repr

/-- § 5 Abs 5: innerösterreichische Transporte an die ausstellende Behörde, alle anderen an die Kontaktstelle.
    @key 20005398/p5/abs5 -/
def empfaenger (innerOesterreich : Bool) : Empfaenger :=
  if innerOesterreich then .ausstellendeBehoerde else .kontaktstelle

/-- Ende der Monatsfrist des § 5 Abs 6 nach Abschluss des Transports, mit der Verschiebung nach § 33 Abs 2 AVG. -/
def datenFristende (abschluss : Datum) : Datum :=
  fristendeAvg33 (abschluss.plusMonate 1)

/-- § 5 Abs 6 Satz 2: Sind weitere Transporte für diesen Auftraggeber derzeit nicht abzufertigen? Vorausgesetzt ist, dass er einen
    Langstreckentransport in Drittstaaten von Österreich aus in Auftrag gegeben hat. `vorlage` ist der Tag, an dem die Daten
    beigebracht wurden (`none`: noch nicht). `none` für Abschlüsse vor dem 1. September 2022 (Abs 6 gab es nicht).
    @key 20005398/p5/abs6 -/
def gesperrt (abschluss : Datum) (vorlage : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.lt abschluss fassung2022 || decide (heute.jahr < 2000) then none
  else
    let ohne := (abschluss.plusMonate 1).toTag
    let mit := (datenFristende abschluss).toTag
    let fehlt := match vorlage with
      | none => true
      | some v => decide (heute.toTag < v.toTag)
    some (if !fehlt || decide (heute.toTag ≤ ohne) then .nein else if mit < heute.toTag then .ja else .offen)

/-! ## Verlängerung und Entzug der Zulassung (§ 10 Abs 2 und 3, § 11 Abs 1) -/

/-- Ist die Meldung am Tag `meldung` früh und spät genug („spätestens drei Monate und längstens sechs Monate vor Ablauf“)? `offen` an den
    Grenztagen, wenn die zurückgerechnete Grenze auf einen freien Tag fällt, und bei einer Meldung nach dem Dreimonatstag, wenn das
    Fenster die Zeit vom 22. März bis 30. April 2020 berührt (§ 2 Abs 1 Z 1 COVID-19-VwBG), höchstens 40 Tage nach dem Dreimonatstag.
    Der Ablauf ist der Tag, an dem die Zulassung endet. Die Funktion prüft keinen Geltungsbeginn (den prüft `verlaengerung`).
    @key 20005398/p10/abs2 -/
def meldefenster (ablauf meldung : Datum) : Wertung :=
  if ablauf.jahr < 2000 then .offen else
  -- Läuft die Zulassung an einem Monatsletzten ab, wird auch von Monatsletztem zu Monatsletztem gezählt (zweite Lesart).
  let anders := fun (d : Datum) =>
    if ablauf.tag = Datum.tageImMonat ablauf.jahr ablauf.monat then { d with tag := Datum.tageImMonat d.jahr d.monat } else d
  let einig := fun (a b : Wertung) => if a = b then a else Wertung.offen
  let spaetGenug := fun (d : Datum) => (Fristfunktion.rueckwaertsBehoerde.ende argKalender d.toTag).rechtzeitig meldung.toTag
  let nichtZuFrueh := fun (d : Datum) =>
    let e := Fristfunktion.rueckwaertsBehoerde.ende argKalender d.toTag
    if e.spaet ≤ meldung.toTag then Wertung.ja else if meldung.toTag < e.frueh then .nein else .offen
  let drei := DatumZurueck.monateZurueck ablauf 3
  let sechs := DatumZurueck.monateZurueck ablauf 6
  if Datum.le ⟨2020, 3, 22⟩ drei && Datum.le sechs ⟨2020, 4, 30⟩ && Datum.lt drei meldung &&
      Datum.le meldung (Datum.ofTag (werktagAvg (Datum.plusTage drei 40).toTag)) then .offen else
  Wertung.und (einig (spaetGenug drei) (spaetGenug (anders drei))) (einig (nichtZuFrueh sechs) (nichtZuFrueh (anders sechs)))

/-- § 10 Abs 2 (auch § 11 Abs 1): Ist die Verlängerung um fünf Jahre zu erteilen? Die Voraussetzungen müssen weiterhin vorliegen
    (`voraussetzungen`) und es dürfen keine ausschließenden Umstände eingetreten sein (`ausschluss`). `nein` heißt nur: kein Anspruch nach
    Abs 2. `none` für Meldungen vor dem 1. August 2007.
    @key 20005398/p10/abs2
    @key 20005398/p11/abs1/satz3 -/
def verlaengerung (ablauf meldung : Datum) (voraussetzungen ausschluss : Wertung) : Option Wertung :=
  if Datum.lt meldung inKraft2007 then none
  else some (Wertung.und (meldefenster ablauf meldung) (Wertung.und voraussetzungen (Wertung.nicht ausschluss)))

/-- Folge nach § 10 Abs 3. -/
inductive Entzug where
  | keiner
  /-- Bis zur Herstellung des gesetzmäßigen Zustandes. -/
  | bisHerstellung
  | dauernd
  | offen
  deriving DecidableEq, Repr

/-- § 10 Abs 3 (auch § 11 Abs 1 Satz 3, Abs 2 Satz 2 sinngemäß): `festgestellt` heißt, die Zulassungsvoraussetzungen fehlen nach Kontrollen oder
    Meldungen; `behoben`, ob die Mängel in der angemessenen Frist der Behörde behoben wurden; `herstellbar`, ob der gesetzmäßige Zustand
    herstellbar ist. Eine laufende Frist ist kein Entzug.
    @key 20005398/p10/abs3
    @key 20005398/p11/abs2/satz2 -/
def entzug (festgestellt fristAbgelaufen : Bool) (behoben herstellbar : Wertung) : Entzug :=
  if !festgestellt || !fristAbgelaufen then .keiner
  else match behoben with
    | .ja => .keiner
    | .offen => .offen
    | .nein => match herstellbar with
      | .ja => .bisHerstellung
      | .nein => .dauernd
      | .offen => .offen

/-! ## Befähigungsnachweis (§ 12 Abs 4) -/

/-- § 12 Abs 4: Ist der Befähigungsnachweis zu entziehen? `verstoss`: ein Verstoß gegen die Verordnung (EG) Nr. 1/2005 oder nationale
    tierschutzrelevante Vorschriften wurde bei Kontrollen oder Meldungen festgestellt; `kenntnisseFehlen`: er ist derart, dass das Fehlen der
    Kenntnisse anzunehmen ist. Ob befristet oder dauernd, liegt bei der Behörde.
    @key 20005398/p12/abs4 -/
def befaehigungEntziehen (verstoss : Bool) (kenntnisseFehlen : Wertung) : Wertung :=
  if verstoss then kenntnisseFehlen else .nein

/-! ## Seuchenschutz (§ 15 Abs 1 und 3) -/

/-- Verkehrsmittel des Transports. -/
inductive Mittel where
  | strasse
  | schiene
  | schiff
  | luft
  deriving DecidableEq, Repr

/-- Die Tierklassen des § 15 Abs 3; `andere` für alle übrigen. -/
inductive Klasse where
  | einhufer
  | wiederkaeuer
  | schwein
  | gefluegel
  | andere
  deriving DecidableEq, Repr

/-- § 15 Abs 3: Braucht es vor der Verladung die klinische Untersuchung durch den bestellten Tierarzt?
    @key 20005398/p15/abs3 -/
def untersuchungNoetig (k : Klasse) (m : Mittel) : Bool :=
  (k != .andere) && (m != .strasse)

/-- § 15 Abs 1 Z 1 und 2: Verletzen die Umstände eine der beiden Bedingungen? `mitAnderen`: mehrere Tiere im selben Transportmittel;
    `gleicherStatus`: derselbe Gesundheitsstatus nach den bundeseinheitlichen Programmen; `direktSchlachthof`: die Ausnahme der Z 2.
    @key 20005398/p15/abs1/satz1
    @key 20005398/p15/abs1/z1
    @key 20005398/p15/abs1/z2 -/
def seuchenbedingungVerletzt (verdacht mitAnderen gleicherStatus direktSchlachthof : Bool) : Bool :=
  verdacht || (mitAnderen && !direktSchlachthof && !gleicherStatus)

/-! ## Flug- und Bahntransporte (§ 16 Abs 6 und 7, § 17) -/

/-- Wer für die unverzügliche tierärztliche Betreuung erkrankter oder verletzter Tiere sorgt. -/
inductive Pflichtiger where
  | begleitperson
  | empfaenger
  | transportunternehmer
  /-- Der Transportunternehmer, der den weiteren Transport durchführt. -/
  | weitererTransportunternehmer
  deriving DecidableEq, Repr

/-- § 16 Abs 6 (auch § 17): begleitet: die Begleitperson; unbegleitet am Bestimmungsort der Empfänger, wenn unerreichbar der
    Transportunternehmer; in allen übrigen Fällen der Unternehmer, der weiterbefördert.
    @key 20005398/p16/abs6
    @key 20005398/p17 -/
def tierarztPflichtiger (begleitet amBestimmungsort empfaengerErreichbar : Bool) : Pflichtiger :=
  if begleitet then .begleitperson
  else if amBestimmungsort then (if empfaengerErreichbar then .empfaenger else .transportunternehmer)
  else .weitererTransportunternehmer

/-- § 16 Abs 7 (auch § 17): neue tierärztliche Bestätigung der Transportfähigkeit, wenn nach Ankunft länger als sechs Stunden weitertransportiert
    werden soll und nicht schon andere Bestimmungen eine Untersuchung verlangen.
    @key 20005398/p16/abs7 -/
def neueBestaetigung (minutenWeiter : Nat) (andereUntersuchungNoetig : Bool) : Bool :=
  decide (360 < minutenWeiter) && !andereUntersuchungNoetig

/-! ## Vorübergehendes Beförderungsverbot (§ 20) -/

/-- § 20: Kann der Bundesminister ein befristetes Beförderungsverbot aussprechen? Vorausgesetzt ist eine Feststellung auf Grund von
    Kontrollen oder Meldungen gemäß § 5 Abs 5. Eine Befugnis, keine Pflicht: `ja` heißt „darf“. `nein`,
    wenn der Unternehmer in Österreich zugelassen ist oder die Mittel des Informationsaustausches nicht ausgeschöpft sind.
    @key 20005398/p20 -/
def verbotZulaessig (inOesterreichZugelassen mittelAusgeschoepft : Bool) (wiederholt ernsthaft : Wertung) : Wertung :=
  if inOesterreichZugelassen || !mittelAusgeschoepft then .nein
  else Wertung.oder wiederholt ernsthaft

/-! ## Sätze -/

/-- Ein vorgelegter Datensatz beendet die Sperre: Ab dem Vorlagetag ist nichts mehr gesperrt. -/
theorem sperre_endet_mit_vorlage (a v h : Datum) (ha : Datum.lt a fassung2022 = false) (hv : v.toTag ≤ h.toTag)
    (hj : 2000 ≤ h.jahr) : gesperrt a (some v) h = some .nein := by
  have : ¬ h.toTag < v.toTag := by omega
  have hj' : ¬ h.jahr < 2000 := by omega
  simp [gesperrt, ha, this, hj']

example : gesperrt ⟨2026, 3, 2⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = some .nein :=
  sperre_endet_mit_vorlage _ _ _ (by decide) (Nat.le_refl _) (by decide)

/-- Ein Weitertransport von höchstens sechs Stunden braucht nie eine neue Bestätigung. -/
theorem sechs_stunden_grenze (m : Nat) (a : Bool) (h : m ≤ 360) : neueBestaetigung m a = false := by
  have : ¬ 360 < m := by omega
  simp [neueBestaetigung, this]

example : neueBestaetigung 360 false = false := sechs_stunden_grenze _ _ (by decide)
example : neueBestaetigung 361 false = true ∧ neueBestaetigung 361 true = false := by decide

/-- Ohne Feststellung fehlender Voraussetzungen oder vor Fristablauf wird nie entzogen. -/
theorem kein_entzug_ohne_frist (f : Bool) (b h : Wertung) : entzug f false b h = .keiner := by
  cases f <;> rfl

example : entzug true false .nein .nein = .keiner := kein_entzug_ohne_frist _ _ _

/-- Wer begleitet ist, für den sorgt immer die Begleitperson. -/
theorem begleitet_immer_begleitperson (b e : Bool) : tierarztPflichtiger true b e = .begleitperson := rfl

example : tierarztPflichtiger true false false = .begleitperson := begleitet_immer_begleitperson _ _

/-- Auf der Straße ist die Verladeuntersuchung nach § 15 Abs 3 nie vorgeschrieben. -/
theorem strasse_ohne_untersuchung (k : Klasse) : untersuchungNoetig k .strasse = false := by
  cases k <;> rfl

example : untersuchungNoetig .schwein .strasse = false := strasse_ohne_untersuchung _

/-- Bei direkter Verbringung in den Schlachthof schadet ein verschiedener Gesundheitsstatus nicht; der Seuchenverdacht schadet immer. -/
theorem schlachthof_status_egal (m s : Bool) : seuchenbedingungVerletzt false m s true = false ∧
    seuchenbedingungVerletzt true m s true = true := by
  cases m <;> cases s <;> decide

example : seuchenbedingungVerletzt false true false true = false := (schlachthof_status_egal true false).1

/-! ## Grenzfälle -/

example : empfaenger true = .ausstellendeBehoerde ∧ empfaenger false = .kontaktstelle := by decide

-- § 5 Abs 6: Abschluss Montag, 2. März 2026; die Monatsfrist endet am 2. April (Gründonnerstag).
example : datenFristende ⟨2026, 3, 2⟩ = ⟨2026, 4, 2⟩ := by decide +kernel
-- Abschluss 3. März: der 3. April 2026 ist Karfreitag, die Frist endet am Dienstag nach Ostern (6. April ist Ostermontag).
example : datenFristende ⟨2026, 3, 3⟩ = ⟨2026, 4, 7⟩ := by decide +kernel
example : gesperrt ⟨2026, 3, 2⟩ none ⟨2026, 4, 2⟩ = some .nein := by decide +kernel
example : gesperrt ⟨2026, 3, 2⟩ none ⟨2026, 4, 3⟩ = some .ja := by decide +kernel
example : gesperrt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 10⟩) ⟨2026, 4, 9⟩ = some .ja := by decide +kernel
-- Abschluss 3. März: zwischen dem rechnerischen Ende (3. April) und dem verschobenen (7. April) ist die Sperre offen.
example : gesperrt ⟨2026, 3, 3⟩ none ⟨2026, 4, 3⟩ = some .nein ∧ gesperrt ⟨2026, 3, 3⟩ none ⟨2026, 4, 4⟩ = some .offen ∧
    gesperrt ⟨2026, 3, 3⟩ none ⟨2026, 4, 7⟩ = some .offen ∧ gesperrt ⟨2026, 3, 3⟩ none ⟨2026, 4, 8⟩ = some .ja := by decide +kernel
example : gesperrt ⟨2022, 8, 31⟩ none ⟨2026, 1, 1⟩ = none := by decide +kernel

/-- **Das Fenster an einem Beispiel:** Die Zulassung läuft am 30. September 2027 (Donnerstag) ab. Sechs Monate vorher ist der 30. März 2027
    (Dienstag), drei Monate vorher der 30. Juni 2027 (Mittwoch). Weil der Ablauf ein Monatsletzter ist, ist der 30. März offen (von Monatsletztem
    gezählt begänne das Fenster am 31. März). -/
theorem zulassung_fenster_beispiel :
    meldefenster ⟨2027, 9, 30⟩ ⟨2027, 3, 29⟩ = .nein ∧ meldefenster ⟨2027, 9, 30⟩ ⟨2027, 3, 30⟩ = .offen ∧ meldefenster ⟨2027, 9, 30⟩ ⟨2027, 3, 31⟩ = .ja ∧
      meldefenster ⟨2027, 9, 30⟩ ⟨2027, 6, 30⟩ = .ja ∧ meldefenster ⟨2027, 9, 30⟩ ⟨2027, 7, 1⟩ = .nein := by
  decide +kernel

-- Ablauf Ende Februar: drei Monate vorher ist der 28. oder der 30. November 2026.
example : meldefenster ⟨2027, 2, 28⟩ ⟨2026, 11, 27⟩ = .ja ∧ meldefenster ⟨2027, 2, 28⟩ ⟨2026, 11, 30⟩ = .offen ∧
    meldefenster ⟨2027, 2, 28⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

-- Ablauf 3. Juli 2027: drei Monate vorher ist Samstag, der 3. April 2027; zwischen Freitag, 2. April, und dem Samstag ist offen.
example : meldefenster ⟨2027, 7, 3⟩ ⟨2027, 4, 2⟩ = .ja ∧ meldefenster ⟨2027, 7, 3⟩ ⟨2027, 4, 3⟩ = .offen ∧
    meldefenster ⟨2027, 7, 3⟩ ⟨2027, 4, 4⟩ = .nein := by decide +kernel

-- Frühjahr 2020: Dreimonatstag 1. April 2020, Meldung am 15. April: offen; Dreimonatstag 20. März 2020 (vor der Zeit): zu spät. Eine
-- Meldung vor der Sechsmonatsgrenze bleibt zu früh, eine nach dem Ablauf zu spät.
example : meldefenster ⟨2020, 7, 1⟩ ⟨2020, 4, 1⟩ = .ja ∧ meldefenster ⟨2020, 7, 1⟩ ⟨2020, 4, 15⟩ = .offen ∧
    meldefenster ⟨2020, 6, 20⟩ ⟨2020, 4, 15⟩ = .nein ∧ meldefenster ⟨2020, 7, 1⟩ ⟨2019, 12, 2⟩ = .nein ∧
    meldefenster ⟨2020, 7, 1⟩ ⟨2020, 7, 2⟩ = .nein ∧ meldefenster ⟨2020, 6, 22⟩ ⟨2020, 3, 23⟩ = .offen ∧
    meldefenster ⟨2020, 10, 30⟩ ⟨2020, 7, 31⟩ = .offen ∧ meldefenster ⟨2020, 11, 2⟩ ⟨2020, 8, 3⟩ = .nein := by decide +kernel
-- Dreimonatstag 1. April 2020: 40 Tage danach ist Montag, 11. Mai. Bis dahin offen, danach (auch am 30. Juni) zu spät.
example : meldefenster ⟨2020, 7, 1⟩ ⟨2020, 5, 11⟩ = .offen ∧ meldefenster ⟨2020, 7, 1⟩ ⟨2020, 5, 12⟩ = .nein ∧
    meldefenster ⟨2020, 7, 1⟩ ⟨2020, 6, 30⟩ = .nein := by decide +kernel

-- Ränder des Fensters 2020: Dreimonatstag 21. März (nicht berührt), Sechsmonatstag 1. Mai (nicht berührt), 40. Tag 12. Mai.
example : meldefenster ⟨2020, 6, 21⟩ ⟨2020, 4, 15⟩ = .nein ∧ meldefenster ⟨2020, 11, 1⟩ ⟨2020, 8, 15⟩ = .nein ∧
    meldefenster ⟨2020, 7, 2⟩ ⟨2020, 5, 12⟩ = .offen := by decide +kernel
-- Vor 2000 nicht gerechnet. Sechsmonatstag Samstag, 3. April 2027: Meldung am Freitag davor ist offen.
example : meldefenster ⟨1999, 12, 31⟩ ⟨1999, 8, 1⟩ = .offen ∧ meldefenster ⟨2000, 12, 31⟩ ⟨2000, 8, 1⟩ = .ja ∧
    meldefenster ⟨2027, 10, 3⟩ ⟨2027, 4, 2⟩ = .offen := by decide +kernel

example : verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 5, 3⟩ .ja .nein = some .ja := by decide +kernel
example : verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 5, 3⟩ .ja .ja = some .nein := by decide +kernel
example : verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 5, 3⟩ .offen .nein = some .offen := by decide +kernel
example : verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 7, 1⟩ .ja .nein = some .nein := by decide +kernel
example : verlaengerung ⟨2012, 1, 1⟩ ⟨2007, 7, 31⟩ .ja .nein = none := by decide +kernel

example : befaehigungEntziehen true .ja = .ja ∧ befaehigungEntziehen true .offen = .offen ∧ befaehigungEntziehen false .ja = .nein := by decide

example : entzug true true .nein .ja = .bisHerstellung ∧ entzug true true .nein .nein = .dauernd ∧ entzug true true .ja .nein = .keiner ∧
    entzug true true .offen .ja = .offen ∧ entzug true true .nein .offen = .offen ∧ entzug false true .nein .nein = .keiner := by decide

example : untersuchungNoetig .einhufer .schiene = true ∧ untersuchungNoetig .gefluegel .luft = true ∧
    untersuchungNoetig .wiederkaeuer .schiff = true ∧ untersuchungNoetig .andere .luft = false := by decide
example : seuchenbedingungVerletzt false true false false = true ∧ seuchenbedingungVerletzt false true true false = false ∧
    seuchenbedingungVerletzt false false false false = false := by decide

example : tierarztPflichtiger false true true = .empfaenger ∧ tierarztPflichtiger false true false = .transportunternehmer ∧
    tierarztPflichtiger false false true = .weitererTransportunternehmer := by decide

example : verbotZulaessig false true .ja .nein = .ja ∧ verbotZulaessig false true .nein .ja = .ja ∧
    verbotZulaessig false true .nein .nein = .nein ∧ verbotZulaessig false true .offen .nein = .offen ∧
    verbotZulaessig true true .ja .ja = .nein ∧ verbotZulaessig false false .ja .ja = .nein := by decide

end AustrianLawLean.TTG.Pflichten
