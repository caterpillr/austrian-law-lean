import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BVG.Rechnungshof
import AustrianLawLean.BVG.VfGHAnklage

/-!
# Die Volksanwaltschaft: Zuständigkeitsstreit, Mitglieder, Bedienstete und Länder (Art 148f bis 148j B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 148f (`NOR40152551`), Art. 148g (`NOR40180903`), Art. 148h (`NOR40277965`), Art. 148i (`NOR40277966`), Art. 148j (`NOR40262610`).

Das Modul erfasst, was an Art 148f bis 148j B-VG eine Rechenregel hat: die Entscheidung des Verfassungsgerichtshofes bei
Meinungsverschiedenheiten über die Zuständigkeit (Art 148f), die Mitglieder der Volksanwaltschaft (Art 148g: drei Mitglieder,
Funktionsperiode von sechs Jahren, Wiederwahl nur einmal, die drei mandatsstärksten Parteien mit Stimmenzahl als Tiebreak,
Beschlussfähigkeit des Hauptausschusses, Angelobung, jährlich wechselnder Vorsitz, Nachfolge, Wählbarkeit und Unvereinbarkeit,
Gleichstellung mit den Mitgliedern der Bundesregierung bei der Verantwortlichkeit), die Ernennung der Bediensteten, die
Weisungsfreiheit des Menschenrechtsbeirats und der Rentenkommission, die Einstimmigkeit für Geschäftsordnung und Geschäftsverteilung
(Art 148h) und die Ermächtigungen und Pflichten der Länder (Art 148i). Die Aufgaben und Rechte der Volksanwaltschaft (Art 148a bis 148e)
stehen in `Volksanwaltschaft`; die Verantwortlichkeit nach Art 142 in `VfGHAnklage`. Die Wahlregeln des Nationalrates im
Allgemeinen und die Geschäftsverteilung im Einzelnen stehen nicht im B-VG.

Zitate:
* **Art. 148f B-VG:**
  * Art 148f: „Entstehen zwischen der Volksanwaltschaft und der Bundesregierung oder einem Bundesminister Meinungsverschiedenheiten über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit der Volksanwaltschaft regeln, so entscheidet auf Antrag der Bundesregierung oder der Volksanwaltschaft der Verfassungsgerichtshof.“
* **Art. 148g B-VG:**
  * Art 148g Abs 1 Satz 1: „Die Volksanwaltschaft hat ihren Sitz in Wien.“
  * Art 148g Abs 1 Satz 2: „Sie besteht aus drei Mitgliedern, von denen jeweils eines den Vorsitz ausübt.“
  * Art 148g Abs 1 Satz 3: „Die Funktionsperiode beträgt sechs Jahre.“
  * Art 148g Abs 1 Satz 4: „Eine mehr als einmalige Wiederwahl der Mitglieder der Volksanwaltschaft ist unzulässig.“
  * Art 148g Abs 2 Satz 1: „Die Mitglieder der Volksanwaltschaft werden vom Nationalrat auf Grund eines Gesamtvorschlages des Hauptausschusses gewählt.“
  * Art 148g Abs 2 Satz 2: „Der Hauptausschuss erstellt seinen Gesamtvorschlag bei Anwesenheit von mindestens der Hälfte seiner Mitglieder, wobei die drei mandatsstärksten Parteien des Nationalrates das Recht haben, je ein Mitglied für diesen Gesamtvorschlag namhaft zu machen.“
  * Art 148g Abs 2 Satz 3: „Bei Mandatsgleichheit gibt die Zahl der bei der letzten Nationalratswahl abgegebenen Stimmen den Ausschlag.“
  * Art 148g Abs 2 Satz 4: „Die Mitglieder der Volksanwaltschaft leisten vor Antritt ihres Amtes dem Bundespräsidenten die Angelobung.“
  * Art 148g Abs 3 Satz 1: „Der Vorsitz in der Volksanwaltschaft wechselt jährlich zwischen den Mitgliedern in der Reihenfolge der Mandatsstärke, bei Mandatsgleichheit der Stimmenstärke, der die Mitglieder namhaft machenden Parteien.“
  * Art 148g Abs 3 Satz 2: „Diese Reihenfolge wird während der Funktionsperiode der Volksanwaltschaft unverändert beibehalten.“
  * Art 148g Abs 4 Satz 1: „Im Falle des vorzeitigen Ausscheidens eines Mitgliedes der Volksanwaltschaft hat jene im Nationalrat vertretene Partei, die dieses Mitglied namhaft gemacht hat, ein neues Mitglied namhaft zu machen.“
  * Art 148g Abs 4 Satz 2: „Die Neuwahl für den Rest der Funktionsperiode ist gemäß Abs. 2 durchzuführen.“
  * Art 148g Abs 4 Satz 3: „Bis zur allfälligen Erlassung einer neuen Geschäftsverteilung ist die geltende Geschäftsverteilung auf das neue Mitglied sinngemäß anzuwenden.“
  * Art 148g Abs 5 Satz 1: „Die Mitglieder der Volksanwaltschaft müssen zum Nationalrat wählbar sein und über Kenntnisse der Organisation und Funktionsweise der Verwaltung und Kenntnisse auf dem Gebiet der Menschenrechte verfügen.“
  * Art 148g Abs 5 Satz 2: „Sie dürfen während ihrer Amtstätigkeit weder einem allgemeinen Vertretungskörper noch dem Europäischen Parlament angehören, nicht Mitglied der Bundesregierung oder einer Landesregierung sein und keinen anderen Beruf ausüben.“
  * Art 148g Abs 6: „Jedes Mitglied der Volksanwaltschaft ist hinsichtlich der Verantwortlichkeit gemäß Art. 142 den Mitgliedern der Bundesregierung gleichgestellt.“
