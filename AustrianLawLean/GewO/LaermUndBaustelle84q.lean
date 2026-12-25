import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Emissionsdaten, Lärmmeldungen und Baustellen (§§ 84p bis 84r GewO 1994)

Wer eine Betriebsanlage betreibt, muss der Behörde auf Aufforderung Messdaten für Berichte an die EU liefern. Besonders große Anlagen in Städten (Ballungsräumen) mit mehr als 250 000 beziehungsweise 100 000
Einwohnern müssen ihren Lärm melden, binnen vier Wochen nach der rechtskräftigen Genehmigung. Und Gewerbetreibende auf Baustellen müssen sinngemäß bestimmte Vorschriften zum Arbeitnehmerschutz einhalten, auch wenn
sie selbst mitarbeiten.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 84p (`NOR40172616`), § 84q (`NOR40172617`), § 84r (`NOR40172618`), je seit 10. Juli 2015. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **§ 84p GewO 1994:**
  * § 84p Satz 1: „Wer nach diesem Bundesgesetz oder auf Grund darauf beruhender behördlicher Anordnungen verpflichtet ist, Messungen oder andere geeignete Verfahren zur Bestimmung von Emissionen aus seiner Betriebsanlage durchzuführen und darüber Aufzeichnungen zu führen oder andere die Betriebsanlage betreffende Daten der Behörde zur Verfügung zu stellen, hat diese Aufzeichnungen und Daten auf Aufforderung der Behörde in geeigneter Form zu übermitteln, soweit dies zur Erfüllung unionsrechtlicher Berichtspflichten erforderlich ist.“
  * § 84p Satz 2: „Die Vorlage ist gebührenfrei.“
  * § 84p Satz 3: „Betriebs- und Geschäftsgeheimnisse sind zu wahren.“
  * § 84p Satz 4: „Der Bundesminister für Wirtschaft, Familie und Jugend kann im Einvernehmen mit dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung nähere Anforderungen an die erforderlichen Messungen oder andere geeignete Verfahren zur Bestimmung von Emissionen entsprechend den jeweiligen Arten von Betriebsanlagen oder Schadstoffen, an die Art, den Aufbau und die Führung von Aufzeichnungen oder Daten sowie die Form der Übermittlung festlegen; soweit es zur Erfüllung gemeinschaftsrechtlicher Berichtspflichten notwendig ist, können in dieser Verordnung Messungen oder andere geeignete Verfahren zur Bestimmung von Emissionen aus Betriebsanlagen und die diesbezüglichen Aufzeichnungspflichten auch für bereits genehmigte Betriebsanlagen festgelegt werden.“
