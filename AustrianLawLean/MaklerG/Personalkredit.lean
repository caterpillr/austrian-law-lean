import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MaklerG.Allgemein
import AustrianLawLean.MaklerG.Uebergang

/-!
# Personalkreditvermittler (§§ 33 bis 40 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 33 (`NOR12038545`), § 34 (`NOR40278024`), § 35 (`NOR12038547`), § 36 (`NOR12038548`), § 37 (`NOR12038549`), § 38 (`NOR12038550`), § 39 (`NOR40278025`), § 40 (`NOR12038552`).
Vorfassungen, am RIS gelesen am 22. Dezember 2026: § 34 bis 10. 6. 2010 (`NOR12038546`) und bis 19. 11. 2026 (`NOR40117824`), § 39 bis 19. 11. 2026 (`NOR40117825`), davor mit Basiszinssatz (`NOR40021883`, bis 10. 6. 2010) und mit Eskontzinsfuß (`NOR12038551`, bis 2002).

Zitate:
* **§ 33 MaklerG** (`NOR12038545`):
  * § 33: „Personalkreditvermittler ist, wer als Makler gewerbsmäßig für Kreditwerber Kreditgeschäfte (Geldkreditverträge und Gelddarlehen) im Sinn des § 1 Abs. 1 Z 3 des Bankwesengesetzes, BGBl. Nr. 532/1993 (BWG), vermittelt, die nicht durch Hypotheken sichergestellt sind.“
* **§ 34 MaklerG** (`NOR40278024`):
  * § 34 Abs 1 Satz 1: „Der Kreditvermittlungsvertrag ist nur rechtswirksam, wenn er schriftlich in ein und derselben Sprache verfaßt ist und ausdrücklich auf die Vermittlung eines Kredits oder eines Darlehens lautet.“
  * § 34 Abs 1 Satz 2: „Eine durch den Kreditvermittler für den Kreditwerber hergestellte Übersetzung des Kreditvermittlungsvertrags oder sonstiger damit im Zusammenhang stehender Schriftstücke in eine andere Sprache muß den gesamten Text erfassen.“
  * § 34 Abs 2 Satz 1: „Der Kreditvermittlungsvertrag hat bei sonstiger Unwirksamkeit folgende Angaben zu enthalten:“
  * § 34 Abs 2 Z 1: „Die genaue Bezifferung der gewünschten Kredithöhe; dies ist jener Betrag, der ohne Abzüge tatsächlich an den Kreditnehmer ausbezahlt wird (Nettokredit); diese Bezifferung darf durch den ausdrücklichen Zusatz ergänzt werden, daß der Kreditwerber mit der Vermittlung des Kredits in einer geringeren als der genau bezifferten Höhe einverstanden ist; in diesem Fall ist jedoch die Kredithöhe, die zumindest vermittelt werden muß, genau zu beziffern;“
  * § 34 Abs 2 Z 2: „als Höchstbeträge die in § 20 Abs. 2 Z 3, 7 und 8 des Verbraucherkreditgesetzes 2026 – VKrG 2026, BGBl. I Nr. 36/2026, angeführten Angaben sowie die ziffernmäßig ausgedrückte Höchstprovision; die höchstmögliche Gesamtbelastung, aufgegliedert in die höchstmögliche Kreditbelastung und die höchstmögliche Provision;“
  * § 34 Abs 2 Z 3: „den spätesten Zeitpunkt für das Vorliegen der Kreditzusage, die Mindest- und Höchstlaufzeit des Kredits und sämtliche Bedingungen für die Kreditgewährung, die der Kreditwerber zu akzeptieren bereit ist, wie eine Zinsgleitklausel, die an objektive Maßstäbe zu binden ist (§ 6 Abs. 1 Z 5 KSchG), die Gehaltsverpfändung, die Bestellung eines Bürgen, die Ausstellung eines Blankowechsels und die Vereinbarung der Folgen des Zahlungsverzugs unter Angabe des höchstmöglichen Verzugszinssatzes.“