* **Art. 148h B-VG:**
  * Art 148h Abs 1 Satz 1: „Die Beamten der Volksanwaltschaft ernennt auf Vorschlag und unter Gegenzeichnung des Vorsitzenden der Volksanwaltschaft der Bundespräsident; das Gleiche gilt für die Verleihung von Amtstiteln.“
  * Art 148h Abs 1 Satz 2: „Der Bundespräsident kann jedoch den Vorsitzenden der Volksanwaltschaft ermächtigen, Beamte bestimmter Kategorien zu ernennen.“
  * Art 148h Abs 1 Satz 3: „Die Hilfskräfte ernennt der Vorsitzende der Volksanwaltschaft.“
  * Art 148h Abs 1 Satz 4: „Der Vorsitzende der Volksanwaltschaft ist insoweit oberstes Verwaltungsorgan und übt diese Befugnisse allein aus.“
  * Art 148h Abs 2: „Die Diensthoheit des Bundes gegenüber den bei der Volksanwaltschaft Bediensteten wird vom Vorsitzenden der Volksanwaltschaft ausgeübt.“
  * Art 148h Abs 3 Satz 1: „Zur Besorgung der Aufgaben nach Art. 148a Abs. 3 hat die Volksanwaltschaft Kommissionen einzusetzen und einen Menschenrechtsbeirat zu ihrer Beratung einzurichten.“
  * Art 148h Abs 3 Satz 2: „Der Menschenrechtsbeirat besteht aus einem Vorsitzenden, einem stellvertretenden Vorsitzenden und sonstigen Mitgliedern und Ersatzmitgliedern, die von der Volksanwaltschaft ernannt werden.“
  * Art 148h Abs 3 Satz 3: „Inwieweit die Volksanwaltschaft bei der Ernennung der Mitglieder und Ersatzmitglieder des Menschenrechtsbeirats an Vorschläge anderer Stellen gebunden ist, wird bundesgesetzlich bestimmt.“
  * Art 148h Abs 3 Satz 4: „Der Vorsitzende, der stellvertretende Vorsitzende und die sonstigen Mitglieder des Menschenrechtsbeirats sind in Ausübung ihrer Tätigkeit an keine Weisungen gebunden.“
  * Art 148h Abs 4 Satz 1: „Zur Besorgung der Aufgabe nach Art. 148a Abs. 6 hat die Volksanwaltschaft eine weisungsfreie Rentenkommission einzurichten.“
  * Art 148h Abs 4 Satz 2: „Dieser haben jedenfalls Vertreter von Opferhilfeorganisationen anzugehören.“
  * Art 148h Abs 5 Satz 1: „Die Volksanwaltschaft beschließt eine Geschäftsordnung und eine Geschäftsverteilung, in der insbesondere zu bestimmen ist, welche Aufgaben von den Mitgliedern der Volksanwaltschaft selbständig wahrzunehmen sind.“
  * Art 148h Abs 5 Satz 2: „Die Beschlussfassung über die Geschäftsordnung und die Geschäftsverteilung erfordert Einstimmigkeit der Mitglieder der Volksanwaltschaft.“
* **Art. 148i B-VG:**
  * Art 148i Abs 1: „Durch Landesverfassungsgesetz können die Länder die Volksanwaltschaft auch für den Bereich der Verwaltung des betreffenden Landes für zuständig erklären; diesfalls ist Art. 148f sinngemäß anzuwenden.“
  * Art 148i Abs 2: „Schaffen die Länder für den Bereich der Landesverwaltung Einrichtungen mit gleichartigen Aufgaben wie die Volksanwaltschaft, kann durch Landesverfassungsgesetz eine dem Art. 148f entsprechende Regelung getroffen werden.“
  * Art 148i Abs 3: „Ein Land, das hinsichtlich der Aufgaben nach Art. 148a Abs. 3 Z 1 bis 3 von der Ermächtigung des Abs. 1 nicht Gebrauch macht, hat durch Landesverfassungsgesetz eine Einrichtung mit den Aufgaben nach Art. 148a Abs. 3 Z 1 bis 3 gleichartigen Aufgaben für den Bereich der Landesverwaltung zu schaffen und zur Besorgung dieser Aufgaben den Art. 148c und Art. 148d entsprechende Regelungen zu treffen.“
* **Art. 148j B-VG:**
  * Art 148j: „Nähere Bestimmungen zur Ausführung dieses Hauptstückes, einschließlich des Schutzes personenbezogener Daten im Bereich der Volksanwaltschaft, sind bundesgesetzlich zu treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text): Art 148f, 148g, 148h, 148i und 148j ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu diesen Artikeln liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob eine „mehr als einmalige Wiederwahl“ (Art 148g Abs 1 Satz 4) nur die unmittelbar anschließende Wahl oder jede spätere Wahl einer Person zählt, die schon Mitglied war, sagt der Text nicht; `wiederwahlZulaessig` nimmt die Zahl der bisherigen Wiederwahlen als Eingabe des Aufrufers.
* Wer das Recht zur Namhaftmachung hat, wenn die Partei, die ein ausgeschiedenes Mitglied namhaft gemacht hat, nicht mehr im Nationalrat vertreten ist, sagt Art 148g Abs 4 Satz 1 nicht („jene im Nationalrat vertretene Partei“): `nachfolgeNamhaftmachung` liefert dort `offen` (`nachfolge_beispiele`).
* Bei völlig gleicher Mandats- und Stimmenzahl zweier Parteien sagt Abs 2 Satz 3 nichts: `staerkerAls` liefert `offen`, `unterDenDreiStaerksten` bleibt `offen`, wenn dies darüber entscheidet (`dritte_partei_beispiele`).
* Ob die Angelobung am selben Tag wie der Amtsantritt noch „vor Antritt“ ist, sagt der Text nicht (`Rechnungshof.angelobungVorAntritt` liefert `offen`).
* Ob in der Rentenkommission „Vertreter von Opferhilfeorganisationen“ (Mehrzahl) schon bei einem Vertreter erfüllt ist, sagt Art 148h Abs 4 Satz 2 nicht: `rentenkommissionKorrekt` liefert bei einem Vertreter `offen`, bei zwei oder mehr `ja`, bei keinem `nein` (`rentenkommission_beispiele`).
* Ob die Ersatzmitglieder des Menschenrechtsbeirats weisungsfrei sind, nennt Art 148h Abs 3 Satz 4 nicht (Vorsitzender, Stellvertreter und „sonstige Mitglieder“): `weisungsgebunden` liefert dort `offen`.