* **§ 84q GewO 1994:**
  * § 84q Abs 1 Satz 1: „Der Inhaber einer in der Anlage 3 zu diesem Bundesgesetz angeführten Betriebsanlage, die in einem Ballungsraum gemäß § 3 Abs. 3 des Bundes-Umgebungslärmschutzgesetzes – Bundes-LärmG, BGBl. I Nr. 60/2005, in der jeweils geltenden Fassung, mit einer insgesamt jedenfalls 250 000 Einwohner übersteigenden Einwohnerzahl liegt, hat bis längstens vier Wochen nach der rechtskräftigen Genehmigung dieser Anlage oder nach der rechtskräftigen Genehmigung einer wesentlichen Änderung dieser Anlage der Behörde die von dieser Anlage ausgehenden Lärmemissionen (bezogen auf die Lärmquelle und die Betriebsanlagengrenze) und deren Quellen zu melden.“
  * § 84q Abs 1 Satz 2: „Der Inhaber einer in der Anlage 3 zu diesem Bundesgesetz angeführten am 1. Jänner 2006 bereits genehmigten Betriebsanlage, die in einem gemäß § 3 Abs. 3 Bundes-LärmG festgelegten Ballungsraum mit einer insgesamt jedenfalls 250 000 Einwohner übersteigenden Einwohnerzahl liegt, hat der Behörde die von dieser Anlage ausgehenden Lärmemissionen (bezogen auf die Lärmquelle und die Betriebsanlagengrenze) und deren Quellen bis spätestens 1. Dezember 2006 zu melden.“
  * § 84q Abs 1 Satz 3: „Die Behörde hat die Meldungen auf Plausibilität zu prüfen und unverzüglich an den Bundesminister für Wirtschaft und Arbeit weiterzuleiten.“
  * § 84q Abs 2 Satz 1: „Der Inhaber einer in der Anlage 3 zu diesem Bundesgesetz angeführten Betriebsanlage, die in einem Ballungsraum gemäß § 3 Abs. 3 Bundes-LärmG mit einer insgesamt jedenfalls 100 000 Einwohner übersteigenden Einwohnerzahl liegt, hat bis längstens vier Wochen nach der rechtskräftigen Genehmigung dieser Anlage oder nach der rechtskräftigen Genehmigung einer wesentlichen Änderung dieser Anlage der Behörde die von dieser Anlage ausgehenden Lärmemissionen (bezogen auf die Lärmquelle und die Betriebsanlagengrenze) und deren Quellen zu melden.“
  * § 84q Abs 2 Satz 2: „Der Inhaber einer in der Anlage 3 zu diesem Bundesgesetz angeführten am 1. Jänner 2011 bereits genehmigten Betriebsanlage, die in einem gemäß § 3 Abs. 3 Bundes-LärmG festgelegten Ballungsraum mit einer insgesamt jedenfalls 100 000 Einwohner übersteigenden Einwohnerzahl liegt, hat der Behörde die von dieser Anlage ausgehenden Lärmemissionen (bezogen auf die Lärmquelle und die Betriebsanlagengrenze) und deren Quellen bis spätestens 1. März 2011 zu melden.“
  * § 84q Abs 2 Satz 3: „Die Behörde hat die Meldungen auf Plausibilität zu prüfen und unverzüglich an den Bundesminister für Wirtschaft und Arbeit weiterzuleiten.“
  * § 84q Abs 3 Satz 1: „Die von einer in der Anlage 3 zu diesem Bundesgesetz angeführten Betriebsanlage ausgehenden Lärmemissionen sind als Lden (Tag-Abend-Nacht-Lärmindex) und als Lnight (Nachtlärmindex) im Sinne der Verordnung gemäß § 11 Bundes-LärmG jeweils an der Betriebsanlagengrenze anzugeben.“
  * § 84q Abs 3 Satz 2: „Die Angabe des jeweiligen Wertes ist nur für jene Punkte der Betriebsanlagengrenze erforderlich, an denen der Lden den Wert von 55 dB, A-bewertet, und bzw. oder der Lnight den Wert von 50 dB, A-bewertet, erreicht bzw. übersteigt; sonst genügt die begründete Angabe, dass der Lden den Wert von 55 dB, A-bewertet, und bzw. oder der Lnight den Wert von 50 dB, A-bewertet, unterschreitet.“
  * § 84q Abs 3 Satz 3: „Es sind auf Verlangen der Behörde die für die Ausbreitungsrechnung erforderlichen weiteren schalltechnischen auf die Betriebsanlage bezogenen Angaben (zB Schallleistungspegel, Schalldruckpegel, Emissionspunkte und Angaben über auf dem Betriebsanlagengelände befindliche relevante Schallhindernisse) anzugeben.“