* **§ 35 MaklerG** (`NOR12038547`):
  * § 35 Satz 1: „Der Kreditvermittlungsvertrag kann nur befristet auf die Dauer von höchstens vier Wochen abgeschlossen werden.“
  * § 35 Satz 2: „Diese Frist beginnt zu dem Zeitpunkt zu laufen, zu dem die vom Kreditwerber für die Einräumung des Kredits nachzuweisenden Voraussetzungen beim Personalkreditvermittler vorliegen.“
* **§ 36 MaklerG** (`NOR12038548`):
  * § 36: „Eine Vereinbarung, wonach der Vermittler gegenüber dem Kreditgeber die Einziehung fälliger Forderungen aus von ihm vermittelten Krediten übernimmt, ist unwirksam, es sei denn, daß es sich um eine für den Kreditnehmer kostenlose Einziehung fälliger Forderungen handelt.“
* **§ 37 MaklerG** (`NOR12038549`):
  * § 37 Satz 1: „Vergütungen wie Einschreib-, Vormerk- und Bearbeitungsgebühren sowie eine Vergütung für eine durch den Kreditvermittler für den Kreditwerber hergestellte Übersetzung des Kreditvermittlungsvertrags oder sonstiger damit in Zusammenhang stehender Schriftstücke können nicht rechtswirksam vereinbart werden.“
  * § 37 Satz 2: „Dasselbe gilt für Ablichtungen oder Gleichschriften des Kreditvermittlungsvertrags.“
* **§ 38 MaklerG** (`NOR12038550`):
  * § 38 Satz 1: „Die Vermittlung eines Kreditvertrags oder eines Darlehens ist unzulässig, ein Provisionsanspruch entsteht nicht, wenn“
  * § 38 Z 1: „vom Darlehenswerber die Unterfertigung eines Blankowechsels verlangt wird, in dem nicht das Kreditinstitut, das das Darlehen gewährt, als Wechselnehmer (Remittent) angeführt ist;“
  * § 38 Z 2: „bei einem nicht von einem Kreditinstitut zu gewährenden Darlehen vom Darlehenswerber die Unterfertigung eines Blankowechsels verlangt wird und die Begebung dieses Blankowechsels nicht Zug um Zug mit der Zuzählung des gesamten Darlehensbetrags, sondern zu einem früheren Zeitpunkt erfolgen soll;“
  * § 38 Z 3: „vom Kreditwerber die Unterfertigung eines Blankowechsels verlangt wird und die Begebung dieses Blankowechsels vor der Einigung über die Einräumung des Kredits erfolgen soll;“
  * § 38 Z 4: „entgegen § 11 KSchG die Übergabe eines Orderwechsels vereinbart ist.“
* **§ 39 MaklerG** (`NOR40278025`):
  * § 39 Abs 1: „Der Personalkreditvermittler ist verpflichtet, dem Kreditwerber Namen und Anschrift des Kreditgebers mitzuteilen, bevor der Kreditwerber durch einen Kreditvertrag oder ein Angebot gebunden ist.“
  * § 39 Abs 2 Satz 1: „Verletzt der Kreditvermittler diese Pflicht, so hat der Kreditnehmer“
  * § 39 Abs 2 Z 1: „dem Kreditvermittler keine Provision oder sonstigen Vergütungen und“
  * § 39 Abs 2 Z 2: „dem Kreditgeber die vereinbarten Zinsen und sonstigen Vergütungen nur soweit zu zahlen, als sie das Zweifache des im Zeitpunkt der Schließung des Kreditvertrages festgesetzten Basiszinssatzes nicht übersteigen.“
  * § 39 Abs 3 Satz 1: „Ist der Kreditvermittler nur auf Veranlassung des Kreditwerbers tätig geworden, so gilt der Abs. 2 Z 2 nicht.“
  * § 39 Abs 3 Satz 2: „Hat infolgedessen der Kreditnehmer mehr zu zahlen, als er bei dessen Geltung zu zahlen hätte, so hat der Kreditvermittler den Kreditwerber von der Pflicht zur Zahlung dieser Mehrbeträge an den Kreditgeber zu befreien beziehungsweise dem Kreditnehmer bereits gezahlte Beträge zu vergüten.“
  * § 39 Abs 4: „Weitergehende den Personalkreditvermittler treffende Informationspflichten bleiben unberührt.“
  * § 39 Abs 5: „Die Rechtsbeziehungen zwischen dem Kreditgeber und dem Kreditvermittler bleiben davon unberührt.“
