import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Unfallbetrieb84b

/-!
# Gewerbeordnung: Pflichten des Betriebsinhabers gegen schwere Unfälle (§§ 84c bis 84j, 84m GewO 1994)

Wer einen Betrieb mit größeren Mengen gefährlicher Stoffe führt, muss der Behörde Angaben machen, ein Sicherheitskonzept erstellen, bei der oberen Klasse (besonders große Mengen) auch einen Sicherheitsbericht und
einen internen Notfallplan, diese Unterlagen aktuell halten und sich mit Nachbarbetrieben austauschen. Für die Fristen gilt je Unterlage und Betriebsart eine eigene Regel: neue Betriebe liefern vor der Inbetriebnahme,
die übrigen innerhalb eines oder zweier Jahre.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 84c (`NOR40172610`), § 84d (`NOR40273278`), § 84e (`NOR40172612`), § 84f (`NOR40172613`), § 84g (`NOR40273279`), § 84h (`NOR40172619`), § 84i (`NOR40172620`), § 84j (`NOR40172621`), § 84m (`NOR40172624`). §§ 84c, 84e, 84f, 84h, 84i, 84j seit 10. Juli 2015.
§ 84d (`NOR40273278`) und § 84g (`NOR40273279`) seit 24. Dezember 2025; die Vorfassungen (`NOR40172611`, `NOR40172615`, seit 10. Juli 2015) sind gelesen: Die Fristen sind gleich, § 84d Abs 1 Z 3 und § 84g Abs 1
Satz 2 (‚neue Sachverhalte oder‘) haben sich geändert. Vor dem 10. Juli 2015 gibt das Modul keine Antwort, für das Inhaltsverzeichnis des § 84d Abs 1 erst ab 24. Dezember 2025.

Zitate:
* **§ 84c GewO 1994:**
  * § 84c: „Der Betriebsinhaber hat alle nach dem Stand der Technik (§ 71a) notwendigen Maßnahmen zu ergreifen, um schwere Unfälle zu verhüten und deren Folgen für die menschliche Gesundheit und die Umwelt zu begrenzen.“
* **§ 84d GewO 1994:**
  * § 84d Abs 1 Satz 1: „Der Betriebsinhaber hat der Behörde folgende Angaben zu übermitteln:“
  * § 84d Abs 1 Z 1: „Name, Sitz und Anschrift des Inhabers sowie vollständige Anschrift des Betriebs einschließlich der mit der Anschrift übereinstimmenden geografischen Koordinaten;“
  * § 84d Abs 1 Z 2: „Name und Funktion der für den Betrieb verantwortlichen Person, falls von Z 1 abweichend;“
  * § 84d Abs 1 Z 3 Satz 1: „Verzeichnis gefährlicher Stoffe, bestehend aus ausreichenden Angaben“
  * § 84d Abs 1 Z 3 lit a: „zur Identifizierung der gefährlichen Stoffe und der Kategorie gefährlicher Stoffe, die beteiligt sind oder vorhanden sein können, und“
  * § 84d Abs 1 Z 3 lit b: „über die Zuordnung der gefährlichen Stoffe zur entsprechenden Ziffer des Teils 1 oder des Teils 2 der Anlage 5 und zu“
  * § 84d Abs 1 Z 3 lit c: „Menge und physikalische Form der gefährlichen Stoffe;“
  * § 84d Abs 1 Z 4: „die im Betrieb ausgeübten oder beabsichtigten Tätigkeiten;“
  * § 84d Abs 1 Z 5: „Beschreibung der unmittelbaren Umgebung des Betriebs unter Berücksichtigung der Faktoren, die einen schweren Unfall auslösen oder dessen Folgen erhöhen können, einschließlich, soweit verfügbar, Einzelheiten zu benachbarten Betrieben, nicht unter den § 84b Z 1 fallenden benachbarten gewerblichen Betriebsanlagen und nicht den Bestimmungen des gewerblichen Betriebsanlagenrechts unterliegenden benachbarten Anlagen sowie zu Bereichen und Entwicklungen, von denen ein schwerer Unfall ausgehen könnte oder die das Risiko oder die Folgen eines schweren Unfalls oder von Domino-Effekten (§ 84i) vergrößern könnten.“
  * § 84d Abs 2 Satz 1: „Die Mitteilung gemäß Abs. 1 muss der Behörde innerhalb folgender Fristen übermittelt werden:“
  * § 84d Abs 2 Z 1: „bei neuen Betrieben oder bei Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, binnen einer angemessenen Frist vor Inbetriebnahme;“
  * § 84d Abs 2 Z 2: „in den von der Z 1 nicht erfassten Fällen binnen einer Frist von einem Jahr ab dem Zeitpunkt, ab dem der Betrieb in den Geltungsbereich dieses Abschnitts fällt.“
  * § 84d Abs 3: „Vor einer wesentlichen Vergrößerung oder Verringerung der in der Mitteilung gemäß Abs. 1 angegebenen Menge oder einer wesentlichen Änderung der Beschaffenheit oder der physikalischen Form der vorhandenen gefährlichen Stoffe (Änderung des Verzeichnisses gefährlicher Stoffe) oder einer wesentlichen Änderung der Verfahren, bei denen diese Stoffe eingesetzt werden, oder einer Änderung des Betriebs, aus der sich erhebliche Auswirkungen auf die Gefahren im Zusammenhang mit schweren Unfällen ergeben können, hat der Betriebsinhaber der Behörde eine entsprechend geänderte Mitteilung zu übermitteln.“
  * § 84d Abs 4: „Der Betriebsinhaber hat der Behörde eine Änderung der Angaben im Sinne des Abs. 1 Z 1 und Z 2 sowie die endgültige Schließung oder die Unterbrechung des Betriebs im Voraus mitzuteilen; die §§ 80 und 83 bleiben unberührt.“
  * § 84d Abs 5 Satz 1: „Nach einem schweren Unfall hat der Betriebsinhaber nach Maßgabe einer Verordnung gemäß § 84m unverzüglich in der am besten geeigneten Weise“
  * § 84d Abs 5 Z 1: „der Behörde die Umstände des Unfalls, die beteiligten gefährlichen Stoffe, die zur Beurteilung der Unfallfolgen für die menschliche Gesundheit, die Umwelt und Sachwerte verfügbaren Daten sowie die eingeleiteten Sofortmaßnahmen mitzuteilen;“
  * § 84d Abs 5 Z 2: „die Behörde über die Schritte zu unterrichten, die vorgesehen sind, um die mittel- und langfristigen Unfallfolgen abzumildern und eine Wiederholung eines solchen Unfalls zu vermeiden;“
  * § 84d Abs 5 Z 3: „diese Informationen zu aktualisieren, wenn sich bei einer eingehenderen Untersuchung zusätzliche relevante Fakten ergeben.“
