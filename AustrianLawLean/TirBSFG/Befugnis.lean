import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirBSFG.Fortbildung

/-!
# Tiroler Bergsportführergesetz: Geltung, Ausübung, Verleihung und Erlöschen der Befugnis (§§ 1, 2, 4, 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261, „Bergsportführergesetz, Tiroler“,
Zitierkürzel TBSFG). Modelliert ist die Fassung ab 3. Juli 2021: § 1 (`LTI40046070`), § 2 (`LTI40046071`),
§ 4 (`LTI40046073`), § 9 (`LTI40046077`). Für Stichtage vor dem 3. Juli 2021 gibt das Modell kein Urteil (`Geltung.nichtGeregelt`),
weil § 1 Abs 4 lit c (Sportvereine) erst mit dieser Fassung gilt. § 4 hat seit 1. Jänner 2020 (`LTI40043242`) denselben Wortlaut
bis auf die Namen des EU-Berufsgesetzes; vor dem 1. Jänner 2020 lautete Abs 1 lit a „eigenberechtigt“ (`LTI40037653`, 2016 bis 2019),
darum gibt das Modell für Anträge davor kein Urteil (`Verleihung.nichtGeregelt`). § 9 Abs 1 bis 4 gilt im selben Wortlaut seit
1. Juli 2014 (`LTI40036513`). § 2 in der Fassung ab 31. März 2017 (`LTI40039589`) verwies in Abs 1 auf die Abs 2 bis 6; der
Ausflugsverkehr stand dort in Abs 4 bis 6 (heute § 2a).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 1 Abs 2**: „ist erwerbsmäßig, wenn sie gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteiles,
  gleichgültig für welche Zwecke dieser bestimmt ist, ausgeübt wird.“
* **§ 2 Abs 1**: „dürfen, soweit in den Abs. 2 und 3 nichts anderes bestimmt ist, nur von Berg- und Schiführern […] ausgeübt werden.“
* **§ 4 Abs 1**: „Die Bezirksverwaltungsbehörde hat einer Person auf ihren Antrag die Befugnis als Berg- und Schiführer zu verleihen,
  wenn sie a) volljährig und im Hinblick auf die Ausübung ihrer Befugnis entscheidungsfähig ist, b) verlässlich, körperlich und
  geistig geeignet und fachlich befähigt ist, c) ausreichend haftpflichtversichert ist und d) im Fall der Fremdsprachigkeit über die
  im Interesse der Sicherheit der Gäste unbedingt erforderlichen Kenntnisse der deutschen Sprache verfügt.“
* **§ 4 Abs 2** (Anfang): „Als nicht verläßlich sind Personen anzusehen, die wegen einer vorsätzlichen, mit mehr als einjähriger
  Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung gegen fremdes Vermögen oder gegen die Sittlichkeit von
  einem Gericht verurteilt worden sind, es sei denn, daß die Verurteilung getilgt ist oder der Beschränkung über die Erteilung von
  Auskünften aus dem Strafregister […] unterliegt.“
* **§ 4 Abs 4**: „Die fachliche Befähigung hat der Antragsteller durch das Zeugnis über die erfolgreiche Ablegung der Berg- und
  Schiführerprüfung nachzuweisen. Wurde diese mehr als vier Jahre vor der Einbringung des Antrages abgelegt, so hat der Antragsteller
  überdies eine Bestätigung über die Teilnahme an einer Fortbildungsveranstaltung innerhalb der letzten vier Jahre vorzulegen.“
* **§ 4 Abs 6**: „Die nach den Abs. 2, 3 und 5 anzuschließenden Unterlagen dürfen im Zeitpunkt der Einbringung des Antrages nicht
  älter als drei Monate sein.“
* **§ 9 Abs 2**: „Die Bezirksverwaltungsbehörde hat die Befugnis zu entziehen, wenn a) eine der Voraussetzungen für die Verleihung
  der Befugnis nach § 4 Abs. 1 nachträglich weggefallen ist, b) ein Berg- und Schiführer der Verpflichtung zur Teilnahme an
  Fortbildungsveranstaltungen nach § 13 Abs. 2 öfter als zweimal nicht nachgekommen ist oder c) […] und zwar für die Dauer des
  Ausschlusses.“
* **§ 9 Abs 4**: „Der Verzicht ist gegenüber der Bezirksverwaltungsbehörde schriftlich zu erklären. Er wird mit dem Einlangen der
  Verzichtserklärung bei der Behörde unwiderruflich und, sofern in der Verzichtserklärung nicht ein späterer Zeitpunkt angegeben
  ist, wirksam.“

## Annahmen und Lesarten

1. **Tätigkeit (§ 1 Abs 1)** ist eine Eingabe: Führen, Begleiten oder Unterweisen in einem der vier Bereiche. Die Einordnung
   einer konkreten Tätigkeit ist eine Rechtsfrage, die das Modell nicht entscheidet.
2. **Erwerbsmäßig (§ 1 Abs 2)** ist mit Entgelt oder sonstigem wirtschaftlichen Vorteil erfüllt. Ohne beides steht im Text nichts,
   das „nein“ trüge: das Ergebnis ist `offen` (Lesart: der Begriff bleibt offen, wo der Text schweigt). Gegenlesart: Abs 2
   definiert abschließend, dann wäre es „nein“. `vorteil` heißt: auf einen wirtschaftlichen Vorteil gerichtet.
3. **Verlässlichkeit (§ 4 Abs 2)** ist eine Fiktion mit Tatbestand: wer nach den dort genannten Kategorien verurteilt ist und die
   Verurteilung weder getilgt ist noch der Auskunftsbeschränkung unterliegt, gilt als nicht verlässlich. Die Kategorie ist eine
   Eingabe (Rechtsfrage: welches Delikt fällt darunter). Der übrige Teil von lit b bleibt Wertung.
4. **Zählweise „mehr als vier Jahre“ (§ 4 Abs 4)**: Die Prüfung liegt mehr als vier Jahre zurück, wenn der Tag, an dem vier Jahre
   nach der Ablegung vollendet sind, vor dem Antragstag liegt (`plusJahre 4`, Klemmregel beim 29. Februar). Am Jahrestag selbst gilt
   sie noch nicht als mehr als vier Jahre alt. Lesart.
