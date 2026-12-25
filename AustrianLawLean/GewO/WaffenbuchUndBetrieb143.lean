import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.GewO.Waffen139
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Waffenbücher, Kennzeichnung und Überwachung der Waffengewerbe (§§ 143 bis 148 GewO 1994)

Was Waffenhändler in ein Buch eintragen müssen, wie Waffen gekennzeichnet sein müssen, wer prüft und was angezeigt werden muss.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 143 (`NOR40032651`) und § 145 (`NOR40032653`) seit 1. August 2002, § 144 (`NOR40281313`) seit 30. Oktober 2026, davor `NOR40172628` seit 10. Juli 2015, § 146 (`NOR40138981`) und § 147 (`NOR40138982`) seit 1. September 2012, § 148 (`NOR40096341`) seit 27. Februar 2008. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 143 GewO 1994:**
  * § 143 Abs 1: „Der Bundesminister für Wirtschaft und Arbeit kann – unbeschadet der Bestimmungen der §§ 69 bis 72 – hinsichtlich der im § 139 Abs. 1 Z 1 angeführten Waffengewerbe im Einvernehmen mit dem Bundesminister für Inneres, hinsichtlich der im § 139 Abs. 1 Z 2 angeführten Waffengewerbe auch im Einvernehmen mit dem Bundesminister für Landesverteidigung, durch Verordnung die aus Gründen der nationalen Sicherheit und zur Aufrechterhaltung der öffentlichen Ruhe, Ordnung und Sicherheit erforderlichen Vorschriften erlassen.“
  * § 143 Abs 2 Satz 1: „Verordnungen gemäß Abs. 1 können zum Gegenstand haben:“
  * § 143 Abs 2 Z 1: „die Beschaffenheit der Betriebsmittel,“
  * § 143 Abs 2 Z 2: „die Art der Ausübung der Erzeugung, Bearbeitung und Instandsetzung von Waffen und Munition sowie des Handels mit diesen Gegenständen,“
  * § 143 Abs 2 Z 3: „die Tätigkeit der Überprüfung und Erprobung von Waffen und Munition im Rahmen der Gewerbeausübung,“
  * § 143 Abs 2 Z 4: „die Lagerung von Waffen und Munition, wobei auch die Anzeige der Lagerstätten bei der Bezirksverwaltungsbehörde sowie die Führung besonderer Lagerbücher vorgeschrieben werden kann, aus denen die vorrätig gehaltenen Waffen und die vorrätig gehaltene Munition ersichtlich sind,“
  * § 143 Abs 2 Z 5: „Vorschriften über die sichere Aufbewahrung von Waffen und Munition.“
  * § 143 Abs 3 Satz 1: „Die zur Erteilung der Gewerbeberechtigung zuständige Behörde kann erforderlichenfalls einem Gewerbetreibenden Maßnahmen im Sinne des Abs. 2 mit Bescheid auftragen, wenn diesbezüglich keine Regelung in einer Verordnung gemäß Abs. 1 erlassen worden ist.“
  * § 143 Abs 3 Satz 2: „Weiters kann die zur Erteilung der Gewerbeberechtigung zuständige Behörde auf Antrag von den Bestimmungen einer Verordnung gemäß Abs. 1 abweichende Maßnahmen im Sinne des Abs. 2 mit Bescheid zulassen, wenn hiedurch der gleiche Schutz erreicht wird.“
  * § 143 Abs 3 Satz 3: „Beziehen sich die Maßnahmen, die mit Bescheid aufgetragen oder zugelassen werden sollen, nur auf die Gewerbeausübung in einer weiteren Betriebsstätte, so ist zur Erlassung der Bescheide die zur Bewilligung der Gewerbeausübung in der weiteren Betriebsstätte zuständige Behörde berufen.“