* **§ 84e GewO 1994:**
  * § 84e Abs 1 Satz 1: „Der Betriebsinhaber hat nach Maßgabe einer Verordnung gemäß § 84m ein Konzept zur Verhütung schwerer Unfälle (Sicherheitskonzept) auszuarbeiten, zu verwirklichen und zur Einsichtnahme durch die Behörde bereitzuhalten.“
  * § 84e Abs 1 Satz 2: „Die Verwirklichung des Sicherheitskonzepts und gegebenenfalls der Änderung des Sicherheitskonzepts sind nachzuweisen.“
  * § 84e Abs 2 Satz 1: „Das Sicherheitskonzept muss innerhalb folgender Fristen erstellt werden:“
  * § 84e Abs 2 Z 1: „bei neuen Betrieben oder bei Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, binnen einer angemessenen Frist vor Inbetriebnahme;“
  * § 84e Abs 2 Z 2: „in den von der Z 1 nicht erfassten Fällen binnen einer Frist von einem Jahr ab dem Zeitpunkt, ab dem der Betrieb in den Geltungsbereich dieses Abschnitts fällt.“
  * § 84e Abs 3 Satz 1: „Das Sicherheitskonzept muss durch ein Sicherheitsmanagementsystem nach Maßgabe einer Verordnung gemäß § 84m umgesetzt werden.“
  * § 84e Abs 3 Satz 2: „In Bezug auf Betriebe der unteren Klasse darf die Verpflichtung, das Konzept umzusetzen, durch andere angemessene Mittel, Strukturen und Managementsysteme ersetzt werden, wobei den Grundsätzen eines Sicherheitsmanagementsystems Rechnung getragen werden muss.“
* **§ 84f GewO 1994:**
  * § 84f Abs 1 Satz 1: „Der Inhaber eines Betriebs der oberen Klasse muss einen Sicherheitsbericht nach Maßgabe einer Verordnung gemäß § 84m erstellen, in dem dargelegt wird, dass:“
  * § 84f Abs 1 Z 1: „ein Sicherheitskonzept umgesetzt wurde und ein Sicherheitsmanagementsystem zu seiner Anwendung vorhanden ist;“
  * § 84f Abs 1 Z 2: „die Gefahren schwerer Unfälle ermittelt und alle erforderlichen Maßnahmen zur Verhütung derartiger Unfälle und zur Begrenzung der Folgen für die menschliche Gesundheit und die Umwelt ergriffen wurden;“
  * § 84f Abs 1 Z 3: „die Auslegung, die Errichtung, der Betrieb und die Instandhaltung sämtlicher technischer Anlagen und die für ihr Funktionieren erforderlichen Infrastrukturen, die im Zusammenhang mit der Gefahr schwerer Unfälle im Betrieb stehen, ausreichend sicher und zuverlässig sind;“
  * § 84f Abs 1 Z 4: „ein interner Notfallplan vorliegt, damit bei einem schweren Unfall die erforderlichen Maßnahmen ergriffen werden können, und dem zu entnehmen ist, dass den für die Erstellung des externen Notfallplans zuständigen Behörden Informationen bereitgestellt wurden, um die Erstellung des externen Notfallplans zu ermöglichen;“
  * § 84f Abs 1 Z 5: „den für die örtliche und die überörtliche Raumplanung zuständigen Behörden ausreichende Informationen als Grundlage für Entscheidungen über die Ansiedlung neuer Tätigkeiten oder Entwicklungen in der Nachbarschaft bestehender Betriebe bereitgestellt wurden.“
  * § 84f Abs 2 Satz 1: „Der Sicherheitsbericht muss der Behörde innerhalb folgender Fristen übermittelt werden:“
  * § 84f Abs 2 Z 1: „bei neuen Betrieben oder bei Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, binnen einer angemessenen Frist vor Inbetriebnahme;“
  * § 84f Abs 2 Z 2: „bei bestehenden Betrieben bis zum 1. Juni 2016;“
  * § 84f Abs 2 Z 3: „bei sonstigen Betrieben binnen einer Frist von zwei Jahren ab dem Zeitpunkt, ab dem der Betrieb in den Geltungsbereich dieses Abschnitts fällt.“
* **§ 84g GewO 1994:**
  * § 84g Abs 1 Satz 1: „Der Betriebsinhaber hat das Sicherheitskonzept oder den Sicherheitsbericht zu überprüfen und zu aktualisieren, wenn neue Sachverhalte oder neue sicherheitstechnische Erkenntnisse dies erfordern, mindestens jedoch alle fünf Jahre; nach einem schweren Unfall muss der Sicherheitsbericht jedenfalls überprüft und erforderlichenfalls aktualisiert werden.“
  * § 84g Abs 1 Satz 2: „Der Sicherheitsbericht muss auch auf Aufforderung der Behörde aktualisiert werden, wenn dies durch neue Sachverhalte oder neue Erkenntnisse gerechtfertigt ist.“
  * § 84g Abs 1 Satz 3: „Die aktualisierten Teile des Sicherheitsberichts müssen der Behörde unverzüglich übermittelt werden.“
  * § 84g Abs 2 Satz 1: „Bei einer Änderung des Betriebs,“
  * § 84g Abs 2 Z 1: „aus der sich erhebliche Auswirkungen für die Gefahren in Zusammenhang mit schweren Unfällen ergeben können,“
  * § 84g Abs 2 Z 2: „die dazu führt, dass ein Betrieb der unteren Klasse zu einem Betrieb der oberen Klasse wird, oder“
  * § 84g Abs 2 Z 3: „die dazu führt, dass ein Betrieb der oberen Klasse zu einem Betrieb der unteren Klasse wird,“
  * § 84g Abs 2 Schlussteil Satz 1: „hat der Betriebsinhaber die Mitteilung im Sinne des § 84d, das Sicherheitskonzept, den Sicherheitsbericht und das Sicherheitsmanagementsystem zu überprüfen und erforderlichenfalls zu ändern.“
  * § 84g Abs 2 Schlussteil Satz 2: „Der Betriebsinhaber hat die Behörde vor Durchführung der Änderung des Betriebs im Einzelnen über die Änderungen des Sicherheitsberichts zu unterrichten.“
* **§ 84h GewO 1994:**
  * § 84h Abs 1 Satz 1: „Inhaber von Betrieben der oberen Klasse haben nach Beteiligung des Betriebsrats, wenn ein solcher besteht, und der Beschäftigten einschließlich des relevanten langfristig beschäftigen Personals von Subunternehmen einen internen Notfallplan für Maßnahmen innerhalb des Betriebs nach Maßgabe einer Verordnung gemäß § 84m zu erstellen.“
  * § 84h Abs 1 Satz 2: „Dieser interne Notfallplan ist der Behörde anzuzeigen und auf Verlangen vorzulegen.“
  * § 84h Abs 1 Satz 3: „Der interne Notfallplan ist durch den Betriebsinhaber spätestens alle drei Jahre zu überprüfen, zu erproben und erforderlichenfalls im Hinblick auf Veränderungen im Betrieb und in den Notdiensten sowie auf neue Erkenntnisse und Erfahrungen zu aktualisieren und im Anlassfall anzuwenden.“
  * § 84h Abs 2 Satz 1: „Die Verpflichtung gemäß Abs. 1 muss binnen folgender Fristen erfüllt werden:“
  * § 84h Abs 2 Z 1: „bei neuen Betrieben oder Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben, binnen einer angemessenen Frist vor Inbetriebnahme;“
  * § 84h Abs 2 Z 2: „bei bestehenden Betrieben bis zum 1. Juni 2016;“
  * § 84h Abs 2 Z 3: „bei sonstigen Betrieben binnen einer Frist von einem Jahr ab dem Zeitpunkt, ab dem der Betrieb in den Geltungsbereich dieses Abschnitts fällt.“
* **§ 84i GewO 1994:**
  * § 84i: „Zwischen benachbarten Betrieben, bei denen auf Grund ihres Standortes und ihrer Nähe zueinander sowie ihrer gefährlichen Stoffe eine erhöhtes Risiko schwerer Unfälle besteht oder diese Unfälle folgenschwerer sein können (Domino-Effekt), hat ein Austausch zweckdienlicher Informationen stattzufinden, die für das Sicherheitskonzept, für den Sicherheitsbericht, den internen Notfallplan oder das Sicherheitsmanagementsystem von Bedeutung sind.“
