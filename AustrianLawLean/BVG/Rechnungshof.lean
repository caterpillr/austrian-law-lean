import AustrianLawLean.BVG.Bundesrat
import AustrianLawLean.BVG.Verfassungsgesetz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Der Rechnungshof: Stellung, Präsident, Vertretung und Bedienstete (Art 121 bis 126 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026 (Art. 121: Fassung ab 1. Jänner 2027), CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 121 (`NOR40283228`), Art. 122 (`NOR40245776`), Art. 123 (`NOR40245777`), Art. 123a (`NOR40094636`), Art. 124 (`NOR12016999`), Art. 125 (`NOR40045831`), Art. 126 (`NOR12003722`).

Das Modul erfasst, was an Art 121 bis 126 B-VG eine Rechenregel hat: die Rechtsträger und das Organverhältnis (wessen Organ der Rechnungshof ist), die Gegenzeichnung von Urkunden über Finanzschulden und ihre Grenze, den Zweijahresrhythmus des Einkommensberichts, die Wahl des Präsidenten (Quoren, zwölf Jahre, Wiederwahl, Wählbarkeit, Angelobung, Ausschreibung), die Abberufung, die Gleichstellung bei der Verantwortlichkeit, die Teilnahme- und Anhörungsrechte im Nationalrat, die Vertretung, die Ernennung der Bediensteten und die Unvereinbarkeit. Die Prüfzuständigkeit (Art 126a bis 128, Gebarung von Unternehmungen, Gemeinden, Ländern und Berufsvertretungen, Berichte, Fristen) steht in `RechnungshofPruefung`. Das Kontrollrecht des Nationalrates gegenüber der Bundesregierung (Art 52 bis 55, Unternehmungen mit Beteiligung von 50 vH) steht in `Kontrolle`; die Quorumsregel Hälfte anwesend, zwei Drittel der abgegebenen Stimmen kommt von `Bundesrat.zweidrittelBeschluss`. Art 22a (Geheimhaltung nach Abs 2) liegt außerhalb dieses Pakets und wird nur im Text genannt.

Zitate:
* **Art. 121 B-VG:**
  * Art 121 Abs 1: „Zur Überprüfung der Gebarung des Bundes, der Länder, der Gemeindeverbände, der Gemeinden und anderer durch Gesetz bestimmter Rechtsträger ist der Rechnungshof berufen.“
  * Art 121 Abs 2: „Der Rechnungshof verfasst den Bundesrechnungsabschluss und legt ihn dem Nationalrat vor.“
  * Art 121 Abs 3 Satz 1: „Alle Urkunden über Finanzschulden des Bundes sind, soweit sich aus ihnen eine Verpflichtung des Bundes ergibt, vom Präsidenten des Rechnungshofes, in dessen Verhinderung von seinem Stellvertreter, gegenzuzeichnen.“
  * Art 121 Abs 3 Satz 2: „Die Gegenzeichnung gewährleistet lediglich die Gesetzmäßigkeit der Schuldaufnahme und die ordnungsmäßige Eintragung in das Hauptbuch der Staatsschuld.“
  * Art 121 Abs 4 Satz 1: „Der Rechnungshof hat bei Unternehmungen und Einrichtungen, die seiner Kontrolle unterliegen und für die eine Berichterstattungspflicht an den Nationalrat besteht, jedes zweite Jahr die durchschnittlichen Einkommen einschließlich aller Sozial- und Sachleistungen sowie zusätzliche Leistungen für Pensionen von Mitgliedern des Vorstandes und des Aufsichtsrates sowie aller Beschäftigten durch Einholung von Auskünften bei diesen Unternehmungen und Einrichtungen zu erheben und darüber dem Nationalrat zu berichten.“
  * Art 121 Abs 4 Satz 2: „Die durchschnittlichen Einkommen der genannten Personenkreise sind hiebei für jede Unternehmung und jede Einrichtung gesondert auszuweisen.“
  * Art 121 Abs 5: „Der Rechnungshof hat Informationen von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise zu veröffentlichen, soweit und solange diese nicht nach Maßgabe des Art. 22a Abs. 2 zweiter Satz geheim zu halten sind.“
* **Art. 122 B-VG:**
  * Art 122 Abs 1 Satz 1: „Der Rechnungshof untersteht unmittelbar dem Nationalrat.“
  * Art 122 Abs 1 Satz 2: „Er ist in Angelegenheiten der Bundesgebarung und der Gebarung der gesetzlichen beruflichen Vertretungen, soweit sie in die Vollziehung des Bundes fallen, als Organ des Nationalrates, in Angelegenheiten der Länder-, Gemeindeverbände- und Gemeindegebarung sowie der Gebarung der gesetzlichen beruflichen Vertretungen, soweit sie in die Vollziehung der Länder fallen, als Organ des betreffenden Landtages tätig.“
  * Art 122 Abs 2: „Der Rechnungshof ist von der Bundesregierung und den Landesregierungen unabhängig und nur den Bestimmungen des Gesetzes unterworfen.“
  * Art 122 Abs 3: „Der Rechnungshof besteht aus einem Präsidenten und den erforderlichen Beamten und Hilfskräften.“
  * Art 122 Abs 4 Satz 1: „Der Präsident des Rechnungshofes wird auf Vorschlag des Hauptausschusses vom Nationalrat für eine Funktionsperiode von zwölf Jahren gewählt; eine Wiederwahl ist unzulässig.“
  * Art 122 Abs 4 Satz 2: „Der Hauptausschuss erstellt seinen Vorschlag bei Anwesenheit von mindestens der Hälfte seiner Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  * Art 122 Abs 4 Satz 3: „Ebenso wählt der Nationalrat den Präsidenten des Rechnungshofes bei Anwesenheit von mindestens der Hälfte seiner Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  * Art 122 Abs 4 Satz 4: „Der Präsident des Rechnungshofes leistet vor Antritt seines Amtes dem Bundespräsidenten die Angelobung.“
  * Art 122 Abs 4 Satz 5: „Der Präsident des Nationalrates hat das Amt möglichst vier Monate vor seiner voraussichtlichen Erledigung beziehungsweise unverzüglich nach Erledigung auszuschreiben.“
  * Art 122 Abs 5: „Der Präsident des Rechnungshofes muss zum Nationalrat wählbar sein, darf weder einem allgemeinen Vertretungskörper noch dem Europäischen Parlament angehören und in den letzten fünf Jahren nicht Mitglied der Bundesregierung oder einer Landesregierung gewesen sein.“
* **Art. 123 B-VG:**
  * Art 123 Abs 1: „Der Präsident des Rechnungshofes ist hinsichtlich der Verantwortlichkeit den Mitgliedern der Bundesregierung oder den Mitgliedern der in Betracht kommenden Landesregierung gleichgestellt, je nachdem der Rechnungshof als Organ des Nationalrates oder eines Landtages tätig ist.“
  * Art 123 Abs 2: „Er kann durch Beschluss des Nationalrates bei Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen abberufen werden.“
* **Art. 123a B-VG:**
  * Art 123a Abs 1: „Der Präsident des Rechnungshofes ist berechtigt, an den Verhandlungen über die Berichte des Rechnungshofes, die Bundesrechnungsabschlüsse, Anträge betreffend die Durchführung besonderer Akte der Gebarungsüberprüfung durch den Rechnungshof und die den Rechnungshof betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes im Nationalrat sowie in seinen Ausschüssen (Unterausschüssen) teilzunehmen.“
  * Art 123a Abs 2: „Der Präsident des Rechnungshofes hat nach den näheren Bestimmungen des Bundesgesetzes über die Geschäftsordnung des Nationalrates das Recht, auf sein Verlangen in den Verhandlungen zu den in Abs. 1 angeführten Gegenständen jedes Mal gehört zu werden.“
* **Art. 124 B-VG:**
  * Art 124 Abs 1 Satz 1: „Der Präsident des Rechnungshofes wird im Falle seiner Verhinderung vom rangältesten Beamten des Rechnungshofes vertreten.“
  * Art 124 Abs 1 Satz 2: „Dies gilt auch, wenn das Amt des Präsidenten erledigt ist.“
  * Art 124 Abs 1 Satz 3: „Die Stellvertretung des Präsidenten des Rechnungshofes im Nationalrat wird durch das Bundesgesetz über die Geschäftsordnung des Nationalrates bestimmt.“
  * Art 124 Abs 2: „Im Falle der Stellvertretung des Präsidenten gelten für den Stellvertreter die Bestimmungen des Art. 123 Abs. 1.“
* **Art. 125 B-VG:**
  * Art 125 Abs 1 Satz 1: „Die Beamten des Rechnungshofes ernennt auf Vorschlag und unter Gegenzeichnung des Präsidenten des Rechnungshofes der Bundespräsident; das Gleiche gilt für die Verleihung der Amtstitel.“
  * Art 125 Abs 1 Satz 2: „Doch kann der Bundespräsident den Präsidenten des Rechnungshofes ermächtigen, Beamte bestimmter Kategorien zu ernennen.“
  * Art 125 Abs 2: „Die Hilfskräfte ernennt der Präsident des Rechnungshofes.“
  * Art 125 Abs 3: „Die Diensthoheit des Bundes gegenüber den beim Rechnungshof Bediensteten wird vom Präsidenten des Rechnungshofes ausgeübt.“
* **Art. 126 B-VG:**
  * Art 126 Satz 1: „Kein Mitglied des Rechnungshofes darf an der Leitung und Verwaltung von Unternehmungen beteiligt sein, die der Kontrolle durch den Rechnungshof unterliegen.“
  * Art 126 Satz 2: „Ebensowenig darf ein Mitglied des Rechnungshofes an der Leitung und Verwaltung sonstiger auf Gewinn gerichteter Unternehmungen teilnehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, je Artikel): Art 121, 122, 123, 123a, 124, 125, 126 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu diesen Artikeln liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob „Wiederwahl“ in Art 122 Abs 4 Satz 1 nur die unmittelbar anschließende Wahl meint oder jede spätere Wahl einer Person, die schon einmal Präsident war, sagt der Text nicht; `wahlZulaessig` nimmt „Wiederwahl“ als Eingabe des Aufrufers (`wahlzulaessig_grenzen`).