**Befunde zu den Rechenregeln:**
* **Die Funktionsperiode endet am Jahrestag (`funktionsperiode_grenzen`):** sechs Jahre vom Beginn an; der Jahrestag des Beginns gehört nicht mehr dazu.
* **Die Wiederwahl ist nur einmal zulässig (`wiederwahl_grenzen`):** die erste Wiederwahl ja, jede weitere nein.
* **Der Vorsitz wechselt im Dreierzyklus (`vorsitz_zyklus`):** Rang 0 (mandatsstärkste Partei), 1, 2, dann wieder 0; über sechs Jahre hat jedes Mitglied zwei Jahre den Vorsitz.
* **Die Mandatsstärke entscheidet, die Stimmenzahl nur bei Mandatsgleichheit (`staerker_beispiele`):** weniger Mandate werden durch Stimmen nicht ausgeglichen.
* **Nach dem Ausscheiden bleibt der Rest der Periode (`restdauer_beispiele`):** Die Neuwahl gilt für den Rest der ursprünglichen Funktionsperiode, die Periode verlängert sich nicht.
* **Die Volksanwälte haften wie Mitglieder der Bundesregierung (`verantwortlichkeit_wie_bundesregierung`):** der Anklagebeschluss nach Art 142 Abs 2 lit b ist Sache des Nationalrates.
* **Ein feststehender Mangel schlägt offene Merkmale (`voraussetzungen_beispiele`):** Zugehörigkeit zu einem Vertretungskörper, zum Europäischen Parlament, zu einer Regierung oder ein anderer Beruf machen das Ergebnis `nein`, auch wenn Kenntnisse offen sind.
* **Die Länder haben eine Auswahl, keine Wahl (`land_pflicht_beispiele`):** Entweder das Land erklärt die Volksanwaltschaft für die Menschenrechtsaufgaben zuständig oder es schafft eine eigene Einrichtung samt Regelungen nach Art 148c und 148d.

**Annahmen:** (1) Jede Prüfung beantwortet die Frage, ob diese Stelle die Rechtsfolge begründet: `nein` heißt, dass ein Merkmal feststehend fehlt, nicht, dass andere Normen das Ergebnis nicht herbeiführen können. (2) Wer nicht genannt ist (Antragsteller, Form), ist `offen`. (3) Die Mandatsstärke zählt die Mandate bei der letzten Nationalratswahl; die Zahl der Stimmen ist die bei dieser Wahl abgegebene. (4) Die Funktionsperiode läuft vom Amtsantritt; ihr Jahrestag gehört nicht mehr dazu (`Datum.plusJahre`, wie in `Rechnungshof`). (5) Die Zahl der Mitglieder ist drei (Art 148g Abs 1 Satz 2); `einstimmig` nimmt die aktuelle Zahl der Mitglieder als Eingabe. (6) Der Vorsitz beginnt mit dem Mitglied der mandatsstärksten Partei (`vorsitzRang` 0 im ersten Jahr); Art 148g Abs 3 sagt nur „in der Reihenfolge der Mandatsstärke“, nicht, wer beginnt; die Gegenlesart (schwächste Partei zuerst) ist nicht modelliert, die Reihenfolge und der Dreierzyklus sind davon unabhängig.

**Mutationstest** (`tools/mutiere.py`): 96 Mutanten, 96 gültig, 96 getötet, 0 überlebt, 0 ungültig (nicht mutiert: `beispielGeeignet`). Den Satz `verantwortlichkeit_wie_bundesregierung` bricht kein Werkzeugmutant, weil das Werkzeug an `anklagefallVolksanwalt` und `vorsitzRang` keinen gültigen Mutanten erzeugt; die eigenen Mutanten `.bundespraesidentVerfassung` statt `.bundesregierungGesetz` und `(jahrNachBeginn + 1) % sollMitglieder` brechen `verantwortlichkeit_wie_bundesregierung` beziehungsweise `vorsitz_zyklus`.

## Nicht modelliert

* @nicht-modelliert art148g/abs1/satz1: Festlegung des Sitzes der Volksanwaltschaft in Wien ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art148h/abs3/satz1: Pflicht zur Einsetzung von Kommissionen und zur Einrichtung eines Menschenrechtsbeirats ohne Zahl, Frist oder Ausnahme; Zahl und Besetzung bestimmt der Text nicht, die Aufgaben stehen in `Volksanwaltschaft.obliegtAufgabe`
* @nicht-modelliert art148h/abs3/satz2: Zusammensetzung des Menschenrechtsbeirats (Vorsitzender, Stellvertreter, sonstige Mitglieder und Ersatzmitglieder, von der Volksanwaltschaft ernannt) ohne Zahl; die Weisungsfreiheit ist in `weisungsgebunden` modelliert
* @nicht-modelliert art148h/abs3/satz3: Verweis auf das Bundesgesetz über die Bindung der Volksanwaltschaft an Vorschläge anderer Stellen bei der Ernennung des Beirats; der Inhalt steht nicht im B-VG
* @nicht-modelliert art148h/abs5/satz1: Beschluss von Geschäftsordnung und Geschäftsverteilung durch die Volksanwaltschaft; die Pflicht zur Regelung der selbständig wahrzunehmenden Aufgaben ist unbestimmt, der Inhalt steht in der Geschäftsordnung; die Beschlussmehrheit ist in `einstimmig` modelliert
* @nicht-modelliert art148j/t1: Verweis auf ein Bundesgesetz (Ausführung des Hauptstückes, Schutz personenbezogener Daten im Bereich der Volksanwaltschaft); der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 148f bis 148j B-VG: Zuständigkeitsstreit vor dem VfGH, Mitglieder (drei, sechs Jahre, einmalige Wiederwahl, Mandatsstärke, Vorsitzrotation, Nachfolge, Unvereinbarkeit), Bedienstete, Menschenrechtsbeirat, Rentenkommission, Länder | `funktionsperiode_grenzen`, `vorsitz_zyklus`, `staerker_beispiele`, `voraussetzungen_beispiele`, `land_pflicht_beispiele`

namespace AustrianLawLean.BVG.VolksanwaltschaftOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Meinungsverschiedenheiten über die Zuständigkeit (Art 148f) -/

/-- Die Gegenseite der Volksanwaltschaft im Zuständigkeitsstreit. -/
inductive Gegenpartei where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Ein Bundesminister. -/
  | bundesminister
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148f: Entstehen zwischen der Volksanwaltschaft und der Bundesregierung oder einem Bundesminister Meinungsverschiedenheiten
    über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit der Volksanwaltschaft regeln, entscheidet der VfGH.
    Beides ist nötig: die richtige Gegenseite und der Gegenstand der Auslegung der Zuständigkeitsbestimmungen.
    @key art148f/t1 -/