* **§ 84j GewO 1994:**
  * § 84j: „Der Betriebsinhaber ist verpflichtet, der Behörde auf Verlangen sämtliche Informationen bereitzustellen, die erforderlich sind, um die Möglichkeit des Eintritts eines schweren Unfalls beurteilen zu können, insbesondere soweit sie für die Erfüllung der Verpflichtung zur Durchführung von Inspektionen, zur Beurteilung der Möglichkeit des Auftretens von Domino-Effekten und zur genaueren Beurteilung der Eigenschaften gefährlicher Stoffe notwendig sind.“
* **§ 84m GewO 1994:**
  * § 84m Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat im Einvernehmen mit dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung nähere Bestimmungen über“
  * § 84m Z 1: „die Pflichten des Betriebsinhabers nach einem schweren Unfall,“
  * § 84m Z 2: „das Sicherheitskonzept,“
  * § 84m Z 3: „das Sicherheitsmanagementsystem“
  * § 84m Z 4: „den Sicherheitsbericht und“
  * § 84m Z 5: „den internen Notfallplan“
  * § 84m Schlussteil: „zu erlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den §§ 84c bis 84m ist im RIS nichts abgefragt.

## Befunde

* **Neue Betriebe melden vor der Inbetriebnahme, die anderen haben je nach Unterlage ein oder zwei Jahre (`fristtabelle`).** Mitteilung und Konzept: ein Jahr; Sicherheitsbericht: sonstige zwei Jahre, bestehende bis
  1. Juni 2016; Notfallplan: sonstige ein Jahr, bestehende bis 1. Juni 2016.
* **Wer die Stoffliste später ändert, hat wie ein neuer Betrieb vor der Inbetriebnahme zu liefern (`verzeichnisaenderung_vor_inbetriebnahme`).** Das gilt auch für bestehende und sonstige Betriebe.
* **Sicherheitsbericht und Notfallplan braucht nur die obere Klasse (`nur_obere_klasse`).**
* **Die Überprüfung von Konzept und Bericht ist spätestens alle fünf Jahre fällig, nach einem schweren Unfall beim Bericht sofort, der Notfallplan alle drei Jahre (`ueberpruefungsabstaende`).**
* **Seit 24. Dezember 2025 reicht für die Aktualisierung des Berichts auf Aufforderung auch ein neuer Sachverhalt, vorher nur eine neue Erkenntnis (`aufforderung_neue_sachverhalte`).**
* **Ein Betrieb der unteren Klasse darf das Konzept auch ohne eigenes Sicherheitsmanagementsystem umsetzen (`andere_mittel_nur_unten`).**

## Annahmen

* ‚Binnen einer angemessenen Frist vor Inbetriebnahme‘ verlangt Übermittlung vor dem Tag der Inbetriebnahme; ob der Abstand angemessen ist, ist Wertung. Am Tag der Inbetriebnahme selbst ist offen (Uhrzeit unbekannt).
* Die Übermittlungsfristen sind Pflichten, keine Verfahrensfristen: Fällt der letzte Tag auf einen freien Tag, ist zwischen beiden Tagen das Ergebnis offen.
* Die Jahre zählen mit dem Tag gleicher Zahl.

## Nicht modelliert

* @nicht-modelliert 10007517/p84d/abs1/satz1: Einleitungssatz; die fünf Angaben sind die Ziffern.
* @nicht-modelliert 10007517/p84m/t1/satz1: Verordnungsermächtigung an den Bundesminister (Behördenpflicht ohne Folge für den Betrieb).
* @nicht-modelliert 10007517/p84m/z1: Gegenstand der Verordnung.
* @nicht-modelliert 10007517/p84m/z2: Gegenstand der Verordnung.
* @nicht-modelliert 10007517/p84m/z3: Gegenstand der Verordnung.
* @nicht-modelliert 10007517/p84m/z4: Gegenstand der Verordnung.
* @nicht-modelliert 10007517/p84m/z5: Gegenstand der Verordnung.
* @nicht-modelliert 10007517/p84m/s1: Schluss der Verordnungsermächtigung.

Die Industrieunfallverordnung 2015 ist nicht gelesen; was sie verlangt, ist nicht Teil des Modells.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84c–84j, 84m GewO 1994 | `fristtabelle`, `nur_obere_klasse`, `ueberpruefungsabstaende`, `aufforderung_neue_sachverhalte`, `andere_mittel_nur_unten`

namespace AustrianLawLean.GewO.UnfallPflichten84d

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Unfallbetrieb84b (Betriebsart Klasse84)

/-- Beginn der gelesenen Fassungen der §§ 84c, 84e, 84f, 84h, 84i, 84j und der Vorfassungen der §§ 84d, 84g. -/
def fassung84c : Datum := ⟨2015, 7, 10⟩
/-- Beginn der heutigen Fassungen der §§ 84d und 84g. -/
def fassung84d : Datum := ⟨2025, 12, 24⟩

/-! ## § 84c: Allgemeine Pflicht -/

/-- Ob eine Pflicht verletzt ist. -/
inductive Pflichtstand where
  | erfuellt
  | verletzt
  | offen
  deriving DecidableEq, Repr

/-- **§ 84c:** Alle nach dem Stand der Technik notwendigen Maßnahmen gegen schwere Unfälle und ihre Folgen. Was notwendig ist, ist Wertung.
    * @key 10007517/p84c/t1 -/
def allgemeinePflicht (tag : Datum) (massnahmeNotwendig : Wertung) (ergriffen : Bool) : Option Pflichtstand :=
  seit fassung84c tag (
    if ergriffen then .erfuellt
    else match massnahmeNotwendig with
      | .ja => .verletzt
      | .nein => .erfuellt
      | .offen => .offen)

/-! ## § 84d Abs 1: Inhalt der Mitteilung -/

/-- Die Angaben der Mitteilung. -/
structure Angaben where
  /-- Z 1: Name, Sitz, Anschrift des Inhabers, Anschrift des Betriebs mit Koordinaten. -/
  inhaberUndOrt : Bool
  /-- Z 2: Name und Funktion der für den Betrieb verantwortlichen Person. -/
  verantwortlichePerson : Bool
  /-- Z 3 lit a: Identifizierung der Stoffe und Kategorie. -/
  stoffIdentifizierung : Bool
  /-- Z 3 lit b: Zuordnung zur Ziffer der Anlage 5. -/
  zuordnungAnlage5 : Bool
  /-- Z 3 lit c: Menge und physikalische Form. -/
  mengeUndForm : Bool
  /-- Z 4: Tätigkeiten. -/
  taetigkeiten : Bool
  /-- Z 5: Beschreibung der unmittelbaren Umgebung. -/
  umgebung : Bool
  deriving Repr

/-- **§ 84d Abs 1:** Die Ziffern, die fehlen. Z 2 ist nur nötig, wenn die verantwortliche Person nicht der Inhaber ist.
    * @key 10007517/p84d/abs1/z1
    * @key 10007517/p84d/abs1/z2
    * @key 10007517/p84d/abs1/z3/satz1
    * @key 10007517/p84d/abs1/z3/lita
    * @key 10007517/p84d/abs1/z3/litb
    * @key 10007517/p84d/abs1/z3/litc
    * @key 10007517/p84d/abs1/z4
    * @key 10007517/p84d/abs1/z5 -/