* Was ‚allgemeiner Vertretungskörper‘ in Art 122 Abs 5 umfasst, ist Wertung (Eingabe, Voreinstellung `.offen`); das Europäische Parlament nennt der Text ausdrücklich.
* Ob am Tag, an dem die fünf Jahre seit dem Ende einer Regierungsmitgliedschaft genau abgelaufen sind, die Wählbarkeit besteht, ist Wortlautfrage („in den letzten fünf Jahren“): `regierungsmitgliedschaftInLetztenFuenfJahren` liefert dort `offen` (`fuenfjahresgrenze_beidseitig`).
* Ob die Angelobung am selben Tag wie der Amtsantritt noch „vor Antritt“ ist, sagt der Text nicht (`angelobungVorAntritt` liefert `offen`).
* Ob „jedes zweite Jahr“ in Art 121 Abs 4 einen Abstand von zwei Jahren zum letzten Bericht meint oder jedes zweite Kalenderjahr nach einem festen Raster, sagt der Text nicht; war der letzte Bericht verspätet, gehen beide Lesarten verschieden aus, und `einkommensberichtFaellig` liefert dort `offen` (`einkommensbericht_grenzen`).
* Ob der Präsident des Rechnungshofes ohne Ermächtigung Beamte ernennen darf, sagt der Text nur als Zuweisung an den Bundespräsidenten; das Modell führt es als `offen` (Zuständigkeitsschluss, `ernennung_beispiele`).

**Befunde zu den Rechenregeln:**
* **Wahl und Abberufung des Präsidenten haben dasselbe Quorum (`abberufung_wie_wahl`):** Hälfte der Mitglieder anwesend, zwei Drittel der abgegebenen Stimmen (Art 122 Abs 4 Satz 3, Art 123 Abs 2); beim Vorschlag des Hauptausschusses zählt dessen Mitgliederzahl (`vorschlag_braucht_zweidrittel`).
* **Die Wahl braucht beide Beschlüsse (`gewaehlt_braucht_beide`):** Vorschlag des Hauptausschusses und Wahl des Nationalrates; fehlt einer, ist niemand gewählt.
* **Die fünf Jahre sind beidseitig geprüft (`fuenfjahresgrenze_beidseitig`):** ein Tag vor Ablauf nicht wählbar, nach Ablauf wählbar, am Stichtag selbst offen.
* **Die Unvereinbarkeit des Art 126 verbietet nur, sie erlaubt nichts (`unvereinbar_nie_nein`):** Der Artikel nennt zwei Gruppen von Unternehmungen; für alle anderen sagt er nichts (`offen`, nie `nein`).
* **Bei Verhinderung und bei Erledigung vertritt dieselbe Person (`vertretungsfall_beide`)**, im Nationalrat bestimmt aber das Geschäftsordnungsgesetz die Vertretung (Art 124 Abs 1 Satz 3, nicht modelliert).
* **Die Gegenzeichnung gewährleistet nur zwei Dinge (`gegenzeichnung_lediglich`):** Gesetzmäßigkeit der Schuldaufnahme und Eintragung in das Hauptbuch; alles andere, etwa Zweckmäßigkeit, ist ausdrücklich nicht gewährleistet.
* **Feststehend schlägt offen (`waehlbar_ausschluss_schlaegt_offen`):** Steht ein Ausschlussgrund fest (etwa die Mitgliedschaft im Europäischen Parlament), ist die Wählbarkeit `nein`, auch wenn andere Merkmale offen sind.

**Annahmen:** (1) Die Mitgliederzahl des Nationalrates ist 183 (`Verfassungsgesetz.mitglieder`); die des Hauptausschusses ist Parameter. (2) „Abgegebene Stimmen“ sind Ja plus Nein; mindestens eine Ja-Stimme ist Modellannahme (wie in `Bundesrat.zweidrittelBeschluss`). (3) Die zwölf Jahre laufen vom Amtsantritt; am gleichnamigen Tag zwölf Jahre später (`Datum.plusJahre`, mit Klemmregel für den 29. Februar) endet die Funktionsperiode, der Tag selbst gehört nicht mehr dazu. (4) Unbestimmte Merkmale (allgemeiner Vertretungskörper, Wählbarkeit zum Nationalrat, unverzüglich, auf Gewinn gerichtet, Information von allgemeinem Interesse, Geheimhaltung nach Art 22a Abs 2 zweiter Satz) sind Eingaben vom Typ `Wertung`. (5) „Möglichst vier Monate vor“ ist eine Sollvorschrift; `ausschreibungZeitgerecht` stellt fest, ob das Soll erfüllt ist, und sagt nichts über die Gültigkeit einer späteren Wahl.

