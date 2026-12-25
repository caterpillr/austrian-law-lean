import AustrianLawLean.GewO.Gisa365

/-!
# Gewerbeordnung: Wer was aus dem Gewerberegister erfährt (§§ 365c, 365e bis 365k GewO 1994)

Ob jemand eine Information aus dem Gewerberegister bekommt, hängt davon ab, welche Information es ist. Geburtsdatum, Name und Standort bekommt jeder. Die Wohnanschrift gibt es nur, wenn man ein berechtigtes
Interesse glaubhaft macht. Über die Gründe, aus denen eine Berechtigung geendet hat, gibt es überhaupt keine Auskunft. Die Kammern und die Sicherheitsbehörden sehen mehr. Die Auskunft kommt als
amtssignierter Auszug, und im Internet ist der öffentliche Teil kostenlos.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 365c (`NOR40194336`) seit 1. Mai 2018, § 365e (`NOR40263428`) seit 23. Juli 2024, § 365f (`NOR40191091`)
seit 1. April 2017, § 365g (`NOR40262239`) seit 6. Juni 2024, § 365i (`NOR40011061`) seit 11. August 2000, § 365j (`NOR12088857`) und § 365k (`NOR12088858`) seit 1. Juli 1996.

Zitate:
* **§ 365c GewO 1994:**
  * § 365c Satz 1: „Die Behörde hat auf Ersuchen eines Auskunftswerbers jene Auskünfte, welche sie nach Maßgabe des § 365e zu erteilen hat, in folgender Weise durch Erstellen eines mit einer Amtssignatur zu versehenden elektronischen Auszuges aus dem GISA zu erteilen:“
  * § 365c Z 1 Satz 1: „Auszug einer Gewerbelizenz aus dem GISA, welche folgende Informationen enthält, die zum Zeitpunkt des Erstellens des Auszuges aufrecht gültig sind:“
  * § 365c Z 1 lit a: „Name des Gewerbeinhabers,“
  * § 365c Z 1 lit b: „Firmenbuchnummer oder ZVR-Zahl, sofern der Gewerbeinhaber ein im Firmenbuch oder Zentralen Vereinsregister konstituierter Rechtsträger ist,“
  * § 365c Z 1 lit c Satz 1: „Bezeichnung der Gewerbe, welche von der Gewerbelizenz umfasst sind, einschließlich jeweils“
  * § 365c Z 1 lit c lit ca: „der zum Gewerbe gehörenden GISA Zahl,“
  * § 365c Z 1 lit c lit cb: „des Standortes des Gewerbes,“
  * § 365c Z 1 lit c lit cc: „des Datums, zu dem das Gewerbe entstanden ist;“
  * § 365c Z 2: „Auszug einer Gewerbeberechtigung aus dem GISA, welche jene Informationen enthält, über die gemäß § 365e Abs. 1 erster Satz an jedermann Auskunft zu erteilen ist, und die zum Zeitpunkt der Erstellung des Auszuges aufrecht gültig sind;“
  * § 365c Z 3: „Auszug einer Gewerbeberechtigung aus dem GISA, welche jene Informationen enthält, über die gemäß § 365e Abs. 1 erster Satz an jedermann Auskunft zu erteilen ist, wobei Informationen, die zum Zeitpunkt der Erstellung des Auszuges nicht mehr aufrecht gültig sind, als historische Information deutlich als historisch hervorzuheben sind;“
  * § 365c Z 4: „Auszug einer Gewerbeberechtigung aus dem GISA, welche über die in Z 1 genannten Informationen auch Informationen gemäß § 365e Abs. 1 zweiter Satz enthält, für deren Erteilung der Auskunftswerber ein berechtigtes Interesse an der Auskunft glaubhaft zu machen hat, und die zum Zeitpunkt der Erstellung des Auszuges aufrecht gültig sind;“
  * § 365c Z 5: „Auszug eines Gewerbeberechtigung aus dem GISA, welche über die in Z 1 genannten Informationen auch Informationen gemäß § 365e Abs. 1 zweiter Satz enthält, für deren Erteilung der Auskunftswerber ein berechtigtes Interesse an der Auskunft glaubhaft zu machen hat, wobei Informationen, die zum Zeitpunkt der Erstellung des Auszuges nicht mehr aufrecht gültig sind, als historische Information deutlich als historisch hervorzuheben sind.“