5. **Drei Monate (§ 4 Abs 6)**: Ein Dokument ist nicht älter als drei Monate, wenn der Antragstag nicht nach dem Tag liegt, der drei
   Monate nach der Ausstellung ist (`plusMonate 3`, Klemmregel: 31. Jänner plus drei Monate ist 30. April). Ob ein Ende auf einen
   Samstag, Sonntag oder Feiertag rückt, ordnet der Text nicht. Das Modell zählt jeden Tag gleich und verschiebt nichts; eine
   Verschiebung würde ein Dokument länger gültig machen. Das ist eine offene Lesart, keine Antwort des Modells.
6. **Ausstellungsdatum** ist die Eingabe `Option Datum` (`none` heißt: Unterlage fehlt). Ein Datum nach dem Antragstag gilt nicht.
7. **Haftpflicht (§ 4 Abs 1 lit c)**: Ob die Versicherung „ausreichend“ ist, hängt an der Mindestversicherungssumme nach einer
   Verordnung der Landesregierung (§ 4 Abs 5 Satz 2), die nicht gelesen ist. Das Modell nimmt das Ergebnis als Wertung auf.
8. **Entscheidungszeitpunkt (§ 9 Abs 2)**: Die Voraussetzungen werden zum Zeitpunkt der Entscheidung über den Entzug geprüft,
   nicht zum Zeitpunkt der Verleihung (LVwG Tirol 2025, siehe unten).
9. **Verzicht (§ 9 Abs 4)**: Ein früherer Zeitpunkt als das Einlangen ist vom Text nicht gedeckt; das Modell nimmt das Einlangen
   (Lesart).
10. **Prüfung (§ 4 Abs 4)**: `pruefungAbgelegt` meint die Berg- und Schiführerprüfung oder eine sie ersetzende oder anerkannte
    Prüfung (§ 11 Abs 6 und 7, § 38 Abs 2; nicht geprüft). Ein Prüfungstag nach dem Antragstag zählt nicht. Die Befreiung des
    § 4 Abs 4 Satz 3 betrifft nur die Fortbildung.
11. **Befugnis (§ 2 Abs 1)**: `befugt` meint eine Befugnis, die gerade die ausgeübte Tätigkeit umfasst (etwa §§ 3, 15, 20, 25a;
    der Umfang ist nicht geprüft).

## Geltungsbeginn

§ 1 gilt in dieser Fassung ab 3. Juli 2021; `geltung` gibt vor diesem Stichtag `nichtGeregelt` aus. § 4 gilt im hier modellierten Wortlaut
ab 1. Jänner 2020 (Antragstag; `verleihung` gibt davor `nichtGeregelt` aus). § 2 gilt hier in der geltenden Fassung, § 9 Abs 1 bis 4 seit
1. Juli 2014; ältere Sachverhalte sind nicht geprüft. `ausuebung` und `entzugGeboten` haben keinen Stichtag und beurteilen nur
die Lage am Tag der Prüfung.

## Rechtsprechung

Abfrage `judikatur "BergsportführerG Tir 1998"`: Vwgh 5 Treffer, Lvwg 13, Vfgh 0, Justiz 0. Gelesen sind die Volltexte der
folgenden Entscheidungen; die übrigen Treffer sind nicht gelesen.

* **VwGH 6. 7. 1999, 99/10/0126** (ECLI:AT:VWGH:1999:1999100126.X01), Rechtssatz zu § 4 Abs 2 (zur Fassung 1998; der Wortlaut ist seit
  2016 derselbe): »Personen, auf die die Voraussetzungen des § 4 Abs 2 Tir BergsportführerG zutreffen, sind nach dem klaren
  Gesetzeswortlaut als nicht verlässlich anzusehen. Eine Nachsichtserteilung sieht das Tir BergsportführerG nicht vor.«
  Die zweite Hälfte bestätigt nur, dass das Gesetz keine Nachsicht vorsieht; das Modell nimmt keine Nachsicht an.
* **LVwG Tirol 28. 4. 2025, LVwG-2025/41/0722-2** (ECLI:AT:LVWGTI:2025:LVwG.2025.41.0722.2), §§ 9, 16, 17: Entziehung einer
  Befugnis als Bergwanderführer, weil die Haftpflichtversicherung über die Gruppen-Versicherung des Verbandes mit dem nicht bezahlten Mitgliedsbeitrag
  weggefallen war. Die Beschwerde hatte Erfolg; nach der Begründung bestand die ausreichende Haftpflichtversicherung zum
  Entscheidungszeitpunkt wieder, weil der Beitrag nachbezahlt war. Stützt Annahme 8 und das Eingabefeld `haftpflichtAusreichend`
  als Wertung zum Entscheidungszeitpunkt.
* **LVwG Tirol 4. 9. 2024, LVwG-2024/29/1973-9** (ECLI:AT:LVWGTI:2024:LVwG.2024.29.1973.9), §§ 4, 9, 17 (Befugnis als Bergwanderführer): gleicher Sachverhalt, die
  Beschwerde hatte ebenfalls Erfolg.

## Befunde

* `unter_18_ausgeschlossen`: Steht das Alter am Antragstag fest unter 18, ist das Ergebnis `ausgeschlossen`, für jede Belegung
  der übrigen Wertungen und Nachweise (für Anträge ab 1. Jänner 2020). Beispiele für die Fiktion des Abs 2 und die verneinte
  Sprache stehen bei `verleihung`.
* `tilgung_hebt_fiktion`: Eine getilgte Verurteilung löst die Fiktion des § 4 Abs 2 nicht aus.
* `ohne_entgelt_kein_nein`: Fehlen Entgelt und Vorteil, ist die Erwerbsmäßigkeit `offen`, nicht „nein“ (Schweigen ist nicht nein).
* `bergfuehrer_fortbildung_grenze`: Die Fortbildung wird am Jahrestag der Vier-Jahres-Frist noch nicht verlangt, einen Tag später schon.
* `entzug_ab_drei`: Der Entzug nach § 9 Abs 2 lit b tritt beim dritten versäumten Fortbildungstermin ein, nicht schon beim zweiten.