**Mutationstest** (`tools/mutiere.py`, 15. Dezember 2026, nach der Korrekturrunde): 114 Mutanten, 107 gültig, 104 getötet, 3 überlebt, 7 ungültig (Fehler in einer Definition). Überlebende: (1) `einkommensberichtFaellig`, `(aktuellesJahr - letzterBericht) % 2` gegen `(aktuellesJahr + letzterBericht) % 2`: gleichwertig, denn in diesem Zweig ist `aktuellesJahr ≥ letzterBericht + 2`, und Summe und Differenz haben dieselbe Parität. (2) `veroeffentlichungspflicht`, Argumente von `Wertung.und` vertauscht: gleichwertig, `Wertung.und` ist kommutativ. (3) `praesidentGewaehlt`, `nationalratWahl` gegen `abberufungBeschlossen`: gleichwertig, beide Definitionen sind gleich (`abberufung_wie_wahl`). Sätze ohne brechenden Mutanten: `gesondert_ausgewiesen_grenzen` und `gesondert_ausgewiesen_iff`, weil das Werkzeug für `gesondertAusgewiesen` keinen gültigen Mutanten erzeugt; der von Hand gebaute Mutant `List.all` gegen `List.any` bricht beide (2 Fehler). Definitionen ohne Killer: keine.

## Nicht modelliert

* **Art 121 Abs 4a B-VG** (ab 1. Jänner 2027): „Der Rechnungshof hat über die Ruhe- und Versorgungsbezüge von Funktionären und Bediensteten sowie ehemaligen Funktionären und Bediensteten von Rechtsträgern, die der Kontrolle des Rechnungshofes unterliegen, und von deren Angehörigen und Hinterbliebenen jährlich dem Nationalrat und den Landtagen zu berichten.“
* @nicht-modelliert art121/abs4a: jährliche Berichtspflicht ohne Schwelle oder Ausnahme im Text, gilt erst ab 2027
* @nicht-modelliert art121/abs2: Aufgabenzuweisung (Verfassen und Vorlegen des Bundesrechnungsabschlusses) ohne Zahl, Frist oder Ausnahme im Text
* @nicht-modelliert art122/abs3: Zusammensetzung des Rechnungshofes (Präsident, „erforderliche“ Beamte und Hilfskräfte): „erforderlich“ ist unbestimmt, der Text nennt keine Zahl
* @nicht-modelliert art124/abs1/satz3: Verweis auf das Geschäftsordnungsgesetz für die Vertretung des Präsidenten im Nationalrat; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 121 bis 126 B-VG: Rechnungshof als Organ von Nationalrat und Landtag, Gegenzeichnung von Finanzschulden, Einkommensbericht, Wahl (Zweidrittelquorum, zwölf Jahre, Wählbarkeit), Abberufung, Vertretung, Ernennung der Bediensteten, Unvereinbarkeit | `organ_beispiele`, `gegenzeichnung_lediglich`, `einkommensbericht_grenzen`, `gewaehlt_braucht_beide`, `abberufung_wie_wahl`, `fuenfjahresgrenze_beidseitig`, `waehlbar_ausschluss_schlaegt_offen`, `unvereinbar_nie_nein`

namespace AustrianLawLean.BVG.Rechnungshof

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Rechtsträger und Organverhältnis (Art 121 Abs 1, Art 122 Abs 1 und 2) -/

/-- Wer vom Rechnungshof überprüft wird (Art 121 Abs 1). -/
inductive Rechtstraeger where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Ein Gemeindeverband. -/
  | gemeindeverband
  /-- Eine Gemeinde. -/
  | gemeinde
  /-- Ein anderer Rechtsträger; ob ihn ein Gesetz bestimmt, ist Eingabe. -/
  | anderer (durchGesetzBestimmt : Wertung)
  deriving DecidableEq, Repr

/-- Art 121 Abs 1: Zur Überprüfung der Gebarung des Bundes, der Länder, der Gemeindeverbände, der Gemeinden und
    anderer durch Gesetz bestimmter Rechtsträger ist der Rechnungshof berufen. Das ist die allgemeine Berufung; die
    Prüfzuständigkeit im Einzelnen (etwa die Grenze von 10 000 Einwohnern bei Gemeinden) regeln Art 126b ff
    (`RechnungshofPruefung`). Ein anderer Rechtsträger, den kein Gesetz bestimmt (`nein`) oder bei dem das offen ist,
    ist von Abs 1 nicht erfasst: das Ergebnis ist `offen`, nie `nein`, weil andere Artikel (etwa Art 126b Abs 2 für
    Unternehmungen) die Berufung begründen können.
    @key art121/abs1 -/
def berufenZurUeberpruefung : Rechtstraeger → Wertung
  | .anderer .ja => .ja
  | .anderer _ => .offen
  | _ => .ja

/-- Beide Ausgänge: genannte Rechtsträger sind berufen; bei einem anderen entscheidet die gesetzliche Bestimmung. -/
theorem berufen_beispiele :
    berufenZurUeberpruefung .bund = .ja ∧ berufenZurUeberpruefung .gemeinde = .ja ∧
    berufenZurUeberpruefung (.anderer .ja) = .ja ∧ berufenZurUeberpruefung (.anderer .nein) = .offen ∧
    berufenZurUeberpruefung (.anderer .offen) = .offen := by
  decide

/-- Der Gebarungsbereich, in dem der Rechnungshof tätig wird (Art 122 Abs 1 Satz 2). -/
inductive Gebarungsbereich where
  /-- Bundesgebarung. -/
  | bund
  /-- Gebarung der gesetzlichen beruflichen Vertretungen, soweit sie in die Vollziehung des Bundes fallen. -/
  | berufsvertretungBund
  /-- Länder-Gebarung. -/
  | land
  /-- Gemeindeverbände-Gebarung. -/
  | gemeindeverband
  /-- Gemeinde-Gebarung. -/
  | gemeinde
  /-- Gebarung der gesetzlichen beruflichen Vertretungen, soweit sie in die Vollziehung der Länder fallen. -/
  | berufsvertretungLand
  deriving DecidableEq, Repr

/-- Der Vertretungskörper, dessen Organ der Rechnungshof ist. -/
inductive Vertretungskoerper where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Der betreffende Landtag. -/
  | landtag
  deriving DecidableEq, Repr

/-- Art 122 Abs 1 Satz 2: In Angelegenheiten der Bundesgebarung und der Gebarung der beruflichen Vertretungen im
    Vollzugsbereich des Bundes ist der Rechnungshof Organ des Nationalrates; in Angelegenheiten der Länder-,
    Gemeindeverbände- und Gemeindegebarung und der beruflichen Vertretungen im Vollzugsbereich der Länder Organ des
    betreffenden Landtages. Für die Stadt Wien tritt nach Art 127 Abs 8 der Gemeinderat an die Stelle des Landtages
    (`RechnungshofPruefung.fuerWien`).
    @key art122/abs1/satz2 -/
def organVon : Gebarungsbereich → Vertretungskoerper
  | .bund => .nationalrat
  | .berufsvertretungBund => .nationalrat
  | .land => .landtag
  | .gemeindeverband => .landtag
  | .gemeinde => .landtag
  | .berufsvertretungLand => .landtag

