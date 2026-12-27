import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.SchZG.Schuljahr
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiederholungsprüfung und Semesterprüfung: wer, wann, wie oft (§§ 23, 23a, 23b SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 23 (`NOR40281990`, seit 3. Dezember 2026), § 23a (`NOR40244999`), § 23b (`NOR40264627`).

Ab 1. August 2027 gilt § 23a neu (`NOR40275509`, hier ohne Änderung in der Sache), ab 1. September 2027 § 23b (`NOR40281991`).

* **Höchstens zwei Fünfer:** Mit einem oder zwei „Nicht genügend“ gibt es Wiederholungsprüfungen. Bei mehr nur, wenn höchstens zwei davon einem Übertritt in eine andere Schulart entgegenstehen.
* **Termin:** die ersten beiden Schultage. Die Schule kann Donnerstag und Freitag davor beschließen.
* **Maturaklasse:** Seit 3. Dezember 2026 kann man zwei Fächer noch vor der Klausur ausbessern, vorher eines.
* **Nach einer Nachtragsprüfung** gibt es in diesem Fach keine Wiederholungsprüfung.
* **Semesterprüfung in der semestrierten Oberstufe:** in Pflichtfächern zwei Antritte, meist höchstens „Befriedigend“.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VwGH: § 23: 10 und 9 Treffer, §§ 23a und 23b keiner. Beim VfGH keiner. Beim BVwG: § 23: 43, sonst keiner. Beim BVwG sind 42 Entscheidungen zu §§ 18 bis 24 seit Juni 2025 geladen und nach Stichworten durchgesehen; ausgewertet sind die hier und in den Nachbarmodulen genannten.

* **VwGH 94/10/0056, 27. 11. 1995** (`ECLI:AT:VWGH:1995:1994100056.X02`): Das Gesetz kennt »keine formelle, einem Rechtszug unterliegende Entscheidung betreffend die Zulassung zu einer Wiederholungsprüfung«. Bekämpfen kann man erst die Entscheidung über das Aufsteigen.
* **BVwG W128 2317465-1, 13. 8. 2025** (`ECLI:AT:BVWG:2025:W128.2317465.1.00`): Der Widerspruch gegen einen Fünfer ist auch zulässig, wenn der Schüler danach nur »zu einer Wiederholungsprüfung in „Mathematik“ antreten« müsste. Er muss nicht schon zum Aufsteigen führen.
* **VwGH 95/10/0086, 6. 5. 1996** (`ECLI:AT:VWGH:1996:1995100086.X04`): Unterrichtet der Beisitzer das Fach nicht, »hindert« das die Bestellung nicht; § 23 Abs 6 sagt nur „sollen“.

## Zweifel

* **Übertritt aus der Volksschule (§ 23 Abs 2):** Abs 1 nimmt Grundschule und Klassenlehrersystem aus, Abs 2 wiederholt das nicht: `offen`.
* **Nicht bestandene Vorausprüfung (§ 23b Abs 7):** Bis 31. August 2027 kann sich „Wegen vorgetäuschter Leistungen“ auf beide Fälle beziehen oder nur auf „nicht“. Nach einem gewöhnlichen „Nicht genügend“ ist ein neuer Versuch deshalb `offen`.
* **Terminverlust (§ 23a Abs 9):** Wer eine Semesterprüfung ohne Rechtfertigung versäumt, hat im Modell einen Antritt verbraucht.
* **Wechsel in die Mittelschule (§ 23 Abs 3):** Vom Gymnasium dorthin braucht es weder gleiche Bildungshöhe noch einen anderen Schulort.

## Nicht modelliert

* @nicht-modelliert 10009600/p23/abs1d/satz1: Die Berechtigung zum Aufsteigen bleibt; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p23/abs2/satz2: Vermerk im Zeugnis.
* @nicht-modelliert 10009600/p23/abs3/satz2: Vermerk im Zeugnis.
* @nicht-modelliert 10009600/p23/abs5: Umfang und Form der Prüfung.
* @nicht-modelliert 10009600/p23/abs6: Prüfer, Beisitzer, Aufzeichnung.
* @nicht-modelliert 10009600/p23a/abs2: Wer prüft.
* @nicht-modelliert 10009600/p23a/abs3/satz1: Die Prüfung findet auf Antrag statt.
* @nicht-modelliert 10009600/p23a/abs3/satz2: Wer den Termin festlegt.
* @nicht-modelliert 10009600/p23a/abs3/satz4: Teilnahme am Unterricht der höheren Stufe bis zur Prüfung.
* @nicht-modelliert 10009600/p23a/abs4: Zurechnung zum Semester, Auslandsaufenthalt.
* @nicht-modelliert 10009600/p23a/abs5: Termine in der letzten Schulstufe.
* @nicht-modelliert 10009600/p23a/abs6/satz1: Aufgaben und Form der Prüfung.
* @nicht-modelliert 10009600/p23a/abs7: Stoff der Prüfung.
* @nicht-modelliert 10009600/p23a/abs8/satz1: Wer beurteilt.
* @nicht-modelliert 10009600/p23a/abs8/satz3: Welche Regeln über Noten gelten.
* @nicht-modelliert 10009600/p23a/abs8/satz4: Neues Semesterzeugnis.
* @nicht-modelliert 10009600/p23a/abs9/satz1: Neuer Termin bei gerechtfertigter Verhinderung, „möglichst zeitnah“.
* @nicht-modelliert 10009600/p23a/abs10: Aufzeichnungen.
* @nicht-modelliert 10009600/p23a/abs11: Sonderregeln an Schulen mit einer Festlegung nach § 36a Abs 1a.
* @nicht-modelliert 10009600/p23b/abs2: Wer prüft.
* @nicht-modelliert 10009600/p23b/abs3: Termin auf Antrag.
* @nicht-modelliert 10009600/p23b/abs4: Stoff der Prüfung.
* @nicht-modelliert 10009600/p23b/abs5: Die Note gilt als Semesternote.
* @nicht-modelliert 10009600/p23b/abs6: Zeugnis über die Prüfung.
* @nicht-modelliert 10009600/p23b/abs8: Welche Regeln über Noten gelten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 23, 23a, 23b SchUG: Zulassung und Termine der Wiederholungsprüfung, Semesterprüfung und ihre Wiederholung | `wiederholungspruefung_herbst_2027`, `hoechstens_zwei`, `semesterpruefung_wiederholen`, `semesternote_gedeckelt`

namespace AustrianLawLean.SchUG.Wiederholungspruefung

open AustrianLawLean.Grundlagen (Datum Bundesland)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.SchUG.Aufsteigen (Note)

/-! ### Wer antreten darf (§ 23 Abs 1, 1d, 2 und 4) -/

/-- Ein „Nicht genügend“ im Jahreszeugnis. -/
structure Fuenfer where
  /-- Fach mit Leistungsniveaus, beurteilt nach dem höheren. -/
  hoeheresNiveau : Bool
  /-- Die Note stammt aus einer Nachtragsprüfung. -/
  ausNachtragspruefung : Bool
  /-- Die Note steht dem geplanten Übertritt in eine andere Schulart oder dem Abschluss der 8. Schulstufe entgegen. -/
  hindertUebertritt : Bool
  deriving DecidableEq, Repr

/-- Klassen, soweit § 23 Abs 1 sie unterscheidet. -/
inductive Klasse where
  | grundschule
  /-- Sonderschule mit Klassenlehrersystem. -/
  | sonderschuleKlassenlehrer
  /-- 10. bis 13. Schulstufe an einer Schule mit semestrierter Oberstufe. -/
  | semestrierteOberstufe
  | andere
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Z 1 bis 3: Zählt dieser Fünfer für die Wiederholungsprüfung? Ein Fünfer nach dem höheren Leistungsniveau nur in der letzten Stufe der Schulart; sonst steigt der Schüler auf und wechselt ins niedrigere Niveau (§ 25 Abs 5).
    * @key 10009600/p23/abs1/z1
    * @key 10009600/p23/abs1/z2
    * @key 10009600/p23/abs1/z3 -/
def Fuenfer.zaehlt (letzteStufe : Bool) (f : Fuenfer) : Bool := !f.hoeheresNiveau || letzteStufe

/-- Warum eine Wiederholungsprüfung in einem Pflichtgegenstand möglich ist oder nicht. -/
inductive Zulassung where
  /-- § 23 Abs 1: ein oder zwei Fünfer. -/
  | ja
  /-- § 23 Abs 2: Mehr als zwei Fünfer, aber höchstens zwei hindern den Übertritt oder den Abschluss der 8. Schulstufe. Nur in diesen Fächern. -/
  | nurFuerUebertritt
  /-- In dieser Klasse gibt es keine Wiederholungsprüfung. -/
  | nichtInDieserKlasse
  | keinFuenfer
  | zuVieleFuenfer
  /-- § 23 Abs 2 in der Grundschule oder in einer Sonderschule mit Klassenlehrersystem: Abs 1 nimmt sie aus, Abs 2 schweigt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2: Darf der Schüler Wiederholungsprüfungen ablegen? `z`: alle Fünfer in Pflichtgegenständen. `uebertrittGeplant`: Er will in eine andere Schulart übertreten oder braucht den Abschluss der 8. Schulstufe.
    * @key 10009600/p23/abs1/satz1
    * @key 10009600/p23/abs1/satz2
    * @key 10009600/p23/abs1/s1
    * @key 10009600/p23/abs2/satz1
    * @key 10009600/p23/abs2/satz3 -/
def zulassung (k : Klasse) (letzteStufe uebertrittGeplant : Bool) (z : List Fuenfer) : Zulassung :=
  let zaehlende := (z.filter (Fuenfer.zaehlt letzteStufe)).length
  let hindernd := (z.filter (·.hindertUebertritt)).length
  let abs2 := uebertrittGeplant && decide (3 ≤ z.length ∧ 1 ≤ hindernd ∧ hindernd ≤ 2)
  match k with
  | .semestrierteOberstufe => .nichtInDieserKlasse
  | .grundschule | .sonderschuleKlassenlehrer => if abs2 then .offen else .nichtInDieserKlasse
  | .andere =>
    if 1 ≤ zaehlende ∧ zaehlende ≤ 2 then .ja
    else if abs2 then .nurFuerUebertritt
    else if zaehlende = 0 then .keinFuenfer
    else .zuVieleFuenfer

/-- § 23 Abs 1d Satz 2: Ist die Prüfung in diesem Fach möglich, wenn der Schüler grundsätzlich antreten darf? Nicht, wenn die Note aus einer Nachtragsprüfung stammt. Bei Abs 2 nur in einem Fach, das den Übertritt hindert.
    * @key 10009600/p23/abs1d/satz2 -/
def fachMoeglich (letzteStufe : Bool) (zul : Zulassung) (f : Fuenfer) : Wertung :=
  und (ofBool (!f.ausNachtragspruefung)) (match zul with
    | .ja => ofBool (f.zaehlt letzteStufe)
    | .nurFuerUebertritt => ofBool f.hindertUebertritt
    | .offen => und .offen (ofBool f.hindertUebertritt)
    | .nichtInDieserKlasse | .keinFuenfer | .zuVieleFuenfer => .nein)

/-- § 23 Abs 4: Darf der Schüler in so vielen Freigegenständen mit „Nicht genügend“ antreten? In einem oder zwei, zusätzlich zu den Pflichtgegenständen.
    * @key 10009600/p23/abs4 -/
def freigegenstaendeErlaubt (zahl : Nat) : Bool := decide (1 ≤ zahl ∧ zahl ≤ 2)

/-- § 23 Abs 3: ein Schulwechsel vor der Wiederholungsprüfung. -/
structure Schulwechsel where
  andereSchulart : Bool
  andererSchulort : Bool
  gleicheOderGroessereBildungshoehe : Bool
  /-- Wechsel von der allgemeinbildenden höheren Schule in die Mittelschule. -/
  ahsNachMittelschule : Bool
  deriving DecidableEq, Repr

/-- § 23 Abs 3: Darf die Wiederholungsprüfung an der neuen Schule stattfinden? Das Modell liest den Wechsel von der AHS in die Mittelschule als eigenen Fall, der weder Bildungshöhe noch Schulort braucht; er ist immer auch ein Wechsel der Schulart.
    * @key 10009600/p23/abs3/satz1 -/
def anNeuerSchule (w : Schulwechsel) : Bool :=
  ((w.andereSchulart || w.andererSchulort) && w.gleicheOderGroessereBildungshoehe) || w.ahsNachMittelschule

/-! ### Termine der Wiederholungsprüfung (§ 23 Abs 1a bis 1c) -/

/-- § 2 Abs 1 SchZG: Der Montag im September, an dem das Schuljahr beginnt. -/
def schulbeginn (bl : Bundesland) (jahr : Nat) : Datum :=
  ⟨jahr, 9, SchZG.Schuljahr.schulbeginnTag bl (1 + (7 - (Datum.wochentag ⟨jahr, 9, 1⟩)) % 7)⟩

/-- Was das Schulforum oder der Schulgemeinschaftsausschuss zum Termin beschlossen hat. -/
inductive Beschluss where
  | keiner
  /-- „auch“: Donnerstag und Freitag vor Schulbeginn kommen dazu. -/
  | auchVorher
  /-- „nur“: allein Donnerstag und Freitag vor Schulbeginn. Der Beschluss kann auch nur einen dieser Tage nennen. -/
  | nurVorher
  deriving DecidableEq, Repr

/-- § 23 Abs 1a Satz 1 und Abs 1c: An welchen Tagen die Wiederholungsprüfungen stattfinden: am ersten und zweiten Schultag, nach Beschluss am Donnerstag und Freitag davor.
    * @key 10009600/p23/abs1a/satz1
    * @key 10009600/p23/abs1c -/
def pruefungstage (bl : Bundesland) (jahr : Nat) (b : Beschluss) : List Datum :=
  let montag := schulbeginn bl jahr
  let vorher := [Datum.ofTag (montag.toTag - 4), Datum.ofTag (montag.toTag - 3)]
  let nachher := [montag, montag.plusTage 1]
  match b with
  | .keiner => nachher
  | .auchVorher => vorher ++ nachher
  | .nurVorher => vorher

/-- § 23 Abs 1b Satz 1: An ganzjährigen Berufsschulen geht es auch von Mittwoch bis Freitag der ersten Schulwoche.
    * @key 10009600/p23/abs1b/satz1 -/
def zusatztageBerufsschule (bl : Bundesland) (jahr : Nat) : List Datum :=
  let montag := schulbeginn bl jahr
  [montag.plusTage 2, montag.plusTage 3, montag.plusTage 4]

/-- § 23 Abs 1b Satz 2: Liegt die Prüfung an einer Berufsschule mit Lehrgängen im erlaubten Zeitraum? Frühestens zwei Wochen nach dem Ende des Lehrgangs, spätestens zu Beginn des nächsten.
    * @key 10009600/p23/abs1b/satz2 -/
def lehrgangsterminErlaubt (lehrgangsende naechsterLehrgang pruefung : Datum) : Bool :=
  decide (lehrgangsende.toTag + 14 ≤ pruefung.toTag) && Datum.le pruefung naechsterLehrgang

/-- § 23 Abs 1a Satz 2: In wie vielen Pflichtgegenständen der Maturaklasse die Prüfung schon vor der Klausur möglich ist. Seit 3. Dezember 2026 in zwei, davor in einem.
    * @key 10009600/p23/abs1a/satz2 -/
def vorKlausurMoeglich (tag : Datum) (antrag : Bool) (gegenstaende : Nat) : Bool :=
  antrag && decide (1 ≤ gegenstaende) && decide (gegenstaende ≤ if Datum.lt tag ⟨2026, 12, 3⟩ then 1 else 2)

/-! ### Semesterprüfung in der semestrierten Oberstufe (§ 23a) -/

/-- § 23a Abs 1: Wie oft der Schüler schon angetreten ist und in welchem Fach.
    `pflichtgegenstand`: sonst ein Freigegenstand. `nichtBestanden`: nicht oder mit „Nicht genügend“ beurteilte Antritte. Auch ein ungerechtfertigt versäumter Termin verbraucht einen Antritt (Abs 9). -/
structure Antritte where
  pflichtgegenstand : Bool
  nichtBestanden : Nat
  ungerechtfertigtVersaeumt : Nat
  deriving DecidableEq, Repr

/-- § 23a Abs 1 und 9: Ist noch ein Antritt möglich? In einem Pflichtgegenstand gibt es zwei, in einem Freigegenstand einen.
    * @key 10009600/p23a/abs1/satz1
    * @key 10009600/p23a/abs1/satz2
    * @key 10009600/p23a/abs1/satz3
    * @key 10009600/p23a/abs9/satz2 -/
def Antritte.nochEiner (a : Antritte) : Bool :=
  decide (a.nichtBestanden + a.ungerechtfertigtVersaeumt < if a.pflichtgegenstand then 2 else 1)

/-- § 23a Abs 3: Liegt die Wiederholung einer Semesterprüfung im erlaubten Zeitraum? Frühestens zwei Wochen nach dem ersten Antritt, spätestens vier Wochen nach dem letzten Tag der Wiederholungsprüfungen. Fällt dieses Ende auf einen freien Tag, ist der nächste Werktag `offen`. Die letzte Schulstufe hat eigene Termine (Abs 5).
    * @key 10009600/p23a/abs3/satz3 -/
def wiederholungsterminErlaubt (ersterAntritt letzterTagWiederholungspruefungen termin : Datum) : Wertung :=
  und (ofBool (decide (ersterAntritt.toTag + 14 ≤ termin.toTag)))
    ((Rueckwaertsfrist.mitOderOhneVerlaengerung (letzterTagWiederholungspruefungen.toTag + 28)).rechtzeitig termin.toTag)

/-- § 23a Abs 8: Welche Semesternote nach der Semesterprüfung höchstens möglich ist. `rechnerisch`: die Note, die sich aus der Prüfung und den Leistungen des Semesters ergibt. `ausnahme`: unverschuldet versäumte Nachtragsprüfung oder unverschuldet versäumter praktischer Unterricht.
    * @key 10009600/p23a/abs8/satz2 -/
def semesternote (ausnahme : Bool) (rechnerisch : Note) : Note :=
  if !ausnahme && decide (rechnerisch.wert < 3) then .befriedigend else rechnerisch

/-- Art der Semesterprüfung. -/
inductive Pruefungsform where
  | muendlichOderGraphisch
  | praktisch
  /-- Schriftlich; `laengsteSchularbeit`: Dauer der längsten Schularbeit in Minuten, wenn der Lehrplan Schularbeiten vorsieht. -/
  | schriftlich (laengsteSchularbeit : Option Nat)
  deriving DecidableEq, Repr

/-- § 23a Abs 6: Ist diese Dauer in Minuten erlaubt? Mündlich und grafisch höchstens 30, praktisch höchstens 300, schriftlich höchstens 50. Bei Fächern mit Schularbeiten mindestens 50 und höchstens so lang wie die längste Schularbeit. „bis zu 300 Minuten“ liest das Modell als Höchstdauer.
    * @key 10009600/p23a/abs6/satz2
    * @key 10009600/p23a/abs6/satz3
    * @key 10009600/p23a/abs6/satz4 -/
def dauerErlaubt (minuten : Nat) : Pruefungsform → Bool
  | .muendlichOderGraphisch => decide (minuten ≤ 30)
  | .praktisch => decide (minuten ≤ 300)
  | .schriftlich none => decide (minuten ≤ 50)
  | .schriftlich (some laengste) => decide (50 ≤ minuten ∧ minuten ≤ laengste)

/-! ### Semesterprüfung im Voraus (§ 23b) -/

/-- Was bei einem früheren Antritt im selben Fach geschehen ist. -/
inductive Vorgeschichte where
  | keiner
  /-- Nicht beurteilt, weil die Leistung vorgetäuscht war. -/
  | vorgetaeuscht
  /-- Mit „Nicht genügend“ beurteilt, ohne Täuschung. -/
  | nichtGenuegend
  /-- Termin ohne Rechtfertigung versäumt. -/
  | ungerechtfertigtVersaeumt
  /-- Termin mit Rechtfertigung versäumt. -/
  | gerechtfertigtVersaeumt
  deriving DecidableEq, Repr

/-- § 23b Abs 7: Darf der Schüler nach dieser Vorgeschichte (noch einmal) antreten? Bis 31. August 2027 beginnt der Satz mit „Wegen vorgetäuschter Leistungen“. Ob er damit auch ein gewöhnliches „Nicht genügend“ sperrt, ist offen. Ab 1. September 2027 (`NOR40281991`) ist es klar gesperrt.
    * @key 10009600/p23b/abs7/satz1
    * @key 10009600/p23b/abs7/satz2
    * @key 10009600/p23b/abs7/satz3 -/
def nochmalsAntreten (tag : Datum) : Vorgeschichte → Wertung
  | .keiner | .gerechtfertigtVersaeumt => .ja
  | .vorgetaeuscht | .ungerechtfertigtVersaeumt => .nein
  | .nichtGenuegend => if Datum.lt tag ⟨2027, 9, 1⟩ then .offen else .nein

/-- § 23b: ein Antrag, ein Fach eines späteren Semesters vorab zu prüfen. -/
structure Vorausantrag where
  schulstufe : Nat
  /-- Mittlere oder höhere Schule mit mindestens drei Schulstufen. -/
  mindestensDreijaehrig : Bool
  bewegungUndSport : Bool
  /-- Um wie viele Semester das Fach voraus liegt. -/
  semesterVoraus : Nat
  vorgeschichte : Vorgeschichte
  deriving DecidableEq, Repr

/-- § 23b Abs 1 und 7: Darf der Schüler die Prüfung im Voraus ablegen? Ab der 10. Schulstufe, für die beiden folgenden Semester, nicht in Bewegung und Sport.
    * @key 10009600/p23b/abs1 -/
def Vorausantrag.erlaubt (tag : Datum) (a : Vorausantrag) : Wertung :=
  und (ofBool (decide (10 ≤ a.schulstufe) && a.mindestensDreijaehrig && !a.bewegungUndSport && decide (1 ≤ a.semesterVoraus ∧ a.semesterVoraus ≤ 2)))
    (nochmalsAntreten tag a.vorgeschichte)

/-! ### Sätze -/

/-- Beispiel: ein „Nicht genügend“ in einem Fach ohne Leistungsniveaus, nicht aus einer Nachtragsprüfung, das auch einen Übertritt hindert. -/
def beispielFuenfer : Fuenfer := ⟨false, false, true⟩

/-- **Herbst 2027:** In Burgenland, Niederösterreich und Wien sind die Wiederholungsprüfungen am 6. und 7. September, sonst am 13. und 14. September. Mit Beschluss der Schule sind sie am Donnerstag und Freitag davor. -/
theorem wiederholungspruefung_herbst_2027 :
    pruefungstage .wien 2027 .keiner = [⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩] ∧ pruefungstage .tirol 2027 .keiner = [⟨2027, 9, 13⟩, ⟨2027, 9, 14⟩] ∧
    pruefungstage .wien 2027 .nurVorher = [⟨2027, 9, 2⟩, ⟨2027, 9, 3⟩] ∧ pruefungstage .tirol 2027 .nurVorher = [⟨2027, 9, 9⟩, ⟨2027, 9, 10⟩] ∧
    pruefungstage .wien 2027 .auchVorher = [⟨2027, 9, 2⟩, ⟨2027, 9, 3⟩, ⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩] ∧
    zusatztageBerufsschule .wien 2027 = [⟨2027, 9, 8⟩, ⟨2027, 9, 9⟩, ⟨2027, 9, 10⟩] ∧
    schulbeginn .wien 2026 = ⟨2026, 9, 7⟩ ∧ schulbeginn .wien 2025 = ⟨2025, 9, 1⟩ ∧ schulbeginn .salzburg 2025 = ⟨2025, 9, 8⟩ := by decide +kernel

/-- **Drei Fünfer sind zu viele,** außer höchstens zwei davon stehen einem geplanten Übertritt entgegen. -/
theorem hoechstens_zwei :
    zulassung .andere false false [beispielFuenfer] = .ja ∧ zulassung .andere false false [beispielFuenfer, beispielFuenfer] = .ja ∧
    zulassung .andere false false [beispielFuenfer, beispielFuenfer, beispielFuenfer] = .zuVieleFuenfer ∧ zulassung .andere false true [beispielFuenfer, beispielFuenfer, beispielFuenfer] = .zuVieleFuenfer ∧
    zulassung .andere false true [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .nurFuerUebertritt ∧
    zulassung .andere false false [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .zuVieleFuenfer ∧
    zulassung .andere false false [] = .keinFuenfer ∧ zulassung .grundschule false false [beispielFuenfer] = .nichtInDieserKlasse ∧
    zulassung .sonderschuleKlassenlehrer false false [beispielFuenfer] = .nichtInDieserKlasse ∧
    zulassung .semestrierteOberstufe false false [beispielFuenfer] = .nichtInDieserKlasse := by decide

/-- **Mittelschule:** Ein Fünfer nach dem höheren Leistungsniveau zählt vor der letzten Klasse nicht mit; der Schüler steigt auf und wechselt das Niveau. In der letzten Klasse zählt er. -/
theorem hoeheres_niveau :
    zulassung .andere false false [{ beispielFuenfer with hoeheresNiveau := true }] = .keinFuenfer ∧ zulassung .andere true false [{ beispielFuenfer with hoeheresNiveau := true }] = .ja ∧
    zulassung .andere false false [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hoeheresNiveau := true }] = .ja ∧ zulassung .andere true false [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hoeheresNiveau := true }] = .zuVieleFuenfer := by decide

/-- **Nach einer Nachtragsprüfung** gibt es in diesem Fach keine Wiederholungsprüfung mehr. -/
theorem nach_nachtragspruefung (l : Bool) (z : Zulassung) (f : Fuenfer) (h : f.ausNachtragspruefung = true) : fachMoeglich l z f = .nein := by
  simp [fachMoeglich, h, ofBool, und]

example : fachMoeglich false .ja beispielFuenfer = .ja ∧ fachMoeglich false .ja { beispielFuenfer with ausNachtragspruefung := true } = .nein ∧
    fachMoeglich false .ja { beispielFuenfer with hoeheresNiveau := true } = .nein ∧ fachMoeglich false .nurFuerUebertritt beispielFuenfer = .ja ∧
    fachMoeglich false .nurFuerUebertritt { beispielFuenfer with hindertUebertritt := false } = .nein ∧ fachMoeglich false .zuVieleFuenfer beispielFuenfer = .nein ∧
    fachMoeglich false .nichtInDieserKlasse beispielFuenfer = .nein ∧ fachMoeglich false .keinFuenfer beispielFuenfer = .nein ∧
    fachMoeglich false .offen beispielFuenfer = .offen ∧ fachMoeglich false .offen { beispielFuenfer with hindertUebertritt := false } = .nein := by decide

/-- **Volksschule:** Drei Fünfer, zwei davon hindern den Übertritt: Ob § 23 Abs 2 hier eine Wiederholungsprüfung erlaubt, ist offen. In der semestrierten Oberstufe gibt es stattdessen Semesterprüfungen. -/
theorem uebertritt_aus_der_volksschule_offen :
    zulassung .grundschule false true [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .offen ∧
    zulassung .sonderschuleKlassenlehrer false true [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .offen ∧
    zulassung .andere false true [beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }, { beispielFuenfer with hindertUebertritt := false }] = .nurFuerUebertritt ∧
    zulassung .grundschule false true [beispielFuenfer, beispielFuenfer] = .nichtInDieserKlasse ∧
    zulassung .semestrierteOberstufe false true [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .nichtInDieserKlasse ∧
    zulassung .andere false true [{ beispielFuenfer with hoeheresNiveau := true }, { beispielFuenfer with hoeheresNiveau := true }, { beispielFuenfer with hoeheresNiveau := true, hindertUebertritt := false }] = .nurFuerUebertritt ∧
    zulassung .andere false true [{ beispielFuenfer with hindertUebertritt := false }, { beispielFuenfer with hindertUebertritt := false }, { beispielFuenfer with hindertUebertritt := false }] = .zuVieleFuenfer := by decide

example : freigegenstaendeErlaubt 1 = true ∧ freigegenstaendeErlaubt 2 = true ∧ freigegenstaendeErlaubt 3 = false ∧ freigegenstaendeErlaubt 0 = false := by decide

example : anNeuerSchule ⟨true, false, true, false⟩ = true ∧ anNeuerSchule ⟨false, true, true, false⟩ = true ∧ anNeuerSchule ⟨false, false, true, false⟩ = false ∧
    anNeuerSchule ⟨true, true, false, false⟩ = false ∧ anNeuerSchule ⟨true, false, false, true⟩ = true := by decide

example : lehrgangsterminErlaubt ⟨2027, 3, 5⟩ ⟨2027, 11, 8⟩ ⟨2027, 3, 19⟩ = true ∧ lehrgangsterminErlaubt ⟨2027, 3, 5⟩ ⟨2027, 11, 8⟩ ⟨2027, 3, 18⟩ = false ∧
    lehrgangsterminErlaubt ⟨2027, 3, 5⟩ ⟨2027, 11, 8⟩ ⟨2027, 11, 8⟩ = true ∧ lehrgangsterminErlaubt ⟨2027, 3, 5⟩ ⟨2027, 11, 8⟩ ⟨2027, 11, 9⟩ = false := by decide +kernel

/-- **Maturaklasse:** Seit 3. Dezember 2026 kann man zwei Fünfer noch vor der Klausur ausbessern, davor nur einen. -/
theorem maturaklasse_zwei_faecher :
    vorKlausurMoeglich ⟨2026, 12, 2⟩ true 2 = false ∧ vorKlausurMoeglich ⟨2026, 12, 3⟩ true 2 = true ∧ vorKlausurMoeglich ⟨2026, 12, 2⟩ true 1 = true ∧
    vorKlausurMoeglich ⟨2027, 4, 30⟩ true 3 = false ∧ vorKlausurMoeglich ⟨2027, 4, 30⟩ false 1 = false ∧ vorKlausurMoeglich ⟨2027, 4, 30⟩ true 0 = false := by decide

/-- **Semesterprüfung wiederholen:** einmal, frühestens zwei Wochen nach dem ersten Antritt und spätestens vier Wochen nach den Wiederholungsprüfungen. Waren die am 6. und 7. September 2027, endet die Frist am 5. Oktober. -/
theorem semesterpruefung_wiederholen :
    Antritte.nochEiner ⟨true, 1, 0⟩ = true ∧ Antritte.nochEiner ⟨true, 2, 0⟩ = false ∧ Antritte.nochEiner ⟨true, 1, 1⟩ = false ∧
    Antritte.nochEiner ⟨false, 0, 0⟩ = true ∧ Antritte.nochEiner ⟨false, 1, 0⟩ = false ∧
    wiederholungsterminErlaubt ⟨2027, 9, 7⟩ ⟨2027, 9, 7⟩ ⟨2027, 9, 20⟩ = .nein ∧ wiederholungsterminErlaubt ⟨2027, 9, 7⟩ ⟨2027, 9, 7⟩ ⟨2027, 9, 21⟩ = .ja ∧
    wiederholungsterminErlaubt ⟨2027, 9, 7⟩ ⟨2027, 9, 7⟩ ⟨2027, 10, 5⟩ = .ja ∧ [26, 27, 28].map (fun t => wiederholungsterminErlaubt ⟨2027, 9, 28⟩ ⟨2027, 9, 28⟩ ⟨2027, 10, t⟩) = [.ja, .offen, .nein] ∧ wiederholungsterminErlaubt ⟨2027, 9, 7⟩ ⟨2027, 9, 7⟩ ⟨2027, 10, 6⟩ = .nein := by decide +kernel

/-- **Nach einer Semesterprüfung ist höchstens ein „Befriedigend“ möglich,** außer in den beiden Ausnahmen. -/
theorem semesternote_gedeckelt (n : Note) : 3 ≤ (semesternote false n).wert ∧ semesternote true n = n := by
  cases n <;> decide

example : semesternote false .sehrGut = .befriedigend ∧ semesternote false .genuegend = .genuegend ∧ semesternote false .nichtGenuegend = .nichtGenuegend := by decide

example : dauerErlaubt 30 .muendlichOderGraphisch = true ∧ dauerErlaubt 31 .muendlichOderGraphisch = false ∧ dauerErlaubt 300 .praktisch = true ∧
    dauerErlaubt 301 .praktisch = false ∧ dauerErlaubt 50 (.schriftlich none) = true ∧ dauerErlaubt 51 (.schriftlich none) = false ∧
    dauerErlaubt 49 (.schriftlich (some 100)) = false ∧ dauerErlaubt 50 (.schriftlich (some 100)) = true ∧
    dauerErlaubt 100 (.schriftlich (some 100)) = true ∧ dauerErlaubt 101 (.schriftlich (some 100)) = false := by decide

/-- **Fach im Voraus prüfen:** ab der 10. Schulstufe, für die nächsten zwei Semester. -/
theorem im_voraus_ab_der_zehnten :
    Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, false, 1, .keiner⟩ = .ja ∧ Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, false, 2, .keiner⟩ = .ja ∧
    Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, false, 3, .keiner⟩ = .nein ∧ Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, false, 0, .keiner⟩ = .nein ∧
    Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨9, true, false, 1, .keiner⟩ = .nein ∧ Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, false, false, 1, .keiner⟩ = .nein ∧
    Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, true, 1, .keiner⟩ = .nein ∧ Vorausantrag.erlaubt ⟨2027, 3, 1⟩ ⟨10, true, false, 1, .vorgetaeuscht⟩ = .nein := by decide

/-- **Im Voraus durchgefallen:** Bis 31. August 2027 ist offen, ob ein neuer Versuch möglich ist. Ab 1. September 2027 ist er ausgeschlossen. -/
theorem im_voraus_nur_ein_versuch :
    nochmalsAntreten ⟨2027, 8, 31⟩ .nichtGenuegend = .offen ∧ nochmalsAntreten ⟨2027, 9, 1⟩ .nichtGenuegend = .nein ∧
    nochmalsAntreten ⟨2027, 8, 31⟩ .vorgetaeuscht = .nein ∧ nochmalsAntreten ⟨2027, 9, 1⟩ .ungerechtfertigtVersaeumt = .nein ∧
    nochmalsAntreten ⟨2027, 9, 1⟩ .gerechtfertigtVersaeumt = .ja ∧ nochmalsAntreten ⟨2027, 9, 1⟩ .keiner = .ja := by decide

end AustrianLawLean.SchUG.Wiederholungspruefung