## Nicht modelliert

* **§ 1 Abs 1**: Die Einordnung der Tätigkeit in die vier Bereiche (Eingabe, nicht geprüft). **§ 1 Abs 3** (Schilaufen als Oberbegriff) und
  **§ 1 Abs 4 lit b** (Unterricht an inländischen Schulen, Art 14 und 14a B-VG) sind nur als Eingabe berücksichtigt.
* **§ 2 Abs 2 und 3**: Der Schischulbetrieb nach § 7 Abs 1 lit c des Tiroler Schischulgesetzes 1995 und die Vereinsregel sind
  als Eingaben berücksichtigt, nicht als Recht geprüft. **§ 2a** (Ausflugsverkehr aus anderen Ländern und Staaten) geht hier als
  Wertung `ausflugsverkehr` ein, seine Voraussetzungen stehen in `TirBSFG.Befugnisse`; **§ 2 Abs 4** (mitzuführender Ausweis) ist nicht
  modelliert.
* **§ 4 Abs 1 lit b, Abs 3**: Ob die körperliche und geistige Eignung und die fachliche Befähigung im Einzelfall vorliegen, ist die Wertung
  `verlaesslichUndGeeignet`; das ärztliche Zeugnis selbst wird nur als Dokument mit Datum geführt.
* **§ 4 Abs 2 Satz 2 bis 5**: Strafregisterauskunft durch die Behörde (Satz 2), Nachweis und Ersatzerklärung bei fremden Staatsangehörigen (Satz 3 bis 5; nur das
  Datum des Nachweises geht ins Modell).
* **§ 4 Abs 5 Satz 1**: der Versicherer muss für diesen Versicherungszweig zugelassen sein; Satz 2: die Mindestversicherungssumme steht in einer Verordnung der Landesregierung (nicht gelesen). **§ 4 Abs 6 Satz 1**: der Antrag ist schriftlich einzubringen (nicht geprüft).
* **§ 4 Abs 4 Satz 3**: Die EU-Anerkennung und die ausländische Fortbildung sind als Eingaben `euAnerkennung` und `euFortbildung` berücksichtigt; das Anerkennungsgesetz ist nicht gelesen.
* **§§ 5 bis 8**: Bescheid, Verzeichnis, Berg- und Schiführerbuch, Ausweis, Pflichten auf Touren (Ausrüstung, Hilfeleistung).
  Keine Rechtsfolge in dieser Formalisierung.
* **§ 9 Abs 3, 5, 6**: Übersendung an den Verband und Ausfolgung der Ausweise sind nicht modelliert. **§ 9 Abs 2 lit c**: der Ausschluss
  wirkt nur für seine Dauer; das Modell rechnet die Dauer nicht (Disziplinarstrafen nach § 35 stehen in `TirBSFG.Strafen`).
* **§ 9 Abs 4 Satz 1 und 2**: Schriftform wird nicht geprüft; die Unwiderruflichkeit steht im Text, ist aber keine eigene Funktion.
* **§ 13 Abs 2 und 4**: Fortbildungspflicht und Befreiung ab 65 stehen in `TirBSFG.Fortbildung`; die Zahl der versäumten Termine ist
  die Eingabe von `entzugGeboten`.
* **§ 36a**: die örtliche Zuständigkeit ist nicht modelliert. **§ 37** (Strafen, auch das Anbieten) steht in `TirBSFG.Strafen`.
  **§ 38 und § 39**: Übergang und Inkrafttreten (Außerkrafttreten des Tiroler Bergführergesetzes von 1988) sind nur mit den Fassungsgrenzen berücksichtigt. Die Novelle
  LGBl. Nr. 3/2026 betrifft § 35 (Disziplinarausschuss).
* **§ 20** (Umfang der Befugnis der Schluchtenführer) und **§§ 27, 28, 34, 36a, 36b**: Aufgaben und Organe des Verbands, Satzung, Zuständigkeit und Daten. Lehrgänge
  und Prüfungen stehen in `TirBSFG.Ausbildung`, die übrigen Verleihungen in `TirBSFG.Verleihung`, Verband und Aufsicht in
  `TirBSFG.Verband`, `TirBSFG.Aufsicht` und `TirBSFG.Aufsichtsorgane`, Fortbildung, Umfang der Befugnisse, Anwärter und
  Ausflugsverkehr in `TirBSFG.Fortbildung` und `TirBSFG.Befugnisse`, Strafen in `TirBSFG.Strafen`.
* **Lebensalter vor 2020**: Für Anträge vor dem 1. Jänner 2020 gilt „eigenberechtigt“ (§ 4 Abs 1 lit a in der Fassung 2016 bis 2019),
  das ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p1@LTI40046070/abs3: Begriff des Schilaufens
@nicht-modelliert 10000261/p2@LTI40046071/abs4/satz1-2: Pflichten und Ausweis bei der Ausübung, keine Rechnung
@nicht-modelliert 10000261/p4@LTI40046073/abs2/satz2: Strafregisterauskunft holt die Behörde ein
@nicht-modelliert 10000261/p4@LTI40046073/abs2/satz4-5: Ersatzerklärung, wenn der Staat keinen Nachweis ausstellt; das Datum des Nachweises geht ein
@nicht-modelliert 10000261/p4@LTI40046073/abs5/satz2: Mindestversicherungssumme durch Verordnung
@nicht-modelliert 10000261/p4@LTI40046073/abs6/satz1: Schriftform des Antrags
@nicht-modelliert 10000261/p9@LTI40046077/abs3: Übersendung an den Verband
@nicht-modelliert 10000261/p9@LTI40046077/abs4/satz1: Recht zum Verzicht ohne Voraussetzung
@nicht-modelliert 10000261/p9@LTI40046077/abs4/satz2: Schriftform
@nicht-modelliert 10000261/p9@LTI40046077/abs4/satz4: Mitteilung an den Verband
@nicht-modelliert 10000261/p9@LTI40046077/abs5: Verarbeitung durch den Verband
@nicht-modelliert 10000261/p9@LTI40046077/abs6: Ausfolgung von Ausweis und Abzeichen

-/