* **§ 84r GewO 1994:**
  * § 84r Abs 1 Satz 1: „Zum Schutz der Sicherheit und der Gesundheit auf Baustellen haben Gewerbetreibende, die selbst eine berufliche Tätigkeit auf der Baustelle ausüben, sinngemäß folgende Vorschriften einzuhalten:“
  * § 84r Abs 1 Z 1: „§ 15 ASchG, BGBl. Nr. 450/1994 in der Fassung BGBl. I Nr. 147/2006, mit der Maßgabe, dass sie auch für die Sicherheit und die Gesundheit derjenigen Personen Sorge zu tragen haben, die von ihren Handlungen und Unterlassungen betroffen sind, und den Anhang IV der Richtlinie 92/57/EWG über die auf zeitlich begrenzte oder ortsveränderliche Baustellen anzuwendenden Mindestvorschriften für die Sicherheit und den Gesundheitsschutz in der Fassung ABl. L 165 vom 27.06.2007 S. 21,“
  * § 84r Abs 1 Z 2: „§ 33 Abs. 2 bis 4 und § 38 ASchG, BGBl. Nr. 450/1994, § 3 Abs. 1 und § 16 der Arbeitsmittelverordnung, BGBl. II Nr. 164/2000, sowie die einschlägigen Bestimmungen in den Anhängen I und II der Richtlinie 2009/104/EG über Mindestvorschriften und Gesundheitsschutz bei Benutzung von Arbeitsmitteln durch Arbeitnehmer in der Fassung ABl. L 260 vom 03.10.2009 S. 5, und“
  * § 84r Abs 1 Z 3: „§ 69 Abs. 2, 4 und 5 sowie § 70 Abs. 1, 2, 4 und 5 ASchG, BGBl. Nr. 450/1994.“
  * § 84r Abs 2: „Zum Schutz der Sicherheit und der Gesundheit auf Baustellen haben Gewerbetreibende sinngemäß die in Abs. 1 Z 1 bis 3 genannten Vorschriften sowie § 8 Abs. 1 des ASchG, BGBl. Nr. 450/1994 in der Fassung BGBl. I Nr. 147/2006, und § 3a der Bauarbeiterschutzverordnung – BauV, BGBl. Nr. 340/1994 in der Fassung BGBl. II Nr. 256/2009, einzuhalten.“
  * § 84r Abs 3: „Die Gewerbetreibenden haben die Hinweise des Baustellenstellenkoordinators (§ 2 Abs. 7 des Bauarbeitenkoordinationsgesetzes, BGBl. I Nr. 37/1999 in der Fassung BGBl. I Nr. 159/2001), zu berücksichtigen.“
  * § 84r Abs 4 Satz 1: „Baustellen im Sinne der Abs. 1 und 2 sind zeitlich begrenzte oder ortsveränderliche Ausführungsstätten, an denen Hoch- und Tiefbauarbeiten durchgeführt werden.“
  * § 84r Abs 4 Satz 2: „Dazu zählen insbesondere folgende Arbeiten: Aushub, Erdarbeiten, Bauarbeiten im engeren Sinn, Errichtung und Abbau von Fertigbauelementen, Einrichtung oder Ausstattung, Umbau, Renovierung, Reparatur, Abbauarbeiten, Abbrucharbeiten, Wartung, Instandhaltungs-, Maler- und Reinigungsarbeiten, Sanierung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den §§ 84p, 84q und 84r ist im RIS nichts abgefragt.

## Befunde

* **Die Städteschwellen liegen bei mehr als 250 000 und mehr als 100 000 Einwohnern, genau die Zahl reicht nicht (`einwohnerschwelle_uebersteigt`).**
* **Die Fristen der beiden Absätze sind für neue Genehmigungen gleich (vier Wochen); verschieden sind nur die Schwellen und die Termine für Altanlagen (`vier_wochen_und_altanlagen`).**
* **Der Lärmpegel ist anzugeben, sobald 55 dB (Lden) oder 50 dB (Lnight) erreicht werden (`pegel_erreicht_genuegt`).**
* **§ 84r Abs 2 nennt alle Gewerbetreibenden, auch die, die selbst auf der Baustelle arbeiten (`selbst_taetig_nichts_weniger`).** Er enthält die Vorschriften des Abs 1 und zusätzlich zwei weitere. Ob Abs 1
  daneben etwas bedeutet oder nur eine Gruppe besonders nennt, lässt der Text offen; hier gilt Abs 2 für alle (Lesart).

## Annahmen

* ‚Bis längstens vier Wochen nach der rechtskräftigen Genehmigung‘ sind 28 Tage ab dem Tag der Rechtskraft. Es ist eine Pflicht, keine Verfahrensfrist: Fällt der letzte Tag auf einen freien Tag, ist zwischen beiden Tagen offen.
* Eine Altanlage ist eine, die am 1. Jänner 2006 (beziehungsweise 1. Jänner 2011) bereits genehmigt war. Wird eine Altanlage später wesentlich geändert, gilt für die Änderung die Vier-Wochen-Frist (Abs 1
  beziehungsweise 2 Satz 1); dann ist `genehmigtVorStichtag` nicht zu setzen, der Termin für den Altbestand ist daneben gesondert zu prüfen.
* Die Werte sind in Zehntel-Dezibel A-bewertet.

## Nicht modelliert