* **§ 144 GewO 1994:**
  * § 144 Abs 1: „Gewerbetreibende, die zur Ausübung von Tätigkeiten gemäß § 139 Abs. 1 Z 1 lit. a bis c oder § 139 Abs. 1 Z 2 lit. a und b berechtigt sind, haben Waffenbücher zu führen.“
  * § 144 Abs 2 Satz 1: „Waffenbücher sind zu führen für“
  * § 144 Abs 2 Z 1: „Schusswaffen der Kategorie A (verbotene Schusswaffen und Schusswaffen, die Kriegsmaterial sind),“
  * § 144 Abs 2 Z 2: „Schusswaffen der Kategorie B,“
  * § 144 Abs 2 Z 3: „Schusswaffen der Kategorien C und D und“
  * § 144 Abs 2 Z 4: „Munition für Schusswaffen.“
  * § 144 Abs 3 Satz 1: „Waffenbücher sind entweder in Buchform oder automationsunterstützt zu führen.“
  * § 144 Abs 3 Satz 2: „In die Waffenbücher für Schusswaffen sind die Ein- und Ausgänge mit allen zur Identifikation der Waffe erforderlichen Angaben, insbesondere über das Modell, das Fabrikat, das Kaliber und die Erzeugungsnummer, das Datum, Name und Anschrift des Überlassers und des Erwerbers sowie dessen Erwerbsberechtigung einzutragen.“
  * § 144 Abs 3 Satz 3: „Bei Ein- und Ausfuhr ist ein Hinweis auf den entsprechenden Nachweis anzubringen.“
  * § 144 Abs 3 Satz 4: „In die Waffenbücher für Munition sind Datum, Anzahl, Kaliber und Name und Anschrift des Überlassers und des Erwerbers sowie dessen Erwerbsberechtigung einzutragen.“
  * § 144 Abs 4: „Die im Abs. 1 genannten Gewerbetreibenden sind verpflichtet, die Waffenbücher der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, der Landespolizeidirektion, auf Verlangen vorzulegen und im Falle der Endigung der Gewerbeberechtigung an diese abzuliefern.“
  * § 144 Abs 5 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit hat durch Verordnung im Einvernehmen mit dem Bundesminister für Inneres, hinsichtlich der Schusswaffen und Munition, die Kriegsmaterial sind, auch im Einvernehmen mit dem Bundesminister für Landesverteidigung, nähere Bestimmungen über die Führung der Waffenbücher zu erlassen.“
  * § 144 Abs 5 Satz 2: „Die Waffenbücher sind nach ihrer Art und Führung so zu gestalten, dass sie den Anforderungen der Beweissicherung und der waffenpolizeilichen Kontrolle entsprechen.“
* **§ 145 GewO 1994:**
  * § 145 Abs 1 Satz 1: „Nichtmilitärische Feuerwaffen und militärische Waffen, die gewerbsmäßig in den inländischen Verkehr gebracht werden, müssen mit der Bezeichnung des Erzeugers und einer fortlaufenden Erzeugungsnummer gekennzeichnet sein.“
  * § 145 Abs 1 Satz 2: „Im Ausland erzeugte nichtmilitärische Feuerwaffen und militärische Waffen dürfen nur dann gewerbsmäßig in den inländischen Verkehr gebracht werden, wenn sie überdies mit der Bezeichnung jenes Gewerbetreibenden versehen sind, der die Waffe zum erstenmal in den inländischen Verkehr bringt.“
  * § 145 Abs 2 Satz 1: „Eine nichtmilitärische Feuerwaffe, deren Bezeichnung gemäß Abs. 1 oder deren Erzeugungsnummer im Zuge der Instandsetzung durch einen befugten Gewerbetreibenden unkenntlich gemacht worden ist, darf in den inländischen Verkehr gebracht werden, wenn sie mit der Bezeichnung dieses Instandsetzers und einer fortlaufenden Nummer, die dieser Gewerbetreibende beizusetzen hat, gekennzeichnet ist.“
  * § 145 Abs 2 Satz 2: „Der Instandsetzer ist verpflichtet, die ursprüngliche Bezeichnung gemäß Abs. 1 und die ursprüngliche Erzeugungsnummer im Waffenbuch (§ 144) zu verzeichnen.“
* **§ 146 GewO 1994:**
  * § 146 Abs 1: „Soweit sicherheitspolizeiliche Belange berührt werden, ist im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion den Überprüfungen gemäß § 338 beizuziehen.“
  * § 146 Abs 2 Satz 1: „Gewerbetreibende, die Waffenbücher zu führen haben (§ 144 Abs. 1), sind verpflichtet, über die Auskunftspflicht des § 338 hinaus während der Geschäftsstunden auch den Sicherheitsbehörden“
  * § 146 Abs 2 Z 1: „Einsicht in die Waffenbücher und Unterlagen über die Ein- und Ausgänge zu gewähren,“
  * § 146 Abs 2 Z 2: „Kontrollen des Bestandes der bei ihnen gelagerten Waffen zu ermöglichen und“
  * § 146 Abs 2 Z 3: „die für eine Überprüfung erforderlichen Auskünfte zu erteilen.“