def fehlendeAngaben (tag : Datum) (abweichendeVerantwortung : Bool) (a : Angaben) : Option (List Nat) :=
  seit fassung84d tag (
    (if a.inhaberUndOrt then [] else [1]) ++
    (if !abweichendeVerantwortung || a.verantwortlichePerson then [] else [2]) ++
    (if a.stoffIdentifizierung && a.zuordnungAnlage5 && a.mengeUndForm then [] else [3]) ++
    (if a.taetigkeiten then [] else [4]) ++
    (if a.umgebung then [] else [5]))

/-! ## §§ 84d Abs 2, 84e Abs 2, 84f Abs 2, 84h Abs 2: die Fristen als eine Tabelle -/

/-- Die vier Unterlagen. -/
inductive Unterlage where
  /-- § 84d: Mitteilung. -/
  | mitteilung
  /-- § 84e: Sicherheitskonzept. -/
  | konzept
  /-- § 84f: Sicherheitsbericht (nur obere Klasse). -/
  | bericht
  /-- § 84h: interner Notfallplan (nur obere Klasse). -/
  | notfallplan
  deriving DecidableEq, Repr

/-- Die Frist einer Unterlage. -/
inductive Frist84 where
  /-- Binnen angemessener Frist vor Inbetriebnahme. -/
  | vorInbetriebnahme
  /-- Spätestens am Tag (rechnerisch). -/
  | bis (ende : Datum)
  /-- Mitteilung eines bestehenden Betriebs: Die Frist hängt an der Ziffer des § 84d Abs 1; sie rechnet `Unfallbetrieb84b.bestandMeldung` (§ 84o). -/
  | nachZiffern
  /-- Keine Frist aus diesen Bestimmungen: die Unterlage braucht dieser Betrieb nicht, oder die Art ist nicht beschrieben. -/
  | keine
  /-- Die Betriebsart ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob eine Unterlage nur die obere Klasse braucht. -/
def nurObere : Unterlage → Bool
  | .bericht | .notfallplan => true
  | _ => false

/-- Wodurch die Frist ausgelöst wird. -/
inductive Anlass84d where
  /-- Der Betrieb fällt ab `eintritt` unter den Abschnitt, als Betrieb der Art `art`. -/
  | betrieb (art : Betriebsart) (eintritt : Datum)
  /-- Eine Änderung am Tag `am`, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge hat, auch bei einem bestehenden oder sonstigen Betrieb. -/
  | verzeichnisAenderung (am : Datum)
  deriving DecidableEq, Repr

/-- **§§ 84d Abs 2, 84e Abs 2, 84f Abs 2, 84h Abs 2:** Die Fristen als Tabelle. Neue Betriebe und Änderungen des Verzeichnisses gefährlicher Stoffe: vor Inbetriebnahme (§§ 84d, 84e, 84f, 84h je in Z 1). Sonst
    Mitteilung und Konzept ein Jahr; Sicherheitsbericht bei bestehenden bis 1. Juni 2016, bei sonstigen zwei Jahre; Notfallplan bei bestehenden bis 1. Juni 2016, bei sonstigen ein Jahr. Die Mitteilung bestehender
    Betriebe richtet sich nach den Ziffern (§ 84o). Eine Änderung vor der gelesenen Fassung (10. Juli 2015) wird nicht beantwortet.
    * @key 10007517/p84d/abs2/satz1
    * @key 10007517/p84d/abs2/z1
    * @key 10007517/p84d/abs2/z2
    * @key 10007517/p84e/abs2/satz1
    * @key 10007517/p84e/abs2/z1
    * @key 10007517/p84e/abs2/z2
    * @key 10007517/p84f/abs2/satz1
    * @key 10007517/p84f/abs2/z1
    * @key 10007517/p84f/abs2/z2
    * @key 10007517/p84f/abs2/z3
    * @key 10007517/p84h/abs2/satz1
    * @key 10007517/p84h/abs2/z1
    * @key 10007517/p84h/abs2/z2
    * @key 10007517/p84h/abs2/z3 -/
def frist (tag : Datum) (u : Unterlage) (anlass : Anlass84d) (klasse : Klasse84) : Option Frist84 :=
  if (match anlass with | .verzeichnisAenderung am => Datum.lt am fassung84c | .betrieb _ _ => false) then none else
  seit fassung84c tag (
    if (nurObere u && klasse ≠ .obere) || klasse = .keine || klasse = .unmoeglicheSchwellen then .keine
    else match anlass with
      | .verzeichnisAenderung _ => .vorInbetriebnahme
      | .betrieb art eintritt => (match art with
        | .neu => .vorInbetriebnahme
        | .nichtBeschrieben => .keine
        | .offen => .offen
        | .bestehend => (match u with
          | .mitteilung => .nachZiffern
          | .konzept => .bis (Datum.plusJahre eintritt 1)
          | .bericht | .notfallplan => .bis ⟨2016, 6, 1⟩)
        | .sonstig => (match u with
          | .mitteilung | .konzept | .notfallplan => .bis (Datum.plusJahre eintritt 1)
          | .bericht => .bis (Datum.plusJahre eintritt 2))))

/-- Der Stand einer Unterlage. -/
inductive Uebermittlung where
  | rechtzeitig
  | versaeumt
  /-- Die Frist läuft noch: nichts ist versäumt. -/
  | laeuftNoch
  | offen
  /-- Aus der Tabelle folgt keine Frist. -/
  | keineFrist
  /-- Je Ziffer verschieden: `Unfallbetrieb84b.bestandMeldung`. -/
  | jeZiffer
  deriving DecidableEq, Repr

/-- Ob eine Unterlage mit der Frist `f` rechtzeitig übermittelt ist; `am`: Tag der Übermittlung, `inbetriebnahme`: Tag der Inbetriebnahme, `abstandAngemessen`: die Wertung zum Abstand vor der Inbetriebnahme. -/
def uebermittlung (f : Frist84) (heute : Datum) (am inbetriebnahme : Option Datum) (abstandAngemessen : Wertung) : Option Uebermittlung :=
  seit fassung84c heute (match f with
  | .keine => .keineFrist
  | .nachZiffern => .jeZiffer
  | .offen => .offen
  | .bis ende => (match am with
    | some a => (match rechtzeitigMitOderOhneVerschiebung ende a with
      | .ja => .rechtzeitig
      | .nein => .versaeumt
      | .offen => .offen)
    | none => (match rechtzeitigMitOderOhneVerschiebung ende heute with
      | .ja => .laeuftNoch
      | .nein => .versaeumt
      | .offen => .offen))
  | .vorInbetriebnahme => (match am, inbetriebnahme with
    | _, none => .laeuftNoch
    | none, some i => if Datum.lt heute i then .laeuftNoch else if heute = i then .offen else .versaeumt
    | some a, some i =>
      if Datum.lt i a then .versaeumt
      else if a = i then .offen
      else (match abstandAngemessen with
        | .ja => .rechtzeitig
        | .nein => .versaeumt
        | .offen => .offen)))

/-! ## § 84d Abs 3 bis 5: Änderungen, Schließung, Unfall -/

/-- **§ 84d Abs 3:** Vor einer wesentlichen Änderung der Menge, der Beschaffenheit oder Form, der Verfahren oder einer Änderung mit möglichen erheblichen Auswirkungen ist eine geänderte Mitteilung zu übermitteln.
    * @key 10007517/p84d/abs3 -/
def aenderungsmitteilungNoetig (tag : Datum) (mengeWesentlich formWesentlich verfahrenWesentlich erheblicheAuswirkungen : Wertung) : Option Wertung :=
  seit fassung84c tag (Wertung.oder mengeWesentlich (Wertung.oder formWesentlich (Wertung.oder verfahrenWesentlich erheblicheAuswirkungen)))