* **§ 365e GewO 1994:**
  * § 365e Abs 1 Satz 1: „Die Behörde hat über die im § 365a Abs. 1, § 365b Abs. 1 und § 365d Z 1 und Z 3 bis 6 genannten Daten jedermann aus dem GISA Auskunft zu erteilen.“
  * § 365e Abs 1 Satz 2: „Über die im § 365a Abs. 2 Z 1 bis 8, 12 und 13 und über die im § 365b Abs. 2 Z 1, 6 und 7 genannten Daten ist Auskunft zu erteilen, wenn der Auskunftswerber ein berechtigtes Interesse an der Auskunft glaubhaft macht.“
  * § 365e Abs 1 Satz 3: „Über die im § 365a Abs. 2 Z 9 bis 11, § 365b Abs. 2 Z 2 bis 5 und § 365d Z 2 genannten Daten darf keine Auskunft erteilt werden.“
  * § 365e Abs 2 Satz 1: „Der Wirtschaftskammer Österreich und den Empfängern von gemäß § 365f Abs. 4 zu übermittelnden Daten ist unbeschränkt Auskunft über die in das GISA einzutragenden Daten zu erteilen, soweit dies zur Wahrnehmung der ihnen gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung bildet.“
  * § 365e Abs 2 Satz 2: „Ebenso ist den Sicherheitsbehörden zur Erfüllung ihrer Aufgaben im Rahmen der Sicherheitsverwaltung und der Tätigkeit im Dienste der Strafrechtspflege unbeschränkt Auskunft über die in das GISA einzutragenden Daten zu erteilen.“
  * § 365e Abs 3 Satz 1: „Das Auskunftsbegehren kann mündlich, telefonisch, telegrafisch, schriftlich, fernschriftlich, mit Telefax, im Wege automationsunterstützter Datenübertragung oder in jeder anderen technisch möglichen Weise eingebracht werden.“
  * § 365e Abs 3 Satz 2: „Dem Auskunftswerber kann die schriftliche Ausführung eines mündlich oder telefonisch angebrachten Auskunftsbegehrens aufgetragen werden, wenn aus dem Begehren der Inhalt oder der Umfang der gewünschten Auskunft nicht ausreichend klar hervorgeht.“
  * § 365e Abs 3 Satz 3: „Das Auskunftsbegehren muß stets auf die Bekanntgabe von Daten über eine einzelne Person oder einen einzelnen Betrieb gerichtet sein.“
  * § 365e Abs 4 Satz 1: „Die in § 365a Abs. 1, § 365b Abs. 1 und in § 365d Z 1 und Z 3 bis 6 genannten Daten des GISA sind durch das Bundesministerium für Digitalisierung und Wirtschaftsstandort im Internet zur Abfrage unentgeltlich bereitzustellen.“
  * § 365e Abs 4 Satz 2: „Zusätzlich wird über die Daten nach Maßgabe der vorhandenen technischen Möglichkeiten auch auf telefonische oder schriftliche oder automationsunterstützte oder jede andere Art der Anfrage hin unentgeltlich Auskunft erteilt.“
* **§ 365f GewO 1994:**
  * § 365f Abs 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat der Wirtschaftskammer Österreich die in das GISA einzutragenden Daten zu übermitteln, soweit dies zur Wahrnehmung der den Kammern der gewerblichen Wirtschaft gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung bildet.“
  * § 365f Abs 2: „Die Übermittlung von in das GISA einzutragenden Daten zwischen den Behörden untereinander ist zulässig, soweit dies zur Wahrnehmung der ihnen gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung bildet.“
  * § 365f Abs 3 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat den Landespolizeidirektionen zum Zweck der Wahrnehmung der gemäß § 336 Abs. 1 und 2 übertragenen Aufgaben unverzüglich mitzuteilen:“
  * § 365f Abs 3 Z 1: „bei Erteilung einer Gewerbeberechtigung den Familiennamen und den Vornamen des Gewerbetreibenden, die genaue Bezeichnung des Gewerbes, den Standort der Gewerbeberechtigung und die Standorte weiterer Betriebsstätten;“
  * § 365f Abs 3 Z 2: „Änderungen im GISA, die bei Daten gemäß Z 1 eintreten.“
  * § 365f Abs 4 Satz 1: „Trifft die Behörde auf Grund dieses Bundesgesetzes oder anderer Rechtsvorschriften eine Verständigungspflicht über in das GISA einzutragende Daten, so kommt die Behörde der Verständigungspflicht auch durch die automationsunterstützte Übermittlung der betreffenden Daten aus dem GISA nach.“
  * § 365f Abs 4 Satz 2: „Bei automationsunterstützter Übermittlung der Daten tritt an die Stelle des zu verständigenden Arbeitsinspektorates das Bundesministerium für Arbeit, Soziales und Konsumentenschutz.“
  * § 365f Abs 4 Satz 3: „Die Behörde hat die betreffenden Daten aus dem GISA automationsunterstützt zu übermitteln, sofern der Empfänger technisch zur automationsunterstützten Verarbeitung der Daten in der Lage ist.“
  * § 365f Abs 5 Satz 1: „Die Behörden, die Wirtschaftskammer Österreich und die Empfänger von gemäß Abs. 4 zu übermittelnden Daten sind nach Maßgabe der technischen und personellen Möglichkeiten zur Abfrage der in das GISA einzutragenden Daten mittels automationsunterstützter Datenübermittlung befugt.“
  * § 365f Abs 5 Satz 2: „Ebenso sind die Sicherheitsbehörden zur Erfüllung ihrer Aufgaben im Rahmen der Sicherheitsverwaltung und der Tätigkeit im Dienste der Strafrechtspflege nach Maßgabe der technischen und personellen Möglichkeiten zur Abfrage der in das GISA einzutragenden Daten mittels automationsunterstützter Datenübermittlung ermächtigt.“
  * § 365f Abs 5 Satz 3: „Weiters ist die Bundesarbeitskammer nach Maßgabe der technischen und personellen Möglichkeiten zur Abfrage der in das GISA einzutragenden Daten mittels automationsunterstützter Datenübermittlung ermächtigt, soweit dies zur Wahrnehmung der den Kammern für Arbeiter und Angestellte und der Bundesarbeitskammer gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung bildet.“