* @nicht-modelliert 10007517/p84p/t1/satz4: Verordnungsermächtigung an den Bundesminister. Eine Verordnung kann Messungen und Aufzeichnungen auch für bereits genehmigte Anlagen festlegen; welche, ist nicht gelesen. Eine solche
  Pflicht geht als `verpflichtet` in `datenUebermittlung` ein.
* @nicht-modelliert 10007517/p84q/abs1/satz3: Plausibilitätsprüfung und Weiterleitung durch die Behörde, ohne Folge für den Inhaber.
* @nicht-modelliert 10007517/p84q/abs2/satz3: Plausibilitätsprüfung und Weiterleitung durch die Behörde, ohne Folge für den Inhaber.

Das ASchG, die Arbeitsmittelverordnung, die BauV, das BauKG und die Anlage 3 (Paket 11) sind hier nicht nachgelesen, sie werden nur genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84p–84r GewO 1994 | `einwohnerschwelle_uebersteigt`, `vier_wochen_und_altanlagen`, `pegel_erreicht_genuegt`, `selbst_taetig_nichts_weniger`

namespace AustrianLawLean.GewO.LaermUndBaustelle84q

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassungen. -/
def fassung84p : Datum := ⟨2015, 7, 10⟩

/-! ## § 84p: Daten für Berichtspflichten -/

/-- Was mit den Daten zu geschehen hat. -/
inductive Uebermittlungspflicht where
  | zuUebermitteln
  | nichtAusDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 84p Satz 1:** Wer Messungen zu Emissionen durchführen und aufzeichnen oder Daten bereitstellen muss, hat sie auf Aufforderung zu übermitteln, soweit das für unionsrechtliche Berichtspflichten erforderlich ist.
    * @key 10007517/p84p/t1/satz1 -/
def datenUebermittlung (tag : Datum) (verpflichtet aufgefordert : Bool) (erforderlich : Wertung) : Option Uebermittlungspflicht :=
  seit fassung84p tag (
    if !verpflichtet || !aufgefordert then .nichtAusDiesemSatz
    else match erforderlich with
      | .ja => .zuUebermitteln
      | .nein => .nichtAusDiesemSatz
      | .offen => .offen)

/-- **§ 84p Satz 2 und 3:** Die Vorlage ist gebührenfrei, und Betriebs- und Geschäftsgeheimnisse sind zu wahren; `gebuehrVerlangt` ist damit unzulässig.
    * @key 10007517/p84p/t1/satz2
    * @key 10007517/p84p/t1/satz3 -/
def vorlageOrdnungsgemaess (tag : Datum) (gebuehrVerlangt geheimnisseGewahrt : Bool) : Option Bool :=
  seit fassung84p tag (!gebuehrVerlangt && geheimnisseGewahrt)

/-! ## § 84q: Lärmmeldungen -/

/-- Die beiden Stufen nach der Einwohnerzahl des Ballungsraums. -/
inductive Stadtstufe where
  /-- Mehr als 250 000 Einwohner (Abs 1). -/
  | gross
  /-- Mehr als 100 000, höchstens 250 000 (nur Abs 2). -/
  | mittel
  /-- Höchstens 100 000: keine Meldepflicht aus § 84q. -/
  | klein
  deriving DecidableEq, Repr

private def stufeNachEinwohnern (einwohner : Nat) : Stadtstufe :=
  if 250000 < einwohner then .gross else if 100000 < einwohner then .mittel else .klein

/-- **§ 84q Abs 1 Satz 1, Abs 2 Satz 1:** Die Einwohnerzahl muss die Schwelle übersteigen. -/
def stadtstufe (tag : Datum) (einwohner : Nat) : Option Stadtstufe := seit fassung84p tag (stufeNachEinwohnern einwohner)

/-- Die Meldepflicht einer Anlage. -/
inductive Meldepflicht84q where
  /-- Nicht in Anlage 3 oder Ballungsraum zu klein. -/
  | keine
  /-- Altanlage: bis zu dem Tag. -/
  | altanlage (bis : Datum)
  /-- Neue Genehmigung oder wesentliche Änderung: vier Wochen nach der Rechtskraft. -/
  | neu (bis : Datum)
  deriving DecidableEq, Repr