/-- Beide Seiten: Bund und Bundes-Berufsvertretungen gehören zum Nationalrat, alle anderen zum Landtag. -/
theorem organ_beispiele :
    organVon .bund = .nationalrat ∧ organVon .berufsvertretungBund = .nationalrat ∧
    organVon .land = .landtag ∧ organVon .gemeindeverband = .landtag ∧ organVon .gemeinde = .landtag ∧
    organVon .berufsvertretungLand = .landtag := by
  decide

/-- Stellen, zu denen der Rechnungshof ein Verhältnis haben kann (Art 122 Abs 1 Satz 1, Abs 2). -/
inductive Stelle where
  /-- Der Nationalrat. -/
  | nationalrat
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Eine Landesregierung. -/
  | landesregierung
  /-- Der Landtag. -/
  | landtag
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 122 Abs 1 Satz 1 und Abs 2: Der Rechnungshof untersteht unmittelbar dem Nationalrat; von der Bundesregierung
    und den Landesregierungen ist er unabhängig und nur dem Gesetz unterworfen. Beim Nationalrat `ja`, bei den
    Regierungen `nein`. Beim Landtag und bei anderen Stellen sagt Abs 1 Satz 1 nichts (`offen`; Satz 2 macht den
    Rechnungshof dort zum Organ, regelt das Unterstehen aber nicht).
    @key art122/abs1/satz1
    @key art122/abs2 -/
def untersteht : Stelle → Wertung
  | .nationalrat => .ja
  | .bundesregierung => .nein
  | .landesregierung => .nein
  | .landtag => .offen
  | .andere => .offen

/-- Beide Seiten und der Offen-Ausgang. -/
theorem untersteht_beispiele :
    untersteht .nationalrat = .ja ∧ untersteht .bundesregierung = .nein ∧ untersteht .landesregierung = .nein ∧
    untersteht .landtag = .offen ∧ untersteht .andere = .offen := by
  decide

/-! ## Gegenzeichnung von Urkunden über Finanzschulden (Art 121 Abs 3) -/

/-- Wer die Urkunde gegenzeichnet. -/
inductive Gegenzeichner where
  /-- Der Präsident des Rechnungshofes. -/
  | praesident
  /-- Sein Stellvertreter. -/
  | stellvertreter
  deriving DecidableEq, Repr

/-- Art 121 Abs 3 Satz 1: Urkunden über Finanzschulden des Bundes sind, soweit sich aus ihnen eine Verpflichtung des
    Bundes ergibt, gegenzuzeichnen. Für eine solche Urkunde `ja`; ohne Verpflichtung des Bundes entfällt die Pflicht
    („soweit“), `nein`; ist es keine Urkunde über Finanzschulden des Bundes, regelt Abs 3 nichts (`offen`).
    @key art121/abs3/satz1 -/
def gegenzeichnungspflicht (finanzschuldDesBundes verpflichtungDesBundes : Bool) : Wertung :=
  if finanzschuldDesBundes then (if verpflichtungDesBundes then .ja else .nein) else .offen

/-- Wer gegenzeichnet: der Präsident, in dessen Verhinderung sein Stellvertreter.
    @key art121/abs3/satz1 -/
def gegenzeichner (praesidentVerhindert : Bool) : Gegenzeichner :=
  if praesidentVerhindert then .stellvertreter else .praesident

/-- Alle drei Ausgänge der Pflicht und beide Gegenzeichner. -/
theorem gegenzeichnung_faelle :
    gegenzeichnungspflicht true true = .ja ∧ gegenzeichnungspflicht true false = .nein ∧
    gegenzeichnungspflicht false true = .offen ∧ gegenzeichnungspflicht false false = .offen ∧
    gegenzeichner false = .praesident ∧ gegenzeichner true = .stellvertreter := by
  decide

/-- Was die Gegenzeichnung betrifft (Satz 2). -/
inductive Pruefpunkt where
  /-- Die Gesetzmäßigkeit der Schuldaufnahme. -/
  | gesetzmaessigkeitSchuldaufnahme
  /-- Die ordnungsmäßige Eintragung in das Hauptbuch der Staatsschuld. -/
  | eintragungHauptbuch
  /-- Alles andere, etwa Zweckmäßigkeit oder Wirtschaftlichkeit der Schuldaufnahme. -/
  | anderes
  deriving DecidableEq, Repr

/-- Art 121 Abs 3 Satz 2: Die Gegenzeichnung gewährleistet lediglich die Gesetzmäßigkeit der Schuldaufnahme und die
    ordnungsmäßige Eintragung in das Hauptbuch der Staatsschuld; „lediglich“ schließt alles andere ausdrücklich aus
    (`nein`).
    @key art121/abs3/satz2 -/
def gewaehrleistetDurchGegenzeichnung : Pruefpunkt → Wertung
  | .gesetzmaessigkeitSchuldaufnahme => .ja
  | .eintragungHauptbuch => .ja
  | .anderes => .nein

/-- „Lediglich“: genau die zwei genannten Punkte, nichts sonst. -/
theorem gegenzeichnung_lediglich :
    gewaehrleistetDurchGegenzeichnung .gesetzmaessigkeitSchuldaufnahme = .ja ∧
    gewaehrleistetDurchGegenzeichnung .eintragungHauptbuch = .ja ∧
    gewaehrleistetDurchGegenzeichnung .anderes = .nein := by
  decide

/-! ## Einkommensbericht und Veröffentlichung (Art 121 Abs 4 und 5) -/

/-- Art 121 Abs 4 Satz 1: Bei Unternehmungen und Einrichtungen, die der Kontrolle des Rechnungshofes unterliegen und für
    die eine Berichterstattungspflicht an den Nationalrat besteht, sind „jedes zweite Jahr“ die durchschnittlichen
    Einkommen zu erheben und dem Nationalrat zu berichten. Das Modell rechnet den Abstand von zwei Jahren zum letzten
    Bericht: Vor `letzterBericht + 2` ist er nicht fällig (`nein`); im Jahr `letzterBericht + 2` und jedem zweiten
    Jahr danach fällig (`ja`); in einem dazwischen liegenden Jahr (der letzte Bericht war verspätet) gehen die Lesarten
    „Abstand von zwei Jahren“ und „festes Raster“ verschieden aus (`offen`). Fehlt eine der beiden Voraussetzungen,
    regelt Abs 4 nichts (`offen`).
    @key art121/abs4/satz1 -/
def einkommensberichtFaellig (unterKontrolle berichtspflichtNationalrat : Bool) (letzterBericht aktuellesJahr : Nat) :
    Wertung :=
  if unterKontrolle && berichtspflichtNationalrat then
    (if aktuellesJahr < letzterBericht + 2 then .nein
     else if (aktuellesJahr - letzterBericht) % 2 = 0 then .ja else .offen)
  else .offen

/-- Grenzfälle beidseitig: zwei Jahre nach dem letzten Bericht ist er fällig, ein Jahr danach nicht; im dritten Jahr
    gehen die Lesarten auseinander (`offen`), im vierten ist er wieder fällig; ohne Kontrolle oder ohne
    Berichterstattungspflicht ist es offen. -/