def vfghEntscheidetStreit (g : Gegenpartei) (uebereAuslegungDerZustaendigkeitsbestimmungen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool uebereAuslegungDerZustaendigkeitsbestimmungen)
    (match g with
      | .bundesregierung => .ja
      | .bundesminister => .ja
      | .andere => .offen)

/-- Wer den Antrag stellen darf (Art 148f). -/
inductive Antragsteller where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Die Volksanwaltschaft. -/
  | volksanwaltschaft
  /-- Ein einzelner Bundesminister. -/
  | bundesminister
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148f: Der Verfassungsgerichtshof entscheidet auf Antrag der Bundesregierung oder der Volksanwaltschaft. Ein einzelner
    Bundesminister und andere Stellen sind nicht genannt (`offen`).
    @key art148f/t1 -/
def antragsberechtigt148f : Antragsteller → Wertung
  | .bundesregierung => .ja
  | .volksanwaltschaft => .ja
  | .bundesminister => .offen
  | .andere => .offen

/-- Beide Gegenparteien, beide Antragsteller, jede Seite des Gegenstandes und die ungenannten Fälle. -/
theorem streit_beispiele :
    vfghEntscheidetStreit .bundesregierung true = .ja ∧ vfghEntscheidetStreit .bundesminister true = .ja ∧
    vfghEntscheidetStreit .bundesregierung false = .nein ∧ vfghEntscheidetStreit .andere true = .offen ∧
    vfghEntscheidetStreit .andere false = .nein ∧
    antragsberechtigt148f .bundesregierung = .ja ∧ antragsberechtigt148f .volksanwaltschaft = .ja ∧
    antragsberechtigt148f .bundesminister = .offen ∧ antragsberechtigt148f .andere = .offen := by
  decide

/-! ## Mitglieder: Zahl, Periode, Wiederwahl (Art 148g Abs 1) -/

/-- Art 148g Abs 1 Satz 2: Die Volksanwaltschaft besteht aus drei Mitgliedern, von denen jeweils eines den Vorsitz ausübt.
    @key art148g/abs1/satz2 -/
def sollMitglieder : Nat := 3

/-- Hat die Volksanwaltschaft die vorgeschriebene Zahl von Mitgliedern? -/
def mitgliederzahlKorrekt (n : Nat) : Bool := n == sollMitglieder

/-- Art 148g Abs 1 Satz 3: Die Funktionsperiode beträgt sechs Jahre. Am Tag, der sechs Jahre nach dem Beginn liegt, ist die
    Periode zu Ende (`Datum.plusJahre`, Klemmregel für den 29. Februar).
    @key art148g/abs1/satz3 -/
def inFunktionsperiode (beginn heute : Datum) : Bool := beginn.le heute && heute.lt (beginn.plusJahre 6)

/-- Beidseitig: der Beginn gehört dazu, der Tag davor nicht, der letzte Tag vor dem Jahrestag gehört dazu, der Jahrestag nicht. -/
theorem funktionsperiode_grenzen :
    mitgliederzahlKorrekt 3 = true ∧ mitgliederzahlKorrekt 2 = false ∧ mitgliederzahlKorrekt 4 = false ∧
    inFunktionsperiode ⟨2024, 10, 24⟩ ⟨2024, 10, 24⟩ = true ∧ inFunktionsperiode ⟨2024, 10, 24⟩ ⟨2024, 10, 23⟩ = false ∧
    inFunktionsperiode ⟨2024, 10, 24⟩ ⟨2030, 10, 23⟩ = true ∧ inFunktionsperiode ⟨2024, 10, 24⟩ ⟨2030, 10, 24⟩ = false := by
  decide +kernel

/-- Art 148g Abs 1 Satz 4: Eine mehr als einmalige Wiederwahl der Mitglieder ist unzulässig. Mit `bisherigeWiederwahlen` Wahlen,
    die schon Wiederwahlen waren: die erste Wiederwahl (0 bisherige) ist zulässig, jede weitere nicht.
    @key art148g/abs1/satz4 -/
def wiederwahlZulaessig (bisherigeWiederwahlen : Nat) : Bool := decide (bisherigeWiederwahlen < 1)

/-- Beidseitig: erste Wiederwahl ja, zweite und weitere nein. -/
theorem wiederwahl_grenzen :
    wiederwahlZulaessig 0 = true ∧ wiederwahlZulaessig 1 = false ∧ wiederwahlZulaessig 2 = false := by
  decide

/-! ## Wahl, Angelobung und Mandatsstärke (Art 148g Abs 2) -/

/-- Eine im Nationalrat vertretene Partei, wie sie Art 148g Abs 2 vergleicht. -/
structure Partei where
  /-- Kennung der Partei. -/
  kennung : Nat
  /-- Zahl der Mandate im Nationalrat. -/
  mandate : Nat
  /-- Zahl der bei der letzten Nationalratswahl abgegebenen Stimmen. -/
  stimmen : Nat
  deriving DecidableEq, Repr

/-- Art 148g Abs 2 Satz 2 und 3: Die mandatsstärkere Partei ist die stärkere; bei Mandatsgleichheit gibt die Zahl der bei der
    letzten Nationalratswahl abgegebenen Stimmen den Ausschlag. Bei Gleichheit beider Zahlen sagt der Text nichts (`offen`).
    `ja`: `a` ist stärker als `b`; `nein`: `b` ist stärker.
    @key art148g/abs2/satz3 -/
def staerkerAls (a b : Partei) : Wertung :=
  if b.mandate < a.mandate then .ja
  else if a.mandate < b.mandate then .nein
  else if b.stimmen < a.stimmen then .ja
  else if a.stimmen < b.stimmen then .nein
  else .offen

/-- Mandate zuerst, Stimmen nur bei Mandatsgleichheit, Gleichstand offen. -/
theorem staerker_beispiele :
    staerkerAls ⟨1, 50, 100⟩ ⟨2, 40, 900⟩ = .ja ∧ staerkerAls ⟨1, 40, 900⟩ ⟨2, 50, 100⟩ = .nein ∧
    staerkerAls ⟨1, 40, 900⟩ ⟨2, 40, 800⟩ = .ja ∧ staerkerAls ⟨1, 40, 800⟩ ⟨2, 40, 900⟩ = .nein ∧
    staerkerAls ⟨1, 40, 800⟩ ⟨2, 40, 800⟩ = .offen := by
  decide

