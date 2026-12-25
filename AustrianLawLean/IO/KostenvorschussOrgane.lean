import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.IO.Eroeffnungsantrag
import AustrianLawLean.IO.Kostendeckung
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Kostenvorschuss der Organe und des Mehrheitsgesellschafters (§§ 72a bis 72d IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 72a (`NOR40118453`), § 72b (`NOR40118454`), § 72c (`NOR12039491`), § 72d (`NOR40118027`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 72 (`NOR40118452`, gerechnet in `IO.Kostendeckung`), § 252 (`NOR40194583`), § 273 (`NOR40118062`).

* **§ 72a Abs 1:** Die organschaftlichen Vertreter einer juristischen Person sind „zur Leistung eines Kostenvorschusses für die Anlaufkosten, höchstens jedoch zu 4 000 Euro, zur ungeteilten Hand verpflichtet“.
* **§ 72a Abs 2:** Verpflichtet sind auch alle, „die innerhalb der letzten drei Monate vor der Einbringung des Antrags auf Eröffnung des Insolvenzverfahrens organschaftliche Vertreter des Schuldners waren“, „nicht jedoch Notgeschäftsführer“.
* **§ 72b Abs 1:** Das Gericht fordert sie auf, „binnen 14 Tagen einen vom Gericht festzulegenden Betrag zu zahlen und ein Vermögensverzeichnis über ihre Vermögenslage vorzulegen“. Das Verzeichnis „entfällt, wenn der Vorschuß geleistet wird“. Der Beschluss „ist sofort vollstreckbar“.
* **§ 72b Abs 3:** Reicht das Vermögen dieser Personen, „so hat der Insolvenzverwalter den Kostenvorschuß von ihnen hereinzubringen“.
* **§ 72b Abs 4 und 5:** Anfechten kann der Vertreter den Auftrag nur, „als er die sich aus der Organstellung ergebende Verpflichtung bestreitet“; das Rechtsmittel hat „keine aufschiebende Wirkung“.
* **§ 72c:** Den gezahlten Betrag kann der Vertreter „nur als Masseforderung geltend machen“.
* **§ 72d:** „Neben den organschaftlichen Vertretern“ ist auch ein Gesellschafter verpflichtet, „dessen Anteil an der Gesellschaft mehr als 50 % beträgt“; §§ 72 bis 72c gelten für ihn entsprechend.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 72a 2/0, § 72b 0/0, § 72c 0/0, § 72d 1/0. Dazu eine Suche in den Entscheidungstexten: § 72a 6, § 72d 16. Die folgenden Entscheidungen sind im Volltext gelesen.

* **OLG Wien 6 R 234/24m, RW0001113** (2024): Es zählt, wer tatsächlich Organ war, nicht der Stand des Firmenbuchs; eine Abberufung wirkt ohne Eintragung (RS0006938 [T5]). Dass die Stellung zu früh geendet hat, kann im Rekurs nach § 72b Abs 4 eingewendet werden; bescheinigen muss es, wer abberufen wurde.
* **OLG Wien 6 R 191/26s** (2026): Zahlungspflichtig ist auch, wer erst nach dem Antrag Geschäftsführerin wurde und bei der Eröffnung noch im Amt war, auch wenn sie bald danach zurücktritt; § 72a soll verhindern, dass sich jemand der Haftung entzieht, und »Gleiches muss für ein Organ gelten, das trotz absehbarer Insolvenz die Organstellung übernimmt«. Dass sie nie tätig war und nichts von den Schulden wusste, hilft nicht.
* **OLG Wien 28 R 93/12w, RW0000731** (2012): §§ 72a und 72d betreffen nur juristische Personen, nicht die unbeschränkt haftenden Gesellschafter einer Personengesellschaft.

**Materialien** (Auslegungshilfe): ErläutRV 734 BlgNR XX. GP: Eine Weisung der Gesellschafter, keinen Antrag zu stellen, ‚kann nicht entlasten‘. Der Auftrag kann schon ergehen, bevor geklärt ist, ob die Gesellschaft genug Vermögen hat. Angefochten werden kann er ‚nur dem Grunde nach, nicht etwa der Höhe nach‘. Kosten einer Exekution gegen den Vertreter sind keine Masseforderung. ErläutRV 612 BlgNR XXIV. GP: § 72d soll die Abweisungen ‚mangels Masse weiter … reduzieren‘.

## Befunde

* **Ein Rücktritt kurz vor dem Insolvenzantrag hilft nicht** (`io_vorschusspflicht_ausgeschieden`): Wer in den letzten drei Monaten davor Geschäftsführer war, muss zahlen.
* **Wer eine GmbH übernimmt, gegen die schon ein Insolvenzantrag läuft, muss ebenfalls zahlen** (`io_vorschusspflicht_ausgeschieden`), auch nach wenigen Wochen im Amt.
* **Das Firmenbuch entscheidet nicht** (`io_vorschusspflicht_ausgeschieden`): Wer noch eingetragen, aber schon länger abberufen ist, zahlt nichts, muss das aber selbst bescheinigen.
* **Alle zusammen schulden höchstens 4.000 Euro** (`io_vorschuss_solidarisch`), nicht jeder für sich; das Gericht kann alles von einer Person verlangen.
* **„Ich habe kein Geld“ ist kein Rekursgrund** (`io_vorschuss_rekurs`); auch über die Höhe kann man nicht streiten.
* **Wer zahlt, bekommt das Geld nur aus der Masse zurück** (`io_vorschuss_zurueck`), und nur, wenn dort genug ist.

## Auslegung

* **„innerhalb der letzten drei Monate“:** zurückgerechnet mit `Grundlagen.DatumZurueck` vom Tag des Antrags. Endete die Stellung genau am Anfangstag, zählt sie noch mit (Lesart). Es zählt nur der Zeitablauf; ein Sonntag oder Feiertag verschiebt nichts.
* **Organ nach dem Antrag:** Wer erst nach dem Antrag bestellt wurde und noch im Amt ist, fällt unter Abs 1. Es genügt, dass sie es bei der Entscheidung über den Antrag noch war (6 R 191/26s). War sie davor schon wieder ausgeschieden, passt weder Abs 1 noch Abs 2 nach dem Wortlaut; die Begründung des OLG Wien spricht für die Pflicht: `offen`.
* **Vermögen mehrerer Verpflichteter** (§ 72b Abs 3): Das Modell verlangt, dass eine Person allein genug hat, weil jede den ganzen Betrag schuldet. Gegenlesart: Es genügt, was alle zusammen haben („verfügen die organschaftlichen Vertreter über Vermögen“).
* **„nur als Masseforderung“** (§ 72c): betrifft das Insolvenzverfahren. Den Ausgleich unter mehreren Verpflichteten (§ 896 ABGB) schließt es nicht aus.
* **Früherer Mehrheitsgesellschafter:** § 72d nennt nur den Gesellschafter, dessen Anteil mehr als 50 % „beträgt“, und verweist auf § 72a „entsprechend“. Ob damit auch gilt, wer den Anteil in den letzten drei Monaten verkauft hat, ist `offen`.
* **Genau 50 %** genügen nicht („mehr als“).
* **GmbH & Co KG:** Schuldnerin ist die KG, keine juristische Person. §§ 72a bis 72d gelten nach ihrem Wortlaut auch für die Geschäftsführer der Komplementär-GmbH nicht; Rechtsprechung dazu ist nicht gefunden.
* **14 Tage:** gerechnet ab der Zustellung des Auftrags, mit der Verschiebung nach § 126 Abs 2 ZPO (§ 252 IO, `ZPO.Bevollmaechtigte34.tagesfristEnde`), weil bis zum Ende gezahlt werden muss.
* **Teilzahlungen:** Der Vorschuss ist geleistet, wenn alle Zahlungen zusammen den festgelegten Betrag erreichen.

## Zeitlicher Bereich

* § 72d gilt für Anträge, die nach dem 30. Juni 2010 eingelangt sind (§ 273 Abs 3); davor gab es die Pflicht des Gesellschafters nicht. §§ 72a bis 72c gelten seit 1. Oktober 1997; die Grenze von 4.000 Euro gilt seit 1. Jänner 2002 (§ 72a `NOR40021805`), davor in Schilling. Das Modell rechnet in Euro und kennt diesen Wechsel nicht.

**Frühjahr 2020:** Die 14 Tage des Auftrags (als verfahrensrechtliche Frist gelesen; wäre die Zahlung eine Leistungsfrist, liefe sie gewöhnlich) rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Ausgleich zwischen mehreren Verpflichteten (§ 896 ABGB), Exekution gegen sie, einstweilige Vorkehrungen gegen sie (§ 72b Abs 3 Satz 2; siehe `IO.Sicherung`), Rückgriff eines Gläubigers, der selbst gezahlt hat (§ 71d, `IO.Kostendeckung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72a, 72b, 72c, 72d IO (Kostenvorschuss der Organe und des Mehrheitsgesellschafters), OLG Wien 6 R 234/24m, 28 R 93/12w | `io_vorschusspflicht_ausgeschieden`, `io_vorschusspflicht_gesellschafter`, `io_vorschuss_solidarisch`, `io_vorschuss_auftrag`, `io_vorschuss_und_eroeffnung`, `io_vorschuss_rekurs`, `io_vorschuss_zurueck`

namespace AustrianLawLean.IO.KostenvorschussOrgane

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Eroeffnungsantrag (Rechtsform)
open AustrianLawLean.IO.Kostendeckung (Kostenschuldner naechsterSchritt)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer zahlen muss (§§ 72a, 72d) -/

/-- Von wem das Gericht den Vorschuss verlangt. Es zählt die tatsächliche Stellung, nicht das Firmenbuch. -/
inductive Person where
  /-- Organschaftlicher Vertreter: Beginn der Stellung und ihr letzter Tag; `none`, wenn sie beim Auftrag des Gerichts oder bei der Entscheidung über den Antrag noch besteht. -/
  | organ (von : Datum) (bis : Option Datum)
  /-- Notgeschäftsführer. -/
  | notgeschaeftsfuehrer
  /-- Gesellschafter mit diesem Anteil in Promille. `verkauft`: letzter Tag dieses Anteils, wenn er beim Auftrag nicht mehr besteht. -/
  | gesellschafter (promille : Nat) (verkauft : Option Datum)
  deriving DecidableEq, Repr

/-- § 72a Abs 1 und 2, § 72d: Muss diese Person den Vorschuss leisten? `antrag`: Tag, an dem der Antrag auf Eröffnung einlangt.
    * @key p72a/abs1
    * @key p72a/abs2
    * @key p72d/t1/satz1 -/
def verpflichtet (antrag : Datum) (schuldner : Rechtsform) (p : Person) : Ausgang :=
  let imZeitraum := fun bis => Datum.le (monateZurueck antrag 3) bis
  match schuldner, p with
  | .juristischePerson, .organ _ none => .besteht
  | .juristischePerson, .organ von (some bis) => if !imZeitraum bis then .nichtGeregelt else if Datum.le von antrag then .besteht else .offen
  | .juristischePerson, .notgeschaeftsfuehrer => .ausgeschlossen
  | .juristischePerson, .gesellschafter promille verkauft =>
    if Datum.le antrag ⟨2010, 6, 30⟩ || promille ≤ 500 then .nichtGeregelt
    else match verkauft with
      | none => .besteht
      | some bis => if imZeitraum bis then .offen else .nichtGeregelt
  | _, _ => .nichtGeregelt

/-- Antrag gegen eine GmbH am 30. Jänner 2027: Wer am 30. Oktober 2026 noch Geschäftsführer war, zahlt; wer am 29. Oktober ausschied, nicht. Wer erst nach dem Antrag kam, zahlt, wenn die Person bei der Entscheidung noch im Amt war; war sie davor schon wieder weg, ist es offen. Bei einer KG gibt es die Pflicht nicht. -/
theorem io_vorschusspflicht_ausgeschieden :
    let v := verpflichtet ⟨2027, 1, 30⟩ .juristischePerson
    let o := fun b => Person.organ ⟨2020, 1, 1⟩ (some b)
    v (.organ ⟨2020, 1, 1⟩ none) = .besteht ∧ v (o ⟨2027, 1, 15⟩) = .besteht ∧ v (o ⟨2026, 10, 30⟩) = .besteht ∧ v (o ⟨2026, 10, 29⟩) = .nichtGeregelt ∧ v .notgeschaeftsfuehrer = .ausgeschlossen ∧
    v (.organ ⟨2027, 1, 30⟩ (some ⟨2027, 2, 5⟩)) = .besteht ∧ v (.organ ⟨2027, 1, 31⟩ (some ⟨2027, 2, 5⟩)) = .offen ∧ v (.organ ⟨2027, 1, 31⟩ none) = .besteht ∧
    verpflichtet ⟨2027, 1, 30⟩ (.personengesellschaft false) (.organ ⟨2020, 1, 1⟩ none) = .nichtGeregelt := by
  decide

/-- Mehr als die Hälfte verpflichtet, genau die Hälfte nicht. Wer kurz vor dem Antrag verkauft hat: offen. Vor dem 1. Juli 2010 gab es die Pflicht nicht. -/
theorem io_vorschusspflicht_gesellschafter :
    let v := verpflichtet ⟨2027, 1, 30⟩ .juristischePerson
    v (.gesellschafter 501 none) = .besteht ∧ v (.gesellschafter 500 none) = .nichtGeregelt ∧ v (.gesellschafter 1000 (some ⟨2026, 10, 30⟩)) = .offen ∧ v (.gesellschafter 1000 (some ⟨2026, 10, 29⟩)) = .nichtGeregelt ∧
    verpflichtet ⟨2010, 7, 1⟩ .juristischePerson (.gesellschafter 1000 none) = .besteht ∧ verpflichtet ⟨2010, 6, 30⟩ .juristischePerson (.gesellschafter 1000 none) = .nichtGeregelt ∧
    verpflichtet ⟨2027, 1, 30⟩ (.personengesellschaft true) (.gesellschafter 1000 none) = .nichtGeregelt := by
  decide

/-! ## Der Auftrag (§ 72b Abs 1) -/

/-- § 72a Abs 1: Was das Gericht von jeder verpflichteten Person noch verlangen kann, in Cent. „zur ungeteilten Hand“: Jede schuldet alles, bis der Betrag einmal da ist. `gezahlt`: was alle zusammen schon gezahlt haben.
    * @key p72a/abs1 -/
def nochZuZahlen (anlaufkosten : Nat) (gezahlt : List Nat) : Nat := min anlaufkosten 400000 - gezahlt.sum

/-- Anlaufkosten 6.000 Euro: höchstens 4.000. Hat eine Geschäftsführerin 1.500 gezahlt, schuldet jeder noch 2.500. -/
theorem io_vorschuss_solidarisch :
    nochZuZahlen 600000 [] = 400000 ∧ nochZuZahlen 300000 [] = 300000 ∧ nochZuZahlen 600000 [150000] = 250000 ∧ nochZuZahlen 600000 [150000, 250000] = 0 := by
  decide

/-- Wie es mit dem Auftrag an einem bestimmten Tag steht. -/
inductive Auftragslage where
  /-- Der Vorschuss ist da; ein Verzeichnis braucht es nicht. -/
  | erledigt
  /-- Die 14 Tage laufen noch; der Beschluss ist aber schon vollstreckbar. -/
  | fristLaeuft
  /-- Nicht gezahlt, aber das Verzeichnis liegt vor: Der Vorschuss ist weiter geschuldet. -/
  | nurVerzeichnis
  /-- Weder gezahlt noch ein Verzeichnis vorgelegt. -/
  | saeumig
  deriving DecidableEq, Repr

/-- § 72b Abs 1: Stand des Auftrags am Tag `tag`. `offenerBetrag`: was noch fehlt (`nochZuZahlen`). `verzeichnis`: Das Vermögensverzeichnis liegt vor.
    * @key p72b/abs1/satz1
    * @key p72b/abs1/satz2
    * @nicht-modelliert p72b/abs1/satz3: Mitteilung an die Vertreter.
    * @nicht-modelliert p72b/abs1/satz4: Exekution aus dem Beschluss.
    * @nicht-modelliert p72b/abs2: Unterschrift vor Gericht. -/
def auftrag (zustellung tag : Datum) (offenerBetrag : Nat) (verzeichnis : Bool) : Auftragslage :=
  if offenerBetrag = 0 then .erledigt
  else if verzeichnis then .nurVerzeichnis
  else if tag.toTag ≤ tagesfristEnde (argKalender .offen) zustellung.toTag 14 then .fristLaeuft
  else .saeumig

/-- Auftrag zugestellt am 4. Februar 2027: Der letzte Tag ist der 18. Februar. Zugestellt am 6. Februar: Die Frist endet am Samstag, 20. Februar, also am Montag, 22. Februar. -/
theorem io_vorschuss_auftrag :
    auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 18⟩ 400000 false = .fristLaeuft ∧ auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 19⟩ 400000 false = .saeumig ∧ auftrag ⟨2027, 2, 6⟩ ⟨2027, 2, 22⟩ 400000 false = .fristLaeuft ∧ auftrag ⟨2027, 2, 6⟩ ⟨2027, 2, 23⟩ 400000 false = .saeumig ∧
    auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 19⟩ 0 false = .erledigt ∧ auftrag ⟨2027, 2, 4⟩ ⟨2027, 2, 19⟩ 1 true = .nurVerzeichnis := by
  decide +kernel

/-! ## Was daraus für die Eröffnung folgt (§ 72 mit § 72b Abs 3) -/

/-- § 72 Abs 1 und 2, § 72d: die Eingaben für `Kostendeckung.naechsterSchritt`. `vermoegen`: ob feststeht, dass die Verpflichteten genug Vermögen haben, je Person für den ganzen Betrag (Lesart, siehe Kopf).
    * @key p72d/t1/satz2 -/
def fuerEroeffnung (offenerBetrag : Nat) (vermoegen : List Wertung) : Kostenschuldner :=
  .juristischePerson (Wertung.ofBool (offenerBetrag = 0)) (vermoegen.foldr Wertung.oder .nein)

/-- § 72b Abs 3 Satz 1: Muss der Insolvenzverwalter den Vorschuss von den Verpflichteten hereinbringen? Ja, wenn er noch offen ist und eine dieser Personen allein genug Vermögen hat (Lesart, siehe Kopf).
    * @key p72b/abs3/satz1
    * @nicht-modelliert p72b/abs3/satz2: Einstweilige Vorkehrungen gegen diese Personen. -/
def hereinbringen (offenerBetrag : Nat) (vermoegen : List Wertung) : Ausgang :=
  if offenerBetrag = 0 then .nichtGeregelt
  else match vermoegen.foldr Wertung.oder .nein with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Niemand zahlt, der Gläubiger auch nicht: Hat eine der beiden Geschäftsführerinnen genug Vermögen, wird eröffnet und das Geld bei ihr geholt. Sind alle mittellos, wird abgewiesen; ist es ungeklärt, muss das Gericht erheben. -/
theorem io_vorschuss_und_eroeffnung :
    let n := fun o v => naechsterSchritt false (fuerEroeffnung o v) .versaeumt
    n 400000 [.nein, .ja] = .eroeffnen ∧ n 400000 [.nein, .nein] = .abweisen ∧ n 400000 [.nein, .offen] = .ausnahmeKlaeren ∧ n 0 [.nein, .nein] = .eroeffnen ∧
    hereinbringen 400000 [.nein, .ja] = .besteht ∧ hereinbringen 400000 [.nein, .nein] = .nichtGeregelt ∧ hereinbringen 400000 [.offen] = .offen ∧ hereinbringen 0 [.ja] = .nichtGeregelt := by
  decide

/-! ## Rekurs und Rückforderung (§ 72b Abs 4 und 5, § 72c) -/

/-- Womit sich jemand gegen den Auftrag wehrt. -/
inductive Einwand where
  /-- Er war nie Organ (oder Mehrheitsgesellschafter), schied früher aus oder war nur Notgeschäftsführer. -/
  | keineStellung
  /-- Der Betrag ist zu hoch. -/
  | hoehe
  /-- Die Gesellschaft hat selbst genug Vermögen. -/
  | gesellschaftHatVermoegen
  /-- Er kann nicht zahlen. -/
  | keinGeld
  /-- Die Gesellschafter haben ihn angewiesen, keinen Antrag zu stellen. -/
  | weisung
  deriving DecidableEq, Repr

/-- § 72b Abs 4: Ist der Rekurs mit diesem Einwand zulässig? „nur insoweit“.
    * @key p72b/abs4 -/
def rekursZulaessig : Einwand → Ausgang
  | .keineStellung => .besteht
  | .hoehe | .gesellschaftHatVermoegen | .keinGeld | .weisung => .ausgeschlossen

/-- § 72b Abs 5: Muss trotz des Rekurses gezahlt werden? Ja, bis das Rechtsmittelgericht den Auftrag aufhebt.
    * @key p72b/abs5 -/
def zahlenTrotzRekurs (aufgehoben : Bool) : Ausgang := if aufgehoben then .nichtGeregelt else .besteht

/-- Alle Einwände. -/
theorem io_vorschuss_rekurs :
    rekursZulaessig .keineStellung = .besteht ∧ rekursZulaessig .hoehe = .ausgeschlossen ∧ rekursZulaessig .gesellschaftHatVermoegen = .ausgeschlossen ∧ rekursZulaessig .keinGeld = .ausgeschlossen ∧ rekursZulaessig .weisung = .ausgeschlossen ∧ zahlenTrotzRekurs false = .besteht ∧ zahlenTrotzRekurs true = .nichtGeregelt := by
  decide

/-- Was jemand, der den Vorschuss geleistet hat, zurückhaben will. -/
inductive Rueckforderung where
  /-- Den Vorschuss als Masseforderung. -/
  | vorschussAlsMasseforderung
  /-- Den Vorschuss im Insolvenzverfahren als Insolvenzforderung. -/
  | vorschussAlsInsolvenzforderung
  /-- Einen Anteil von anderen, die mitverpflichtet waren (§ 896 ABGB). -/
  | ausgleichUnterVerpflichteten
  /-- Die Kosten der Exekution, mit der der Vorschuss bei ihm eingetrieben wurde (ErläutRV 734 BlgNR XX. GP). -/
  | exekutionskosten
  deriving DecidableEq, Repr

/-- § 72c mit § 72d: Kann er das verlangen? „nur als Masseforderung“; der Ausgleich unter den Verpflichteten steht nicht in § 72c.
    * @key p72c/t1 -/
def rueckforderung : Rueckforderung → Ausgang
  | .vorschussAlsMasseforderung => .besteht
  | .ausgleichUnterVerpflichteten => .nichtGeregelt
  | .vorschussAlsInsolvenzforderung | .exekutionskosten => .ausgeschlossen

/-- Nur aus der Masse, und ohne die Exekutionskosten. -/
theorem io_vorschuss_zurueck :
    rueckforderung .vorschussAlsMasseforderung = .besteht ∧ rueckforderung .vorschussAlsInsolvenzforderung = .ausgeschlossen ∧ rueckforderung .ausgleichUnterVerpflichteten = .nichtGeregelt ∧ rueckforderung .exekutionskosten = .ausgeschlossen := by
  decide

end AustrianLawLean.IO.KostenvorschussOrgane