namespace AustrianLawLean.TirBSFG.Befugnis

open AustrianLawLean.Grundlagen

/-! ## § 1: Geltung des Gesetzes -/

/-- Ergebnis der Geltungsprüfung nach § 1. -/
inductive Geltung where
  /-- Das Gesetz gilt für die Tätigkeit (§ 1 Abs 1 und 2). -/
  | gilt
  /-- Das Gesetz gilt nicht: keine Tätigkeit nach Abs 1, oder eine Ausnahme nach Abs 4. -/
  | giltNicht
  /-- Der Text lässt die Erwerbsmäßigkeit offen (weder Entgelt noch Vorteil). -/
  | offen
  /-- Stichtag vor 3. Juli 2021: die Fassung ist nicht modelliert. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 1 Abs 4. Die Sportvereins-Ausnahme (lit c) gilt nur, wenn der Verein
satzungsmäßig im Wettkampfsport tätig und einem Sportfachverband zugeordnet ist (Eingabe). -/
structure Ausnahmen where
  /-- § 1 Abs 4 lit a: Dienst des Bundesheeres und der Bundespolizei. -/
  bundesheerOderPolizei : Bool
  /-- § 1 Abs 4 lit b: Unterricht inländischer Schulen (Art 14 und 14a B-VG) und vergleichbarer ausländischer Schulen. -/
  unterrichtSchule : Bool
  /-- § 1 Abs 4 lit c: Sportverein im Wettkampfsport, einem Sportfachverband zugeordnet. -/
  wettkampfverein : Bool

/-- Erster Tag, an dem die Fassung mit § 1 Abs 4 lit c gilt (`LTI40046070`). -/
def fassungAb : Datum := ⟨2021, 7, 3⟩

/-- § 1 Abs 1 bis 4: Gilt das Gesetz für eine Tätigkeit am Stichtag?
`taetigkeit` ist die Eingabe ‚Führen, Begleiten oder Unterweisen nach § 1 Abs 1‘; `entgelt` und `vorteil` tragen
§ 1 Abs 2. Lesart: ohne beides bleibt die Erwerbsmäßigkeit `offen`.

@key 10000261/p1@LTI40046070/abs1/satz1
@key 10000261/p1@LTI40046070/abs1/lita
@key 10000261/p1@LTI40046070/abs1/litb
@key 10000261/p1@LTI40046070/abs1/s1
@key 10000261/p1@LTI40046070/abs2
@key 10000261/p1@LTI40046070/abs4/satz1
@key 10000261/p1@LTI40046070/abs4/lita
@key 10000261/p1@LTI40046070/abs4/litb
@key 10000261/p1@LTI40046070/abs4/litc -/
def geltung (stichtag : Datum) (taetigkeit entgelt vorteil : Bool) (a : Ausnahmen) : Geltung :=
  if stichtag.lt fassungAb then .nichtGeregelt
  else if !taetigkeit then .giltNicht
  else if a.bundesheerOderPolizei || a.unterrichtSchule || a.wettkampfverein then .giltNicht
  else if entgelt || vorteil then .gilt
  else .offen

/-! ## § 2: Zulässigkeit der Ausübung -/

/-- Ergebnis der Prüfung nach § 2 Abs 1. Es sagt nur, dass § 2 Abs 1 nicht entgegensteht: `nichtAusgeschlossen` ist
keine Erlaubnis, weitere Pflichten (Ausweis nach § 2 Abs 4, § 8) sind nicht geprüft. -/
inductive Ausuebung where
  /-- § 2 Abs 1 steht der Ausübung nicht entgegen. -/
  | nichtAusgeschlossen
  /-- Ohne Befugnis und ohne Ausnahme nach Abs 2 oder 3 darf nicht ausgeübt werden. -/
  | ausgeschlossen
  /-- Ob der Ausflugsverkehr des § 2a die Tätigkeit ohne Befugnis erlaubt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 2 Abs 2 und 3 und des § 2a (Eingaben). -/
structure Ausnahmefall where
  /-- § 2 Abs 2: Schischulinhaber führen im Rahmen des Schischulbetriebes Schitouren (§ 7 Abs 1 lit c Tiroler Schischulgesetz 1995). -/
  schischulbetrieb : Bool
  /-- § 2 Abs 3: ein in- oder ausländischer alpiner Verein übt aus. -/
  alpinerVerein : Bool
  /-- § 2 Abs 3 lit a: die Tätigkeit wird ausschließlich für Mitglieder und durch Mitglieder ausgeübt. -/
  nurMitglieder : Bool
  /-- § 2 Abs 3 lit b: weder die ausübenden Mitglieder noch der Verein erhalten ein den Aufwand übersteigendes Entgelt. -/
  ohneUeberschussEntgelt : Bool
  /-- § 2a Abs 1 oder 3: Ausflugsverkehr aus einem anderen Land oder Staat, dessen Voraussetzungen erfüllt sind. -/
  ausflugsverkehr : Wertung.Wertung

/-- § 2 Abs 1: `befugt` ist die Eingabe ‚eine Befugnis nach diesem Gesetz, die diese Tätigkeit umfasst, besteht‘. Ohne sie
helfen nur die Ausnahmen des § 2 Abs 2 und 3 und der Ausflugsverkehr des § 2a. `g` ist das Ergebnis von `geltung`: Gilt das
Gesetz nicht (§ 1), steht § 2 Abs 1 nicht entgegen; ist die Geltung offen, gibt es kein `ausgeschlossen`.

@key 10000261/p2@LTI40046071/abs1
@key 10000261/p2@LTI40046071/abs2
@key 10000261/p2@LTI40046071/abs3/satz1
@key 10000261/p2@LTI40046071/abs3/lita
@key 10000261/p2@LTI40046071/abs3/litb -/
def ausuebung (g : Geltung) (befugt : Bool) (x : Ausnahmefall) : Ausuebung :=
  if g = .giltNicht then .nichtAusgeschlossen
  else if befugt then .nichtAusgeschlossen
  else if x.schischulbetrieb then .nichtAusgeschlossen
  else if x.alpinerVerein && x.nurMitglieder && x.ohneUeberschussEntgelt then .nichtAusgeschlossen
  else match x.ausflugsverkehr with
    | .ja => .nichtAusgeschlossen
    | .nein => if g = .gilt then .ausgeschlossen else .offen
    | .offen => .offen