/-- Die Änderungen des § 84d Abs 4. -/
inductive Meldefall where
  /-- Änderung der Angaben nach Abs 1 Z 1 oder Z 2. -/
  | angabenZ1Z2
  | endgueltigeSchliessung
  | unterbrechung
  | anderes
  deriving DecidableEq, Repr

/-- **§ 84d Abs 4:** Diese Änderungen sind im Voraus mitzuteilen: ob die Mitteilung am Tag `mitgeteilt` vor dem Ereignis `ereignis` war (am selben Tag offen). Für andere Fälle sagt der Absatz nichts.
    * @key 10007517/p84d/abs4 -/
def imVorausMitgeteilt (tag : Datum) (fall : Meldefall) (mitgeteilt ereignis : Datum) : Option (Aussage Wertung) :=
  seit fassung84c tag (
    if fall = .anderes then .nichtGeregelt
    else .gilt (if Datum.lt mitgeteilt ereignis then .ja else if mitgeteilt = ereignis then .offen else .nein))

/-- Die Pflichten nach einem schweren Unfall. -/
inductive Unfallpflicht where
  /-- Z 1: Umstände, Stoffe, Daten und Sofortmaßnahmen mitteilen. -/
  | mitteilen
  /-- Z 2: Über die Schritte gegen Folgen und Wiederholung unterrichten. -/
  | schritteBerichten
  /-- Z 3: Die Informationen aktualisieren. -/
  | aktualisieren
  deriving DecidableEq, Repr

/-- **§ 84d Abs 5:** Unverzüglich nach einem schweren Unfall; die Aktualisierung nur, wenn sich zusätzliche relevante Tatsachen ergeben. Ohne schweren Unfall keine Pflicht aus diesem Absatz.
    * @key 10007517/p84d/abs5/satz1
    * @key 10007517/p84d/abs5/z1
    * @key 10007517/p84d/abs5/z2
    * @key 10007517/p84d/abs5/z3 -/
def unfallpflichten (tag : Datum) (schwererUnfall neueRelevanteTatsachen : Bool) : Option (List Unfallpflicht) :=
  seit fassung84c tag (
    if !schwererUnfall then []
    else [Unfallpflicht.mitteilen, .schritteBerichten] ++ (if neueRelevanteTatsachen then [.aktualisieren] else []))

/-! ## § 84e Abs 1 und 3: Sicherheitskonzept -/

/-- **§ 84e Abs 1:** Ausarbeiten, verwirklichen, bereithalten und die Verwirklichung nachweisen (auch die der Änderungen).
    * @key 10007517/p84e/abs1/satz1
    * @key 10007517/p84e/abs1/satz2 -/
def konzeptPflichtErfuellt (tag : Datum) (ausgearbeitet verwirklicht bereitgehalten nachgewiesen : Bool) : Option Bool :=
  seit fassung84c tag (ausgearbeitet && verwirklicht && bereitgehalten && nachgewiesen)

/-- **§ 84e Abs 3:** Umsetzung durch ein Sicherheitsmanagementsystem; die untere Klasse darf andere angemessene Mittel benutzen, die dessen Grundsätzen Rechnung tragen.
    * @key 10007517/p84e/abs3/satz1
    * @key 10007517/p84e/abs3/satz2 -/
def umsetzungZulaessig (tag : Datum) (klasse : Klasse84) (managementsystem : Bool) (andereMittelAngemessen grundsaetzeBeachtet : Wertung) : Option (Aussage Wertung) :=
  seit fassung84c tag (
    if klasse = .keine || klasse = .unmoeglicheSchwellen then .nichtGeregelt
    else .gilt (
      if managementsystem then .ja
      else if klasse = .untere then Wertung.und andereMittelAngemessen grundsaetzeBeachtet
      else .nein))

/-! ## § 84f Abs 1: Inhalt des Sicherheitsberichts -/

/-- Was der Sicherheitsbericht darlegt. -/
structure Berichtsinhalt where
  /-- Z 1: Konzept umgesetzt, Sicherheitsmanagementsystem vorhanden. -/
  konzeptUndSystem : Bool
  /-- Z 2: Gefahren ermittelt und Maßnahmen ergriffen. -/
  gefahrenUndMassnahmen : Bool
  /-- Z 3: technische Anlagen und Infrastrukturen ausreichend sicher und zuverlässig. -/
  anlagenSicher : Bool
  /-- Z 4: interner Notfallplan, Informationen für den externen Plan bereitgestellt. -/
  notfallplan : Bool
  /-- Z 5: Informationen für die Raumplanung bereitgestellt. -/
  raumplanung : Bool
  deriving Repr

/-- **§ 84f Abs 1:** Die Ziffern, die im Bericht fehlen.
    * @key 10007517/p84f/abs1/satz1
    * @key 10007517/p84f/abs1/z1
    * @key 10007517/p84f/abs1/z2
    * @key 10007517/p84f/abs1/z3
    * @key 10007517/p84f/abs1/z4
    * @key 10007517/p84f/abs1/z5 -/
def berichtLuecken (tag : Datum) (klasse : Klasse84) (i : Berichtsinhalt) : Option (Aussage (List Nat)) :=
  seit fassung84c tag (
    if klasse ≠ .obere then .nichtGeregelt
    else .gilt (
      (if i.konzeptUndSystem then [] else [1]) ++ (if i.gefahrenUndMassnahmen then [] else [2]) ++
      (if i.anlagenSicher then [] else [3]) ++ (if i.notfallplan then [] else [4]) ++ (if i.raumplanung then [] else [5])))

/-! ## § 84g: Überprüfung und Änderung -/

/-- **§ 84g Abs 1 Satz 1:** Ob eine Überprüfung von Konzept oder Bericht jetzt nötig ist: bei Erfordernis durch neue Sachverhalte oder Erkenntnisse, spätestens fünf Jahre nach der letzten, und der Bericht nach einem
    schweren Unfall jedenfalls.
    * @key 10007517/p84g/abs1/satz1 -/
def ueberpruefungFaellig (tag letzte : Datum) (u : Unterlage) (neuesErfordert : Wertung) (schwererUnfallSeither : Bool) : Option (Aussage Wertung) :=
  seit fassung84c tag (
    if u ≠ .konzept && u ≠ .bericht then .nichtGeregelt
    else .gilt (
      Wertung.oder neuesErfordert
        (Wertung.oder (.ofBool (u == .bericht && schwererUnfallSeither))
          (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 5) tag)))))

/-- **§ 84g Abs 1 Satz 2:** Der Sicherheitsbericht ist auf Aufforderung der Behörde zu aktualisieren, wenn neue Erkenntnisse (seit 24. Dezember 2025 auch neue Sachverhalte) das rechtfertigen.
    * @key 10007517/p84g/abs1/satz2 -/
def aktualisierungAufAufforderung (tag : Datum) (aufgefordert : Bool) (neueErkenntnisse neueSachverhalte : Wertung) : Option Wertung :=
  seit fassung84c tag (
    Wertung.und (.ofBool aufgefordert)
      (if Datum.le fassung84d tag then Wertung.oder neueErkenntnisse neueSachverhalte else neueErkenntnisse))

/-- **§ 84g Abs 1 Satz 3:** Die aktualisierten Teile des Berichts sind unverzüglich zu übermitteln; `aktualisiert`: es gibt solche Teile.
    * @key 10007517/p84g/abs1/satz3 -/
def aktualisierteTeileZuSenden (tag : Datum) (aktualisiert uebermittelt : Bool) : Option Bool :=
  seit fassung84c tag (aktualisiert && !uebermittelt)