* **§ 40 MaklerG** (`NOR12038552`):
  * § 40: „Von § 4 Abs. 2, § 6, § 7 und § 13 kann nicht zum Nachteil des Auftraggebers abgegangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 41 Abs 6: Die §§ 34 Abs 2 Z 2 und 39 Abs 1 und 4 in der Fassung 2026 gelten für Verträge ab dem 20. 11. 2026 (`MaklerG.Uebergang.regimeKredit`).

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz): § 33 (1), §§ 34 bis 40 (0). VwGH 2012/04/0026 betrifft die Ausübungsregeln der Gewerbeordnung und nicht dieses Gesetz (nach dem Titel, nicht gelesen). VfGH: keine.

* **OGH RS0118241** (`ECLI:AT:OGH0002:2003:RS0118241`): »Dass § 33 MaklerG den Personalkreditvermittler als gewerbsmäßig für Kreditwerber tätig definiert und daran bestimmte Pflichten bindet und Wirksamkeitsvoraussetzungen für den Kreditvermittlungsvertrag (zwischen Makler und Kreditwerber) aufstellt, beeinflusst eine allfällige (vertragliche) Beziehung des Kreditvermittlers zum Kreditgeber nicht.« (§ 39 Abs 5)
* **OGH RS0115716** (`ECLI:AT:OGH0002:2001:RS0115716`): »Auf einen Kreditverschaffungsvertrag ist Maklerrecht anzuwenden. Der Kreditvermittler ist Zivilmakler; hier: Anwendungsbereich HVG 1921.« Zum HVG 1921.
* **OGH RW0001054** (`ECLI:AT:OLG0009:2023:RW0001054`): »Besteht die geschuldete Leistung hauptsächlich in der Vermittlung von Kreditverträgen, dann handelt es sich um einen Maklervertrag. Die Vereinbarung einer tätigkeitsbezogenen Entlohnung ist dann unzulässig.« (OLG Wien; nicht modelliert)

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* § 35 nennt die Höchstdauer, aber nicht die Folge einer längeren Vereinbarung; das Modell beantwortet nur, ob die vereinbarte Dauer zulässig ist und ob die Frist noch läuft.
* § 39 Abs 1 verlangt die Mitteilung, ‚bevor‘ der Kreditwerber gebunden ist; bei gleichem Tag ohne Uhrzeit ist das offen. Die frühere Fassung verlangte sie ‚spätestens bei der Zuzählung‘.
* § 37 zählt die Vergütungen mit ‚wie‘ auf; über andere Vergütungen sagt er nichts.

## Befunde

* **Bei negativem Basiszinssatz wäre die Zinsgrenze des § 39 Abs 2 Z 2 negativ; das Modell rechnet 0 (`zinsgrenze_grenzfaelle`).**
* **Bei Vermittlungsverträgen vor dem 20. 11. 2026 genügt die Mitteilung des Kreditgebers noch bei der Zuzählung (`mitteilung_grenze`).**

**Annahmen:** (1) Vier Wochen sind 28 Kalendertage; der bloße Zeitablauf wird nicht auf einen Werktag verschoben. (2) Zinssätze in Basispunkten; eine negative doppelte Basis begrenzt auf 0. (3) Welcher Zinssatz bei Verträgen vor dem 1. 8. 2002 (Umstellung vom Eskontzinsfuß) gilt, rechnet das Modell nicht: Die Basis ist Eingabe (`basisBp`).