/-! ## § 4: Verleihung der Befugnis -/

/-- Kategorie der Verurteilung nach § 4 Abs 2 (Eingabe; die Zuordnung eines Delikts ist eine Rechtsfrage). -/
inductive Kategorie where
  /-- vorsätzliche, mit mehr als einjähriger Freiheitsstrafe bedrohte Handlung -/
  | vorsaetzlichMehrAlsEinJahr
  /-- strafbare Handlung gegen fremdes Vermögen -/
  | gegenFremdesVermoegen
  /-- strafbare Handlung gegen die Sittlichkeit -/
  | gegenSittlichkeit
  /-- jede andere Verurteilung: kein Tatbestand des § 4 Abs 2 -/
  | andere
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung (Tatsachen, Eingaben). -/
structure Verurteilung where
  kategorie : Kategorie
  /-- Die Verurteilung ist getilgt. -/
  getilgt : Bool
  /-- Die Auskunft aus dem Strafregister ist tilgungsrechtlich oder nach einem anderen Staat beschränkt. -/
  auskunftBeschraenkt : Bool

/-- § 4 Abs 2: Die Verurteilung macht unverlässlich, wenn sie in eine der drei Kategorien fällt und weder getilgt
noch auskunftsbeschränkt ist.

@key 10000261/p4@LTI40046073/abs2/satz1 -/
def unverlaesslich (v : Verurteilung) : Bool :=
  (v.kategorie != Kategorie.andere) && !v.getilgt && !v.auskunftBeschraenkt

/-- § 4 Abs 4 Satz 2: Eine Fortbildungsbestätigung ist nötig, wenn die Prüfung mehr als vier Jahre vor dem Antrag liegt
(Lesart: am Tag, an dem vier Jahre vollendet sind, noch nicht). `befreit` ist die Ausnahme des Satzes 3: EU-Anerkennung
und die dort vorgeschriebene Fortbildung des anderen Staates sind nachgewiesen.

@key 10000261/p4@LTI40046073/abs4/satz2-3 -/
def fortbildungNoetig (pruefung antrag : Datum) (befreit : Bool) : Bool :=
  !befreit && (pruefung.plusJahre 4).lt antrag

/-- § 4 Abs 6: Ein Dokument mit Ausstellungsdatum `ausgestellt` ist zum Antragstag nicht älter als drei Monate, wenn
der Antragstag nicht nach dem Tag liegt, der drei Monate nach der Ausstellung ist. Ein Ausstellungsdatum nach dem
Antragstag gilt nicht. Fehlt das Dokument (`none`), gilt es nicht.

@key 10000261/p4@LTI40046073/abs6/satz2 -/
def frischBis (ausgestellt : Option Datum) (antrag : Datum) : Bool :=
  match ausgestellt with
  | some d => d.le antrag && antrag.le (d.plusMonate 3)
  | none => false

/-- Eingaben eines Antrags nach § 4. Tatsachen sind Pflichtfelder; Wertungen haben keine Voreinstellung außer
in den Mustern. `Option Datum`: `none` heißt, die Unterlage fehlt. -/
structure Antrag where
  geburtstag : Datum
  antragstag : Datum
  verurteilungen : List Verurteilung
  /-- Nicht österreichische Staatsbürgerschaft: dann ist ein Strafnachweis des Heimatstaates beizulegen (§ 4 Abs 2 Satz 3ff). -/
  auslaender : Bool
  strafNachweis : Option Datum
  /-- § 4 Abs 3: ärztliches Zeugnis über die körperliche und geistige Eignung. -/
  aerztlichesZeugnis : Option Datum
  /-- § 4 Abs 5: Bestätigung über die Haftpflichtversicherung. -/
  haftpflichtNachweis : Option Datum
  /-- § 4 Abs 1 lit c: ausreichende Haftpflichtversicherung (Mindestsumme nach Verordnung, nicht gelesen). -/
  haftpflichtAusreichend : Wertung.Wertung
  /-- § 4 Abs 4 Satz 1: Ablegung der Berg- und Schiführerprüfung. -/
  pruefungAbgelegt : Option Datum
  /-- § 4 Abs 4 Satz 2: Bestätigung über eine Fortbildung innerhalb der letzten vier Jahre. -/
  fortbildung : Option Datum
  /-- § 4 Abs 4 Satz 3: anerkannte berufliche Qualifikation nach dem EU-Berufsgesetz. -/
  euAnerkennung : Bool
  /-- § 4 Abs 4 Satz 3: die dort allenfalls vorgeschriebene Fortbildung des anderen Staates ist nachgewiesen. -/
  euFortbildung : Bool
  /-- § 4 Abs 1 lit a: entscheidungsfähig im Hinblick auf die Ausübung. -/
  entscheidungsfaehig : Wertung.Wertung
  /-- § 4 Abs 1 lit b: verlässlich (soweit nicht schon nach Abs 2 ausgeschlossen), körperlich und geistig geeignet, fachlich befähigt. -/
  verlaesslichUndGeeignet : Wertung.Wertung
  /-- § 4 Abs 1 lit d: Fremdsprachigkeit. -/
  fremdsprachig : Bool
  /-- § 4 Abs 1 lit d: ausreichende Deutschkenntnisse, nur bei Fremdsprachigkeit. -/
  deutsch : Wertung.Wertung

/-- Ergebnis der Verleihungsprüfung nach § 4. -/
inductive Verleihung where
  /-- Antragstag vor 1. Jänner 2020: § 4 Abs 1 lit a lautete damals anders (nicht modelliert). -/
  | nichtGeregelt
  /-- Eine feststehende Voraussetzung fehlt (Alter, Fiktion des Abs 2, verneinte Wertung). -/
  | ausgeschlossen
  /-- Nicht ausgeschlossen, aber ein Nachweis fehlt oder ist älter als drei Monate (§ 4 Abs 4 und 6). -/
  | unvollstaendig
  /-- Alle Voraussetzungen sind erfüllt und alle Wertungen bejahend: die Befugnis ist zu verleihen. -/
  | ja
  /-- Alle feststehenden Voraussetzungen sind erfüllt; die offenen Wertungen entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- Erster Antragstag der Fassung mit „volljährig“ in § 4 Abs 1 lit a (`LTI40043242`). -/