/-- Art 148g Abs 2 Satz 2: Die drei mandatsstärksten Parteien des Nationalrates haben das Recht, je ein Mitglied für den
    Gesamtvorschlag namhaft zu machen. `andere` sind die übrigen Parteien. Die Partei gehört dazu (`ja`), wenn weniger als drei
    andere stärker oder möglicherweise stärker sind; nicht (`nein`), wenn mindestens drei andere feststehend stärker sind;
    sonst `offen`.
    @key art148g/abs2/satz2 -/
def unterDenDreiStaerksten (p : Partei) (andere : List Partei) : Wertung :=
  let sicherStaerker := (andere.filter (fun q => staerkerAls q p == .ja)).length
  let moeglichStaerker := (andere.filter (fun q => staerkerAls q p != .nein)).length
  if 3 ≤ sicherStaerker then .nein else if moeglichStaerker < 3 then .ja else .offen

/-- Vier Parteien: die ersten drei haben das Recht, die vierte nicht; bei Gleichstand um den dritten Platz ist es offen. -/
theorem dritte_partei_beispiele :
    unterDenDreiStaerksten ⟨1, 50, 100⟩ [⟨2, 40, 100⟩, ⟨3, 30, 100⟩, ⟨4, 20, 100⟩] = .ja ∧
    unterDenDreiStaerksten ⟨3, 30, 100⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩, ⟨4, 20, 100⟩] = .ja ∧
    unterDenDreiStaerksten ⟨4, 20, 100⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩, ⟨3, 30, 100⟩] = .nein ∧
    unterDenDreiStaerksten ⟨3, 30, 100⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩, ⟨4, 30, 100⟩] = .offen ∧
    unterDenDreiStaerksten ⟨3, 30, 200⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩, ⟨4, 30, 100⟩] = .ja ∧
    unterDenDreiStaerksten ⟨3, 30, 100⟩ [⟨1, 50, 100⟩, ⟨2, 40, 100⟩, ⟨4, 30, 200⟩] = .nein := by
  decide

/-- Art 148g Abs 2 Satz 2: Der Hauptausschuss erstellt seinen Gesamtvorschlag bei Anwesenheit von mindestens der Hälfte seiner
    Mitglieder. Eine bestimmte Mehrheit nennt der Satz nicht. Unmögliche Eingaben (kein Mitglied oder mehr Anwesende
    als Mitglieder) ergeben `false`.
    @key art148g/abs2/satz2 -/
def gesamtvorschlagBeschlussfaehig (mitgliederHauptausschuss anwesend : Nat) : Bool :=
  decide (0 < mitgliederHauptausschuss ∧ anwesend ≤ mitgliederHauptausschuss ∧ mitgliederHauptausschuss ≤ 2 * anwesend)

/-- Beidseitig bei 30 und bei 31 Mitgliedern des Hauptausschusses; unmögliche Eingaben ergeben `false`. -/
theorem hauptausschuss_grenzen :
    gesamtvorschlagBeschlussfaehig 30 15 = true ∧ gesamtvorschlagBeschlussfaehig 30 14 = false ∧
    gesamtvorschlagBeschlussfaehig 31 16 = true ∧ gesamtvorschlagBeschlussfaehig 31 15 = false ∧
    gesamtvorschlagBeschlussfaehig 30 30 = true ∧ gesamtvorschlagBeschlussfaehig 30 31 = false ∧
    gesamtvorschlagBeschlussfaehig 0 0 = false ∧ gesamtvorschlagBeschlussfaehig 1 1 = true := by
  decide

/-- Art 148g Abs 2 Satz 1: Die Mitglieder werden vom Nationalrat auf Grund eines Gesamtvorschlages des Hauptausschusses gewählt.
    Gewählt ist nur, wer im Gesamtvorschlag steht und vom Nationalrat gewählt wurde.
    @key art148g/abs2/satz1 -/
def gewaehlt (imGesamtvorschlag vomNationalratGewaehlt : Bool) : Bool := imGesamtvorschlag && vomNationalratGewaehlt

/-- Beide Voraussetzungen nötig. -/
theorem gewaehlt_beispiele :
    gewaehlt true true = true ∧ gewaehlt true false = false ∧ gewaehlt false true = false ∧ gewaehlt false false = false := by
  decide

/-- Art 148g Abs 2 Satz 4: Die Mitglieder leisten vor Antritt ihres Amtes dem Bundespräsidenten die Angelobung. Wie für den
    Rechnungshofpräsidenten: davor `ja`, danach `nein`, am selben Tag `offen`.
    @key art148g/abs2/satz4 -/
def angelobungVorAntritt (angelobung amtsantritt : Datum) : Wertung := Rechnungshof.angelobungVorAntritt angelobung amtsantritt

/-- Alle drei Ausgänge. -/
theorem angelobung_beispiele :
    angelobungVorAntritt ⟨2024, 10, 23⟩ ⟨2024, 10, 24⟩ = .ja ∧ angelobungVorAntritt ⟨2024, 10, 24⟩ ⟨2024, 10, 24⟩ = .offen ∧
    angelobungVorAntritt ⟨2024, 10, 25⟩ ⟨2024, 10, 24⟩ = .nein := by
  decide +kernel

/-! ## Vorsitz, Nachfolge und Geschäftsverteilung (Art 148g Abs 3 und 4) -/

/-- Art 148g Abs 3 Satz 1 und 2: Der Vorsitz wechselt jährlich zwischen den Mitgliedern in der Reihenfolge der Mandatsstärke der
    namhaft machenden Parteien (Rang 0: mandatsstärkste, 1, 2); diese Reihenfolge bleibt während der Funktionsperiode
    unverändert. `jahrNachBeginn` zählt die vollen Jahre seit dem Beginn der Funktionsperiode.
    @key art148g/abs3/satz1
    @key art148g/abs3/satz2 -/
def vorsitzRang (jahrNachBeginn : Nat) : Nat := jahrNachBeginn % sollMitglieder

/-- Im Dreierzyklus: Rang 0, 1, 2, dann wieder 0; über die sechs Jahre der Periode hat jeder Rang genau zwei Jahre den Vorsitz; und
    die Reihenfolge ist unveränderlich (nach drei Jahren dieselbe Person). -/