* **§ 365g GewO 1994:**
  * § 365g Satz 1: „Die Gerichte haben der Behörde Abfragen aus dem Firmenbuch mittels automationsunterstützter Datenverarbeitung zu ermöglichen.“
  * § 365g Satz 2: „Die zur Bearbeitung des GISA erforderlichen Daten sind dem GISA auf automationsunterstütztem Weg zur Verfügung zu stellen.“
* **§ 365i GewO 1994:**
  * § 365i Abs 1: „Die Gewerbebehörden haben dem Bundesminister für wirtschaftliche Angelegenheiten alle gemäß § 360 gesetzten Maßnahmen und alle gemäß § 366 Abs. 1 Z 4, 5 oder 6 verhängten Strafen betreffend die nicht den grundlegenden Sicherheitsanforderungen einer Verordnung gemäß § 69 Abs. 1 oder § 71 entsprechenden Produkte, Maschinen, Geräte, Ausrüstungen oder deren Teile oder Zubehör umgehend mitzuteilen.“
  * § 365i Abs 2 Satz 1: „Der Bundesminister für wirtschaftliche Angelegenheiten hat unverzüglich die auf Grund der internationalen Verträge vorgesehenen Stellen von diesen Maßnahmen zu unterrichten und die Entscheidung zu begründen.“
  * § 365i Abs 2 Satz 2: „Insbesondere ist diesen Stellen auch mitzuteilen, ob die Abweichung von den grundlegenden Sicherheitsanforderungen“
  * § 365i Abs 2 lit a: „auf die Nichterfüllung der festgelegten grundlegenden Sicherheitsanforderungen,“
  * § 365i Abs 2 lit b: „auf die mangelhafte Anwendung einschlägiger harmonisierter Europäischer Normen,“
  * § 365i Abs 2 lit c: „auf einen Mangel der einschlägigen harmonisierten Europäischen Normen selbst zurückzuführen ist.“
  * § 365i Abs 2 Schlussteil: „Sofern diese Stellen entscheiden, daß die betroffenen Produkte, Maschinen, Geräte, Ausrüstungen oder deren Teile oder Zubehör die vorgeschriebenen Sicherheitsanforderungen nicht erfüllen, hat der Bundesminister für wirtschaftliche Angelegenheiten diese Entscheidung auf geeignete Weise kundzumachen und geeignete Vorkehrungen zu treffen, um deren Inverkehrbringen zu verhindern und gegebenenfalls eine Nachrüstung oder Behebung des Mangels bei bereits in Verkehr gebrachten betroffenen Produkten, Maschinen, Geräten, Ausrüstungen oder deren Teilen oder Zubehör, allenfalls auch durch deren Rückruf, vorzuschreiben.“
* **§ 365j GewO 1994:**
  * § 365j: „Wenn auf Grund einer amtswegigen oder über Antrag vorgenommenen Prüfung festgestellt wird, daß die einschlägigen harmonisierten Europäischen Normen nicht oder nicht zur Gänze den grundlegenden Sicherheitsanforderungen einer Verordnung gemäß § 69 Abs. 1 oder § 71 Abs. 4 entsprechen, so hat der Bundesminister für wirtschaftliche Angelegenheiten die jeweils auf Grund der internationalen Verträge eingesetzten Stellen oder Ausschüsse unter Darlegung der Gründe zu befassen.“
* **§ 365k GewO 1994:**
  * § 365k Satz 1: „Sofern in Verordnungen auf Grund des § 69 Abs. 1 oder § 71 vorgesehen ist, daß zugelassene Stellen (Zertifizierungsstellen, Prüfstellen, Überwachungsstellen) im Verfahren betreffend die Übereinstimmungserklärung mitwirken (wie Baumusterprüfung, Geräteprüfung, Einzelprüfung) und nach Durchführen dieser Prüfungen feststellen, daß das Produkt, die Maschine, das Gerät oder die Ausrüstung sowie ihre Teile und ihr Zubehör den zutreffenden grundlegenden Sicherheitsanforderungen oder Normen nicht oder nicht mehr entsprechen, haben sie unverzüglich den Bundesminister für wirtschaftliche Angelegenheiten zu befassen.“
  * § 365k Satz 2: „Der Bundesminister für wirtschaftliche Angelegenheiten hat entsprechend § 365i Abs. 2 vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 365e (3 Treffer), VfGH zu § 365e (0 Treffer). Kein Treffer betrifft die Stufen der Auskunft; die Entscheidungstexte nicht durchsucht.