theorem einkommensbericht_grenzen :
    einkommensberichtFaellig true true 2024 2026 = .ja ∧ einkommensberichtFaellig true true 2024 2025 = .nein ∧
    einkommensberichtFaellig true true 2024 2024 = .nein ∧
    einkommensberichtFaellig true true 2024 2027 = .offen ∧ einkommensberichtFaellig true true 2024 2028 = .ja ∧
    einkommensberichtFaellig false true 2024 2026 = .offen ∧ einkommensberichtFaellig true false 2024 2026 = .offen := by
  decide

/-- Art 121 Abs 4 Satz 2: Die durchschnittlichen Einkommen sind für jede Unternehmung und jede Einrichtung gesondert
    auszuweisen. `ausgewiesen` sind die Nummern der Unternehmungen und Einrichtungen mit eigenem Eintrag; jede
    Unternehmung der Liste `unternehmungen` muss einen haben.
    @key art121/abs4/satz2 -/
def gesondertAusgewiesen (unternehmungen ausgewiesen : List Nat) : Bool :=
  unternehmungen.all (fun u => ausgewiesen.contains u)

/-- Grenzfälle: fehlt ein Eintrag, ist der Bericht nicht vollständig; ein Eintrag mehr schadet nicht; ohne
    Unternehmungen ist nichts auszuweisen. -/
theorem gesondert_ausgewiesen_grenzen :
    gesondertAusgewiesen [1, 2, 3] [1, 2, 3] = true ∧ gesondertAusgewiesen [1, 2, 3] [1, 3] = false ∧
    gesondertAusgewiesen [1, 2] [1, 2, 3] = true ∧ gesondertAusgewiesen [] [] = true := by
  decide

/-- Die Ausweisung ist vollständig genau dann, wenn jede Unternehmung einen eigenen Eintrag hat. -/
theorem gesondert_ausgewiesen_iff (unternehmungen ausgewiesen : List Nat) :
    gesondertAusgewiesen unternehmungen ausgewiesen = true ↔ ∀ u ∈ unternehmungen, u ∈ ausgewiesen := by
  simp [gesondertAusgewiesen]

/-- Art 121 Abs 5: Informationen von allgemeinem Interesse sind in einer für jedermann zugänglichen Art und Weise zu
    veröffentlichen, soweit und solange sie nicht nach Art 22a Abs 2 zweiter Satz geheim zu halten sind. Ist die
    Geheimhaltung feststehend (`ja`), entfällt die Pflicht (`nein`) auch bei offenem allgemeinem Interesse; ist die
    Information feststehend nicht von allgemeinem Interesse (`nein`), besteht die Pflicht aus Abs 5 nicht.
    @key art121/abs5 -/
def veroeffentlichungspflicht (allgemeinesInteresse geheimNachArt22a : Wertung) : Wertung :=
  Wertung.und allgemeinesInteresse (Wertung.nicht geheimNachArt22a)

/-- Alle vier Seiten: Pflicht, Geheimhaltung schlägt offenes Interesse, fehlendes Interesse schlägt offene
    Geheimhaltung, beides offen bleibt offen. -/
theorem veroeffentlichung_beispiele :
    veroeffentlichungspflicht .ja .nein = .ja ∧ veroeffentlichungspflicht .offen .ja = .nein ∧
    veroeffentlichungspflicht .nein .offen = .nein ∧ veroeffentlichungspflicht .offen .offen = .offen ∧
    veroeffentlichungspflicht .ja .offen = .offen := by
  decide

/-! ## Wahl, Amtszeit und Abberufung des Präsidenten (Art 122 Abs 4 und 5, Art 123 Abs 2) -/

/-- Art 122 Abs 4 Satz 2: Der Hauptausschuss erstellt seinen Vorschlag bei Anwesenheit von mindestens der Hälfte seiner
    Mitglieder (`mHauptausschuss`, Parameter) und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen
    (`Bundesrat.zweidrittelBeschluss`; mindestens eine Ja-Stimme ist Modellannahme).
    @key art122/abs4/satz2 -/
def hauptausschussVorschlag (mHauptausschuss anwesend ja nein : Nat) : Bool :=
  decide (Bundesrat.zweidrittelBeschluss mHauptausschuss anwesend ja nein)

/-- Art 122 Abs 4 Satz 3: Ebenso wählt der Nationalrat den Präsidenten bei Anwesenheit von mindestens der Hälfte seiner
    Mitglieder (183) und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.
    @key art122/abs4/satz3 -/
def nationalratWahl (anwesend ja nein : Nat) : Bool :=
  decide (Bundesrat.zweidrittelBeschluss Verfassungsgesetz.mitglieder anwesend ja nein)

/-- Art 123 Abs 2: Der Präsident kann durch Beschluss des Nationalrates bei Anwesenheit von mindestens der Hälfte der
    Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen abberufen werden.
    @key art123/abs2 -/
def abberufungBeschlossen (anwesend ja nein : Nat) : Bool :=
  decide (Bundesrat.zweidrittelBeschluss Verfassungsgesetz.mitglieder anwesend ja nein)

/-- Art 122 Abs 4 Satz 1, zweiter Halbsatz: Eine Wiederwahl ist unzulässig. `wiederwahl` ist die Eingabe, ob die
    Wahl eine Wiederwahl ist; der Wortlaut sagt nicht, ob nur die unmittelbar anschließende gemeint ist.
    @key art122/abs4/satz1 -/
def wahlZulaessig (wiederwahl : Bool) : Bool := !wiederwahl

/-- Beide Seiten. -/
theorem wahlzulaessig_grenzen : wahlZulaessig false = true ∧ wahlZulaessig true = false := by decide

/-- Art 122 Abs 4 Satz 1: Der Präsident wird auf Vorschlag des Hauptausschusses vom Nationalrat gewählt. Gewählt ist er
    nur, wenn der Vorschlag beschlossen (Satz 2), die Wahl beschlossen (Satz 3) und die Wahl zulässig ist. Die Stimmen
    stehen als (anwesend, ja, nein).
    @key art122/abs4/satz1 -/
def praesidentGewaehlt (mHauptausschuss : Nat) (vorschlag wahl : Nat × Nat × Nat) (wiederwahl : Bool) : Bool :=
  hauptausschussVorschlag mHauptausschuss vorschlag.1 vorschlag.2.1 vorschlag.2.2 &&
    nationalratWahl wahl.1 wahl.2.1 wahl.2.2 && wahlZulaessig wiederwahl

/-- Grenzfälle bei 30 Mitgliedern des Hauptausschusses: 15 Anwesende mit 10 zu 5 genügen, 14 nicht, 9 zu 6 nicht. Im
    Nationalrat (183 Mitglieder): 92 Anwesende mit 62 zu 30 genügen, 91 nicht, 61 zu 31 nicht. -/
theorem vorschlag_braucht_zweidrittel :
    hauptausschussVorschlag 30 15 10 5 = true ∧ hauptausschussVorschlag 30 14 10 4 = false ∧
    hauptausschussVorschlag 30 15 9 6 = false ∧
    nationalratWahl 92 62 30 = true ∧ nationalratWahl 91 61 30 = false ∧ nationalratWahl 92 61 31 = false := by
  decide