def fassungAntragAb : Datum := ⟨2020, 1, 1⟩

/-- § 4 Abs 1 lit a: volljährig, also 18 vollendete Jahre am Antragstag (ABGB-Vollendung; Lebensalter nach `Grundlagen`). -/
def volljaehrig (geburtstag antragstag : Datum) : Bool :=
  18 ≤ Datum.lebensalter geburtstag antragstag

/-- § 4 Abs 1 bis 6: Die Verleihungsprüfung. Reihenfolge: zuerst Fassung, dann feststehende Ausschlüsse,
dann Nachweise, sonst offen.

@key 10000261/p4@LTI40046073/abs1/satz1
@key 10000261/p4@LTI40046073/abs1/lita
@key 10000261/p4@LTI40046073/abs1/litb
@key 10000261/p4@LTI40046073/abs1/litc
@key 10000261/p4@LTI40046073/abs1/litd
@key 10000261/p4@LTI40046073/abs2/satz3
@key 10000261/p4@LTI40046073/abs3
@key 10000261/p4@LTI40046073/abs4/satz1
@key 10000261/p4@LTI40046073/abs5/satz1 -/
def verleihung (a : Antrag) : Verleihung :=
  let fortbildungGilt : Bool :=
    match a.fortbildung with
    | some d => d.le a.antragstag && a.antragstag.le (d.plusJahre 4)
    | none => false
  let fortbildungFehlt : Bool :=
    match a.pruefungAbgelegt with
    | none => false
    | some pr => fortbildungNoetig pr a.antragstag (a.euAnerkennung && a.euFortbildung) && !fortbildungGilt
  let nachweisFehlt : Bool :=
    !frischBis a.aerztlichesZeugnis a.antragstag
    || !frischBis a.haftpflichtNachweis a.antragstag
    || (a.auslaender && !frischBis a.strafNachweis a.antragstag)
    || (a.pruefungAbgelegt.isNone && !a.euAnerkennung)
    || a.pruefungAbgelegt.any (fun pr => a.antragstag.lt pr)
    || fortbildungFehlt
  let feststehendNein : Bool :=
    !volljaehrig a.geburtstag a.antragstag
    || a.verurteilungen.any unverlaesslich
    || a.entscheidungsfaehig == .nein
    || a.verlaesslichUndGeeignet == .nein
    || a.haftpflichtAusreichend == .nein
    || (a.fremdsprachig && a.deutsch == .nein)
  let alleJa : Bool :=
    a.entscheidungsfaehig == .ja && a.verlaesslichUndGeeignet == .ja
    && a.haftpflichtAusreichend == .ja && (!a.fremdsprachig || a.deutsch == .ja)
  if a.antragstag.lt fassungAntragAb then .nichtGeregelt
  else if feststehendNein then .ausgeschlossen
  else if nachweisFehlt then .unvollstaendig
  else if a.pruefungAbgelegt.isNone then .offen
  else if alleJa then .ja
  else .offen

/-! ## § 9: Erlöschen und Entzug -/

/-- § 9 Abs 4 Satz 2: Der Verzicht wird mit dem Einlangen wirksam, sofern in der Erklärung kein späterer Zeitpunkt steht.
Lesart: ein früherer Zeitpunkt als das Einlangen wird nicht übernommen.

@key 10000261/p9@LTI40046077/abs4/satz3 -/
def verzichtWirksam (einlangen : Datum) (spaeter : Option Datum) : Datum :=
  match spaeter with
  | some d => if einlangen.lt d then d else einlangen
  | none => einlangen

/-- § 9 Abs 2: Der Entzug ist zu verfügen, wenn a) eine Voraussetzung des § 4 Abs 1 nachträglich weggefallen ist,
b) die Fortbildung öfter als zweimal versäumt wurde (also ab dem dritten Mal) oder c) der Ausschluss aus dem Verband
verhängt ist. Jede dieser Bedingungen genügt. Ist keine erfüllt, ist der Entzug nach Abs 2 nicht geboten; ein Entzug aus anderem
Grund bleibt unberührt. `voraussetzungWeggefallen` ist die festgestellte Tatsache, `ausschluss` die Eingabe ‚Ausschluss besteht am
Entscheidungstag‘ (lit c gilt nur für seine Dauer; das Modell rechnet die Dauer nicht).

@key 10000261/p9@LTI40046077/abs2/satz1
@key 10000261/p9@LTI40046077/abs2/lita
@key 10000261/p9@LTI40046077/abs2/litb
@key 10000261/p9@LTI40046077/abs2/litc -/
def entzugGeboten (voraussetzungWeggefallen : Bool) (versaeumteFortbildungen : Nat) (ausschluss : Bool) : Bool :=
  voraussetzungWeggefallen || Fortbildung.entzugWegenFortbildung .bergUndSchifuehrer versaeumteFortbildungen == some true || ausschluss

/-- § 9 Abs 1: Die Befugnis erlischt mit dem Tod, mit dem Entzug oder mit dem Verzicht.

@key 10000261/p9@LTI40046077/abs1/satz1
@key 10000261/p9@LTI40046077/abs1/lita
@key 10000261/p9@LTI40046077/abs1/litb
@key 10000261/p9@LTI40046077/abs1/litc -/
def befugnisErloschen (tod entzogen verzichtet : Bool) : Bool := tod || entzogen || verzichtet

example : befugnisErloschen false false false = false ∧ befugnisErloschen true false false = true ∧
    befugnisErloschen false true false = true ∧ befugnisErloschen false false true = true := by decide

/-! ## Muster und Sätze -/