/-- **§ 84q Abs 1 und 2:** Die Frist für eine in Anlage 3 angeführte Anlage. `rechtskraft`: Tag der rechtskräftigen Genehmigung oder wesentlichen Änderung nach dem Altanlagen-Stichtag; `genehmigtVorStichtag`: Die Anlage
    war am 1. Jänner 2006 (Abs 1) beziehungsweise 1. Jänner 2011 (Abs 2) bereits genehmigt und `rechtskraft` betrifft keine neue Genehmigung.
    * @key 10007517/p84q/abs1/satz1
    * @key 10007517/p84q/abs1/satz2
    * @key 10007517/p84q/abs2/satz1
    * @key 10007517/p84q/abs2/satz2 -/
def meldefrist (tag : Datum) (anlage3 : Bool) (einwohner : Nat) (genehmigtVorStichtag : Bool) (rechtskraft : Datum) : Option Meldepflicht84q :=
  seit fassung84p tag (
    if !anlage3 then .keine
    else match stufeNachEinwohnern einwohner with
      | .klein => .keine
      | .gross => if genehmigtVorStichtag then .altanlage ⟨2006, 12, 1⟩ else .neu (Datum.plusTage rechtskraft 28)
      | .mittel => if genehmigtVorStichtag then .altanlage ⟨2011, 3, 1⟩ else .neu (Datum.plusTage rechtskraft 28))

/-- Ob die Meldung am Tag `am` rechtzeitig war; freie Endtage sind offen. Ohne Meldepflicht sagt die Frist nichts. -/
def meldungRechtzeitig (tag : Datum) (m : Meldepflicht84q) (am : Datum) : Option (Aussage Wertung) :=
  seit fassung84p tag (match m with
    | .keine => .nichtGeregelt
    | .altanlage b | .neu b => .gilt (rechtzeitigMitOderOhneVerschiebung b am))

/-- **§ 84q Abs 3 Satz 1 und 2:** An einem Punkt der Betriebsanlagengrenze ist der Wert anzugeben, wenn Lden 55 dB oder Lnight 50 dB erreicht oder übersteigt; sonst genügt die begründete Angabe, dass sie unterschritten
    werden (Werte in Zehntel-Dezibel).
    * @key 10007517/p84q/abs3/satz1
    * @key 10007517/p84q/abs3/satz2 -/
def wertangabeNoetig (tag : Datum) (ldenZehntel lnightZehntel : Nat) : Option Bool :=
  seit fassung84p tag (decide (550 ≤ ldenZehntel) || decide (500 ≤ lnightZehntel))

/-- **§ 84q Abs 3 Satz 3:** Weitere schalltechnische Angaben sind auf Verlangen der Behörde zu machen.
    * @key 10007517/p84q/abs3/satz3 -/
def weitereAngaben (tag : Datum) (verlangt fuerAusbreitungsrechnungNoetig : Bool) : Option Bool :=
  seit fassung84p tag (verlangt && fuerAusbreitungsrechnungNoetig)

/-! ## § 84r: Baustellen -/

/-- Die Vorschriften, die § 84r nennt. -/
inductive Vorschrift84r where
  /-- § 15 ASchG mit der Maßgabe und Anhang IV der Richtlinie 92/57/EWG (Abs 1 Z 1). -/
  | aschg15
  /-- §§ 33 Abs 2 bis 4 und 38 ASchG, §§ 3 Abs 1 und 16 Arbeitsmittelverordnung, Anhänge I und II der Richtlinie 2009/104/EG (Z 2). -/
  | arbeitsmittel
  /-- §§ 69 Abs 2, 4 und 5 sowie 70 Abs 1, 2, 4 und 5 ASchG (Z 3). -/
  | paragraphen69und70
  /-- § 8 Abs 1 ASchG (Abs 2). -/
  | aschg8
  /-- § 3a BauV (Abs 2). -/
  | bauv3a
  deriving DecidableEq, Repr

/-- Die Vorschriften des Abs 1. -/
def abs1Vorschriften : List Vorschrift84r := [.aschg15, .arbeitsmittel, .paragraphen69und70]
/-- Die Vorschriften des Abs 2: die des Abs 1 und zwei weitere. -/
def abs2Vorschriften : List Vorschrift84r := abs1Vorschriften ++ [.aschg8, .bauv3a]

/-- Welche Absätze den Gewerbetreibenden treffen. -/
inductive Absatz84r where
  | abs1
  | abs2
  deriving DecidableEq, Repr