/-- Die Wahl braucht beide Beschlüsse und die Zulässigkeit: Fehlt einer, ist niemand gewählt. -/
theorem gewaehlt_braucht_beide :
    praesidentGewaehlt 30 (15, 10, 5) (92, 62, 30) false = true ∧
    praesidentGewaehlt 30 (14, 10, 4) (92, 62, 30) false = false ∧
    praesidentGewaehlt 30 (15, 10, 5) (91, 61, 30) false = false ∧
    praesidentGewaehlt 30 (15, 10, 5) (92, 62, 30) true = false := by
  decide

/-- Abberufung und Wahl haben dasselbe Quorum. -/
theorem abberufung_wie_wahl (a j n : Nat) : abberufungBeschlossen a j n = nationalratWahl a j n := rfl

/-- Ohne Zweidrittelmehrheit der abgegebenen Stimmen gibt es keine Abberufung, gleich wie viele anwesend sind. -/
theorem abberufung_braucht_zweidrittel (a j n : Nat) (h : abberufungBeschlossen a j n = true) :
    3 * j ≥ 2 * (j + n) := by
  unfold abberufungBeschlossen at h
  have h' := of_decide_eq_true h
  unfold Bundesrat.zweidrittelBeschluss at h'
  exact h'.2.2.1

/-- Grenzfälle der Abberufung: 92 Anwesende mit 62 zu 30 genügen, 91 Anwesende nicht, 61 zu 31 nicht. -/
theorem abberufung_grenzen :
    abberufungBeschlossen 92 62 30 = true ∧ abberufungBeschlossen 91 61 30 = false ∧
    abberufungBeschlossen 92 61 31 = false := by
  decide

/-- Art 122 Abs 4 Satz 1: Die Funktionsperiode beträgt zwölf Jahre. Die Periode läuft, solange der Tag vor dem
    gleichnamigen Tag zwölf Jahre nach dem Amtsantritt liegt (`Datum.plusJahre`).
    @key art122/abs4/satz1 -/
def funktionsperiodeLaeuft (amtsantritt heute : Datum) : Bool :=
  heute.lt (amtsantritt.plusJahre 12)

/-- Grenzfälle beidseitig: am Vortag des zwölften Jahrestages läuft die Periode noch, am Jahrestag nicht mehr; vor dem
    Antritt auch. -/
theorem funktionsperiode_grenzen :
    funktionsperiodeLaeuft ⟨2026, 3, 1⟩ ⟨2038, 2, 28⟩ = true ∧ funktionsperiodeLaeuft ⟨2026, 3, 1⟩ ⟨2038, 3, 1⟩ = false ∧
    funktionsperiodeLaeuft ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true := by
  decide +kernel

/-- Art 122 Abs 4 Satz 4: Der Präsident leistet vor Antritt seines Amtes dem Bundespräsidenten die Angelobung. Liegt
    die Angelobung vor dem Antritt, `ja`; nach dem Antritt `nein`; am selben Tag sagt der Text nichts (`offen`).
    @key art122/abs4/satz4 -/
def angelobungVorAntritt (angelobung amtsantritt : Datum) : Wertung :=
  if angelobung.lt amtsantritt then .ja else if angelobung = amtsantritt then .offen else .nein

/-- Alle drei Ausgänge. -/
theorem angelobung_beispiele :
    angelobungVorAntritt ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ = .ja ∧ angelobungVorAntritt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    angelobungVorAntritt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .nein := by
  decide +kernel

/-- Art 122 Abs 4 Satz 5: Der Präsident des Nationalrates hat das Amt möglichst vier Monate vor seiner voraussichtlichen
    Erledigung beziehungsweise unverzüglich nach Erledigung auszuschreiben. Vor der Erledigung (`amtErledigt = false`)
    ist das Soll erfüllt (`ja`), wenn die Ausschreibung mindestens vier Monate vor dem voraussichtlichen Ende liegt
    (`stichtag`), sonst `nein`. Nach der Erledigung zählt der Stichtag nicht; ob „unverzüglich“ eingehalten ist, ist
    Wertung (Eingabe). Sollvorschrift: ein `nein` sagt nichts über die Gültigkeit einer späteren Wahl.
    @key art122/abs4/satz5 -/
def ausschreibungZeitgerecht (amtErledigt : Bool) (ausschreibung stichtag : Datum) (unverzueglich : Wertung) :
    Wertung :=
  if amtErledigt then unverzueglich
  else if (ausschreibung.plusMonate 4).le stichtag then .ja else .nein

/-- Grenzfälle beidseitig: genau vier Monate vor dem Ende genügen, einen Tag später nicht; nach der Erledigung zählt
    nur die Wertung. -/
theorem ausschreibung_grenzen :
    ausschreibungZeitgerecht false ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ .nein = .ja ∧
    ausschreibungZeitgerecht false ⟨2026, 1, 16⟩ ⟨2026, 5, 15⟩ .nein = .nein ∧
    ausschreibungZeitgerecht true ⟨2026, 1, 16⟩ ⟨2026, 5, 15⟩ .ja = .ja ∧
    ausschreibungZeitgerecht true ⟨2026, 1, 16⟩ ⟨2026, 5, 15⟩ .offen = .offen := by
  decide +kernel