/-- Die Änderungen des § 84g Abs 2. -/
structure Betriebsaenderung where
  /-- Z 1: Es können sich erhebliche Auswirkungen auf die Gefahren ergeben. -/
  erheblich : Wertung
  /-- Z 2: untere Klasse wird zur oberen. -/
  untereZuOben : Bool
  /-- Z 3: obere Klasse wird zur unteren. -/
  obereZuUnten : Bool
  deriving Repr

/-- **§ 84g Abs 2:** Dann sind Mitteilung, Konzept, Bericht und Managementsystem zu überprüfen; die Behörde ist vor der Durchführung über die Änderungen des Berichts zu unterrichten.
    * @key 10007517/p84g/abs2/satz1
    * @key 10007517/p84g/abs2/z1
    * @key 10007517/p84g/abs2/z2
    * @key 10007517/p84g/abs2/z3
    * @key 10007517/p84g/abs2/s1/satz1
    * @key 10007517/p84g/abs2/s1/satz2 -/
def aenderungsueberpruefung (tag : Datum) (a : Betriebsaenderung) : Option Wertung :=
  seit fassung84c tag (Wertung.oder a.erheblich (.ofBool (a.untereZuOben || a.obereZuUnten)))

/-- **§ 84g Abs 2 Schlussteil Satz 2:** Die Unterrichtung über die Änderungen des Berichts muss vor der Durchführung liegen (am selben Tag offen). -/
def unterrichtungVorDurchfuehrung (tag unterrichtet durchgefuehrt : Datum) : Option Wertung :=
  seit fassung84c tag (if Datum.lt unterrichtet durchgefuehrt then .ja else if unterrichtet = durchgefuehrt then .offen else .nein)

/-! ## § 84h: Interner Notfallplan -/

/-- Wer am Plan beteiligt wurde. -/
structure Beteiligte where
  /-- Es gibt einen Betriebsrat. -/
  betriebsratBesteht : Bool
  betriebsratBeteiligt : Bool
  /-- Beschäftigte samt langfristig beschäftigtem Subunternehmerpersonal. -/
  beschaeftigteBeteiligt : Bool
  deriving Repr

/-- **§ 84h Abs 1 Satz 1 und 2:** Plan der oberen Klasse nach Beteiligung von Betriebsrat (wenn er besteht) und Beschäftigten; der Behörde anzuzeigen und auf Verlangen vorzulegen.
    * @key 10007517/p84h/abs1/satz1
    * @key 10007517/p84h/abs1/satz2 -/
def notfallplanOrdnungsgemaess (tag : Datum) (klasse : Klasse84) (b : Beteiligte) (erstellt angezeigt verlangt vorgelegt : Bool) : Option (Aussage Bool) :=
  seit fassung84c tag (
    if klasse ≠ .obere then .nichtGeregelt
    else .gilt (erstellt && (!b.betriebsratBesteht || b.betriebsratBeteiligt) && b.beschaeftigteBeteiligt && angezeigt && (!verlangt || vorgelegt)))

/-- **§ 84h Abs 1 Satz 3:** Spätestens alle drei Jahre überprüfen, erproben und bei Bedarf aktualisieren.
    * @key 10007517/p84h/abs1/satz3 -/
def notfallplanUeberfaellig (tag letzte : Datum) : Option Wertung :=
  seit fassung84c tag (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) tag))

/-! ## §§ 84i und 84j: Domino-Effekt und Auskunft -/

/-- **§ 84i:** Zwischen benachbarten Betrieben mit erhöhtem Risiko (Domino-Effekt) ist auszutauschen, was für Konzept, Bericht, Notfallplan oder Managementsystem von Bedeutung ist.
    * @key 10007517/p84i/t1 -/
def austauschNoetig (tag : Datum) (benachbart : Bool) (erhoehtesRisiko : Wertung) : Option Wertung :=
  seit fassung84c tag (Wertung.und (.ofBool benachbart) erhoehtesRisiko)

/-- **§ 84j:** Auf Verlangen sind alle Informationen bereitzustellen, die zur Beurteilung des Unfallrisikos nötig sind.
    * @key 10007517/p84j/t1 -/
def auskunftPflicht (tag : Datum) (verlangt : Bool) (erforderlich : Wertung) : Option Wertung :=
  seit fassung84c tag (Wertung.und (.ofBool verlangt) erforderlich)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Die Fristtabelle.** Bei Eintritt am 1. Jänner 2024. -/
theorem fristtabelle :
    frist heute .mitteilung (.betrieb .neu ⟨2024, 1, 1⟩) .obere = some .vorInbetriebnahme ∧
    frist heute .mitteilung (.betrieb .sonstig ⟨2024, 1, 1⟩) .untere = some (.bis ⟨2025, 1, 1⟩) ∧
    frist heute .konzept (.betrieb .sonstig ⟨2024, 1, 1⟩) .untere = some (.bis ⟨2025, 1, 1⟩) ∧
    frist heute .bericht (.betrieb .sonstig ⟨2024, 1, 1⟩) .obere = some (.bis ⟨2026, 1, 1⟩) ∧
    frist heute .notfallplan (.betrieb .sonstig ⟨2024, 1, 1⟩) .obere = some (.bis ⟨2025, 1, 1⟩) ∧
    frist heute .bericht (.betrieb .bestehend ⟨2015, 6, 1⟩) .obere = some (.bis ⟨2016, 6, 1⟩) ∧
    frist heute .notfallplan (.betrieb .bestehend ⟨2015, 6, 1⟩) .obere = some (.bis ⟨2016, 6, 1⟩) ∧
    frist heute .mitteilung (.betrieb .bestehend ⟨2015, 6, 1⟩) .untere = some .nachZiffern ∧
    frist heute .konzept (.betrieb .bestehend ⟨2015, 6, 1⟩) .untere = some (.bis ⟨2016, 6, 1⟩) ∧
    frist heute .konzept (.betrieb .offen ⟨2024, 1, 1⟩) .untere = some .offen ∧
    frist heute .konzept (.betrieb .nichtBeschrieben ⟨2024, 1, 1⟩) .obere = some .keine ∧
    frist heute .mitteilung (.betrieb .neu ⟨2024, 1, 1⟩) .keine = some .keine ∧
    frist ⟨2015, 7, 9⟩ .mitteilung (.betrieb .neu ⟨2024, 1, 1⟩) .obere = none ∧
    frist ⟨2015, 7, 10⟩ .mitteilung (.betrieb .neu ⟨2024, 1, 1⟩) .obere = some .vorInbetriebnahme := by decide

/-- **§§ 84d, 84e, 84f, 84h je Z 1:** Eine spätere Änderung des Verzeichnisses verlangt jede Unterlage vor der Inbetriebnahme, auch bei bestehenden Betrieben. -/
theorem verzeichnisaenderung_vor_inbetriebnahme :
    frist heute .mitteilung (.verzeichnisAenderung ⟨2024, 1, 1⟩) .untere = some .vorInbetriebnahme ∧
    frist heute .konzept (.verzeichnisAenderung ⟨2024, 1, 1⟩) .untere = some .vorInbetriebnahme ∧
    frist heute .bericht (.verzeichnisAenderung ⟨2024, 1, 1⟩) .obere = some .vorInbetriebnahme ∧
    frist heute .notfallplan (.verzeichnisAenderung ⟨2024, 1, 1⟩) .obere = some .vorInbetriebnahme ∧
    frist heute .bericht (.verzeichnisAenderung ⟨2024, 1, 1⟩) .untere = some .keine ∧
    frist heute .mitteilung (.verzeichnisAenderung ⟨2015, 7, 9⟩) .obere = none ∧
    frist heute .mitteilung (.verzeichnisAenderung ⟨2015, 7, 10⟩) .obere = some .vorInbetriebnahme := by decide