/-- **§ 84r Abs 1 und 2:** Wer selbst auf der Baustelle arbeitet, fällt unter beide, andere unter Abs 2; die Vorschriften sind sinngemäß einzuhalten (Lesart: Abs 2 gilt für alle).
    * @key 10007517/p84r/abs1/satz1
    * @key 10007517/p84r/abs1/z1
    * @key 10007517/p84r/abs1/z2
    * @key 10007517/p84r/abs1/z3
    * @key 10007517/p84r/abs2 -/
def baustellenpflichten (tag : Datum) (aufBaustelle selbstTaetig : Bool) : Option (List Absatz84r × List Vorschrift84r) :=
  seit fassung84p tag (
    if !aufBaustelle then ([], [])
    else if selbstTaetig then ([.abs1, .abs2], abs2Vorschriften)
    else ([.abs2], abs2Vorschriften))

/-- **§ 84r Abs 3:** Die Hinweise des Baustellenkoordinators sind zu berücksichtigen.
    * @key 10007517/p84r/abs3 -/
def koordinatorHinweise (tag : Datum) (hinweisGegeben beruecksichtigt : Bool) : Option Bool :=
  seit fassung84p tag (!hinweisGegeben || beruecksichtigt)

/-- Die in § 84r Abs 4 Satz 2 genannten Arbeiten. -/
inductive Arbeit84r where
  | aushub
  | erdarbeiten
  | bauarbeiten
  | fertigbauelemente
  | einrichtungAusstattung
  | umbau
  | renovierung
  | reparatur
  | abbauarbeiten
  | abbrucharbeiten
  | wartung
  | instandhaltungMalerReinigung
  | sanierung
  | andereArbeit
  deriving DecidableEq, Repr

/-- **§ 84r Abs 4:** Eine Baustelle ist eine zeitlich begrenzte oder ortsveränderliche Ausführungsstätte mit Hoch- und Tiefbauarbeiten; die Aufzählung ist nicht abschließend (‚insbesondere‘): Bei anderen Arbeiten ist es
    Wertung, ob es Bauarbeit ist.
    * @key 10007517/p84r/abs4/satz1
    * @key 10007517/p84r/abs4/satz2 -/
def baustelle (tag : Datum) (zeitlichBegrenzt ortsveraenderlich : Bool) (arbeit : Arbeit84r) (andereIstBauarbeit : Wertung) : Option Wertung :=
  seit fassung84p tag (
    Wertung.und (.ofBool (zeitlichBegrenzt || ortsveraenderlich))
      (if arbeit = .andereArbeit then andereIstBauarbeit else .ja))

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 84q Abs 1 und 2:** 100 000 und 250 000 selbst reichen nicht. -/
theorem einwohnerschwelle_uebersteigt :
    stadtstufe heute 100000 = some .klein ∧ stadtstufe heute 100001 = some .mittel ∧ stadtstufe heute 250000 = some .mittel ∧ stadtstufe heute 250001 = some .gross ∧
    meldefrist heute true 100000 false ⟨2026, 1, 1⟩ = some .keine ∧ meldefrist heute false 300000 false ⟨2026, 1, 1⟩ = some .keine := by decide

set_option maxRecDepth 100000 in
/-- **§ 84q:** Vier Wochen ab Rechtskraft; Altanlagen bis 1. Dezember 2006 und 1. März 2011; der 24. März 2026 plus 28 Tage ist der 21. April 2026. -/
theorem vier_wochen_und_altanlagen :
    meldefrist heute true 300000 false ⟨2026, 3, 24⟩ = some (.neu ⟨2026, 4, 21⟩) ∧ meldefrist heute true 150000 false ⟨2026, 3, 24⟩ = some (.neu ⟨2026, 4, 21⟩) ∧
    meldefrist heute true 300000 true ⟨2026, 3, 24⟩ = some (.altanlage ⟨2006, 12, 1⟩) ∧ meldefrist heute true 150000 true ⟨2026, 3, 24⟩ = some (.altanlage ⟨2011, 3, 1⟩) ∧
    meldungRechtzeitig heute (.neu ⟨2026, 4, 21⟩) ⟨2026, 4, 21⟩ = some (.gilt .ja) ∧ meldungRechtzeitig heute (.neu ⟨2026, 4, 21⟩) ⟨2026, 4, 22⟩ = some (.gilt .nein) ∧
    meldungRechtzeitig heute (.altanlage ⟨2006, 12, 1⟩) ⟨2006, 12, 2⟩ = some (.gilt .nein) ∧ meldungRechtzeitig heute .keine heute = some .nichtGeregelt ∧ stadtstufe ⟨2015, 7, 9⟩ 1 = none ∧ meldungRechtzeitig ⟨2015, 7, 9⟩ .keine heute = none ∧
    meldungRechtzeitig heute (.neu ⟨2026, 4, 18⟩) ⟨2026, 4, 20⟩ = some (.gilt .offen) ∧ meldefrist ⟨2015, 7, 9⟩ true 300000 false ⟨2015, 1, 1⟩ = none := by decide