* **§ 147 GewO 1994:**
  * § 147 Abs 2: „Gewerbetreibende, die zur Ausübung eines Waffengewerbes (§ 139 Abs. 1) berechtigt sind, haben das Ruhen und jede Aufnahme der Gewerbeausübung in der Hauptbetriebsstätte und in den weiteren Betriebsstätten der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, auch der Landespolizeidirektion, hinsichtlich einer Gewerbeberechtigung für militärische Waffen und militärische Munition (§ 139 Abs. 1 Z 2) auch dem Bundesminister für Landesverteidigung binnen drei Wochen anzuzeigen.“
  * § 147 Abs 3: „Die Bezirksverwaltungsbehörde hat jede Erteilung einer Gewerbeberechtigung für die Ausübung eines Waffengewerbes, jede Bewilligung der Verlegung des Betriebes in einen anderen Standort, jede Anzeige über den Fortbetrieb, die Zurücklegung oder Entziehung einer Gewerbeberechtigung für ein Waffengewerbe im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, der Landespolizeidirektion, bei Gewerbeberechtigungen betreffend militärische Waffen und militärische Munition (§ 139 Abs. 1 Z 2) auch dem Bundesminister für Landesverteidigung zur Kenntnis zu bringen.“
* **§ 148 GewO 1994:**
  * § 148 Satz 1: „Zur Entscheidung über die Anmeldung eines Waffengewerbes gemäß § 139 Abs. 1 Z 2, über Ansuchen gemäß § 95 Abs. 2 und § 19 sowie über Anzeigen gemäß § 11 Abs. 5 und § 46 Abs. 2 betreffend ein solches Gewerbe ist der Bundesminister für Wirtschaft und Arbeit im Einvernehmen mit dem Bundesminister für Inneres zuständig.“
  * § 148 Satz 2: „Die auf eine derartige Entscheidung gerichteten Anbringen sind beim Bundesminister für Wirtschaft und Arbeit zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 143 bis 148 ist keine Rechtsprechung abgefragt.

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 144 Abs 2 Z 3 nennt Schusswaffen der Kategorien C und D. Das Waffengesetz kennt seit dem 14. Dezember 2019 keine Kategorie D mehr. Das Modell verlangt für beide ein Waffenbuch; die Fehlerseite beschreibt den Widerspruch.

## Befunde

* **Seit dem 30. Oktober 2026 ist Munition für jede Schusswaffe ins Waffenbuch einzutragen, davor nur für Faustfeuerwaffen (`munition_stichtag`).**
* **Ruhen und Wiederaufnahme eines Waffengewerbes sind binnen drei Wochen anzuzeigen (`anzeigen_147`).**
* **Aus dem Ausland eingeführte Waffen brauchen zusätzlich die Bezeichnung dessen, der sie erstmals in Österreich verkauft (`kennzeichnung_145`).**

## Annahmen

* Die Vorfassung des § 144 unterscheidet sich nur in Abs 2 Z 4 (Munition für Faustfeuerwaffen).

## Nicht modelliert

* @nicht-modelliert 10007517/p143/abs1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p143/abs2/satz1: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p143/abs2/z1: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p143/abs2/z2: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p143/abs2/z3: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p143/abs2/z4: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p143/abs2/z5: Inhalt möglicher Verordnungen.
* @nicht-modelliert 10007517/p144/abs5/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p144/abs5/satz2: Gestaltungsvorgabe für die Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143, 144, 145, 146, 147 und 148 GewO | `bescheid_143`, `waffenbuch_pflicht`, `munition_stichtag`, `eintrag_144`, `kennzeichnung_145`, `pruefung_146`

namespace AustrianLawLean.GewO.WaffenbuchUndBetrieb143

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)
open AustrianLawLean.GewO.Waffen139 (Waffenberechtigungen)

/-- Beginn der gelesenen Fassung der §§ 143 bis 145. -/
def fassung143 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung der §§ 146 und 147. -/
def fassung146 : Datum := ⟨2012, 9, 1⟩
/-- Beginn der gelesenen Fassung des § 148. -/
def fassung148 : Datum := ⟨2008, 2, 27⟩
/-- Seit diesem Tag gilt § 144 Abs 2 Z 4 in der Fassung ‚Munition für Schusswaffen‘. -/
def fassung144neu : Datum := ⟨2026, 10, 30⟩
/-- Beginn der Vorfassung des § 144. -/
def fassung144alt : Datum := ⟨2015, 7, 10⟩