## Nicht modelliert

* @nicht-modelliert p34/abs1/satz2: Vollständigkeit einer Übersetzung; das Gesetz knüpft keine Rechtsfolge daran.
* @nicht-modelliert p39/abs5: Rechtsbeziehungen zwischen Kreditgeber und Vermittler bleiben unberührt (Hinweis ohne Rechenregel).
* BWG § 33 Abs 2 in den Fassungen vor 2010, VKrG und VKrG 2026 selbst (nur die Verweise sind erfasst); GewO § 136a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33–40 MaklerG, OGH RS0118241 | `vertrag_wirksam_grenzfaelle`, `kreditvermittlung_befristung_grenze`, `mitteilung_grenze`, `zinsgrenze_grenzfaelle`, `unzulaessig38_kein_anspruch`

namespace AustrianLawLean.MaklerG.Personalkredit

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)
open AustrianLawLean.MaklerG.Uebergang (Regime regimeKredit)

/-- @key p33/t1

    § 33: Personalkreditvermittler ist, wer als Makler gewerbsmäßig für Kreditwerber nicht hypothekarisch gesicherte Geldkreditgeschäfte (§ 1 Abs 1 Z 3 BWG) vermittelt. -/
def istPersonalkreditvermittler (makler : Wertung) (gewerbsmaessig fuerKreditwerber geldkreditgeschaeft hypothekarischGesichert : Option Bool) : Wertung :=
  und makler (und (ausTatsache gewerbsmaessig) (und (ausTatsache fuerKreditwerber)
    (und (ausTatsache geldkreditgeschaeft) (nicht (ausTatsache hypothekarischGesichert)))))

/-- Die Pflichtangaben des § 34 Abs 2. -/
inductive Angabe where
  /-- Z 1: Nettokredithöhe. -/
  | kredithoehe
  /-- Z 2: die verwiesenen Höchstbeträge (`verweisZ2`). -/
  | verwieseneHoechstbetraege
  | hoechstprovision
  /-- Z 2: höchstmögliche Gesamtbelastung, aufgegliedert. -/
  | gesamtbelastung
  /-- Z 3: spätester Zeitpunkt der Kreditzusage. -/
  | zusagezeitpunkt
  | laufzeit
  | bedingungen
  deriving DecidableEq, Repr

/-- Alle Angaben des § 34 Abs 2 Z 1 bis 3. -/
def pflichtangaben : List Angabe :=
  [.kredithoehe, .verwieseneHoechstbetraege, .hoechstprovision, .gesamtbelastung, .zusagezeitpunkt, .laufzeit, .bedingungen]

/-- Die Gesetzesstelle, auf die § 34 Abs 2 Z 2 für die Höchstbeträge verweist. -/
inductive VerweisZ2 where
  /-- Verträge bis 10. 6. 2010: § 33 Abs 2 Z 1, 2, 5 BWG. -/
  | bwg33Abs2
  /-- Bis 19. 11. 2026: § 9 Abs 2 Z 4, 7, 8 VKrG. -/
  | vkrg9Abs2
  /-- Ab 20. 11. 2026: § 20 Abs 2 Z 3, 7, 8 VKrG 2026. -/
  | vkrg2026Par20Abs2
  deriving DecidableEq, Repr

/-- @key p34/abs2/z2

    Auf welche Angaben verweist § 34 Abs 2 Z 2? Vor dem 11. 6. 2010 auf das BWG (Fassungsstand, Übergang 2010 nicht gelesen: `none`). -/
def verweisZ2 (vertrag : Option Datum) : Option VerweisZ2 :=
  match vertrag with
  | none => none
  | some v =>
    match regimeKredit (some v) with
    | .neu => some .vkrg2026Par20Abs2
    | _ => if Datum.lt v ⟨2010, 6, 11⟩ then none else some .vkrg9Abs2