## Befunde

* **Geburtsdatum bekommt jeder, die Wohnanschrift nur bei berechtigtem Interesse, die Gründe der Beendigung niemand (`geburtsdatum_wohnanschrift_gruende`).**
* **Die Kammern sehen alles, was eingetragen ist, wenn sie es für ihre Aufgaben wesentlich brauchen; die Sicherheitsbehörden unbeschränkt (`kammer_und_sicherheitsbehoerden`).**
* **Die Schriftform kann nur verlangt werden, wenn mündlich oder telefonisch angefragt wurde (`schriftform_nur_muendlich`).**
* **Direkt abfragen dürfen Behörden, Wirtschaftskammer, Sicherheitsbehörden und Arbeiterkammer im Rahmen ihrer Möglichkeiten, andere nicht nach diesem Absatz (`abfrage_nur_bestimmte_stellen`).**

## Annahmen

* ‚Berechtigtes Interesse glaubhaft machen‘ und ‚wesentliche Voraussetzung‘ sind Wertungen der Behörde.
* Ein Auszug nach § 365c Z 4 und 5 enthält die Interessensdaten nur, wenn das Interesse glaubhaft gemacht wird.

## Nicht modelliert

Die Übermittlungen der Behörden, Gerichte und Kammern untereinander und die internationalen Meldungen (§§ 365f, 365g, 365i Abs 2, 365j, 365k) haben keine Folge für Betriebe oder Auskunftswerber.

@nicht-modelliert 10007517/p365f/abs1: Übermittlung zwischen Minister und Wirtschaftskammer
@nicht-modelliert 10007517/p365f/abs2: Übermittlung zwischen Behörden
@nicht-modelliert 10007517/p365f/abs3/satz1: Mitteilung an Landespolizeidirektionen, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p365f/abs3/z1: Mitteilung an Landespolizeidirektionen, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p365f/abs3/z2: Mitteilung an Landespolizeidirektionen, Verfahren zwischen Behörden
@nicht-modelliert 10007517/p365f/abs4/satz1: Verständigung der Behörden durch Datenübermittlung
@nicht-modelliert 10007517/p365f/abs4/satz2: Zuständiges Ministerium statt Arbeitsinspektorat bei Übermittlung
@nicht-modelliert 10007517/p365f/abs4/satz3: Übermittlungspflicht zwischen Behörden
@nicht-modelliert 10007517/p365e/abs3/satz3: Formvoraussetzung ohne weitere Rechnung: Das Begehren muss sich auf eine einzelne Person oder einen einzelnen Betrieb richten
@nicht-modelliert 10007517/p365e/abs3/satz1: jede technisch mögliche Weise der Einbringung ist zulässig, nichts zu rechnen
@nicht-modelliert 10007517/p365g/t1/satz1: Abfragen aus dem Firmenbuch, Pflicht der Gerichte gegenüber der Behörde
@nicht-modelliert 10007517/p365g/t1/satz2: Datenübertragung an das GISA zwischen Behörden
@nicht-modelliert 10007517/p365i/abs2/satz1: Unterrichtung internationaler Stellen durch den Minister
@nicht-modelliert 10007517/p365i/abs2/satz2: Inhalt der Meldung an internationale Stellen
@nicht-modelliert 10007517/p365i/abs2/lita: Inhalt der Meldung an internationale Stellen
@nicht-modelliert 10007517/p365i/abs2/litb: Inhalt der Meldung an internationale Stellen
@nicht-modelliert 10007517/p365i/abs2/litc: Inhalt der Meldung an internationale Stellen
@nicht-modelliert 10007517/p365i/abs2/s1: Kundmachung und Vorkehrungen des Ministers nach Entscheidung internationaler Stellen
@nicht-modelliert 10007517/p365j: Befassung internationaler Ausschüsse mit Normen durch den Minister
@nicht-modelliert 10007517/p365k/t1/satz1: Befassung des Ministers durch zugelassene Prüfstellen
@nicht-modelliert 10007517/p365k/t1/satz2: Vorgehen des Ministers nach Abs 2 des § 365i
@nicht-modelliert 10007517/p365e/abs4/satz3: Anmerkung der RIS-Redaktion zur Aufhebung des Abs 5, kein Gesetzestext

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365c, 365e bis 365k GewO 1994 | `geburtsdatum_wohnanschrift_gruende`, `kammer_und_sicherheitsbehoerden`, `schriftform_nur_muendlich`, `abfrage_nur_bestimmte_stellen`, `auszuege`

namespace AustrianLawLean.GewO.GisaAuskunft365c

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Gisa365 (NatAbs1 NatAbs2 RtAbs1 RtAbs2 Reise)