/-! ## § 143: Bescheide im Einzelfall -/

/-- **§ 143 Abs 3:** Darf die für die Gewerbeberechtigung zuständige Behörde eine Maßnahme nach Abs 2 mit Bescheid treffen? Auftragen nur ohne Verordnungsregel; abweichend zulassen nur
    auf Antrag bei gleichem Schutz.
    * @key 10007517/p143/abs3/satz1
    * @key 10007517/p143/abs3/satz2 -/
def bescheidMassnahme (tag : Datum) (verordnungsregelVorhanden auftragen antrag : Bool) (gleicherSchutz : Wertung) : Option Wertung :=
  seit fassung143 tag (
    if auftragen then .ofBool (!verordnungsregelVorhanden)
    else Wertung.und (.ofBool (verordnungsregelVorhanden && antrag)) gleicherSchutz)

/-- Wer den Bescheid nach § 143 Abs 3 erlässt. -/
inductive Behoerde143 where
  /-- Die zur Erteilung der Gewerbeberechtigung zuständige Behörde. -/
  | gewerbeberechtigungsbehoerde
  /-- Die zur Bewilligung der Gewerbeausübung in der weiteren Betriebsstätte zuständige Behörde. -/
  | behoerdeDerWeiterenBetriebsstaette
  deriving DecidableEq, Repr

/-- **§ 143 Abs 3 Satz 3:** Bezieht sich die Maßnahme nur auf die Gewerbeausübung in einer weiteren Betriebsstätte, ist die für diese zuständige Behörde berufen; sonst bleibt
    es bei der Behörde der Gewerbeberechtigung (Satz 1 und 2).
    * @key 10007517/p143/abs3/satz3 -/
def zustaendig143 (tag : Datum) (betrifftWeitereBetriebsstaette betrifftAuchAndereStandorte : Bool) : Option Behoerde143 :=
  seit fassung143 tag (
    if betrifftWeitereBetriebsstaette && !betrifftAuchAndereStandorte then .behoerdeDerWeiterenBetriebsstaette else .gewerbeberechtigungsbehoerde)

/-! ## § 144: Waffenbücher -/

/-- **§ 144 Abs 1:** Waffenbücher führen die zu Z 1 lit a bis c oder Z 2 lit a und b Berechtigten.
    * @key 10007517/p144/abs1 -/
def waffenbuchPflicht (tag : Datum) (b : Waffenberechtigungen) : Option Bool :=
  seit fassung144alt tag (b.z1a || b.z1b || b.z1c || b.z2a || b.z2b)