/-- @key p34/abs1/satz1, p34/abs2/satz1, p34/abs2/z1, p34/abs2/z3

    § 34 Abs 1 Satz 1 und Abs 2: Der Vertrag ist rechtswirksam, wenn er schriftlich in einer Sprache verfasst ist, ausdrücklich auf die Vermittlung eines Kredits oder Darlehens lautet und alle Angaben enthält; fehlt eines, ist er unwirksam, sonst nur insofern nicht berührt (`offen` für andere Gründe). -/
def vertragNachParagraph34 (schriftlich eineSprache aufKreditvermittlungLautend : Option Bool) (angaben : List Angabe) : Wertung :=
  let form := und (ausTatsache schriftlich) (und (ausTatsache eineSprache) (ausTatsache aufKreditvermittlungLautend))
  match und form (ofBool (pflichtangaben.all angaben.contains)) with
  | .nein => .nein
  | _ => .offen

/-- @key p35/t1/satz1

    § 35 Satz 1: Ist die vereinbarte Dauer zulässig? Befristet auf höchstens vier Wochen. `none` ist unbefristet. -/
def befristungZulaessig (vereinbarteTage : Option Nat) : Wertung :=
  match vereinbarteTage with
  | none => .nein
  | some n => ofBool (decide (n ≤ 28))

/-- @key p35/t1/satz2

    § 35 Satz 2: Läuft die Frist am Tag `tag` noch? Ab dem Vorliegen der nachzuweisenden Voraussetzungen beim Vermittler; bloßer Zeitablauf, daher ohne Verschiebung. -/
def fristLaeuft (voraussetzungenVorliegen : Datum) (tage : Nat) (tag : Datum) : Bool :=
  decide (tag.toTag ≤ voraussetzungenVorliegen.toTag + min tage 28)

/-- @key p36/t1

    § 36: Vereinbarung, dass der Vermittler für den Kreditgeber fällige Forderungen einzieht: unwirksam, außer der Einzug ist für den Kreditnehmer kostenlos. -/
def inkassoVereinbarung (kostenlosFuerKreditnehmer : Option Bool) : Wertung :=
  match kostenlosFuerKreditnehmer with
  | some false => .nein
  | _ => .offen

/-- Die in § 37 genannten Vergütungen. -/
inductive Verguetung where
  | einschreibgebuehr
  | vormerkgebuehr
  | bearbeitungsgebuehr
  | uebersetzung
  | ablichtungOderGleichschrift
  | andere
  deriving DecidableEq, Repr

/-- @key p37/t1/satz1, p37/t1/satz2

    § 37: Kann die Vergütung wirksam vereinbart werden? Für die genannten nein; über andere sagt er nichts. -/
def verguetungVereinbar : Verguetung → Wertung
  | .einschreibgebuehr | .vormerkgebuehr | .bearbeitungsgebuehr | .uebersetzung | .ablichtungOderGleichschrift => .nein
  | .andere => .offen

/-- Sachverhalt zu § 38. -/
structure Wechsel where
  /-- Vom Darlehenswerber wird ein Blankowechsel verlangt. -/
  blankowechsel : Option Bool
  /-- Das gewährende Kreditinstitut ist als Wechselnehmer angeführt. -/
  kreditinstitutAlsRemittent : Option Bool
  /-- Das Darlehen wird von einem Kreditinstitut gewährt. -/
  vonKreditinstitut : Option Bool
  /-- Die Begebung erfolgt erst Zug um Zug mit der Zuzählung des gesamten Betrags. -/
  begebungZugUmZug : Option Bool
  /-- Die Begebung soll vor der Einigung über den Kredit erfolgen. -/
  begebungVorEinigung : Option Bool
  /-- Entgegen § 11 KSchG ist die Übergabe eines Orderwechsels vereinbart. -/
  orderwechselEntgegen11KSchG : Option Bool