def fassung365e : Datum := ⟨2024, 7, 23⟩
def fassung365c : Datum := ⟨2018, 5, 1⟩
def fassung365f : Datum := ⟨2017, 4, 1⟩

/-- Jede Datenart aus den §§ 365a, 365b und 365d. -/
inductive Datenart where
  | natuerlichAbs1 (d : NatAbs1)
  | natuerlichAbs2 (d : NatAbs2)
  | rechtstraegerAbs1 (d : RtAbs1)
  | rechtstraegerAbs2 (d : RtAbs2)
  | reise (d : Reise)
  deriving DecidableEq, Repr

/-- Die drei Stufen des § 365e Abs 1. -/
inductive Stufe where
  | jedermann
  | berechtigtesInteresse
  | keineAuskunft
  deriving DecidableEq, Repr

/-- **§ 365e Abs 1:** An jedermann: § 365a Abs 1, § 365b Abs 1, § 365d Z 1 und 3 bis 6. Mit berechtigtem Interesse: § 365a Abs 2 Z 1 bis 8, 12, 13, § 365b Abs 2 Z 1, 6, 7. Keine Auskunft: § 365a Abs 2 Z 9 bis 11,
    § 365b Abs 2 Z 2 bis 5, § 365d Z 2.
    * @key 10007517/p365e/abs1/satz1
    * @key 10007517/p365e/abs1/satz2
    * @key 10007517/p365e/abs1/satz3 -/
def stufe (tag : Datum) (d : Datenart) : Option Stufe :=
  seit fassung365e tag (match d with
    | .natuerlichAbs1 _ | .rechtstraegerAbs1 _ => .jedermann
    | .natuerlichAbs2 x =>
      match x with
      | .z9Gruende | .z10Verfahrensdaten | .z11Bpk => .keineAuskunft
      | _ => .berechtigtesInteresse
    | .rechtstraegerAbs2 x =>
      match x with
      | .z2Gruende | .z3PersonenMitEinfluss | .z4RechtstraegerMitEinfluss | .z5Nachsichtsverfahren => .keineAuskunft
      | .z1Nachsicht | .z6Kur | .z7Ausschlussdaten => .berechtigtesInteresse
    | .reise x =>
      match x with
      | .z2Umsatz => .keineAuskunft
      | _ => .jedermann)

/-- Wer fragt. -/
inductive Auskunftswerber where
  /-- Irgendjemand; `interesseGlaubhaft`: berechtigtes Interesse glaubhaft gemacht. -/
  | jedermann (interesseGlaubhaft : Wertung)
  /-- Wirtschaftskammer Österreich oder Empfänger nach § 365f Abs 4; `wesentlich`: die Auskunft ist wesentliche Voraussetzung ihrer Aufgaben. -/
  | kammerOderEmpfaenger (wesentlich : Wertung)
  /-- Sicherheitsbehörde; `zurAufgabenerfuellung`: Sicherheitsverwaltung oder Strafrechtspflege. -/
  | sicherheitsbehoerde (zurAufgabenerfuellung : Bool)

/-- Was die öffentliche Stufe für jemanden ohne besondere Stellung ergibt. -/
def nachStufe (s : Stufe) (interesseGlaubhaft : Wertung) : Wertung :=
  match s with
  | .jedermann => .ja
  | .berechtigtesInteresse => interesseGlaubhaft
  | .keineAuskunft => .nein

/-- **§ 365e Abs 1 und 2:** Bekommt der Auskunftswerber die Daten? Kammer und Empfänger nach § 365f Abs 4, wenn wesentlich, und Sicherheitsbehörden zur Aufgabenerfüllung unbeschränkt; sonst nach der Stufe.
    * @key 10007517/p365e/abs2/satz1
    * @key 10007517/p365e/abs2/satz2 -/
def auskunft (tag : Datum) (w : Auskunftswerber) (d : Datenart) : Option Wertung :=
  (stufe tag d).map (fun s => match w with
    | .jedermann i => nachStufe s i
    | .kammerOderEmpfaenger v => Wertung.oder v (nachStufe s .offen)
    | .sicherheitsbehoerde z => Wertung.oder (Wertung.ofBool z) (nachStufe s .offen))

/-- Die Arten, das Begehren einzubringen (§ 365e Abs 3 Satz 1: jede technisch mögliche Weise). -/
inductive Einbringung where
  | muendlich | telefonisch | telegrafisch | schriftlich | fernschriftlich | telefax | datenuebertragung | andereTechnisch
  deriving DecidableEq, Repr

/-- **§ 365e Abs 3 Satz 2:** Die schriftliche Ausführung kann aufgetragen werden, wenn das Begehren mündlich oder telefonisch kam und Inhalt oder Umfang nicht klar genug sind.
    * @key 10007517/p365e/abs3/satz2 -/