theorem vorsitz_zyklus :
    vorsitzRang 0 = 0 ∧ vorsitzRang 1 = 1 ∧ vorsitzRang 2 = 2 ∧ vorsitzRang 3 = 0 ∧ vorsitzRang 5 = 2 ∧
    ((List.range 6).filter (fun j => vorsitzRang j == 0)).length = 2 ∧
    ((List.range 6).filter (fun j => vorsitzRang j == 1)).length = 2 ∧
    ((List.range 6).filter (fun j => vorsitzRang j == 2)).length = 2 := by
  decide

/-- Die Reihenfolge ändert sich nie: nach drei Jahren hat dasselbe Mitglied den Vorsitz. -/
theorem vorsitz_reihenfolge_unveraendert (j : Nat) : vorsitzRang (j + 3) = vorsitzRang j := by
  unfold vorsitzRang sollMitglieder
  omega

/-- Art 148g Abs 4 Satz 1: Scheidet ein Mitglied vorzeitig aus, hat jene im Nationalrat vertretene Partei, die es namhaft gemacht
    hat, ein neues Mitglied namhaft zu machen. Die Pflicht trifft diese Partei (`ja`), eine andere Partei nicht (`nein`); ist die
    Partei nicht mehr im Nationalrat vertreten, sagt der Text nichts (`offen`).
    @key art148g/abs4/satz1 -/
def nachfolgeNamhaftmachung (ausscheidendesMitgliedNamhaftGemachtVon diePartei : Nat) (imNationalratVertreten : Bool) : Wertung :=
  if ausscheidendesMitgliedNamhaftGemachtVon = diePartei then (if imNationalratVertreten then .ja else .offen) else .nein

/-- Alle drei Ausgänge. -/
theorem nachfolge_beispiele :
    nachfolgeNamhaftmachung 1 1 true = .ja ∧ nachfolgeNamhaftmachung 1 2 true = .nein ∧
    nachfolgeNamhaftmachung 1 1 false = .offen ∧ nachfolgeNamhaftmachung 1 2 false = .nein := by
  decide

/-- Art 148g Abs 4 Satz 2: Die Neuwahl für den Rest der Funktionsperiode: Die Zahl der Tage vom Tag der Neuwahl bis zum Jahrestag des
    Beginns, an dem die ursprüngliche Periode endet; die Periode wird nicht verlängert.
    @key art148g/abs4/satz2 -/
def restdauerTage (periodenbeginn neuwahltag : Datum) : Nat :=
  (periodenbeginn.plusJahre 6).toTag - neuwahltag.toTag

/-- Am Beginn sechs Jahre (2191 Tage, ein Schalttag 2028), am letzten Tag ein Tag, am Jahrestag und
    danach keiner. -/
theorem restdauer_beispiele :
    restdauerTage ⟨2024, 10, 24⟩ ⟨2030, 10, 23⟩ = 1 ∧ restdauerTage ⟨2024, 10, 24⟩ ⟨2030, 10, 24⟩ = 0 ∧
    restdauerTage ⟨2024, 10, 24⟩ ⟨2030, 10, 25⟩ = 0 ∧
    restdauerTage ⟨2024, 10, 24⟩ ⟨2024, 10, 24⟩ = 2191 := by
  decide +kernel

/-- Art 148g Abs 4 Satz 3: Bis zur allfälligen Erlassung einer neuen Geschäftsverteilung ist die geltende Geschäftsverteilung auf
    das neue Mitglied sinngemäß anzuwenden. Danach regelt der Satz nichts mehr (`nein`).
    @key art148g/abs4/satz3 -/
def geltendeGeschaeftsverteilungAnwendbar (neueGeschaeftsverteilungErlassen : Bool) : Wertung :=
  Wertung.ofBool (!neueGeschaeftsverteilungErlassen)

/-- Beide Seiten. -/
theorem geschaeftsverteilung_beispiele :
    geltendeGeschaeftsverteilungAnwendbar false = .ja ∧ geltendeGeschaeftsverteilungAnwendbar true = .nein := by
  decide

/-! ## Wählbarkeit, Unvereinbarkeit und Verantwortlichkeit (Art 148g Abs 5 und 6) -/

/-- Die Eigenschaften einer Person, die Mitglied der Volksanwaltschaft sein soll (Art 148g Abs 5). -/
structure Anwaerter where
  /-- Ist sie zum Nationalrat wählbar? Wertung. -/
  waehlbarZumNationalrat : Wertung := .offen
  /-- Hat sie Kenntnisse der Organisation und Funktionsweise der Verwaltung? Wertung. -/
  kenntnisseVerwaltung : Wertung := .offen
  /-- Hat sie Kenntnisse auf dem Gebiet der Menschenrechte? Wertung. -/
  kenntnisseMenschenrechte : Wertung := .offen
  /-- Gehört sie einem allgemeinen Vertretungskörper an? Wertung. -/
  gehoertAllgemeinemVertretungskoerperAn : Wertung := .offen
  /-- Gehört sie dem Europäischen Parlament an? -/
  gehoertEuropaparlamentAn : Bool
  /-- Ist sie Mitglied der Bundesregierung? -/
  mitgliedBundesregierung : Bool
  /-- Ist sie Mitglied einer Landesregierung? -/
  mitgliedLandesregierung : Bool
  /-- Übt sie einen anderen Beruf aus? Wertung. -/
  uebtAnderenBerufAus : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 148g Abs 5: Mitglieder müssen zum Nationalrat wählbar sein und Kenntnisse der Organisation und Funktionsweise der Verwaltung
    und auf dem Gebiet der Menschenrechte haben (Satz 1); sie dürfen während ihrer Amtstätigkeit weder einem allgemeinen
    Vertretungskörper noch dem Europäischen Parlament angehören, nicht Mitglied der Bundesregierung oder einer Landesregierung
    sein und keinen anderen Beruf ausüben (Satz 2). Kleene-Verknüpfung: ein feststehender Mangel schlägt offene Merkmale.
    @key art148g/abs5/satz1
    @key art148g/abs5/satz2 -/
def voraussetzungenErfuellt (a : Anwaerter) : Wertung :=
  Wertung.und a.waehlbarZumNationalrat
    (Wertung.und a.kenntnisseVerwaltung
      (Wertung.und a.kenntnisseMenschenrechte
        (Wertung.und (Wertung.nicht a.gehoertAllgemeinemVertretungskoerperAn)
          (Wertung.und (Wertung.nicht (Wertung.ofBool a.gehoertEuropaparlamentAn))
            (Wertung.und (Wertung.nicht (Wertung.ofBool a.mitgliedBundesregierung))
              (Wertung.und (Wertung.nicht (Wertung.ofBool a.mitgliedLandesregierung))
                (Wertung.nicht a.uebtAnderenBerufAus)))))))