/-- @key p38/t1/satz1, p38/z1, p38/z2, p38/z3, p38/z4

    § 38 Z 1 bis 4: Ist die Vermittlung unzulässig (und entsteht daher kein Provisionsanspruch)? -/
def unzulaessig38 (w : Wechsel) : Wertung :=
  let blanko := ausTatsache w.blankowechsel
  oder (und blanko (nicht (ausTatsache w.kreditinstitutAlsRemittent)))
    (oder (und blanko (und (nicht (ausTatsache w.vonKreditinstitut)) (nicht (ausTatsache w.begebungZugUmZug))))
      (oder (und blanko (ausTatsache w.begebungVorEinigung)) (ausTatsache w.orderwechselEntgegen11KSchG)))

/-- Entsteht nach § 38 kein Provisionsanspruch? `nein` heißt: kein Anspruch; sonst offen. -/
def provisionsanspruchNach38 (w : Wechsel) : Wertung :=
  match unzulaessig38 w with
  | .ja => .nein
  | _ => .offen

/-- @key p39/abs1

    § 39 Abs 1: Ist die Mitteilungspflicht erfüllt? Neue Fassung: bevor der Kreditwerber gebunden ist; alte (Verträge vor dem 20. 11. 2026): spätestens bei der Zuzählung. -/
def mitteilungRechtzeitig (vermittlungsvertrag : Option Datum) (mitgeteilt : Option Datum) (gebunden zugezaehlt : Datum) : Wertung :=
  match mitgeteilt with
  | none => .nein
  | some m =>
    let alt := ofBool (Datum.le m zugezaehlt)
    let neu := if Datum.lt m gebunden then .ja else if m = gebunden then .offen else .nein
    match regimeKredit vermittlungsvertrag with
    | .alt => alt
    | .neu => neu
    | .offen => if alt = neu then alt else .offen

/-- @key p39/abs2/satz1, p39/abs2/z1

    § 39 Abs 2 Z 1: Kann der Vermittler Provision oder sonstige Vergütung verlangen? Bei Verletzung nein. -/
def provisionNachVerletzung (mitteilungRechtzeitig : Wertung) : Wertung :=
  match mitteilungRechtzeitig with
  | .nein => .nein
  | _ => .offen

/-- @key p39/abs2/z2, p39/abs3/satz1

    § 39 Abs 2 Z 2 und Abs 3 Satz 1: Zinssatz, den der Kreditnehmer dem Kreditgeber bei Verletzung zu zahlen hat (Basispunkte): höchstens das Doppelte des Basiszinssatzes; wurde der Vermittler nur auf Veranlassung des Kreditwerbers tätig, gilt die vereinbarte Höhe. -/
def zinsAnKreditgeber (verletzt nurAufVeranlassungDesKreditwerbers : Option Bool) (vereinbartBp : Nat) (basisBp : Int) : Option Nat :=
  match verletzt, nurAufVeranlassungDesKreditwerbers with
  | some false, _ => some vereinbartBp
  | some true, some true => some vereinbartBp
  | some true, some false => some (min vereinbartBp (2 * basisBp).toNat)
  | _, _ => none

/-- @key p39/abs3/satz2

    § 39 Abs 3 Satz 2: Mehrbetrag, von dem der Vermittler den Kreditwerber befreien bzw den er vergüten muss (Cent): was wegen Abs 3 mehr zu zahlen ist als bei Geltung des Abs 2 Z 2. -/
def mehrbetragVomVermittler (zuZahlenCent beiGeltungCent : Nat) : Nat := zuZahlenCent - beiGeltungCent

/-- @key p39/abs4

    § 39 Abs 4: Welche weiteren Informationspflichten bleiben? Neue Fassung: weitergehende unberührt; alte: die des § 136a Abs 1a GewO. -/
def informationspflichtGewo136a (vermittlungsvertrag : Option Datum) : Wertung :=
  match regimeKredit vermittlungsvertrag with
  | .alt => .ja
  | _ => .offen