def schriftlichVerlangbar (tag : Datum) (e : Einbringung) (inhaltUnklar : Wertung) : Option (Aussage Wertung) :=
  seit fassung365e tag (match e with
    | .muendlich | .telefonisch => .gilt inhaltUnklar
    | _ => .nichtGeregelt)

/-- **§ 365e Abs 4 Satz 1 und 2:** Die Daten der Stufe jedermann stehen unentgeltlich im Internet; auf andere Anfragen wird nach Maßgabe der technischen Möglichkeiten ebenfalls kostenlos Auskunft gegeben.
    * @key 10007517/p365e/abs4/satz1
    * @key 10007517/p365e/abs4/satz2 -/
def imInternetFrei (tag : Datum) (d : Datenart) : Option Bool := (stufe tag d).map (fun s => s == .jedermann)

/-! ## § 365f Abs 5: Die Abfrage -/

/-- Wer abfragen will. -/
inductive Abfrager where
  | behoerde
  | wirtschaftskammerOesterreich
  /-- Empfänger der nach § 365f Abs 4 zu übermittelnden Daten. -/
  | empfaengerAbs4
  | sicherheitsbehoerde (sicherheitsverwaltungOderStrafrechtspflege : Bool)
  | bundesarbeitskammer (wesentlicheVoraussetzung : Wertung)
  | anderer
  deriving DecidableEq, Repr

/-- **§ 365f Abs 5:** Darf die Stelle die einzutragenden Daten automationsunterstützt abfragen? Behörden, Wirtschaftskammer Österreich und Empfänger nach Abs 4 sowie die Sicherheitsbehörden (für
    Sicherheitsverwaltung und Strafrechtspflege) nach Maßgabe der technischen und personellen Möglichkeiten; die Bundesarbeitskammer außerdem nur bei wesentlicher Voraussetzung. Für andere sagt der
    Absatz nichts.
    * @key 10007517/p365f/abs5/satz1
    * @key 10007517/p365f/abs5/satz2
    * @key 10007517/p365f/abs5/satz3 -/
def abfragebefugt (tag : Datum) (a : Abfrager) (moeglich : Wertung) : Option (Aussage Wertung) :=
  seit fassung365f tag (match a with
    | .behoerde | .wirtschaftskammerOesterreich | .empfaengerAbs4 => .gilt moeglich
    | .sicherheitsbehoerde true => .gilt moeglich
    | .sicherheitsbehoerde false => .nichtGeregelt
    | .bundesarbeitskammer w => .gilt (Wertung.und w moeglich)
    | .anderer => .nichtGeregelt)

/-! ## § 365c: Auszüge -/

/-- Die fünf Auszüge. -/
inductive Auszug where
  /-- Z 1: Gewerbelizenz, nur aufrechte Angaben. -/
  | z1Lizenz
  /-- Z 2: öffentliche Daten, aufrecht. -/
  | z2Berechtigung
  /-- Z 3: öffentliche Daten mit hervorgehobenen historischen. -/
  | z3BerechtigungHistorisch
  /-- Z 4: auch Interessensdaten, aufrecht. -/
  | z4Interesse
  /-- Z 5: auch Interessensdaten mit historischen. -/
  | z5InteresseHistorisch
  deriving DecidableEq, Repr

/-- **§ 365c Z 4 und 5:** Braucht der Auszug ein glaubhaft gemachtes Interesse?
    * @key 10007517/p365c/t1/satz1
    * @key 10007517/p365c/z2
    * @key 10007517/p365c/z3
    * @key 10007517/p365c/z4
    * @key 10007517/p365c/z5 -/
def auszugBrauchtInteresse (tag : Datum) : Auszug → Option Bool
  | .z4Interesse | .z5InteresseHistorisch => seit fassung365c tag true
  | .z1Lizenz | .z2Berechtigung | .z3BerechtigungHistorisch => seit fassung365c tag false

/-- Historisches ist nur in den Auszügen Z 3 und 5 (und dann hervorgehoben). -/
def auszugMitHistorischem (tag : Datum) : Auszug → Option Bool
  | .z3BerechtigungHistorisch | .z5InteresseHistorisch => seit fassung365c tag true
  | .z1Lizenz | .z2Berechtigung | .z4Interesse => seit fassung365c tag false

/-- Die Angaben der Gewerbelizenz. -/
inductive Lizenzangabe where
  | name
  | firmenbuchOderZvr
  | gewerbebezeichnung
  | gisaZahl
  | standort
  | entstehungsdatum
  deriving DecidableEq, Repr

/-- **§ 365c Z 1:** Der Inhalt der Lizenz; die Firmenbuchnummer oder ZVR-Zahl nur, wenn der Inhaber dort eingetragen ist.
    * @key 10007517/p365c/z1
    * @key 10007517/p365c/z1/lita
    * @key 10007517/p365c/z1/litb
    * @key 10007517/p365c/z1/litc
    * @key 10007517/p365c/z1/litc/litca
    * @key 10007517/p365c/z1/litc/litcb
    * @key 10007517/p365c/z1/litc/litcc -/