/-- Ein Beispiel, in dem alles erfüllt ist. -/
def beispielGeeignet : Anwaerter :=
  { waehlbarZumNationalrat := .ja, kenntnisseVerwaltung := .ja, kenntnisseMenschenrechte := .ja,
    gehoertAllgemeinemVertretungskoerperAn := .nein, gehoertEuropaparlamentAn := false, mitgliedBundesregierung := false,
    mitgliedLandesregierung := false, uebtAnderenBerufAus := .nein }

/-- Jedes Merkmal einzeln: erfüllt `ja`; ein einzelner Mangel `nein`, auch wenn andere Kenntnisse offen sind; die Voreinstellung
    (nichts entschieden) ist `offen`. -/
theorem voraussetzungen_beispiele :
    voraussetzungenErfuellt beispielGeeignet = .ja ∧
    voraussetzungenErfuellt { beispielGeeignet with waehlbarZumNationalrat := .nein } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with kenntnisseVerwaltung := .nein } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with kenntnisseMenschenrechte := .nein } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with gehoertAllgemeinemVertretungskoerperAn := .ja } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with gehoertEuropaparlamentAn := true } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with mitgliedBundesregierung := true } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with mitgliedLandesregierung := true } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with uebtAnderenBerufAus := .ja } = .nein ∧
    voraussetzungenErfuellt { beispielGeeignet with kenntnisseVerwaltung := .offen } = .offen ∧
    voraussetzungenErfuellt { beispielGeeignet with kenntnisseVerwaltung := .offen, gehoertEuropaparlamentAn := true } = .nein ∧
    voraussetzungenErfuellt { gehoertEuropaparlamentAn := false, mitgliedBundesregierung := false, mitgliedLandesregierung := false } =
      .offen := by
  decide

/-- Art 148g Abs 6: Jedes Mitglied der Volksanwaltschaft ist hinsichtlich der Verantwortlichkeit gemäß Art 142 den Mitgliedern der
    Bundesregierung gleichgestellt: Der Anklagefall ist der der Bundesregierungsmitglieder (Art 142 Abs 2 lit b).
    @key art148g/abs6 -/
def anklagefallVolksanwalt : VfGHAnklage.Fall := .bundesregierungGesetz

/-- Die Anklage beschließt der Nationalrat, wie bei den Mitgliedern der Bundesregierung (Art 142 Abs 2 lit b). -/
theorem verantwortlichkeit_wie_bundesregierung :
    VfGHAnklage.anklageorgane anklagefallVolksanwalt = [.nationalrat] ∧
    VfGHAnklage.buchstabe anklagefallVolksanwalt = .b := by
  decide

/-! ## Bedienstete, Beirat und Rentenkommission (Art 148h) -/

/-- Das Personal der Volksanwaltschaft. -/
inductive Personal where
  /-- Ein Beamter. -/
  | beamter
  /-- Eine Hilfskraft. -/
  | hilfskraft
  deriving DecidableEq, Repr

/-- Wer ernennt. -/
inductive Ernenner where
  /-- Der Bundespräsident, auf Vorschlag und unter Gegenzeichnung des Vorsitzenden der Volksanwaltschaft. -/
  | bundespraesident
  /-- Der Vorsitzende der Volksanwaltschaft allein. -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- Art 148h Abs 1 Satz 1 bis 4: Die Beamten ernennt der Bundespräsident auf Vorschlag und unter Gegenzeichnung des Vorsitzenden;
    er kann den Vorsitzenden ermächtigen, Beamte bestimmter Kategorien zu ernennen; die Hilfskräfte ernennt der Vorsitzende. Der
    Vorsitzende ist insoweit oberstes Verwaltungsorgan und übt diese Befugnisse allein aus.
    @key art148h/abs1/satz1
    @key art148h/abs1/satz2
    @key art148h/abs1/satz3
    @key art148h/abs1/satz4 -/
def ernennungDurch (p : Personal) (ermaechtigtFuerDieKategorie : Bool) : Ernenner :=
  match p with
  | .beamter => if ermaechtigtFuerDieKategorie then .vorsitzender else .bundespraesident
  | .hilfskraft => .vorsitzender

/-- Alle Ausgänge: Beamte mit und ohne Ermächtigung, Hilfskräfte unabhängig von ihr. -/
theorem ernennung_beispiele :
    ernennungDurch .beamter false = .bundespraesident ∧ ernennungDurch .beamter true = .vorsitzender ∧
    ernennungDurch .hilfskraft false = .vorsitzender ∧ ernennungDurch .hilfskraft true = .vorsitzender := by
  decide

/-- Wer übt die Diensthoheit aus (Art 148h Abs 2)? -/
inductive Stelle where
  /-- Der Vorsitzende der Volksanwaltschaft. -/
  | vorsitzender
  /-- Ein anderes Mitglied der Volksanwaltschaft. -/
  | anderesMitglied
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148h Abs 2: Die Diensthoheit des Bundes gegenüber den bei der Volksanwaltschaft Bediensteten wird vom Vorsitzenden
    ausgeübt. Für die anderen Mitglieder und andere Stellen sagt der Text nichts (`offen`).
    @key art148h/abs2 -/
def uebtDiensthoheitAus : Stelle → Wertung
  | .vorsitzender => .ja
  | .anderesMitglied => .offen
  | .andere => .offen

/-- Alle Stellen. -/
theorem diensthoheit_beispiele :
    uebtDiensthoheitAus .vorsitzender = .ja ∧ uebtDiensthoheitAus .anderesMitglied = .offen ∧
    uebtDiensthoheitAus .andere = .offen := by
  decide

/-- Die Funktion im Menschenrechtsbeirat (Art 148h Abs 3 Satz 2 und 4). -/
inductive Beiratsfunktion where
  /-- Vorsitzender. -/
  | vorsitzender
  /-- Stellvertretender Vorsitzender. -/
  | stellvertreter
  /-- Sonstiges Mitglied. -/
  | mitglied
  /-- Ersatzmitglied. -/
  | ersatzmitglied
  deriving DecidableEq, Repr