/-- Bestimmungen, von denen beim Personalkredit nicht zum Nachteil des Auftraggebers abgegangen werden darf (§ 40). -/
inductive Vorschrift40 where
  | paragraph4Abs2
  | paragraph6
  | paragraph7
  | paragraph13
  | andere
  deriving DecidableEq, Repr

/-- @key p40/t1

    § 40: nachteilige Abweichung von den genannten Bestimmungen ist unwirksam. -/
def abweichung40 (v : Vorschrift40) (nachteil : Wertung) : Wertung :=
  Allgemein.abweichungWirksam (match v with
    | .paragraph4Abs2 | .paragraph6 | .paragraph7 | .paragraph13 => true
    | .andere => false) nachteil

/-! ## Sätze -/

/-- § 33 und § 34. -/
theorem vertrag_wirksam_grenzfaelle :
    istPersonalkreditvermittler .ja (some true) (some true) (some true) (some false) = .ja ∧
    istPersonalkreditvermittler .ja (some true) (some true) (some true) (some true) = .nein ∧
    istPersonalkreditvermittler .ja (some false) (some true) (some true) (some false) = .nein ∧
    istPersonalkreditvermittler .ja (some true) (some false) (some true) (some false) = .nein ∧
    istPersonalkreditvermittler .ja (some true) (some true) (some false) (some false) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) pflichtangaben = .offen ∧
    vertragNachParagraph34 (some false) (some true) (some true) pflichtangaben = .nein ∧
    vertragNachParagraph34 (some true) (some false) (some true) pflichtangaben = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some false) pflichtangaben = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .hoechstprovision) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .kredithoehe) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .verwieseneHoechstbetraege) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .gesamtbelastung) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .zusagezeitpunkt) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .laufzeit) = .nein ∧
    vertragNachParagraph34 (some true) (some true) (some true) (pflichtangaben.erase .bedingungen) = .nein := by
  decide

/-- § 34 Abs 2 Z 2: Verweis nach dem Vertragstag. -/
theorem hoechstbetraege_verweis_grenzen :
    verweisZ2 (some ⟨2010, 6, 10⟩) = none ∧ verweisZ2 (some ⟨2010, 6, 11⟩) = some .vkrg9Abs2 ∧
    verweisZ2 (some ⟨2026, 11, 19⟩) = some .vkrg9Abs2 ∧ verweisZ2 (some ⟨2026, 11, 20⟩) = some .vkrg2026Par20Abs2 ∧
    verweisZ2 none = none := by
  decide

/-- § 35 an den Grenzwerten: 28 Tage zulässig, 29 nicht; die Frist ab 1. 3. 2026 läuft bis einschließlich 29. 3. -/
theorem kreditvermittlung_befristung_grenze :
    befristungZulaessig (some 28) = .ja ∧ befristungZulaessig (some 29) = .nein ∧ befristungZulaessig none = .nein ∧
    fristLaeuft ⟨2026, 3, 1⟩ 28 ⟨2026, 3, 29⟩ = true ∧ fristLaeuft ⟨2026, 3, 1⟩ 28 ⟨2026, 3, 30⟩ = false ∧
    fristLaeuft ⟨2026, 3, 1⟩ 60 ⟨2026, 3, 30⟩ = false ∧ fristLaeuft ⟨2026, 3, 1⟩ 7 ⟨2026, 3, 9⟩ = false := by
  decide +kernel

/-- §§ 36 und 37. -/
theorem nebenabreden_grenzfaelle :
    inkassoVereinbarung (some false) = .nein ∧ inkassoVereinbarung (some true) = .offen ∧ inkassoVereinbarung none = .offen ∧
    verguetungVereinbar .einschreibgebuehr = .nein ∧ verguetungVereinbar .vormerkgebuehr = .nein ∧
    verguetungVereinbar .bearbeitungsgebuehr = .nein ∧ verguetungVereinbar .uebersetzung = .nein ∧
    verguetungVereinbar .ablichtungOderGleichschrift = .nein ∧ verguetungVereinbar .andere = .offen := by
  decide