/-- Vor der Erledigung ist die Wertung „unverzüglich“ ohne Wirkung. -/
theorem ausschreibung_unverzueglich_nur_nach_erledigung (a s : Datum) (w w' : Wertung) :
    ausschreibungZeitgerecht false a s w = ausschreibungZeitgerecht false a s w' := by
  simp [ausschreibungZeitgerecht]

/-- Die Voraussetzungen der Wählbarkeit (Art 122 Abs 5). -/
structure PraesidentenVoraussetzungen where
  /-- Ist die Person zum Nationalrat wählbar? Wertung. -/
  waehlbarZumNationalrat : Wertung := .offen
  /-- Gehört sie einem allgemeinen Vertretungskörper an? Wertung (allgemeiner Vertretungskörper ist unbestimmt). -/
  gehoertAllgemeinemVertretungskoerperAn : Wertung := .offen
  /-- Gehört sie dem Europäischen Parlament an? -/
  gehoertEuropaparlamentAn : Bool
  /-- Ende der letzten Mitgliedschaft in der Bundesregierung oder einer Landesregierung; `none`: nie Mitglied. -/
  letztesRegierungsmitgliedEnde : Option Datum
  deriving Repr

/-- Art 122 Abs 5, dritter Teil: War die Person „in den letzten fünf Jahren“ vor der Wahl Mitglied der Bundesregierung
    oder einer Landesregierung? Liegt das Ende der Mitgliedschaft weniger als fünf Jahre zurück, `ja`; mehr als fünf
    Jahre, `nein`; genau fünf Jahre (`Datum.plusJahre`), sagt der Text nichts (`offen`).
    @key art122/abs5 -/
def regierungsmitgliedschaftInLetztenFuenfJahren (ende : Option Datum) (wahltag : Datum) : Wertung :=
  match ende with
  | none => .nein
  | some e => if wahltag.lt (e.plusJahre 5) then .ja else if e.plusJahre 5 = wahltag then .offen else .nein

/-- Beidseitig: einen Tag vor Ablauf der fünf Jahre ist die Mitgliedschaft noch in den letzten fünf Jahren, am
    Stichtag ist es offen, danach nicht mehr; wer nie Mitglied war, ist nicht betroffen. -/
theorem fuenfjahresgrenze_beidseitig :
    regierungsmitgliedschaftInLetztenFuenfJahren (some ⟨2021, 6, 10⟩) ⟨2026, 6, 9⟩ = .ja ∧
    regierungsmitgliedschaftInLetztenFuenfJahren (some ⟨2021, 6, 10⟩) ⟨2026, 6, 10⟩ = .offen ∧
    regierungsmitgliedschaftInLetztenFuenfJahren (some ⟨2021, 6, 10⟩) ⟨2026, 6, 11⟩ = .nein ∧
    regierungsmitgliedschaftInLetztenFuenfJahren none ⟨2026, 6, 10⟩ = .nein := by
  decide +kernel

/-- Art 122 Abs 5: Der Präsident muss zum Nationalrat wählbar sein, darf weder einem allgemeinen Vertretungskörper
    noch dem Europäischen Parlament angehören und in den letzten fünf Jahren nicht Mitglied der Bundesregierung oder
    einer Landesregierung gewesen sein. Kleene-Verknüpfung: ein feststehender Mangel schlägt offene Merkmale.
    @key art122/abs5 -/
def praesidentWaehlbar (v : PraesidentenVoraussetzungen) (wahltag : Datum) : Wertung :=
  Wertung.und v.waehlbarZumNationalrat
    (Wertung.und (Wertung.nicht v.gehoertAllgemeinemVertretungskoerperAn)
      (Wertung.und (Wertung.nicht (Wertung.ofBool v.gehoertEuropaparlamentAn))
        (Wertung.nicht (regierungsmitgliedschaftInLetztenFuenfJahren v.letztesRegierungsmitgliedEnde wahltag))))

/-- Beispiel: Alle Voraussetzungen erfüllt. -/
def beispielWaehlbar : PraesidentenVoraussetzungen :=
  { waehlbarZumNationalrat := .ja, gehoertAllgemeinemVertretungskoerperAn := .nein,
    gehoertEuropaparlamentAn := false, letztesRegierungsmitgliedEnde := none }

/-- Jede Voraussetzung einzeln: erfüllt `ja`; ein einzelner Ausschlussgrund macht es `nein`; die Voreinstellung
    (nichts entschieden) ist `offen`. -/
theorem waehlbar_beispiele :
    praesidentWaehlbar beispielWaehlbar ⟨2026, 6, 10⟩ = .ja ∧
    praesidentWaehlbar { beispielWaehlbar with waehlbarZumNationalrat := .nein } ⟨2026, 6, 10⟩ = .nein ∧
    praesidentWaehlbar { beispielWaehlbar with gehoertAllgemeinemVertretungskoerperAn := .ja } ⟨2026, 6, 10⟩ = .nein ∧
    praesidentWaehlbar { beispielWaehlbar with gehoertEuropaparlamentAn := true } ⟨2026, 6, 10⟩ = .nein ∧
    praesidentWaehlbar { beispielWaehlbar with letztesRegierungsmitgliedEnde := some ⟨2024, 1, 1⟩ } ⟨2026, 6, 10⟩ = .nein ∧
    praesidentWaehlbar { beispielWaehlbar with letztesRegierungsmitgliedEnde := some ⟨2021, 6, 10⟩ } ⟨2026, 6, 10⟩ = .offen ∧
    praesidentWaehlbar { gehoertEuropaparlamentAn := false, letztesRegierungsmitgliedEnde := none } ⟨2026, 6, 10⟩ = .offen := by
  decide +kernel

/-- Feststehend schlägt offen: Ein feststehender Ausschlussgrund macht die Wählbarkeit `nein`, auch wenn die Wertungen
    offen sind. -/
theorem waehlbar_ausschluss_schlaegt_offen (w : Wertung) (d : Datum) :
    praesidentWaehlbar ⟨w, .offen, true, none⟩ d = .nein := by
  cases w <;> rfl

/-! ## Verantwortlichkeit, Teilnahme und Vertretung (Art 123 Abs 1, Art 123a, Art 124) -/

/-- Mit wem der Präsident bei der Verantwortlichkeit gleichgestellt ist. -/
inductive Gleichgestellt where
  /-- Mitglieder der Bundesregierung. -/
  | bundesregierung
  /-- Mitglieder der in Betracht kommenden Landesregierung. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Wer eine Gleichstellung genießen kann (Art 123 Abs 1, Art 124 Abs 2). -/
inductive Person where
  /-- Der Präsident des Rechnungshofes. -/
  | praesident
  /-- Der Stellvertreter, solange er den Präsidenten vertritt. -/
  | stellvertreterImVertretungsfall
  /-- Der Stellvertreter, wenn er nicht vertritt. -/
  | stellvertreterSonst
  deriving DecidableEq, Repr

/-- Art 123 Abs 1 und Art 124 Abs 2: Der Präsident ist hinsichtlich der Verantwortlichkeit den Mitgliedern der
    Bundesregierung oder der in Betracht kommenden Landesregierung gleichgestellt, je nachdem der Rechnungshof als
    Organ des Nationalrates oder eines Landtages tätig ist; im Falle der Stellvertretung gilt das für den
    Stellvertreter. Außerhalb der Vertretung sagen die Artikel für den Stellvertreter nichts (`none`).
    @key art123/abs1
    @key art124/abs2 -/
def gleichstellung (p : Person) (k : Vertretungskoerper) : Option Gleichgestellt :=
  match p with
  | .stellvertreterSonst => none
  | _ => match k with
    | .nationalrat => some .bundesregierung
    | .landtag => some .landesregierung

/-- Alle Fälle: Präsident und Stellvertreter im Vertretungsfall, je nach Organverhältnis; sonst keine Aussage. -/
theorem gleichstellung_beispiele :
    gleichstellung .praesident .nationalrat = some .bundesregierung ∧
    gleichstellung .praesident .landtag = some .landesregierung ∧
    gleichstellung .stellvertreterImVertretungsfall .nationalrat = some .bundesregierung ∧
    gleichstellung .stellvertreterImVertretungsfall .landtag = some .landesregierung ∧
    gleichstellung .stellvertreterSonst .nationalrat = none ∧ gleichstellung .stellvertreterSonst .landtag = none := by
  decide

/-- Gegenstände der Verhandlung im Nationalrat (Art 123a Abs 1). -/
inductive Verhandlungsgegenstand where
  /-- Berichte des Rechnungshofes. -/
  | bericht
  /-- Bundesrechnungsabschlüsse. -/
  | bundesrechnungsabschluss
  /-- Anträge betreffend die Durchführung besonderer Akte der Gebarungsüberprüfung. -/
  | antragBesondereAkte
  /-- Die den Rechnungshof betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes. -/
  | untergliederungBundesfinanzgesetz
  /-- Ein anderer Gegenstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 123a Abs 1: Der Präsident ist berechtigt, an den Verhandlungen über die genannten vier Gegenstände im Nationalrat
    sowie in seinen Ausschüssen (Unterausschüssen) teilzunehmen. Für einen anderen Gegenstand sagt der Absatz nichts
    (`offen`).
    @key art123a/abs1 -/
def teilnahmeberechtigt : Verhandlungsgegenstand → Wertung
  | .anderer => .offen
  | _ => .ja

/-- Art 123a Abs 2: Der Präsident hat nach der Geschäftsordnung des Nationalrates das Recht, auf sein Verlangen in den
    Verhandlungen zu den Gegenständen des Abs 1 jedes Mal gehört zu werden. Das Recht besteht auf Verlangen (`ja`);
    ohne Verlangen oder bei einem anderen Gegenstand sagt Abs 2 nichts (`offen`).
    @key art123a/abs2 -/
def anhoerungsrecht (g : Verhandlungsgegenstand) (verlangt : Bool) : Wertung :=
  if verlangt then teilnahmeberechtigt g else .offen

/-- Beide Seiten und der Offen-Ausgang des Anhörungsrechts. -/
theorem teilnahme_beispiele :
    teilnahmeberechtigt .bericht = .ja ∧ teilnahmeberechtigt .bundesrechnungsabschluss = .ja ∧
    teilnahmeberechtigt .antragBesondereAkte = .ja ∧ teilnahmeberechtigt .untergliederungBundesfinanzgesetz = .ja ∧
    teilnahmeberechtigt .anderer = .offen ∧
    anhoerungsrecht .bericht true = .ja ∧ anhoerungsrecht .bericht false = .offen ∧ anhoerungsrecht .anderer true = .offen := by
  decide

/-- Art 124 Abs 1 Satz 1 und 2: Der Präsident wird im Falle seiner Verhinderung vom rangältesten Beamten vertreten;
    das gilt auch, wenn das Amt erledigt ist. Das Modell stellt fest, ob der Vertretungsfall vorliegt.
    @key art124/abs1/satz1
    @key art124/abs1/satz2 -/
def vertretungsfall (verhindert amtErledigt : Bool) : Bool := verhindert || amtErledigt

/-- Beide Gründe lösen die Vertretung aus, keiner nicht. -/
theorem vertretungsfall_beide :
    vertretungsfall true false = true ∧ vertretungsfall false true = true ∧ vertretungsfall true true = true ∧
    vertretungsfall false false = false := by
  decide

/-! ## Bedienstete (Art 125) und Unvereinbarkeit (Art 126) -/

/-- Art der Bediensteten des Rechnungshofes (Art 125). -/
inductive Bedienstete where
  /-- Beamte. -/
  | beamter
  /-- Hilfskräfte. -/
  | hilfskraft
  deriving DecidableEq, Repr

/-- Das Organ, das ernennt oder die Diensthoheit ausübt. -/
inductive Organ where
  /-- Der Bundespräsident. -/
  | bundespraesident
  /-- Der Präsident des Rechnungshofes. -/
  | praesidentRechnungshof
  deriving DecidableEq, Repr

/-- Art 125 Abs 1 und 2: Die Beamten ernennt auf Vorschlag und unter Gegenzeichnung des Präsidenten der
    Bundespräsident; der Bundespräsident kann den Präsidenten ermächtigen, Beamte bestimmter Kategorien zu ernennen
    (`ermaechtigt`: für die Kategorie dieses Beamten). Die Hilfskräfte ernennt der Präsident. Die Ernennung durch den
    Bundespräsidenten setzt Vorschlag und Gegenzeichnung des Präsidenten voraus (`vorschlagUndGegenzeichnung`, sonst
    `nein`: Wortlaut „auf Vorschlag und unter Gegenzeichnung“). Ohne Ermächtigung durch den Bundespräsidenten steht
    dem Präsidenten die Ernennung von Beamten nicht zu; das ist ein Zuständigkeitsschluss aus der Zuweisung an den
    Bundespräsidenten und wird als `offen` geführt, nicht als `nein`. Ob der Bundespräsident bei einer Ermächtigung
    selbst noch ernennen darf und ob er Hilfskräfte ernennen darf, sagt der Text nicht (`offen`).
    @key art125/abs1/satz1
    @key art125/abs1/satz2
    @key art125/abs2 -/
def darfErnennen (b : Bedienstete) (ermaechtigt vorschlagUndGegenzeichnung : Bool) (o : Organ) : Wertung :=
  match b, o with
  | .beamter, .bundespraesident =>
    if ermaechtigt then .offen else if vorschlagUndGegenzeichnung then .ja else .nein
  | .beamter, .praesidentRechnungshof => if ermaechtigt then .ja else .offen
  | .hilfskraft, .praesidentRechnungshof => .ja
  | .hilfskraft, .bundespraesident => .offen

/-- Alle Zeilen der Tabelle, beide Seiten der Ermächtigung und der Voraussetzung von Vorschlag und Gegenzeichnung. -/
theorem ernennung_beispiele :
    darfErnennen .beamter false true .bundespraesident = .ja ∧ darfErnennen .beamter false false .bundespraesident = .nein ∧
    darfErnennen .beamter false true .praesidentRechnungshof = .offen ∧
    darfErnennen .beamter true true .praesidentRechnungshof = .ja ∧ darfErnennen .beamter true true .bundespraesident = .offen ∧
    darfErnennen .hilfskraft false true .praesidentRechnungshof = .ja ∧ darfErnennen .hilfskraft true false .praesidentRechnungshof = .ja ∧
    darfErnennen .hilfskraft false true .bundespraesident = .offen := by
  decide

/-- Art 125 Abs 3: Die Diensthoheit des Bundes gegenüber den beim Rechnungshof Bediensteten wird vom Präsidenten des
    Rechnungshofes ausgeübt. Für andere Organe sagt der Absatz nichts (`offen`).
    @key art125/abs3 -/
def diensthoheit : Organ → Wertung
  | .praesidentRechnungshof => .ja
  | .bundespraesident => .offen

/-- Beide Ausgänge. -/
theorem diensthoheit_beispiele :
    diensthoheit .praesidentRechnungshof = .ja ∧ diensthoheit .bundespraesident = .offen := by
  decide

/-- Art 126: Kein Mitglied des Rechnungshofes darf an der Leitung und Verwaltung von Unternehmungen beteiligt sein, die
    der Kontrolle durch den Rechnungshof unterliegen (Satz 1), ebensowenig an der Leitung und Verwaltung sonstiger auf
    Gewinn gerichteter Unternehmungen (Satz 2). Das Ergebnis sagt, ob die Beteiligung verboten ist: `ja`, wenn die
    Unternehmung der Kontrolle unterliegt oder auf Gewinn gerichtet ist; sonst regelt Art 126 nichts (`offen`, nie
    `nein`).
    @key art126/t1/satz1
    @key art126/t1/satz2 -/
def beteiligungVerboten (unterliegtKontrolle : Bool) (aufGewinnGerichtet : Wertung) : Wertung :=
  if unterliegtKontrolle then .ja
  else match aufGewinnGerichtet with
    | .ja => .ja
    | _ => .offen

/-- Alle Fälle: Kontrolle allein genügt, Gewinnausrichtung allein genügt, nichts davon lässt es offen (auch bei
    feststehend fehlender Gewinnausrichtung). -/
theorem unvereinbar_beispiele :
    beteiligungVerboten true .nein = .ja ∧ beteiligungVerboten false .ja = .ja ∧ beteiligungVerboten true .offen = .ja ∧
    beteiligungVerboten false .offen = .offen ∧ beteiligungVerboten false .nein = .offen := by
  decide

/-- Der Artikel verbietet nur; er erlaubt nie: Das Ergebnis ist für keine Eingabe `nein`. -/
theorem unvereinbar_nie_nein (k : Bool) (w : Wertung) : beteiligungVerboten k w ≠ .nein := by
  cases k <;> cases w <;> decide

end AustrianLawLean.BVG.Rechnungshof