/-- **§ 84d Abs 2 und § 84o:** Die Tabelle setzt für die Mitteilung bestehender Betriebe kein eigenes Datum; die Angaben Z 2 und 5 enden wie das Konzept am 1. Juni 2016, Z 1, 3 und 4 früher. -/
theorem mitteilung_bestand_nach_ziffern :
    frist heute .mitteilung (.betrieb .bestehend ⟨2015, 6, 1⟩) .obere = some .nachZiffern ∧
    frist heute .konzept (.betrieb .bestehend ⟨2015, 6, 1⟩) .obere = some (.bis AustrianLawLean.GewO.Unfallbetrieb84b.fristSatz3) ∧
    AustrianLawLean.GewO.Unfallbetrieb84b.bestandMeldung heute 2 true ⟨2016, 6, 1⟩ = some .ja ∧
    AustrianLawLean.GewO.Unfallbetrieb84b.bestandMeldung heute 1 true ⟨2016, 6, 1⟩ = some .nein := by decide

/-- **§§ 84f und 84h:** Bericht und Notfallplan verlangen die obere Klasse. -/
theorem nur_obere_klasse :
    frist heute .bericht (.betrieb .neu ⟨2024, 1, 1⟩) .untere = some .keine ∧ frist heute .notfallplan (.betrieb .sonstig ⟨2024, 1, 1⟩) .untere = some .keine ∧
    frist heute .mitteilung (.betrieb .neu ⟨2024, 1, 1⟩) .untere = some .vorInbetriebnahme ∧
    frist heute .bericht (.betrieb .neu ⟨2024, 1, 1⟩) .unmoeglicheSchwellen = some .keine ∧
    berichtLuecken heute .untere ⟨true, true, true, true, true⟩ = some .nichtGeregelt ∧
    notfallplanOrdnungsgemaess heute .untere ⟨false, false, true⟩ true true false false = some .nichtGeregelt := by decide

/-- **Übermittlung:** rechtzeitig, versäumt, läuft noch; bei Inbetriebnahme mit Angemessenheit. Der 1. Jänner 2025 ist ein Feiertag: die Frist endet offen bis 2. Jänner. -/
theorem uebermittlung_faelle :
    uebermittlung (.bis ⟨2025, 1, 1⟩) heute (some ⟨2025, 1, 1⟩) none .offen = some .rechtzeitig ∧
    uebermittlung (.bis ⟨2025, 1, 1⟩) heute (some ⟨2025, 1, 2⟩) none .offen = some .offen ∧
    uebermittlung (.bis ⟨2025, 1, 1⟩) heute (some ⟨2025, 1, 3⟩) none .offen = some .versaeumt ∧
    uebermittlung (.bis ⟨2027, 1, 4⟩) heute none none .offen = some .laeuftNoch ∧
    uebermittlung (.bis ⟨2025, 1, 2⟩) heute none none .offen = some .versaeumt ∧
    uebermittlung (.bis ⟨2026, 12, 24⟩) heute none none .offen = some .offen ∧
    uebermittlung .vorInbetriebnahme heute none none .offen = some .laeuftNoch ∧
    uebermittlung .vorInbetriebnahme heute none (some ⟨2027, 1, 1⟩) .offen = some .laeuftNoch ∧
    uebermittlung .vorInbetriebnahme heute none (some heute) .offen = some .offen ∧
    uebermittlung .vorInbetriebnahme heute none (some ⟨2026, 1, 1⟩) .offen = some .versaeumt ∧
    uebermittlung .vorInbetriebnahme heute (some ⟨2026, 1, 1⟩) (some ⟨2026, 6, 1⟩) .ja = some .rechtzeitig ∧
    uebermittlung .vorInbetriebnahme heute (some ⟨2026, 1, 1⟩) (some ⟨2026, 6, 1⟩) .nein = some .versaeumt ∧
    uebermittlung .vorInbetriebnahme heute (some ⟨2026, 1, 1⟩) (some ⟨2026, 6, 1⟩) .offen = some .offen ∧
    uebermittlung .vorInbetriebnahme heute (some ⟨2026, 6, 1⟩) (some ⟨2026, 6, 1⟩) .ja = some .offen ∧
    uebermittlung .vorInbetriebnahme heute (some ⟨2026, 6, 2⟩) (some ⟨2026, 6, 1⟩) .ja = some .versaeumt ∧
    uebermittlung .keine heute none none .ja = some .keineFrist ∧
    uebermittlung .nachZiffern heute none none .ja = some .jeZiffer ∧ uebermittlung .offen heute none none .ja = some .offen ∧
    uebermittlung .keine ⟨2015, 7, 9⟩ none none .ja = none ∧ uebermittlung (.bis ⟨2027, 1, 4⟩) ⟨2015, 7, 10⟩ none none .ja = some .laeuftNoch := by decide

/-- **Überprüfung:** fünf Jahre (Konzept, Bericht), Bericht nach Unfall sofort, Notfallplan drei Jahre. -/
theorem ueberpruefungsabstaende :
    ueberpruefungFaellig heute ⟨2022, 1, 7⟩ .konzept .nein false = some (.gilt .nein) ∧
    ueberpruefungFaellig heute ⟨2021, 12, 17⟩ .konzept .nein false = some (.gilt .ja) ∧
    ueberpruefungFaellig heute ⟨2021, 12, 25⟩ .konzept .nein false = some (.gilt .nein) ∧
    ueberpruefungFaellig heute ⟨2026, 1, 1⟩ .konzept .nein true = some (.gilt .nein) ∧
    ueberpruefungFaellig heute ⟨2026, 1, 1⟩ .bericht .nein true = some (.gilt .ja) ∧
    ueberpruefungFaellig heute ⟨2026, 1, 1⟩ .konzept .ja false = some (.gilt .ja) ∧
    ueberpruefungFaellig heute ⟨2026, 1, 1⟩ .mitteilung .ja false = some .nichtGeregelt ∧
    notfallplanUeberfaellig heute ⟨2024, 1, 7⟩ = some .nein ∧ notfallplanUeberfaellig heute ⟨2023, 12, 17⟩ = some .ja := by decide

/-- **§ 84g Abs 1 Satz 2:** Vor dem 24. Dezember 2025 genügt ein neuer Sachverhalt nicht. -/
theorem aufforderung_neue_sachverhalte :
    aktualisierungAufAufforderung ⟨2025, 12, 23⟩ true .nein .ja = some .nein ∧
    aktualisierungAufAufforderung ⟨2025, 12, 24⟩ true .nein .ja = some .ja ∧
    aktualisierungAufAufforderung heute true .ja .nein = some .ja ∧
    aktualisierungAufAufforderung heute false .ja .ja = some .nein ∧
    aktualisierungAufAufforderung ⟨2025, 12, 23⟩ true .ja .nein = some .ja := by decide

/-- **§ 84e Abs 3:** Andere Mittel nur bei der unteren Klasse. -/
theorem andere_mittel_nur_unten :
    umsetzungZulaessig heute .untere false .ja .ja = some (.gilt .ja) ∧ umsetzungZulaessig heute .untere false .ja .nein = some (.gilt .nein) ∧
    umsetzungZulaessig heute .untere false .offen .ja = some (.gilt .offen) ∧ umsetzungZulaessig heute .obere false .ja .ja = some (.gilt .nein) ∧
    umsetzungZulaessig heute .obere true .nein .nein = some (.gilt .ja) ∧ umsetzungZulaessig heute .keine true .ja .ja = some .nichtGeregelt := by decide