/-- **§ 84q Abs 3 Satz 2:** Genau 55 dB oder genau 50 dB reichen. -/
theorem pegel_erreicht_genuegt :
    wertangabeNoetig heute 550 0 = some true ∧ wertangabeNoetig heute 549 499 = some false ∧ wertangabeNoetig heute 0 500 = some true ∧
    wertangabeNoetig heute 549 500 = some true ∧ weitereAngaben heute true true = some true ∧ weitereAngaben heute false true = some false ∧
    weitereAngaben heute true false = some false := by decide

/-- **§ 84r Abs 1 gegen Abs 2:** Selbst tätig trifft beide Absätze, sonst nur Abs 2; die Vorschriften sind gleich viele. -/
theorem selbst_taetig_nichts_weniger :
    baustellenpflichten heute true true = some ([.abs1, .abs2], abs2Vorschriften) ∧ baustellenpflichten heute true false = some ([.abs2], abs2Vorschriften) ∧
    baustellenpflichten heute false true = some ([], []) ∧ (abs1Vorschriften.all (abs2Vorschriften.contains ·)) = true ∧
    abs2Vorschriften.length = 5 := by decide

/-- **§ 84p, § 84r Abs 3 und 4.** -/
theorem daten_und_baustelle :
    datenUebermittlung heute true true .ja = some .zuUebermitteln ∧ datenUebermittlung heute true true .nein = some .nichtAusDiesemSatz ∧
    datenUebermittlung heute true true .offen = some .offen ∧ datenUebermittlung heute false true .ja = some .nichtAusDiesemSatz ∧
    datenUebermittlung heute true false .ja = some .nichtAusDiesemSatz ∧ vorlageOrdnungsgemaess heute false true = some true ∧
    vorlageOrdnungsgemaess heute true true = some false ∧ vorlageOrdnungsgemaess heute false false = some false ∧
    koordinatorHinweise heute true false = some false ∧ koordinatorHinweise heute true true = some true ∧ koordinatorHinweise heute false false = some true ∧
    baustelle heute true false .umbau .nein = some .ja ∧ baustelle heute false true .sanierung .nein = some .ja ∧
    baustelle heute false false .umbau .ja = some .nein ∧ baustelle heute true false .andereArbeit .offen = some .offen ∧
    baustelle heute true false .andereArbeit .nein = some .nein ∧ baustelle ⟨2015, 7, 9⟩ true true .umbau .ja = none := by decide

/-- **Stichtage.** -/
theorem stichtage_laermUndBaustelle84q :
    (((wertangabeNoetig ⟨2015, 7, 9⟩ 600 600).isNone && (wertangabeNoetig ⟨2015, 7, 10⟩ 600 600).isSome) &&
    ((koordinatorHinweise ⟨2015, 7, 9⟩ true true).isNone && (baustellenpflichten ⟨2015, 7, 9⟩ true true).isNone)) = true := by decide

/-- **§ 84r Abs 1 und 2:** Abs 1 nennt drei Gruppen von Vorschriften, Abs 2 zwei weitere. -/
theorem vorschriften_listen_84r :
    abs1Vorschriften = [.aschg15, .arbeitsmittel, .paragraphen69und70] ∧
    abs2Vorschriften = [.aschg15, .arbeitsmittel, .paragraphen69und70, .aschg8, .bauv3a] := by decide

end AustrianLawLean.GewO.LaermUndBaustelle84q