def lizenzinhalt (tag : Datum) (inFirmenbuchOderVereinsregister : Bool) : Option (List Lizenzangabe) :=
  seit fassung365c tag (
    [.name] ++ (if inFirmenbuchOderVereinsregister then [.firmenbuchOderZvr] else []) ++ [.gewerbebezeichnung, .gisaZahl, .standort, .entstehungsdatum])

/-! ## § 365i Abs 1 -/

/-- Was eine Gewerbebehörde getan hat. -/
inductive Vorgang where
  /-- Eine Maßnahme nach § 360. -/
  | massnahme360
  /-- Eine Strafe nach § 366 Abs 1 Z 4, 5 oder 6. -/
  | strafe366Z4bis6
  | anderes
  deriving DecidableEq, Repr

/-- **§ 365i Abs 1:** Umgehend an den Wirtschaftsminister mitzuteilen sind Maßnahmen nach § 360 und Strafen nach § 366 Abs 1 Z 4 bis 6, die Produkte, Maschinen oder Geräte betreffen, die den grundlegenden
    Sicherheitsanforderungen nach § 69 Abs 1 oder § 71 nicht entsprechen.
    * @key 10007517/p365i/abs1 -/
def anMinisterMitzuteilen (tag : Datum) (v : Vorgang) (betrifftSicherheitsanforderungen : Wertung) : Option (Aussage Wertung) :=
  seit ⟨2000, 8, 11⟩ tag (match v with
    | .massnahme360 | .strafe366Z4bis6 => .gilt betrifftSicherheitsanforderungen
    | .anderes => .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 365e Abs 1:** Geburtsdatum frei, Wohnanschrift nur mit Interesse, Gründe der Endigung niemand; Umsatz der Reiseleister niemand. -/
theorem geburtsdatum_wohnanschrift_gruende :
    let t := fassung365e
    stufe t (.natuerlichAbs1 .z4Geburtsdatum) = some .jedermann ∧ stufe t (.natuerlichAbs2 .z4Wohnanschrift) = some .berechtigtesInteresse ∧
    stufe t (.natuerlichAbs2 .z9Gruende) = some .keineAuskunft ∧ stufe t (.natuerlichAbs2 .z12Kur) = some .berechtigtesInteresse ∧
    stufe t (.natuerlichAbs2 .z13Ausschlussdaten) = some .berechtigtesInteresse ∧ stufe t (.natuerlichAbs2 .z11Bpk) = some .keineAuskunft ∧
    stufe t (.rechtstraegerAbs2 .z1Nachsicht) = some .berechtigtesInteresse ∧ stufe t (.rechtstraegerAbs2 .z2Gruende) = some .keineAuskunft ∧
    stufe t (.rechtstraegerAbs2 .z5Nachsichtsverfahren) = some .keineAuskunft ∧ stufe t (.rechtstraegerAbs2 .z6Kur) = some .berechtigtesInteresse ∧
    stufe t (.reise .z2Umsatz) = some .keineAuskunft ∧ stufe t (.reise .z3Sicherheit) = some .jedermann ∧
    auskunft t (.jedermann .nein) (.natuerlichAbs1 .z4Geburtsdatum) = some .ja ∧
    auskunft t (.jedermann .nein) (.natuerlichAbs2 .z4Wohnanschrift) = some .nein ∧
    auskunft t (.jedermann .ja) (.natuerlichAbs2 .z4Wohnanschrift) = some .ja ∧
    auskunft t (.jedermann .offen) (.natuerlichAbs2 .z4Wohnanschrift) = some .offen ∧
    auskunft t (.jedermann .ja) (.natuerlichAbs2 .z9Gruende) = some .nein ∧
    imInternetFrei t (.natuerlichAbs1 .z5Gewerbe) = some true ∧ imInternetFrei t (.natuerlichAbs2 .z4Wohnanschrift) = some false ∧
    stufe ⟨2024, 7, 22⟩ (.natuerlichAbs1 .z4Geburtsdatum) = none := by decide

/-- **§ 365e Abs 2:** Kammer bei wesentlicher Voraussetzung und Sicherheitsbehörden zur Aufgabenerfüllung sehen auch das Verborgene. -/
theorem kammer_und_sicherheitsbehoerden :
    let t := fassung365e
    auskunft t (.kammerOderEmpfaenger .ja) (.natuerlichAbs2 .z9Gruende) = some .ja ∧
    auskunft t (.kammerOderEmpfaenger .nein) (.natuerlichAbs2 .z9Gruende) = some .nein ∧
    auskunft t (.kammerOderEmpfaenger .offen) (.natuerlichAbs2 .z9Gruende) = some .offen ∧
    auskunft t (.kammerOderEmpfaenger .nein) (.natuerlichAbs1 .z2Name) = some .ja ∧
    auskunft t (.sicherheitsbehoerde true) (.rechtstraegerAbs2 .z2Gruende) = some .ja ∧
    auskunft t (.sicherheitsbehoerde false) (.rechtstraegerAbs2 .z2Gruende) = some .nein ∧
    auskunft t (.kammerOderEmpfaenger .nein) (.natuerlichAbs2 .z4Wohnanschrift) = some .offen ∧
    auskunft t (.sicherheitsbehoerde false) (.natuerlichAbs2 .z4Wohnanschrift) = some .offen := by decide

/-- **§ 365e Abs 3:** Schriftform nur bei mündlich oder telefonisch. -/
theorem schriftform_nur_muendlich :
    let t := fassung365e
    schriftlichVerlangbar t .telefonisch .ja = some (.gilt .ja) ∧ schriftlichVerlangbar t .muendlich .nein = some (.gilt .nein) ∧
    schriftlichVerlangbar t .schriftlich .ja = some .nichtGeregelt ∧ schriftlichVerlangbar ⟨2024, 7, 22⟩ .muendlich .ja = none := by decide

/-- **§ 365f Abs 5:** Wer abfragen darf. -/
theorem abfrage_nur_bestimmte_stellen :
    let t := fassung365f
    abfragebefugt t .behoerde .ja = some (.gilt .ja) ∧ abfragebefugt t .wirtschaftskammerOesterreich .nein = some (.gilt .nein) ∧
    abfragebefugt t .empfaengerAbs4 .offen = some (.gilt .offen) ∧
    abfragebefugt t (.sicherheitsbehoerde true) .ja = some (.gilt .ja) ∧ abfragebefugt t (.sicherheitsbehoerde false) .ja = some .nichtGeregelt ∧
    abfragebefugt t (.bundesarbeitskammer .ja) .ja = some (.gilt .ja) ∧ abfragebefugt t (.bundesarbeitskammer .nein) .ja = some (.gilt .nein) ∧
    abfragebefugt t (.bundesarbeitskammer .ja) .nein = some (.gilt .nein) ∧
    abfragebefugt t .anderer .ja = some .nichtGeregelt ∧ abfragebefugt ⟨2017, 3, 31⟩ .behoerde .ja = none := by decide

/-- **§ 365c:** Die fünf Auszüge. -/
theorem auszuege :
    let t := fassung365c
    auszugBrauchtInteresse t .z4Interesse = some true ∧ auszugBrauchtInteresse t .z5InteresseHistorisch = some true ∧
    auszugBrauchtInteresse t .z1Lizenz = some false ∧ auszugBrauchtInteresse t .z3BerechtigungHistorisch = some false ∧
    auszugMitHistorischem t .z3BerechtigungHistorisch = some true ∧ auszugMitHistorischem t .z2Berechtigung = some false ∧
    lizenzinhalt t false = some [.name, .gewerbebezeichnung, .gisaZahl, .standort, .entstehungsdatum] ∧
    lizenzinhalt t true = some [.name, .firmenbuchOderZvr, .gewerbebezeichnung, .gisaZahl, .standort, .entstehungsdatum] ∧
    anMinisterMitzuteilen t .massnahme360 .ja = some (.gilt .ja) ∧ anMinisterMitzuteilen t .strafe366Z4bis6 .nein = some (.gilt .nein) ∧
    anMinisterMitzuteilen t .anderes .ja = some .nichtGeregelt ∧ anMinisterMitzuteilen ⟨2000, 8, 10⟩ .massnahme360 .ja = none ∧
    lizenzinhalt ⟨2018, 4, 30⟩ true = none := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen der §§ 365c, 365e, 365f und 365i. -/
theorem beginn_365c_bis_365i :
    (stufe ⟨2024, 7, 23⟩ (.reise .z2Umsatz)).isSome = true ∧ (stufe ⟨2024, 7, 22⟩ (.reise .z2Umsatz)).isSome = false ∧
    (schriftlichVerlangbar ⟨2024, 7, 23⟩ .muendlich .ja).isSome = true ∧ (schriftlichVerlangbar ⟨2024, 7, 22⟩ .muendlich .ja).isSome = false ∧
    (abfragebefugt ⟨2017, 4, 1⟩ .behoerde .ja).isSome = true ∧ (abfragebefugt ⟨2017, 3, 31⟩ .behoerde .ja).isSome = false ∧
    (auszugBrauchtInteresse ⟨2018, 5, 1⟩ .z4Interesse).isSome = true ∧ (auszugBrauchtInteresse ⟨2018, 4, 30⟩ .z4Interesse).isSome = false ∧
    (lizenzinhalt ⟨2018, 5, 1⟩ true).isSome = true ∧ (lizenzinhalt ⟨2018, 4, 30⟩ true).isSome = false ∧
    (anMinisterMitzuteilen ⟨2000, 8, 11⟩ .anderes .ja).isSome = true ∧ (anMinisterMitzuteilen ⟨2000, 8, 10⟩ .anderes .ja).isSome = false := by decide +kernel

end AustrianLawLean.GewO.GisaAuskunft365c