/-- **§ 84c, § 84d Abs 1:** Pflicht und Lücken in den Angaben. -/
theorem pflicht_und_angaben :
    allgemeinePflicht heute .ja true = some .erfuellt ∧ allgemeinePflicht heute .ja false = some .verletzt ∧
    allgemeinePflicht heute .nein false = some .erfuellt ∧ allgemeinePflicht heute .offen false = some .offen ∧
    fehlendeAngaben heute false ⟨true, false, true, true, true, true, true⟩ = some [] ∧
    fehlendeAngaben heute true ⟨true, false, true, true, true, true, true⟩ = some [2] ∧
    fehlendeAngaben heute false ⟨false, false, true, false, true, false, false⟩ = some [1, 3, 4, 5] ∧
    fehlendeAngaben heute false ⟨true, true, false, true, true, true, true⟩ = some [3] ∧
    fehlendeAngaben heute false ⟨true, true, true, true, false, true, true⟩ = some [3] ∧
    fehlendeAngaben ⟨2025, 12, 23⟩ false ⟨true, true, true, true, true, true, true⟩ = none ∧
    berichtLuecken heute .obere ⟨true, true, true, true, true⟩ = some (.gilt []) ∧
    berichtLuecken heute .obere ⟨false, true, false, true, false⟩ = some (.gilt [1, 3, 5]) ∧
    berichtLuecken heute .obere ⟨true, false, true, false, true⟩ = some (.gilt [2, 4]) := by decide

/-- **§ 84d Abs 3 bis 5:** Änderungen vorher, Unfallpflichten sofort, Aktualisierung bei neuen Tatsachen. -/
theorem aenderungen_und_unfall :
    aenderungsmitteilungNoetig heute .nein .nein .nein .nein = some .nein ∧ aenderungsmitteilungNoetig heute .ja .nein .nein .nein = some .ja ∧
    aenderungsmitteilungNoetig heute .nein .offen .nein .nein = some .offen ∧ aenderungsmitteilungNoetig heute .nein .nein .ja .nein = some .ja ∧
    aenderungsmitteilungNoetig heute .nein .nein .nein .ja = some .ja ∧
    imVorausMitgeteilt heute .unterbrechung ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = some (.gilt .ja) ∧
    imVorausMitgeteilt heute .angabenZ1Z2 ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩ = some (.gilt .offen) ∧
    imVorausMitgeteilt heute .endgueltigeSchliessung ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ = some (.gilt .nein) ∧
    imVorausMitgeteilt heute .anderes ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = some .nichtGeregelt ∧
    unfallpflichten heute false true = some [] ∧ unfallpflichten heute true false = some [.mitteilen, .schritteBerichten] ∧
    unfallpflichten heute true true = some [.mitteilen, .schritteBerichten, .aktualisieren] := by decide

/-- **§ 84e Abs 1, § 84g, § 84h, §§ 84i und 84j.** -/
theorem konzept_aenderung_plan_auskunft :
    konzeptPflichtErfuellt heute true true true true = some true ∧ konzeptPflichtErfuellt heute true true true false = some false ∧
    konzeptPflichtErfuellt heute false true true true = some false ∧ konzeptPflichtErfuellt heute true false true true = some false ∧
    konzeptPflichtErfuellt heute true true false true = some false ∧
    aktualisierteTeileZuSenden heute true false = some true ∧ aktualisierteTeileZuSenden heute true true = some false ∧
    aktualisierteTeileZuSenden heute false false = some false ∧
    aenderungsueberpruefung heute ⟨.nein, false, false⟩ = some .nein ∧ aenderungsueberpruefung heute ⟨.nein, true, false⟩ = some .ja ∧
    aenderungsueberpruefung heute ⟨.nein, false, true⟩ = some .ja ∧ aenderungsueberpruefung heute ⟨.offen, false, false⟩ = some .offen ∧
    unterrichtungVorDurchfuehrung heute ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = some .ja ∧
    unterrichtungVorDurchfuehrung heute ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩ = some .offen ∧
    unterrichtungVorDurchfuehrung heute ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ = some .nein ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, true⟩ true true false false = some (.gilt true) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨true, false, true⟩ true true false false = some (.gilt false) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, false⟩ true true false false = some (.gilt false) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, true⟩ false true false false = some (.gilt false) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, true⟩ true false false false = some (.gilt false) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, true⟩ true true true false = some (.gilt false) ∧
    notfallplanOrdnungsgemaess heute .obere ⟨false, false, true⟩ true true true true = some (.gilt true) ∧
    austauschNoetig heute true .ja = some .ja ∧ austauschNoetig heute false .ja = some .nein ∧ austauschNoetig heute true .offen = some .offen ∧
    auskunftPflicht heute true .ja = some .ja ∧ auskunftPflicht heute false .ja = some .nein ∧ auskunftPflicht heute true .offen = some .offen := by decide

/-- **Stichtage:** jede Funktion antwortet ab ihrer gelesenen Fassung. -/
theorem stichtage_unfallpflichten84d :
    (((allgemeinePflicht ⟨2015, 7, 9⟩ .ja true).isNone && (allgemeinePflicht ⟨2015, 7, 10⟩ .ja true).isSome) &&
    ((fehlendeAngaben ⟨2025, 12, 23⟩ true ⟨true, true, true, true, true, true, true⟩).isNone && (fehlendeAngaben ⟨2025, 12, 24⟩ true ⟨true, true, true, true, true, true, true⟩).isSome) &&
    ((aenderungsueberpruefung ⟨2015, 7, 9⟩ ⟨.ja, false, false⟩).isNone && (aktualisierungAufAufforderung ⟨2015, 7, 9⟩ true .ja .ja).isNone)) = true := by decide

/-- **Die Funktionen antworten schon im Jänner 2016, also seit der Fassung von 2015.** -/
theorem beginn_je_funktion_84d :
    ((aenderungsmitteilungNoetig ⟨2016, 1, 1⟩ .nein .nein .nein .nein).isSome &&
    (imVorausMitgeteilt ⟨2016, 1, 1⟩ .unterbrechung ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩).isSome &&
    (unfallpflichten ⟨2016, 1, 1⟩ true false).isSome &&
    (konzeptPflichtErfuellt ⟨2016, 1, 1⟩ true true true true).isSome &&
    (umsetzungZulaessig ⟨2016, 1, 1⟩ .obere true .ja .ja).isSome &&
    (berichtLuecken ⟨2016, 1, 1⟩ .obere ⟨true, true, true, true, true⟩).isSome &&
    (ueberpruefungFaellig ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ .konzept .nein false).isSome &&
    (aktualisierteTeileZuSenden ⟨2016, 1, 1⟩ true false).isSome &&
    (aenderungsueberpruefung ⟨2016, 1, 1⟩ ⟨.nein, false, false⟩).isSome &&
    (unterrichtungVorDurchfuehrung ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩).isSome &&
    (notfallplanOrdnungsgemaess ⟨2016, 1, 1⟩ .obere ⟨false, false, true⟩ true true false false).isSome &&
    (notfallplanUeberfaellig ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩).isSome &&
    (austauschNoetig ⟨2016, 1, 1⟩ true .ja).isSome &&
    (auskunftPflicht ⟨2016, 1, 1⟩ true .ja).isSome) = true := by decide +kernel

end AustrianLawLean.GewO.UnfallPflichten84d