/-- Art 148h Abs 3 Satz 4: Der Vorsitzende, der stellvertretende Vorsitzende und die sonstigen Mitglieder des Menschenrechtsbeirats
    sind in Ausübung ihrer Tätigkeit an keine Weisungen gebunden (`nein`). Die Ersatzmitglieder nennt der Satz nicht (`offen`).
    @key art148h/abs3/satz4 -/
def weisungsgebunden : Beiratsfunktion → Wertung
  | .vorsitzender => .nein
  | .stellvertreter => .nein
  | .mitglied => .nein
  | .ersatzmitglied => .offen

/-- Alle vier Funktionen. -/
theorem beirat_beispiele :
    weisungsgebunden .vorsitzender = .nein ∧ weisungsgebunden .stellvertreter = .nein ∧ weisungsgebunden .mitglied = .nein ∧
    weisungsgebunden .ersatzmitglied = .offen := by
  decide

/-- Art 148h Abs 4: Die Volksanwaltschaft hat eine weisungsfreie Rentenkommission einzurichten; dieser haben jedenfalls Vertreter
    von Opferhilfeorganisationen anzugehören. Weisungsfreiheit ist nötig (`nein`, wenn sie fehlt); kein Vertreter ist ein Mangel
    (`nein`), zwei oder mehr erfüllen die Mehrzahl (`ja`), bei einem sagt der Text nichts (`offen`).
    @key art148h/abs4/satz1
    @key art148h/abs4/satz2 -/
def rentenkommissionKorrekt (weisungsfrei : Bool) (vertreterVonOpferhilfeorganisationen : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool weisungsfrei)
    (if vertreterVonOpferhilfeorganisationen = 0 then .nein else if vertreterVonOpferhilfeorganisationen = 1 then .offen else .ja)

/-- Alle Ausgänge: weisungsfrei oder nicht, keiner, einer, zwei Vertreter. -/
theorem rentenkommission_beispiele :
    rentenkommissionKorrekt true 2 = .ja ∧ rentenkommissionKorrekt true 5 = .ja ∧ rentenkommissionKorrekt true 1 = .offen ∧
    rentenkommissionKorrekt true 0 = .nein ∧ rentenkommissionKorrekt false 2 = .nein ∧ rentenkommissionKorrekt false 0 = .nein := by
  decide

/-- Art 148h Abs 5 Satz 2: Die Beschlussfassung über die Geschäftsordnung und die Geschäftsverteilung erfordert Einstimmigkeit der
    Mitglieder der Volksanwaltschaft: alle im Amt befindlichen Mitglieder stimmen zu. `imAmt` ist die aktuelle Zahl der
    Mitglieder (normal drei, bei vorzeitigem Ausscheiden bis zur Nachfolge weniger); ohne Mitglied gibt es keinen Beschluss.
    @key art148h/abs5/satz2 -/
def einstimmig (imAmt zustimmende : Nat) : Bool := decide (0 < imAmt) && zustimmende == imAmt

/-- Beidseitig: bei drei Mitgliedern reichen zwei nicht, drei schon; bei vorzeitigem Ausscheiden genügen alle zwei verbliebenen. -/
theorem einstimmig_grenzen :
    einstimmig 3 3 = true ∧ einstimmig 3 2 = false ∧ einstimmig 3 0 = false ∧ einstimmig 3 4 = false ∧
    einstimmig 2 2 = true ∧ einstimmig 2 1 = false ∧ einstimmig 1 1 = true ∧ einstimmig 0 0 = false := by
  decide

/-! ## Die Länder (Art 148i) -/

/-- Die Rechtsform einer Landesregelung. -/
inductive Rechtsform where
  /-- Landesverfassungsgesetz. -/
  | landesverfassungsgesetz
  /-- Einfaches Landesgesetz. -/
  | landesgesetz
  /-- Eine andere Regelung. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 148i Abs 1 und 2: Durch Landesverfassungsgesetz können die Länder die Volksanwaltschaft auch für den Bereich der
    Verwaltung des Landes für zuständig erklären (Abs 1) beziehungsweise für gleichartige Einrichtungen des Landes eine dem
    Art 148f entsprechende Regelung treffen (Abs 2). Die Ermächtigung nennt das Landesverfassungsgesetz (`ja`); für andere
    Rechtsformen sagt der Text nichts (`offen`).
    @key art148i/abs1
    @key art148i/abs2 -/
def ermaechtigungGedeckt : Rechtsform → Wertung
  | .landesverfassungsgesetz => .ja
  | _ => .offen

/-- Art 148i Abs 3: Ein Land, das hinsichtlich der Aufgaben nach Art 148a Abs 3 Z 1 bis 3 von der Ermächtigung des Abs 1 nicht
    Gebrauch macht, hat durch Landesverfassungsgesetz eine Einrichtung mit gleichartigen Aufgaben für die Landesverwaltung zu
    schaffen und dafür den Art 148c und 148d entsprechende Regelungen zu treffen. Die Pflicht ist erfüllt, wenn das Land die
    Volksanwaltschaft durch Landesverfassungsgesetz für die Aufgaben zuständig erklärt hat, oder wenn es durch Landesverfassungsgesetz
    eine eigene Einrichtung geschaffen und die Regelungen nach Art 148c und 148d getroffen hat.
    @key art148i/abs3 -/
def landespflichtErfuellt (volksanwaltschaftDurchLandesverfassungsgesetzZustaendig eigeneEinrichtungDurchLandesverfassungsgesetz
    regelungenWieArt148cUnd148d : Bool) : Bool :=
  volksanwaltschaftDurchLandesverfassungsgesetzZustaendig ||
    (eigeneEinrichtungDurchLandesverfassungsgesetz && regelungenWieArt148cUnd148d)

/-- Alle Ausgänge: Zuständigerklärung genügt allein; eigene Einrichtung nur mit den Regelungen; weder noch ist Pflichtverletzung. -/
theorem land_pflicht_beispiele :
    landespflichtErfuellt true false false = true ∧ landespflichtErfuellt false true true = true ∧
    landespflichtErfuellt false true false = false ∧ landespflichtErfuellt false false true = false ∧
    landespflichtErfuellt false false false = false ∧
    ermaechtigungGedeckt .landesverfassungsgesetz = .ja ∧ ermaechtigungGedeckt .landesgesetz = .offen ∧
    ermaechtigungGedeckt .andere = .offen := by
  decide

end AustrianLawLean.BVG.VolksanwaltschaftOrganisation