/-- Muster: 40 Jahre, Nachweise frisch, Prüfung 2024, keine Verurteilung. Wertungen offen (Muster, nicht Voreinstellung). -/
def musterAntrag : Antrag :=
  { geburtstag := ⟨1986, 5, 10⟩, antragstag := ⟨2026, 6, 1⟩, verurteilungen := [], auslaender := false,
    strafNachweis := none, aerztlichesZeugnis := some ⟨2026, 5, 20⟩, haftpflichtNachweis := some ⟨2026, 5, 20⟩,
    haftpflichtAusreichend := .offen, pruefungAbgelegt := some ⟨2024, 3, 1⟩, fortbildung := none,
    euAnerkennung := false, euFortbildung := false, entscheidungsfaehig := .offen, verlaesslichUndGeeignet := .offen,
    fremdsprachig := false, deutsch := .offen }

/-- Das Muster bleibt offen: Keine feststehende Voraussetzung fehlt, alle Nachweise sind da. -/
example : verleihung musterAntrag = .offen := by decide

/-- Feststehend schlägt offen: 2012 geboren, am Antragstag 14 Jahre; alle Wertungen offen, ärztliches Zeugnis fehlt. -/
example : verleihung { musterAntrag with geburtstag := ⟨2012, 1, 1⟩, aerztlichesZeugnis := none } = .ausgeschlossen := by decide

/-- § 4 Abs 1 lit a, Grenze: am 18. Geburtstag volljährig, am Tag davor nicht. -/
theorem volljaehrig_grenze : volljaehrig ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧ volljaehrig ⟨2008, 6, 16⟩ ⟨2026, 6, 15⟩ = false := by
  decide

/-- Ein feststehend fehlendes Alter schlägt jede offene Wertung und jeden fehlenden Nachweis. -/
theorem unter_18_ausgeschlossen (a : Antrag) (h1 : a.antragstag.lt fassungAntragAb = false)
    (h2 : volljaehrig a.geburtstag a.antragstag = false) : verleihung a = .ausgeschlossen := by
  simp [verleihung, h1, h2]

/-- § 4 Abs 2: Eine Verurteilung wegen Vermögensdelikts ohne Tilgung und ohne Auskunftsbeschränkung macht unverlässlich. -/
example : verleihung { musterAntrag with verurteilungen := [⟨.gegenFremdesVermoegen, false, false⟩] } = .ausgeschlossen := by
  decide

/-- § 4 Abs 2, Gegenbeispiel: dieselbe Verurteilung, getilgt, bleibt ohne Folge (die Prüfung ist dann offen). -/
example : verleihung { musterAntrag with verurteilungen := [⟨.gegenFremdesVermoegen, true, false⟩] } = .offen := by decide

/-- § 4 Abs 2, Gegenbeispiel: eine Verurteilung in keiner der drei Kategorien (`andere`) macht nicht unverlässlich. -/
example : verleihung { musterAntrag with verurteilungen := [⟨.andere, false, false⟩] } = .offen := by decide

/-- Die Tilgung hebt die Fiktion des § 4 Abs 2 für jede Kategorie auf. -/
theorem tilgung_hebt_fiktion (v : Verurteilung) (h : v.getilgt = true) : unverlaesslich v = false := by
  simp [unverlaesslich, h]

/-- § 4 Abs 4 Satz 2, Grenze: Die Prüfung vom 15. Juni 2020 verlangt am 15. Juni 2024 noch keine Fortbildung, am 16. Juni schon. -/
theorem bergfuehrer_fortbildung_grenze :
    fortbildungNoetig ⟨2020, 6, 15⟩ ⟨2024, 6, 15⟩ false = false ∧
    fortbildungNoetig ⟨2020, 6, 15⟩ ⟨2024, 6, 16⟩ false = true := by decide

/-- Eine EU-Anerkennung befreit von der Fortbildung, auch bei einer alten Prüfung. -/
example : fortbildungNoetig ⟨2020, 6, 15⟩ ⟨2024, 6, 16⟩ true = false := by decide

/-- § 4 Abs 6, Grenze: Ein am 15. März 2026 ausgestelltes Zeugnis reicht für einen Antrag bis 15. Juni 2026, nicht 16. Juni. -/
theorem frist_drei_monate_grenze :
    frischBis (some ⟨2026, 3, 15⟩) ⟨2026, 6, 15⟩ = true ∧ frischBis (some ⟨2026, 3, 15⟩) ⟨2026, 6, 16⟩ = false := by
  decide

/-- § 4 Abs 6 mit Klemmregel: Ausstellung am 31. Jänner, Frist bis 30. April (der April hat 30 Tage). -/
theorem frist_monatsende : frischBis (some ⟨2026, 1, 31⟩) ⟨2026, 4, 30⟩ = true ∧
    frischBis (some ⟨2026, 1, 31⟩) ⟨2026, 5, 1⟩ = false := by decide

/-- § 4 Abs 6: Ein fehlendes Dokument ist nicht frisch, sondern fehlt. -/
example : frischBis none ⟨2026, 6, 1⟩ = false := by decide

/-- Nachweis fehlt: Die Prüfung ist nicht ausgeschlossen, der Antrag aber unvollständig. -/
example : verleihung { musterAntrag with aerztlichesZeugnis := none } = .unvollstaendig := by decide

/-- Vor dem 1. Jänner 2020 gibt das Modell kein Urteil (Fassung „eigenberechtigt“). -/
example : verleihung { musterAntrag with antragstag := ⟨2019, 12, 31⟩ } = .nichtGeregelt := by decide

/-- § 1 Abs 2, Schweigen ist nicht nein: ohne Entgelt und Vorteil bleibt die Erwerbsmäßigkeit offen. -/
theorem ohne_entgelt_kein_nein :
    geltung ⟨2026, 6, 1⟩ true false false ⟨false, false, false⟩ = .offen := by decide

/-- § 1 Abs 2: Entgelt genügt. -/
example : geltung ⟨2026, 6, 1⟩ true true false ⟨false, false, false⟩ = .gilt := by decide

/-- § 1 Abs 4 lit c, Grenze: Die Sportvereins-Ausnahme gilt ab 3. Juli 2021; am Tag davor nicht geregelt. -/
theorem geltung_fassung_grenze :
    geltung ⟨2021, 7, 2⟩ true true false ⟨false, false, false⟩ = .nichtGeregelt ∧
    geltung ⟨2021, 7, 3⟩ true true false ⟨false, false, false⟩ = .gilt := by decide