/-- Was eingetragen werden soll. -/
inductive Waffenbuchsache where
  | schusswaffeA
  | schusswaffeB
  | schusswaffeC
  /-- Die Kategorie D gibt es im WaffG seit dem 14. Dezember 2019 nicht mehr (Fehlerseite). -/
  | schusswaffeD
  | munition (fuerFaustfeuerwaffen : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- **§ 144 Abs 2:** Ist ein Waffenbuch zu führen? Munition: seit 30. Oktober 2026 für jede Schusswaffe, davor nur für Faustfeuerwaffen.
    * @key 10007517/p144/abs2/satz1
    * @key 10007517/p144/abs2/z1
    * @key 10007517/p144/abs2/z2
    * @key 10007517/p144/abs2/z3
    * @key 10007517/p144/abs2/z4 -/
def waffenbuchFuer (tag : Datum) (s : Waffenbuchsache) : Option Bool :=
  seit fassung144alt tag (
    match s with
    | .schusswaffeA | .schusswaffeB | .schusswaffeC | .schusswaffeD => true
    | .munition faust => faust || Datum.le fassung144neu tag
    | .anderes => false)

/-- Die Angaben eines Eintrags. -/
structure Eintrag144 where
  datum : Bool
  modellFabrikatKaliberErzeugungsnummer : Bool
  ueberlasserUndErwerber : Bool
  erwerbsberechtigung : Bool
  anzahlUndKaliber : Bool
  einAusfuhrHinweis : Bool
  deriving DecidableEq, Repr

/-- **§ 144 Abs 3:** Ist das Waffenbuch formgerecht und der Eintrag vollständig? Buchform oder automationsunterstützt; für Schusswaffen die Identifizierungsangaben, für Munition Anzahl und
    Kaliber; bei Ein- oder Ausfuhr der Hinweis.
    * @key 10007517/p144/abs3/satz1
    * @key 10007517/p144/abs3/satz2
    * @key 10007517/p144/abs3/satz3
    * @key 10007517/p144/abs3/satz4 -/
def eintragVollstaendig (tag : Datum) (buchOderEdv fuerMunition einOderAusfuhr : Bool) (e : Eintrag144) : Option Bool :=
  seit fassung144alt tag (
    buchOderEdv && e.datum && e.ueberlasserUndErwerber && e.erwerbsberechtigung &&
    (if fuerMunition then e.anzahlUndKaliber else e.modellFabrikatKaliberErzeugungsnummer) &&
    (!einOderAusfuhr || e.einAusfuhrHinweis))

/-- Behörde der Waffenbücher. -/
inductive WaffenBehoerde where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- **§ 144 Abs 4:** Auf Verlangen vorzulegen und bei Endigung abzuliefern: an die BVB, im LPD-Gebiet an die Landespolizeidirektion.
    * @key 10007517/p144/abs4 -/
def buchVorlage (tag : Datum) (lpdGebiet verlangt endigung : Bool) : Option (Option WaffenBehoerde) :=
  seit fassung144alt tag (
    if verlangt || endigung then some (if lpdGebiet then .landespolizeidirektion else .bezirksverwaltungsbehoerde) else none)

/-! ## § 145: Kennzeichnung -/

/-- Die Waffe beim Inverkehrbringen. -/
structure Kennzeichen145 where
  nichtmilitaerischeFeuerwaffeOderMilitaerisch : Bool
  gewerbsmaessigInland : Bool
  erzeugerBezeichnung : Bool
  fortlaufendeErzeugungsnummer : Bool
  imAuslandErzeugt : Bool
  erstInverkehrbringerBezeichnung : Bool
  deriving DecidableEq, Repr

/-- **§ 145 Abs 1:** Darf die Waffe gewerbsmäßig in den inländischen Verkehr gebracht werden? Außerhalb des Anwendungsbereichs sagt die Stelle nichts.
    * @key 10007517/p145/abs1/satz1
    * @key 10007517/p145/abs1/satz2 -/
def inverkehrbringen (tag : Datum) (k : Kennzeichen145) : Option Erlaubnis :=
  seit fassung143 tag (
    if !k.nichtmilitaerischeFeuerwaffeOderMilitaerisch || !k.gewerbsmaessigInland then .nichtGeregelt
    else if k.erzeugerBezeichnung && k.fortlaufendeErzeugungsnummer && (!k.imAuslandErzeugt || k.erstInverkehrbringerBezeichnung) then .gestattet
    else .verboten)

/-- **§ 145 Abs 2:** Wurden Bezeichnung oder Nummer bei befugter Instandsetzung unkenntlich, darf die nichtmilitärische Feuerwaffe mit Zeichen und fortlaufender Nummer des Instandsetzers in
    den Verkehr; er vermerkt die ursprünglichen Angaben im Waffenbuch.
    * @key 10007517/p145/abs2/satz1
    * @key 10007517/p145/abs2/satz2 -/
def nachInstandsetzung (tag : Datum) (unkenntlichGemacht zeichenUndNummerDesInstandsetzers urspruenglicheAngabenImBuch : Bool) : Option (Erlaubnis × Bool) :=
  seit fassung143 tag (
    if !unkenntlichGemacht then (.nichtGeregelt, false)
    else (if zeichenUndNummerDesInstandsetzers then .gestattet else .verboten, !urspruenglicheAngabenImBuch))

/-! ## § 146: Überprüfung -/

/-- **§ 146 Abs 1:** Bei Überprüfungen nach § 338, die sicherheitspolizeiliche Belange berühren, ist im LPD-Gebiet die Landespolizeidirektion beizuziehen; anderswo sagt der Satz nichts.
    * @key 10007517/p146/abs1 -/
def lpdBeiziehen (tag : Datum) (sicherheitspolizeilicheBelange lpdGebiet : Bool) : Option Wertung :=
  seit fassung146 tag (if sicherheitspolizeilicheBelange && lpdGebiet then .ja else .offen)

/-- Die Pflichten des § 146 Abs 2 gegenüber den Sicherheitsbehörden. -/
inductive Pflicht146 where
  | einsichtWaffenbuecher
  | bestandskontrolle
  | auskuenfte
  deriving DecidableEq, Repr

/-- **§ 146 Abs 2:** Buchführungspflichtige haben den Sicherheitsbehörden während der Geschäftsstunden Einsicht, Bestandskontrolle und Auskünfte zu gewähren; `none` = Pflicht trifft ihn nicht.
    * @key 10007517/p146/abs2/satz1
    * @key 10007517/p146/abs2/z1
    * @key 10007517/p146/abs2/z2
    * @key 10007517/p146/abs2/z3 -/
def pflichtenGegenSicherheitsbehoerden (tag : Datum) (buchfuehrungspflichtig waehrendGeschaeftsstunden : Bool) : Option (List Pflicht146) :=
  seit fassung146 tag (
    if buchfuehrungspflichtig && waehrendGeschaeftsstunden then [.einsichtWaffenbuecher, .bestandskontrolle, .auskuenfte] else [])

/-! ## § 147 Abs 2 und 3, § 148 -/

/-- **§ 147 Abs 2:** Ruhen und jede Aufnahme in jeder Betriebsstätte sind binnen drei Wochen anzuzeigen (materiellrechtliche Frist; fällt der letzte Tag auf einen freien Tag, ist
    die Verschiebung offen).
    * @key 10007517/p147/abs2 -/
def anzeigeRuhenRechtzeitig (tag ereignis anzeige : Datum) : Option Wertung :=
  seit fassung146 tag (rechtzeitigMitOderOhneVerschiebung (ereignis.plusTage 21) anzeige)

/-- Wem die Anzeige zusteht. -/
structure Empfaenger147 where
  bezirksverwaltungsbehoerde : Bool
  landespolizeidirektion : Bool
  verteidigungsminister : Bool
  deriving DecidableEq, Repr

/-- **§ 147 Abs 2:** BVB; im LPD-Gebiet auch die Landespolizeidirektion; bei militärischen Waffen auch der Bundesminister für Landesverteidigung.
    * @key 10007517/p147/abs2 -/
def anzeigeEmpfaenger147 (tag : Datum) (lpdGebiet militaerisch : Bool) : Option Empfaenger147 :=
  seit fassung146 tag ⟨true, lpdGebiet, militaerisch⟩

/-- Die Ereignisse des § 147 Abs 3. -/
inductive Ereignis147 where
  | erteilung
  | verlegungBewilligt
  | anzeigeFortbetrieb
  | zuruecklegung
  | entziehung
  | anderes
  deriving DecidableEq, Repr

/-- **§ 147 Abs 3:** Die BVB unterrichtet die Landespolizeidirektion (im LPD-Gebiet), bei militärischen Waffen auch den Verteidigungsminister.
    * @key 10007517/p147/abs3 -/
def behoerdeUnterrichtet (tag : Datum) (e : Ereignis147) (lpdGebiet militaerisch : Bool) : Option Empfaenger147 :=
  seit fassung146 tag (
    if decide (e = .anderes) then ⟨false, false, false⟩ else ⟨false, lpdGebiet, militaerisch⟩)

/-- Was beim militärischen Waffengewerbe zu entscheiden ist. -/
inductive Sache148 where
  | anmeldung
  | ansuchen95oder19
  | anzeige11oder46
  | andere
  deriving DecidableEq, Repr

/-- **§ 148:** Bei militärischen Waffengewerben (§ 139 Abs 1 Z 2) entscheidet der Wirtschaftsminister im Einvernehmen mit dem Innenminister, und dort ist einzubringen; sonst sagt die
    Stelle nichts.
    * @key 10007517/p148/t1/satz1
    * @key 10007517/p148/t1/satz2 -/
def wirtschaftsministerZustaendig (tag : Datum) (militaerisch : Bool) (s : Sache148) : Option Wertung :=
  seit fassung148 tag (if militaerisch && decide (s ≠ .andere) then .ja else .offen)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem bescheid_143 :
    bescheidMassnahme tag0 false true false .nein = some .ja ∧ bescheidMassnahme tag0 true true false .ja = some .nein ∧
    bescheidMassnahme tag0 true false true .ja = some .ja ∧ bescheidMassnahme tag0 true false false .ja = some .nein ∧
    bescheidMassnahme tag0 false false true .ja = some .nein ∧ bescheidMassnahme tag0 true false true .offen = some .offen ∧
    zustaendig143 tag0 true false = some .behoerdeDerWeiterenBetriebsstaette ∧ zustaendig143 tag0 true true = some .gewerbeberechtigungsbehoerde ∧
    zustaendig143 tag0 false false = some .gewerbeberechtigungsbehoerde ∧ zustaendig143 tag0 false true = some .gewerbeberechtigungsbehoerde := by decide

theorem waffenbuch_pflicht :
    waffenbuchPflicht tag0 ⟨false, false, false, false, false⟩ = some false ∧ waffenbuchPflicht tag0 ⟨false, false, true, false, false⟩ = some true ∧
    waffenbuchPflicht tag0 ⟨false, false, false, false, true⟩ = some true ∧ waffenbuchPflicht tag0 ⟨true, false, false, false, false⟩ = some true ∧
    waffenbuchPflicht tag0 ⟨false, true, false, false, false⟩ = some true ∧ waffenbuchPflicht tag0 ⟨false, false, false, true, false⟩ = some true := by decide

/-- Gewehrmunition: erst seit 30. Oktober 2026 einzutragen. -/
theorem munition_stichtag :
    waffenbuchFuer ⟨2026, 10, 29⟩ (.munition false) = some false ∧ waffenbuchFuer ⟨2026, 10, 30⟩ (.munition false) = some true ∧
    waffenbuchFuer ⟨2026, 10, 29⟩ (.munition true) = some true ∧ waffenbuchFuer tag0 .schusswaffeD = some true ∧
    waffenbuchFuer tag0 .schusswaffeA = some true ∧ waffenbuchFuer tag0 .schusswaffeB = some true ∧ waffenbuchFuer tag0 .schusswaffeC = some true ∧
    waffenbuchFuer tag0 .anderes = some false ∧ waffenbuchFuer ⟨2015, 7, 9⟩ .schusswaffeA = none := by decide

def vollEintrag : Eintrag144 := ⟨true, true, true, true, true, true⟩

theorem eintrag_144 :
    eintragVollstaendig tag0 true false false vollEintrag = some true ∧ eintragVollstaendig tag0 false false false vollEintrag = some false ∧
    eintragVollstaendig tag0 true false false { vollEintrag with datum := false } = some false ∧
    eintragVollstaendig tag0 true false false { vollEintrag with ueberlasserUndErwerber := false } = some false ∧
    eintragVollstaendig tag0 true false false { vollEintrag with erwerbsberechtigung := false } = some false ∧
    eintragVollstaendig tag0 true false false { vollEintrag with anzahlUndKaliber := false } = some true ∧
    eintragVollstaendig tag0 true true false { vollEintrag with anzahlUndKaliber := false } = some false ∧
    eintragVollstaendig tag0 true true false { vollEintrag with modellFabrikatKaliberErzeugungsnummer := false } = some true ∧
    eintragVollstaendig tag0 true false false { vollEintrag with modellFabrikatKaliberErzeugungsnummer := false } = some false ∧
    eintragVollstaendig tag0 true false true { vollEintrag with einAusfuhrHinweis := false } = some false ∧
    buchVorlage tag0 true true false = some (some .landespolizeidirektion) ∧
    buchVorlage tag0 false false true = some (some .bezirksverwaltungsbehoerde) ∧ buchVorlage tag0 true false false = some none := by decide

def voll145 : Kennzeichen145 := ⟨true, true, true, true, false, false⟩

theorem kennzeichnung_145 :
    inverkehrbringen tag0 voll145 = some .gestattet ∧ inverkehrbringen tag0 { voll145 with erzeugerBezeichnung := false } = some .verboten ∧
    inverkehrbringen tag0 { voll145 with fortlaufendeErzeugungsnummer := false } = some .verboten ∧
    inverkehrbringen tag0 { voll145 with imAuslandErzeugt := true } = some .verboten ∧
    inverkehrbringen tag0 { voll145 with imAuslandErzeugt := true, erstInverkehrbringerBezeichnung := true } = some .gestattet ∧
    inverkehrbringen tag0 { voll145 with gewerbsmaessigInland := false } = some .nichtGeregelt ∧
    inverkehrbringen tag0 { voll145 with nichtmilitaerischeFeuerwaffeOderMilitaerisch := false } = some .nichtGeregelt ∧
    nachInstandsetzung tag0 true true false = some (.gestattet, true) ∧ nachInstandsetzung tag0 true false true = some (.verboten, false) ∧
    nachInstandsetzung tag0 false false false = some (.nichtGeregelt, false) := by decide

theorem pruefung_146 :
    lpdBeiziehen tag0 true true = some .ja ∧ lpdBeiziehen tag0 true false = some .offen ∧ lpdBeiziehen tag0 false true = some .offen ∧
    pflichtenGegenSicherheitsbehoerden tag0 true true = some [.einsichtWaffenbuecher, .bestandskontrolle, .auskuenfte] ∧
    pflichtenGegenSicherheitsbehoerden tag0 false true = some [] ∧ pflichtenGegenSicherheitsbehoerden tag0 true false = some [] := by decide

theorem anzeigen_147 :
    anzeigeRuhenRechtzeitig tag0 ⟨2027, 1, 7⟩ ⟨2027, 1, 28⟩ = some .ja ∧ anzeigeRuhenRechtzeitig tag0 ⟨2027, 1, 7⟩ ⟨2027, 1, 29⟩ = some .nein ∧
    anzeigeEmpfaenger147 tag0 true true = some ⟨true, true, true⟩ ∧ anzeigeEmpfaenger147 tag0 false false = some ⟨true, false, false⟩ ∧
    behoerdeUnterrichtet tag0 .erteilung true false = some ⟨false, true, false⟩ ∧ behoerdeUnterrichtet tag0 .entziehung true true = some ⟨false, true, true⟩ ∧
    behoerdeUnterrichtet tag0 .anderes true true = some ⟨false, false, false⟩ ∧
    wirtschaftsministerZustaendig tag0 true .anmeldung = some .ja ∧ wirtschaftsministerZustaendig tag0 true .andere = some .offen ∧
    wirtschaftsministerZustaendig tag0 false .anmeldung = some .offen := by decide +kernel

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_betrieb :
    (bescheidMassnahme ⟨2002, 7, 31⟩ false true false .nein).isNone = true ∧ (bescheidMassnahme ⟨2002, 8, 1⟩ false true false .nein).isSome = true ∧
    (zustaendig143 ⟨2002, 7, 31⟩ true false).isNone = true ∧ (zustaendig143 ⟨2002, 8, 1⟩ true false).isSome = true ∧
    (waffenbuchFuer ⟨2015, 7, 9⟩ .schusswaffeA).isNone = true ∧ (waffenbuchFuer ⟨2015, 7, 10⟩ .schusswaffeA).isSome = true ∧
    (inverkehrbringen ⟨2002, 7, 31⟩ voll145).isNone = true ∧ (inverkehrbringen ⟨2002, 8, 1⟩ voll145).isSome = true ∧
    (nachInstandsetzung ⟨2002, 7, 31⟩ true true true).isNone = true ∧ (nachInstandsetzung ⟨2002, 8, 1⟩ true true true).isSome = true ∧
    (lpdBeiziehen ⟨2012, 8, 31⟩ true true).isNone = true ∧ (lpdBeiziehen ⟨2012, 9, 1⟩ true true).isSome = true ∧
    (pflichtenGegenSicherheitsbehoerden ⟨2012, 8, 31⟩ true true).isNone = true ∧ (pflichtenGegenSicherheitsbehoerden ⟨2012, 9, 1⟩ true true).isSome = true ∧
    (anzeigeRuhenRechtzeitig ⟨2012, 8, 31⟩ ⟨2027, 1, 7⟩ ⟨2027, 1, 28⟩).isNone = true ∧ (anzeigeRuhenRechtzeitig ⟨2012, 9, 1⟩ ⟨2027, 1, 7⟩ ⟨2027, 1, 28⟩).isSome = true ∧
    (anzeigeEmpfaenger147 ⟨2012, 8, 31⟩ true true).isNone = true ∧ (anzeigeEmpfaenger147 ⟨2012, 9, 1⟩ true true).isSome = true ∧
    (behoerdeUnterrichtet ⟨2012, 8, 31⟩ .erteilung true true).isNone = true ∧ (behoerdeUnterrichtet ⟨2012, 9, 1⟩ .erteilung true true).isSome = true ∧
    (wirtschaftsministerZustaendig ⟨2008, 2, 26⟩ true .anmeldung).isNone = true ∧ (wirtschaftsministerZustaendig ⟨2008, 2, 27⟩ true .anmeldung).isSome = true := by decide +kernel

/-- Bei Ein- oder Ausfuhr genügt der Eintrag mit Hinweis. -/
theorem einfuhr_mit_hinweis :
    eintragVollstaendig tag0 true false true vollEintrag = some true := by decide +kernel

end AustrianLawLean.GewO.WaffenbuchUndBetrieb143