/-- § 38: ohne Wechselabreden offen; jede der vier Ziffern genügt für ‚kein Anspruch‘. -/
theorem unzulaessig38_kein_anspruch :
    provisionsanspruchNach38 ⟨some false, none, none, none, none, some false⟩ = .offen ∧
    provisionsanspruchNach38 ⟨some true, some false, none, none, some false, some false⟩ = .nein ∧
    provisionsanspruchNach38 ⟨some true, some true, some false, some false, some false, some false⟩ = .nein ∧
    provisionsanspruchNach38 ⟨some true, some true, some true, some false, some true, some false⟩ = .nein ∧
    provisionsanspruchNach38 ⟨some false, some true, some true, some true, some false, some true⟩ = .nein ∧
    provisionsanspruchNach38 ⟨some true, some true, some false, some true, some false, some false⟩ = .offen ∧
    provisionsanspruchNach38 ⟨some true, some true, some true, some false, some false, some false⟩ = .offen ∧
    unzulaessig38 ⟨some false, none, none, none, none, some false⟩ = .nein := by
  decide

/-- § 39 Abs 1 an den Grenztagen beider Fassungen. -/
theorem mitteilung_grenze :
    mitteilungRechtzeitig (some ⟨2026, 11, 19⟩) (some ⟨2026, 12, 10⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .ja ∧
    mitteilungRechtzeitig (some ⟨2026, 11, 19⟩) (some ⟨2026, 12, 11⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein ∧
    mitteilungRechtzeitig (some ⟨2026, 11, 20⟩) (some ⟨2026, 12, 10⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein ∧
    mitteilungRechtzeitig (some ⟨2026, 11, 20⟩) (some ⟨2026, 11, 30⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .ja ∧
    mitteilungRechtzeitig (some ⟨2026, 11, 20⟩) (some ⟨2026, 12, 1⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .offen ∧
    mitteilungRechtzeitig none (some ⟨2026, 12, 5⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .offen ∧
    mitteilungRechtzeitig none (some ⟨2026, 11, 30⟩) ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .ja ∧
    mitteilungRechtzeitig none none ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein := by
  decide

/-- § 39 Abs 2 und 3: Zinsgrenze, auch bei negativer Basis. -/
theorem zinsgrenze_grenzfaelle :
    zinsAnKreditgeber (some true) (some false) 900 150 = some 300 ∧ zinsAnKreditgeber (some true) (some false) 200 150 = some 200 ∧
    zinsAnKreditgeber (some true) (some false) 900 (-25) = some 0 ∧ zinsAnKreditgeber (some true) (some true) 900 150 = some 900 ∧
    zinsAnKreditgeber (some false) none 900 150 = some 900 ∧ zinsAnKreditgeber none (some false) 900 150 = none ∧
    zinsAnKreditgeber (some true) none 900 150 = none ∧
    mehrbetragVomVermittler 1500 900 = 600 ∧ mehrbetragVomVermittler 900 1500 = 0 ∧
    provisionNachVerletzung .nein = .nein ∧ provisionNachVerletzung .ja = .offen ∧ provisionNachVerletzung .offen = .offen := by
  decide

/-- § 39 Abs 4 und § 40. -/
theorem informationspflicht_und_zwingend :
    informationspflichtGewo136a (some ⟨2026, 11, 19⟩) = .ja ∧ informationspflichtGewo136a (some ⟨2026, 11, 20⟩) = .offen ∧
    informationspflichtGewo136a none = .offen ∧
    abweichung40 .paragraph4Abs2 .ja = .nein ∧ abweichung40 .paragraph6 .ja = .nein ∧ abweichung40 .paragraph7 .ja = .nein ∧
    abweichung40 .paragraph13 .ja = .nein ∧ abweichung40 .andere .ja = .offen ∧ abweichung40 .paragraph6 .nein = .offen := by
  decide

end AustrianLawLean.MaklerG.Personalkredit
