import AustrianLawLean.NRWO.Wahlhandlung
import AustrianLawLean.NRWO.Wahlvorschlag
import AustrianLawLean.EuWO.Wahlvorschlag
import AustrianLawLean.Grundlagen.Fristende

/-!
# Nationalratswahl: Ausschreibung, Wählerverzeichnis, Wahlkarten, Wahlvorschläge, Wahllokal, Stimmzettel
(§§ 1, 23, 34, 40, 44, 45, 51, 54 bis 56, 59, 64, 69, 74 bis 77 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 1 (`NOR40166613`), § 23
(`NOR40250822`), § 34 (`NOR40250830`), § 40 (`NOR40250835`), § 44 (`NOR12013941`), § 45 (`NOR40088039`), § 51
(`NOR12013948`), § 54 (`NOR40250840`), § 55 (`NOR12013952`), § 56 (`NOR40250841`), § 59 (`NOR40088045`), § 64
(`NOR40250846`), § 69 (`NOR40250850`), § 74 (`NOR40250856`), § 75 (`NOR40250857`), § 76 (`NOR40152581`), § 77
(`NOR40088057`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 1 Abs 2: „Der Stichtag darf nicht vor dem Tag der Ausschreibung der Wahl und muss am zweiundachtzigsten Tag vor dem
Wahltag liegen.“

§ 40 Abs 1: „Bis zum neunundzwanzigsten Tag nach dem Wahltag haben die Gemeinden gegenüber jedem im Wählerverzeichnis
eingetragenen Wahlberechtigten auf mündliche oder schriftliche Anfrage Auskunft zu erteilen, ob für ihn eine Wahlkarte
ausgestellt worden ist.“

§ 44 Abs 1: „Gelingt ein Einvernehmen nicht, so hat die Landeswahlbehörde Parteibezeichnungen, die schon auf
veröffentlichten Wahlvorschlägen bei einer Nationalratswahl innerhalb der letzten zehn Jahre enthalten waren, zu
belassen, die übrigen Landeswahlvorschläge aber nach dem an erster Stelle vorgeschlagenen Bewerber zu benennen.“

§ 45 Abs 2: „Stimmt dieser nicht zu, so muss die Erklärung von mehr als der Hälfte der auf dem Landeswahlvorschlag
genannten Bewerber unterschrieben sein.“

§ 75 Abs 3: „zuzüglich einer Reserve von 15% zu übermitteln.“

## Rechtsprechung

* **VfGH WI4/2017** (ECLI:AT:VFGH:2018:WI4.2017, 6. 3. 2018; Nationalratswahl 2017, zu §§ 43 und 44 Abs 1 NRWO):
  »Bei der Beurteilung der Unterscheidbarkeit ist auf den Eindruck der gesamten Parteibezeichnung abzustellen, sohin einschließlich einer allfälligen Kurzbezeichnung.«
  Die Abkürzungen und Sonderzeichen in den Bezeichnungen zweier Parteien begründeten dort keine schwere
  Unterscheidbarkeit.

Abfrage im VfGH zu ‚NRWO §44‘ (2 Treffer, B149/66 zur NRWO 1962) und ‚NRWO §58‘ (0 Treffer), 28. 12. 2026; zu den übrigen
Paragraphen dieses Moduls nicht abgefragt.

## Annahmen

Die Verbotszone und die Wahlsprengel rechnet `NRWO.Wahlhandlung`. Fristen laufen nach § 123 ohne Hemmung. Der
Bedarf an Stimmzetteln ist die Zahl der Wahlberechtigten samt Reserve; wie die Reserve gerundet wird, sagt der Text
nicht (beide Werte).

## Nicht modelliert

* @nicht-modelliert 10001199/p1/abs2/satz1: Zuständigkeit zur Ausschreibung durch Verordnung.
* @nicht-modelliert 10001199/p1/abs2/satz3: Inhalt der Verordnung (Stichtag).
* @nicht-modelliert 10001199/p1/abs2/satz5: Die vom Stichtag abhängigen Fristen und Voraussetzungen stehen in den
  Modulen zu §§ 13, 14, 16, 25, 21 und 41.
* @nicht-modelliert 10001199/p1/abs3: Bekanntmachung durch Anschlag.
* @nicht-modelliert 10001199/p23/abs1/satz2: Erstellung aus den Wählerevidenzen (Datenverarbeitung).
* @nicht-modelliert 10001199/p23/abs1/satz3: Datenweitergabe an lokale Anwendungen.
* @nicht-modelliert 10001199/p23/abs2: Zuständigkeit der Gemeinden.
* @nicht-modelliert 10001199/p23/abs3: Form nach dem Muster der Anlage 2.
* @nicht-modelliert 10001199/p23/abs5/satz2: Pflicht zur Information.
* @nicht-modelliert 10001199/p40/abs1/satz1: Vermerk der Wahlkarte in der Datenverarbeitung.
* @nicht-modelliert 10001199/p40/abs3/satz1: Veröffentlichung der Zahlen.
* @nicht-modelliert 10001199/p40/abs3/satz2: Getrennter Ausweis der Auslandswahlkarten.
* @nicht-modelliert 10001199/p40/abs3/satz3: Löschung, sobald das Ergebnis unanfechtbar feststeht.
* @nicht-modelliert 10001199/p40/abs4: Verweis auf §§ 60, 68, 70 und 82.
* @nicht-modelliert 10001199/p40/abs5/satz2: Bereitstellung einer Wahlzelle: Pflicht der Gemeinde.
* @nicht-modelliert 10001199/p40/abs5/satz3: Barrierefreie Erreichbarkeit dieses Ortes.
* @nicht-modelliert 10001199/p40/abs5/satz4: Erfassung der Wahlkarte durch den Wahlleiter.
* @nicht-modelliert 10001199/p40/abs5/satz5: Ebenso bei Post: Erfassung.
* @nicht-modelliert 10001199/p40/abs5/satz6: Verwahrung unter Verschluss.
* @nicht-modelliert 10001199/p40/abs6/satz2: Verwahrung in versiegelten Umschlägen.
* @nicht-modelliert 10001199/p40/abs6/satz3: Niederschrift.
* @nicht-modelliert 10001199/p40/abs7/satz1: Statusabfrage „soweit technisch möglich“; die Identifizierung steht in
  `identifiziert`.
* @nicht-modelliert 10001199/p34/abs1: Abschließen des Verzeichnisses nach Ende des Verfahrens: Pflicht ohne weitere
  Voraussetzung.
* @nicht-modelliert 10001199/p34/abs2/satz2: Aktualisierter Ausdruck: Ablauf ohne Rechtsfolge.
* @nicht-modelliert 10001199/p54/t1/satz1: Eignung des Lokals: Wertung ohne weitere Regel.
* @nicht-modelliert 10001199/p75/abs2/satz9: Schraffierung des Vorzugsstimmenfelds: Gestaltung, sie folgt allein daraus, ob
  die Bundeswahlbehörde einen Bundeswahlvorschlag veröffentlicht hat.
* @nicht-modelliert 10001199/p54/t1/satz3: Warteraum „womöglich“.
* @nicht-modelliert 10001199/p54/t1/satz4: Aushang der Wahlvorschläge nach § 49 Abs 6 und § 106 Abs 7 (Verweise).
* @nicht-modelliert 10001199/p55/t1/satz1: Ein Wahllokal je Sprengel „in der Regel“.
* @nicht-modelliert 10001199/p56/abs2: §§ 72 und 73 bleiben unberührt.
* @nicht-modelliert 10001199/p64/abs3: Kosten der Kuverts.
* @nicht-modelliert 10001199/p69: Vermerk im Abstimmungs- und Wählerverzeichnis: Ablauf ohne Rechtsfolge.
* @nicht-modelliert 10001199/p74: Besondere Sprengel für Untergebrachte („kann“) und sinngemäße Anwendung des § 72.
* @nicht-modelliert 10001199/p75/abs1/satz1: Gestaltung des Stimmzettels (Formular).
* @nicht-modelliert 10001199/p75/abs1/satz2: Angaben nach dem Muster der Anlage 6.
* @nicht-modelliert 10001199/p75/abs1/satz3: Schablonen.
* @nicht-modelliert 10001199/p75/abs2/satz1: Größe nach Zahl der Listen und Bewerber.
* @nicht-modelliert 10001199/p75/abs2/satz3: Abschneiden der Ecke (Gestaltung).
* @nicht-modelliert 10001199/p75/abs2/satz4: Schriftgrößen.
* @nicht-modelliert 10001199/p75/abs2/satz5: Schriftgrößen bei langen Bezeichnungen.
* @nicht-modelliert 10001199/p75/abs2/satz6: Druck des Wortes ‚Liste‘.
* @nicht-modelliert 10001199/p75/abs2/satz7: Farbe des Aufdrucks.
* @nicht-modelliert 10001199/p75/abs2/satz8: Linienstärke.
* @nicht-modelliert 10001199/p75/abs3/satz3: Empfangsbestätigung.
* @nicht-modelliert 10001199/p75/abs4: Kostentragung.
* @nicht-modelliert 10001199/p76/abs1/satz1: Rubriken des leeren Stimmzettels (Muster Anlage 7).
* @nicht-modelliert 10001199/p76/abs2: Ausmaß „ungefähr“ DIN A5.
* @nicht-modelliert 10001199/p76/abs3: Verteilung an Wahlbehörden und Vertretungsbehörden.
* @nicht-modelliert 10001199/p55/t1/satz2: Lokal außerhalb des Sprengels, wenn ohne besondere Schwierigkeiten
  erreichbar (Wertung ohne weitere Regel).
* @nicht-modelliert 10001199/p56/abs1/satz3: Dienstleistende mit Wahlkarte dürfen dort wählen; gerechnet in
  `NRWO.Wahlhandlung`.
* @nicht-modelliert 10001199/p76/abs1/satz2: Herstellung nur auf Anordnung der Bundeswahlbehörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 23, 34, 40, 44, 45, 51, 54 bis 56, 59, 64, 74 bis 77 NRWO 1992, VfGH WI4/2017 | `nrwo_stichtag_2024`, `ersetzung_grenze`, `nrwo_wahlkarten_auskunft`

namespace AustrianLawLean.NRWO.Vorbereitung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EuWO.Wahlvorschlag (imFristende imFristende_eq)

/-! ## Ausschreibung und Stichtag (§ 1) -/

/-- § 1 Abs 2 Satz 2: Der Wahltag muss ein Sonntag oder gesetzlicher Feiertag sein (`feiertag` ist Eingabe).
    @key 10001199/p1/abs2/satz2 -/
def wahltagZulaessig (tag : Nat) (feiertag : Bool) : Bool := AVG.Fristen.wtNr tag == 6 || feiertag

/-- § 1 Abs 2 Satz 4: Der Stichtag liegt nicht vor der Ausschreibung und am 82. Tag vor dem Wahltag.
    @key 10001199/p1/abs2/satz4 -/
def stichtagZulaessig (ausschreibung stichtag wahltag : Nat) : Bool :=
  ausschreibung ≤ stichtag && stichtag + 82 == wahltag

/-- Nationalratswahl 2024: Wahltag 29. September (Sonntag), Stichtag 9. Juli. -/
theorem nrwo_stichtag_2024 :
    wahltagZulaessig (AVG.Fristen.tagNr 2024 9 29) false = true ∧
    wahltagZulaessig (AVG.Fristen.tagNr 2024 9 30) false = false ∧
    stichtagZulaessig (AVG.Fristen.tagNr 2024 7 9) (AVG.Fristen.tagNr 2024 7 9) (AVG.Fristen.tagNr 2024 9 29) = true ∧
    stichtagZulaessig (AVG.Fristen.tagNr 2024 7 10) (AVG.Fristen.tagNr 2024 7 9) (AVG.Fristen.tagNr 2024 9 29) = false ∧
    stichtagZulaessig 0 (AVG.Fristen.tagNr 2024 7 10) (AVG.Fristen.tagNr 2024 9 29) = false := by decide

/-! ## Wählerverzeichnis (§§ 23, 34) -/

/-- § 23 Abs 1 Satz 1 und Abs 4: Die Wahlberechtigten sind einzutragen; in Gemeinden mit Sprengeln nach Sprengeln
    (und allenfalls Ortschaften, Straßen, Hausnummern), sonst nach dem Alphabet.
    @key 10001199/p23/abs1/satz1
    @key 10001199/p23/abs4 -/
def ordnung (inSprengelEingeteilt : Bool) : String :=
  if inSprengelEingeteilt then "nach Sprengeln, Ortschaften, Straßen und Hausnummern" else "nach dem Namensalphabet"

/-- Die Datenschutzrechte, um die es in § 23 Abs 5 geht. -/
inductive Recht where
  | widerspruch | einschraenkung | auskunft
  deriving DecidableEq, Repr

/-- § 23 Abs 5 Satz 1: Kein Widerspruchsrecht (Art 21 DSGVO) und kein Recht auf Einschränkung (Art 18). Über andere
    Rechte sagt der Satz nichts (`none`).
    @key 10001199/p23/abs5/satz1 -/
def datenschutzrecht : Recht → Option Bool
  | .widerspruch => some false
  | .einschraenkung => some false
  | .auskunft => none

/-- § 34 Abs 2 Satz 1, 3 und 4: Das Verzeichnis liegt der Wahl zugrunde; im letzten Ausdruck steht in ‚Anmerkung‘
    bei Wahlkartenwählern das Wort ‚Wahlkarte‘, die Zeile hervorgehoben.
    @key 10001199/p34/abs2/satz1
    @key 10001199/p34/abs2/satz3
    @key 10001199/p34/abs2/satz4 -/
def anmerkung (wahlkarteAusgestellt : Bool) : Option (String × Bool) :=
  if wahlkarteAusgestellt then some ("Wahlkarte", true) else none

/-! ## Wahlkarten (§ 40) -/

/-- § 40 Abs 1 Satz 2 und 3: Auskunft bis zum 29. Tag nach dem Wahltag an im Wählerverzeichnis Eingetragene auf
    Anfrage, die ihre Identität glaubhaft machen. Für später oder nicht Eingetragene gibt der Satz keinen Anspruch
    (`none`).
    @key 10001199/p40/abs1/satz2
    @key 10001199/p40/abs1/satz3 -/
def wahlkartenAuskunft (wahltag tag : Nat) (eingetragen identitaetGlaubhaft : Bool) : Option Bool :=
  if eingetragen && imFristende wahltag 29 tag then some identitaetGlaubhaft else none

theorem nrwo_wahlkarten_auskunft (w : Nat) :
    wahlkartenAuskunft w (w + 29) true true = some true ∧ wahlkartenAuskunft w (w + 30) true true = none ∧
    wahlkartenAuskunft w w true false = some false ∧ wahlkartenAuskunft w w false true = none := by
  simp [wahlkartenAuskunft, imFristende_eq]

/-- § 40 Abs 2: Wird eine Wahlkarte nach § 38 Abs 2 an jemanden außerhalb des Eintragungsortes ausgestellt, ist die
    Aufenthaltsgemeinde zu verständigen.
    @key 10001199/p40/abs2 -/
def aufenthaltsgemeindeVerstaendigen (besuchDurchBesondereBehoerde ausserhalbEintragungsort : Bool) : Bool :=
  besuchDurchBesondereBehoerde && ausserhalbEintragungsort

/-- § 40 Abs 5 Satz 1: Eine persönlich ausgefolgte Wahlkarte kann sofort in der Behörde zur Briefwahl verwendet
    werden. Für andere Wege sagt der Satz nichts.
    @key 10001199/p40/abs5/satz1 -/
def sofortStimmen (persoenlichAusgefolgt : Bool) : Option Bool := if persoenlichAusgefolgt then some true else none

/-- § 40 Abs 6 Satz 1: Die Gemeindewahlbehörde stellt am zweiten Tag vor dem Wahltag nach 17.00 Uhr die Zahl der
    Briefwahlkarten fest und sortiert vor. ‚Nach 17.00 Uhr‘ ist erst nach 17.00 Uhr erfüllt; an anderen Tagen sagt der
    Satz nichts.
    @key 10001199/p40/abs6/satz1 -/
def vorsortierungZulaessig (wahltag tag minute : Nat) : Option Bool :=
  if tag + 2 != wahltag then none
  else some (decide (17 * 60 < minute))

theorem vorsortierung_grenzen (t : Nat) :
    vorsortierungZulaessig (t + 2) t (17 * 60 - 1) = some false ∧ vorsortierungZulaessig (t + 2) t (17 * 60) = some false ∧
    vorsortierungZulaessig (t + 2) t (17 * 60 + 1) = some true ∧
    vorsortierungZulaessig (t + 2) (t + 1) (18 * 60) = none := by
  simp [vorsortierungZulaessig]

/-- § 40 Abs 7 Satz 2: Zur Statusabfrage elektronisch mit qualifizierter Signatur, sonst bei der ausstellenden
    Gemeinde mit amtlichem Lichtbildausweis.
    @key 10001199/p40/abs7/satz2 -/
def identifiziert (elektronisch qualifizierteSignatur lichtbildausweis : Bool) : Bool :=
  if elektronisch then qualifizierteSignatur else lichtbildausweis

/-! ## Parteibezeichnungen, Vertreter, Kostenbeitrag (§§ 44, 45, 51) -/

/-- Wie ein Landeswahlvorschlag am Ende heißt. -/
inductive Bezeichnung where
  | behalten | nachErstemBewerber | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und 2: Wenn Bezeichnungen gleich oder schwer unterscheidbar sind (`verwechselbar`, nach dem Eindruck der
    ganzen Bezeichnung samt Kurzform), und das Gespräch nicht zum Einvernehmen führt: behält, wer in den letzten zehn
    Jahren auf veröffentlichten Vorschlägen stand, die übrigen heißen nach dem ersten Bewerber. Ohne ausdrückliche
    Bezeichnung immer nach dem ersten Bewerber.
    @key 10001199/p44/abs1/satz1
    @key 10001199/p44/abs1/satz2
    @key 10001199/p44/abs2 -/
def benennung (hatBezeichnung : Bool) (verwechselbar : Wertung) (einvernehmen schonVeroeffentlichtIn10Jahren : Bool) :
    Bezeichnung :=
  if !hatBezeichnung then .nachErstemBewerber
  else if einvernehmen || schonVeroeffentlichtIn10Jahren then .behalten
  else match verwechselbar with
    | .ja => .nachErstemBewerber
    | .nein => .behalten
    | .offen => .offen

theorem benennung_faelle :
    benennung false .nein false true = .nachErstemBewerber ∧ benennung true .ja false false = .nachErstemBewerber ∧
    benennung true .ja false true = .behalten ∧ benennung true .ja true false = .behalten ∧
    benennung true .nein false false = .behalten ∧ benennung true .offen false false = .offen := by decide

/-- § 44 Abs 1 Satz 3: Für Kurzbezeichnungen gilt dasselbe, nur wird die der übrigen gestrichen.
    @key 10001199/p44/abs1/satz3 -/
def kurzbezeichnungStreichen (verwechselbar einvernehmen schonVeroeffentlichtIn10Jahren : Bool) : Bool :=
  verwechselbar && !einvernehmen && !schonVeroeffentlichtIn10Jahren

/-- § 44 Abs 3: Gleicht der Name des Listenführers einer Namensliste dem eines anderen, ist ein anderer zu benennen;
    geschieht das nicht, gilt der Vorschlag als nicht eingebracht.
    @key 10001199/p44/abs3/satz1
    @key 10001199/p44/abs3/satz2 -/
def namenslisteEingebracht (listenfuehrerVerwechselbar andererNamhaftGemacht : Bool) : Bool :=
  !listenfuehrerVerwechselbar || andererNamhaftGemacht

/-- § 44 Abs 4: Bei neu auftretenden Parteien hat die früher eingebrachte Bezeichnung Vorrang (Zeitpunkte als
    Tageszahl); gleichzeitig eingebracht regelt der Satz nicht.
    @key 10001199/p44/abs4 -/
def vorrangErsterer (eingelangtA eingelangtB : Nat) : Option Bool :=
  if eingelangtA = eingelangtB then none else some (decide (eingelangtA < eingelangtB))

/-- § 45 Abs 1: Ohne genannten Vertreter gilt der Erstgereihte als zustellungsbevollmächtigter Vertreter.
    @key 10001199/p45/abs1 -/
def vertreter (genannt : Option String) (ersterBewerber : String) : String := genannt.getD ersterBewerber

/-- § 45 Abs 2: Ersetzung jederzeit; die Erklärung an die Landeswahlbehörde braucht nur die Unterschrift des letzten
    Vertreters, sonst die von mehr als der Hälfte der Bewerber.
    @key 10001199/p45/abs2/satz1
    @key 10001199/p45/abs2/satz2
    @key 10001199/p45/abs2/satz3 -/
def ersetzungWirksam (letzterUnterschrieben : Bool) (unterschriften bewerber : Nat) : Bool :=
  letzterUnterschrieben || decide (bewerber < 2 * unterschriften)

theorem ersetzung_grenze :
    ersetzungWirksam true 0 10 = true ∧ ersetzungWirksam false 5 10 = false ∧ ersetzungWirksam false 6 10 = true ∧
    ersetzungWirksam false 5 9 = true ∧ vertreter none "A" = "A" ∧ vertreter (some "B") "A" = "B" := by decide

/-- § 51: Wird der Landeswahlvorschlag nicht veröffentlicht, ist der Kostenbeitrag (§ 43 Abs 4, in Cent) zurückzuzahlen.
    @key 10001199/p51 -/
def rueckerstattung (veroeffentlicht : Bool) : Option Nat :=
  if veroeffentlicht then none else some NRWO.Wahlvorschlag.kostenbeitragCent

theorem kostenbeitrag_zurueck : rueckerstattung false = some 43500 ∧ rueckerstattung true = none := by decide

/-! ## Wahllokal und Wahlzeit (§§ 54 bis 56, 59) -/

/-- § 54 Satz 2: Die Gemeinde hat die Einrichtungsstücke beizustellen: Tisch für die Behörde, in dessen Nähe einen für
    die Wahlzeugen, Urne, Wahlzellen und einen Tisch für die Wahlbeobachter. Ist eines davon nicht da, ist die Pflicht
    nicht erfüllt. Die Eignung des Lokals (Satz 1) ist eine eigene Frage.
    @key 10001199/p54/t1/satz2 -/
def einrichtungBeigestellt (tischBehoerde tischZeugen urne wahlzellen tischBeobachter : Bool) : Bool :=
  tischBehoerde && tischZeugen && urne && wahlzellen && tischBeobachter

/-- § 55 Satz 3: Ein gemeinsames Lokal für mehrere Sprengel, wenn Raum für die Behörden und die gleichzeitigen
    Wahlhandlungen und Warteräume da sind.
    @key 10001199/p55/t1/satz3 -/
def gemeinsamesLokalZulaessig (ausreichenderRaum warteraeume : Bool) : Bool := ausreichenderRaum && warteraeume

/-- § 56 Abs 1 Satz 1 und 2: Jedes Lokal ist auch für Wahlkartenwähler zu bestimmen; abgewichen werden darf, wenn im
    Gebäude mehr als ein Wahllokal ist und eines davon, barrierefrei erreichbar, für Wahlkartenwähler bestimmt ist.
    @key 10001199/p56/abs1/satz1
    @key 10001199/p56/abs1/satz2 -/
def abweichenZulaessig (lokaleImGebaeude : Nat) (barrierefreiesKartenlokal : Bool) : Bool :=
  decide (1 < lokaleImGebaeude) && barrierefreiesKartenlokal

theorem abweichen_grenze :
    abweichenZulaessig 1 true = false ∧ abweichenZulaessig 2 true = true ∧ abweichenZulaessig 2 false = false := by
  decide

/-- § 59: Beginn und Dauer der Wahlzeit sind so festzusetzen, dass alle ihr Wahlrecht ausüben können (Wertung) und
    § 52 Abs 2 eingehalten ist; die Uhrzeitgrenze von 17 Uhr rechnet `NRWO.Wahlhandlung`.
    @key 10001199/p59 -/
def wahlzeitZulaessig (sichertAllen : Wertung) (paragraf52Eingehalten : Option Bool) : Wertung :=
  match paragraf52Eingehalten with
  | some true => sichertAllen
  | some false => .nein
  | none => sichertAllen.und .offen

theorem wahlzeit_faelle :
    wahlzeitZulaessig .ja (some true) = .ja ∧ wahlzeitZulaessig .ja (some false) = .nein ∧
    wahlzeitZulaessig .ja none = .offen ∧ wahlzeitZulaessig .nein none = .nein := by decide

/-! ## Kuverts und Stimmzettel (§§ 64, 75 bis 77) -/

/-- Farbe des Wahlkuverts. -/
inductive Kuvert where
  | blau | beige
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Blaue Kuverts mit dem Aufdruck, sie nicht zuzukleben; für Wahlkartenwähler vor Wahlbehörden
    verschließbare beige, außer bei Stimmabgaben nach § 70 Abs 2.
    @key 10001199/p64/abs1/satz1
    @key 10001199/p64/abs1/satz2 -/
def kuvert (wahlkartenwaehlerVorBehoerde fallAbs2von70 : Bool) : Kuvert :=
  if wahlkartenwaehlerVorBehoerde && !fallAbs2von70 then .beige else .blau

theorem nrwo_wahlkuvert_faelle : kuvert true false = .beige ∧ kuvert true true = .blau ∧ kuvert false false = .blau := by
  decide

/-- § 64 Abs 2: Verwaltungsübertretung, wer Worte, Bemerkungen oder Zeichen auf Wahlkuverts anbringt, wenn darin keine
    strenger zu bestrafende Handlung liegt (Strafrahmen 218 € und zwei Wochen, `NRWO.Wahlhandlung`).
    @key 10001199/p64/abs2/satz1
    @key 10001199/p64/abs2/satz2 -/
def kuvertUebertretung (beschriftet strengerStrafbar : Bool) : Bool := beschriftet && !strengerStrafbar

/-- § 75 Abs 1 Satz 4: Herstellung der Stimmzettel und Schablonen erst auf Anordnung der Landeswahlbehörde und nach der
    Mitteilung der Bundeswahlbehörde (§ 106 Abs 6).
    @key 10001199/p75/abs1/satz4 -/
def stimmzettelHerstellbar (anordnungLandeswahlbehoerde mitteilungBundeswahlbehoerde : Bool) : Bool :=
  anordnungLandeswahlbehoerde && mitteilungBundeswahlbehoerde

/-- § 75 Abs 2 Satz 2: Mindestens DIN A3 (297 × 420 mm), in beliebiger Ausrichtung.
    @key 10001199/p75/abs2/satz2 -/
def mindestensA3 (breiteMm hoeheMm : Nat) : Bool :=
  (decide (297 ≤ breiteMm) && decide (420 ≤ hoeheMm)) || (decide (420 ≤ breiteMm) && decide (297 ≤ hoeheMm))

theorem format_grenze :
    mindestensA3 297 420 = true ∧ mindestensA3 420 297 = true ∧ mindestensA3 296 420 = false ∧
    mindestensA3 297 419 = false := by decide

/-- § 75 Abs 3 Satz 1: Die Behörden bekommen Stimmzettel nach der endgültigen Zahl `n` der Wahlberechtigten, zuzüglich
    15 % Reserve. Wie die Reserve gerundet wird, sagt der Text nicht: abgerundet und aufgerundet.
    @key 10001199/p75/abs3/satz1 -/
def stimmzettelBedarf (n : Nat) : Nat × Nat := (n + n * 15 / 100, n + (n * 15 + 99) / 100)

/-- § 75 Abs 3 Satz 2: Eine weitere Reserve von 5 % ist den Bezirksverwaltungsbehörden zur Verfügung zu stellen
    (abgerundet, aufgerundet).
    @key 10001199/p75/abs3/satz2 -/
def weitereReserve (n : Nat) : Nat × Nat := (n * 5 / 100, (n * 5 + 99) / 100)

theorem reserve_faelle :
    stimmzettelBedarf 1000 = (1150, 1150) ∧ stimmzettelBedarf 1001 = (1151, 1152) ∧
    weitereReserve 1000 = (50, 50) ∧ weitereReserve 1001 = (50, 51) ∧
    weitereReserve 10000 = (500, 500) := by decide

/-- § 77 Abs 1: Verwendbar ist nur der amtliche Stimmzettel, den der Wahlleiter mit dem Kuvert übergeben hat.
    @key 10001199/p77/abs1 -/
def stimmzettelVerwendbar (amtlich mitKuvertVomWahlleiter : Bool) : Bool := amtlich && mitKuvertVomWahlleiter

/-- Was mit Stimmzetteln geschehen ist. -/
inductive Tat where
  | herstellenOderVerteilen | kennzeichnen
  deriving DecidableEq, Repr

/-- § 77 Abs 2 und 3: Verwaltungsübertretung, wer unbefugt amtliche oder gleiche oder ähnliche Stimmzettel in Auftrag
    gibt, herstellt, vertreibt oder verteilt, oder amtliche Stimmzettel für die Wahl kennzeichnet; nicht, wenn eine
    strenger zu bestrafende Handlung vorliegt.
    @key 10001199/p77/abs2/satz1
    @key 10001199/p77/abs3 -/
def uebertretung (unbefugt : Bool) (_t : Tat) (strengerStrafbar : Bool) : Bool := unbefugt && !strengerStrafbar

theorem tat_unerheblich (u s : Bool) : uebertretung u .herstellenOderVerteilen s = uebertretung u .kennzeichnen s := rfl

/-- § 77 Abs 2 Satz 2: Unbefugt hergestellte oder gleiche Stimmzettel können für verfallen erklärt werden, gleich wem
    sie gehören.
    @key 10001199/p77/abs2/satz2 -/
def verfallMoeglich (unbefugtHergestelltOderAehnlich : Bool) : Option Bool :=
  if unbefugtHergestelltOderAehnlich then some true else none

theorem nrwo_stimmzettel_faelle :
    stimmzettelVerwendbar true true = true ∧ stimmzettelVerwendbar true false = false ∧
    stimmzettelVerwendbar false true = false ∧ uebertretung true .kennzeichnen false = true ∧
    uebertretung true .kennzeichnen true = false ∧ verfallMoeglich true = some true ∧
    stimmzettelHerstellbar true false = false ∧
    kuvertUebertretung true false = true ∧ kuvertUebertretung true true = false := by decide

theorem verzeichnis_faelle :
    ordnung false ≠ ordnung true ∧ datenschutzrecht .widerspruch = some false ∧ datenschutzrecht .auskunft = none ∧
    anmerkung true = some ("Wahlkarte", true) ∧ anmerkung false = none ∧
    sofortStimmen true = some true ∧ sofortStimmen false = none ∧
    aufenthaltsgemeindeVerstaendigen true false = false ∧ identifiziert true false true = false ∧
    identifiziert false false true = true := by decide

theorem lokal_und_namen_faelle :
    einrichtungBeigestellt true true true true true = true ∧ einrichtungBeigestellt true true true false true = false ∧
    gemeinsamesLokalZulaessig true false = false ∧
    kurzbezeichnungStreichen true false false = true ∧ kurzbezeichnungStreichen true false true = false ∧
    namenslisteEingebracht true false = false ∧ namenslisteEingebracht true true = true ∧
    vorrangErsterer 3 4 = some true ∧ vorrangErsterer 3 3 = none := by decide

theorem nrwo_vorbereitung_randfaelle :
    ordnung true = "nach Sprengeln, Ortschaften, Straßen und Hausnummern" ∧ datenschutzrecht .einschraenkung = some false ∧
    aufenthaltsgemeindeVerstaendigen true true = true ∧ aufenthaltsgemeindeVerstaendigen false true = false ∧
    gemeinsamesLokalZulaessig true true = true ∧ gemeinsamesLokalZulaessig false true = false ∧
    stimmzettelHerstellbar true true = true ∧ stimmzettelHerstellbar false true = false ∧
    mindestensA3 420 297 = true ∧ mindestensA3 419 297 = false ∧ mindestensA3 420 296 = false ∧
    stimmzettelBedarf 1 = (1, 2) ∧ verfallMoeglich false = none := by decide

end AustrianLawLean.NRWO.Vorbereitung