/-- § 1 Abs 4 lit c: der Wettkampfverein ist ausgenommen, auch bei Entgelt. -/
example : geltung ⟨2026, 6, 1⟩ true true false ⟨false, false, true⟩ = .giltNicht := by decide

/-- § 2 Abs 1: Wer befugt ist, steht der Ausübung nicht entgegen (nur notwendige Bedingung, keine Erlaubnis). -/
example : ausuebung .gilt true ⟨false, false, false, false, .nein⟩ = .nichtAusgeschlossen := by decide

/-- § 2 Abs 1: Ohne Befugnis, ohne Ausnahme und ohne Ausflugsverkehr darf nicht ausgeübt werden. -/
theorem ausuebung_ohne_befugnis (x : Ausnahmefall) (hs : x.schischulbetrieb = false)
    (hv : (x.alpinerVerein && x.nurMitglieder && x.ohneUeberschussEntgelt) = false) (ha : x.ausflugsverkehr = .nein) :
    ausuebung .gilt false x = .ausgeschlossen := by
  simp [ausuebung, hs, hv, ha]

/-- § 2 Abs 3, Grenze: nur ein alpiner Verein, der beide Bedingungen erfüllt, ist ausgenommen. -/
example : ausuebung .gilt false ⟨false, true, true, false, .nein⟩ = .ausgeschlossen ∧
    ausuebung .gilt false ⟨false, false, true, true, .nein⟩ = .ausgeschlossen ∧
    ausuebung .gilt false ⟨false, true, true, true, .nein⟩ = .nichtAusgeschlossen := by decide

/-- § 2a: Ausflugsverkehr steht ohne Befugnis nicht entgegen; ist er ungeklärt, bleibt es offen. -/
example : ausuebung .gilt false ⟨false, false, false, false, .ja⟩ = .nichtAusgeschlossen ∧
    ausuebung .gilt false ⟨false, false, false, false, .offen⟩ = .offen := by decide

/-- § 1: Gilt das Gesetz nicht, steht § 2 nicht entgegen; ist die Geltung offen, gibt es kein `ausgeschlossen`. -/
example : ausuebung .giltNicht false ⟨false, false, false, false, .nein⟩ = .nichtAusgeschlossen ∧
    ausuebung .offen false ⟨false, false, false, false, .nein⟩ = .offen := by decide

/-- § 4 Abs 4 Satz 3: Mit EU-Anerkennung ohne Prüfungszeugnis ist offen, nicht unvollständig. -/
example : verleihung { musterAntrag with pruefungAbgelegt := none, euAnerkennung := true } = .offen ∧
    verleihung { musterAntrag with pruefungAbgelegt := none } = .unvollstaendig := by decide

/-- § 4 Abs 4: Eine Prüfung, die erst nach dem Antragstag abgelegt wird, zählt nicht. -/
example : verleihung { musterAntrag with pruefungAbgelegt := some ⟨2030, 1, 1⟩ } = .unvollstaendig := by decide

/-- § 9 Abs 4: Verzicht mit Einlangen; ein späterer Zeitpunkt in der Erklärung zählt, ein früherer nicht. -/
example : verzichtWirksam ⟨2026, 3, 1⟩ none = ⟨2026, 3, 1⟩ ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 4, 1⟩ ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩) = ⟨2026, 3, 1⟩ := by decide

/-- § 9 Abs 2 lit b, Grenze: zwei versäumte Fortbildungen reichen nicht, die dritte verlangt den Entzug. -/
theorem entzug_ab_drei : entzugGeboten false 2 false = false ∧ entzugGeboten false 3 false = true := by decide

/-- Schischulbetrieb steht nicht entgegen; ein Ausschluss verlangt den Entzug. -/
example : ausuebung .gilt false ⟨true, false, false, false, .nein⟩ = .nichtAusgeschlossen ∧ entzugGeboten false 0 true = true := by decide

/-- Fortbildungsbestätigung von 2000 genügt nicht; die Teilnahme muss innerhalb der letzten vier Jahre liegen. -/
example : verleihung { musterAntrag with pruefungAbgelegt := some ⟨2020, 6, 15⟩, fortbildung := some ⟨2000, 1, 1⟩ } = .unvollstaendig := by
  decide

/-- Teilnahme am 1. Juni 2022 zählt für einen Antrag am 1. Juni 2026 (Grenze), am 31. Mai 2022 nicht. -/
example : verleihung { musterAntrag with pruefungAbgelegt := some ⟨2020, 6, 15⟩, fortbildung := some ⟨2022, 6, 1⟩ } = .offen ∧
    verleihung { musterAntrag with pruefungAbgelegt := some ⟨2020, 6, 15⟩, fortbildung := some ⟨2022, 5, 31⟩ } = .unvollstaendig := by
  decide

/-- Alle Voraussetzungen erfüllt und alle Wertungen bejahend: die Befugnis ist zu verleihen. -/
example : verleihung { musterAntrag with entscheidungsfaehig := .ja, verlaesslichUndGeeignet := .ja, haftpflichtAusreichend := .ja, deutsch := .ja } = .ja := by
  decide

/-- Nichtösterreicher ohne Strafnachweis: unvollständig, ein Nachweis mit Datum sichert ihn. -/
example : verleihung { musterAntrag with auslaender := true, strafNachweis := none } = .unvollstaendig ∧
    verleihung { musterAntrag with auslaender := true, strafNachweis := some ⟨2026, 5, 20⟩ } = .offen := by decide

/-- Verneinte Sprache bei Fremdsprachigkeit schließt aus. -/
example : verleihung { musterAntrag with fremdsprachig := true, deutsch := .nein } = .ausgeschlossen := by decide

/-- § 2 Abs 3: Ohne Mitgliedschaftsbeschränkung ist der Verein nicht ausgenommen. -/
example : ausuebung .gilt false ⟨false, true, false, true, .nein⟩ = .ausgeschlossen := by decide

/-- § 9 Abs 2 lit a: ein nachträglich weggefallenes Erfordernis verlangt den Entzug. -/
example : entzugGeboten true 0 false = true := by decide

end AustrianLawLean.TirBSFG.Befugnis
