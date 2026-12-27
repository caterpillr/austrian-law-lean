import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.SchZG.Schuljahr
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Beurteilung für das ganze Jahr: Feststellungsprüfung, Nachtragsprüfung, Klassenkonferenz (§ 20 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 20 (`NOR40247612`).

Ab 1. September 2027 gilt § 20 neu (`NOR40281989`).

* **Feststellungsprüfung:** Hat ein Schüler länger gefehlt und ist keine sichere Note möglich, muss er eine Prüfung machen. Sie ist zwei Wochen vorher anzukündigen, an Berufsschulen mit Lehrgängen ab 1. September 2027 eine Woche.
* **Nachtragsprüfung:** Wer ohne eigenes Verschulden zu viel versäumt hat, bekommt acht bis zwölf Wochen mehr Zeit. Nicht bestanden? Der Antrag auf Wiederholung ist bis zum dritten Tag danach möglich.
* **Praktischer Unterricht an berufsbildenden mittleren und höheren Schulen, Praxis und Sport an Bildungsanstalten für Elementar- oder Sozialpädagogik:** Wer mehr als das Achtfache der Wochenstunden versäumt, muss die Praxis nachholen und eine Prüfung ablegen, sonst gibt es keine Note.
* **Klassenkonferenz:** Sie tagt von Mittwoch bis Freitag der vorletzten Schulwoche. Die Entscheidung ist am nächsten Tag bekanntzugeben.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Beim VwGH: 40 und 24 Treffer, beim VfGH keiner, beim BVwG 106, davon 100 angezeigt. Beim BVwG sind 42 Entscheidungen zu §§ 18 bis 24 seit Juni 2025 geladen und nach Stichworten durchgesehen; ausgewertet sind die hier und in den Nachbarmodulen genannten.

* **BVwG W227 2354746-1, 1. 12. 2026** (`ECLI:AT:BVWG:2026:W227.2354746.1.00`): Ein Schüler hatte 668 von 685 Stunden gefehlt und kam zu keiner Nachtragsprüfung. Er war »in sämtlichen elf Pflichtgegenständen zu Recht nicht beurteilt« und stieg nicht auf. Gegen die Verschiebung der Prüfung gibt es einen eigenen Widerspruch.
* **VwGH 2006/10/0065, 26. 4. 2010** (`ECLI:AT:VWGH:2010:2006100065.X04`): § 20 Abs 6 »stellt eine Ordnungsvorschrift dar«. Eine verspätete Bekanntgabe macht die Entscheidung nicht falsch.
* **VwGH 2005/10/0158, 28. 4. 2006** (`ECLI:AT:VWGH:2006:2005100158.X05`): »Sind die Unterlagen für eine Beurteilung ausreichend«, gibt es weder eine Feststellungsprüfung noch eine kommissionelle Prüfung.

## Zweifel

* **Bekanntgabe nach einer Konferenz am Freitag (§ 20 Abs 6):** Die Frist endet „am folgenden Tag“, das ist ein Samstag. Ob § 74 Abs 4 auch der Schule den nächsten Werktag gibt, ist `offen`.
* **Zwei Wochen vorher (§ 20 Abs 2):** Die Ankündigung am 14. Tag vor der Prüfung genügt. Ist dieser Tag frei, ist offen, ob der Werktag davor oder danach zählt (`SchUG.Rueckwaertsfrist`).
* **Ende der zwölf Wochen (§ 20 Abs 3):** Fällt es auf einen freien Tag, ist der nächste Werktag `offen`.
* **Nachtragsprüfung an Berufsschulen mit Lehrgängen (§ 20 Abs 3):** Der Text ersetzt nur die Obergrenze. Die acht Wochen gelten im Modell auch dort.
* **Neuer Termin nach gerechtfertigter Verhinderung:** Die Leistungsbeurteilungsverordnung (§ 21 Abs 9 und 12) erlaubt ihn bis 30. November. Für das Wintersemester einer 10. bis 13. Schulstufe ist es der 31. Mai, an Berufsschulen mit Lehrgängen die erste Unterrichtswoche der nächsten Schulstufe. Das Modell rechnet die Verordnung nicht und gibt `offen`.
* **Zwei Wochen für die Wiederholung der Nachtragsprüfung (§ 20 Abs 3):** Ob sie ab der Prüfung oder ab dem Antrag laufen, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p20/abs1: Alle Leistungen des Jahres zählen, die letzten mehr; das ist eine Wertung der Lehrkraft.
* @nicht-modelliert 10009600/p20/abs2/satz2: Einbeziehung des Deutschtests.
* @nicht-modelliert 10009600/p20/abs5: Aufzeichnung über die Prüfung.
* @nicht-modelliert 10009600/p20/abs6/satz3: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10009600/p20/abs9: An lehrgangsmäßigen Berufsschulen tagt die Konferenz in der letzten Lehrgangswoche.
* @nicht-modelliert 10009600/p20/abs10/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p20/abs10/z1: In der semestrierten Oberstufe steht ein Semester statt der Schulstufe.
* @nicht-modelliert 10009600/p20/abs10/z2: In der semestrierten Oberstufe steht ein Semester statt des Unterrichtsjahres.
* @nicht-modelliert 10009600/p20/abs10/z5: Klassenkonferenz am Ende des Wintersemesters.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 20 SchUG: Feststellungsprüfung, Nachtragsprüfung, versäumter praktischer Unterricht, Klassenkonferenz | `feststellungspruefung_zwei_wochen`, `nachtrag_wiederholen`, `klassenkonferenz_2027`

namespace AustrianLawLean.SchUG.Jahresbeurteilung

open AustrianLawLean.Grundlagen (Datum Bundesland)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-! ### Für wen § 20 gilt (Abs 7 bis 11) -/

/-- Schulstufen und Schulen, soweit § 20 sie unterscheidet. -/
inductive Klasse where
  | vorschulstufe
  /-- Erste Stufe der Volks- oder Sonderschule. -/
  | ersteStufe
  /-- Statt Noten gibt es eine Information nach § 18a. -/
  | informationStattNoten
  /-- Sonderschule für Kinder mit erhöhtem Förderbedarf. -/
  | erhoehterFoerderbedarf
  /-- Ab der 10. Schulstufe an einer Schule mit semestrierter Oberstufe. -/
  | semestrierteOberstufe
  /-- Berufsschule in Lehrgängen oder Saisonen. -/
  | lehrgangsberufsschule
  /-- Höhere Lehranstalt für Pflege und Sozialbetreuung, ohne Semestrierung. -/
  | pflegeLehranstalt
  | andere
  deriving DecidableEq, Repr

/-- Die Regeln des § 20, deren Geltung von der Klasse abhängt. -/
inductive Regelung where
  /-- Abs 1: Alle Leistungen des Jahres zählen. -/
  | jahresleistung
  /-- Abs 2 und 3 Satz 1: Feststellungsprüfung und Nachtragsprüfung. -/
  | feststellungspruefung
  /-- Abs 3 Satz 2: Wiederholung der Nachtragsprüfung. -/
  | wiederholungDerNachtragspruefung
  /-- Abs 4: Prüfung nach versäumtem praktischem Unterricht. Zusätzlich kommt es auf das Fach an (`Praxisfach`). -/
  | praktischerUnterricht
  /-- Abs 6: Klassenkonferenz und Bekanntgabe. -/
  | klassenkonferenz
  deriving DecidableEq, Repr

/-- § 20 Abs 7, 8, 10 und 11: Gilt diese Regel in dieser Klasse?
    * @key 10009600/p20/abs7/satz1
    * @key 10009600/p20/abs7/satz2
    * @key 10009600/p20/abs8
    * @key 10009600/p20/abs10/z3
    * @key 10009600/p20/abs11 -/
def gilt : Klasse → Regelung → Bool
  | .vorschulstufe, _ | .informationStattNoten, _ | .erhoehterFoerderbedarf, _ => false
  | .ersteStufe, r => r == .jahresleistung
  | .semestrierteOberstufe, r => r != .wiederholungDerNachtragspruefung
  | .pflegeLehranstalt, r => r != .praktischerUnterricht
  | .lehrgangsberufsschule, r => r != .praktischerUnterricht
  | .andere, _ => true

/-! ### Feststellungsprüfung (Abs 2) -/

/-- § 20 Abs 2 Satz 1: Muss die Lehrkraft eine Feststellungsprüfung machen? `ausnahmefall`: Der Schüler hat länger gefehlt, oder es liegt ein ähnlicher Ausnahmefall vor. `sichereNoteMoeglich`: Die Mitarbeit und die vorhandenen Leistungen reichen für eine sichere Beurteilung.
    * @key 10009600/p20/abs2/satz1 -/
def feststellungspruefungNoetig (k : Klasse) (ausnahmefall sichereNoteMoeglich : Wertung) : Wertung :=
  und (ofBool (gilt k .feststellungspruefung)) (und ausnahmefall (nicht sichereNoteMoeglich))

/-- § 20 Abs 2: Um wie viele Tage die Prüfung vorher anzukündigen ist. An lehrgangsmäßigen Berufsschulen ab 1. September 2027 nur mehr eine Woche. -/
def ankuendigungstage (k : Klasse) (pruefung : Datum) : Nat :=
  if k = .lehrgangsberufsschule ∧ Datum.lt pruefung ⟨2027, 9, 1⟩ = false then 7 else 14

/-- § 20 Abs 2 Satz 1: Wurde die Prüfung rechtzeitig angekündigt?
    * @key 10009600/p20/abs2/satz1 -/
def rechtzeitigAngekuendigt (k : Klasse) (angekuendigt pruefung : Datum) : Wertung :=
  let letzter := pruefung.toTag - ankuendigungstage k pruefung
  (Rueckwaertsfrist.ende letzter letzter).rechtzeitig angekuendigt.toTag

/-! ### Nachtragsprüfung (Abs 3) -/

/-- § 20 Abs 3 Satz 1: Muss der Schulleiter die Feststellungsprüfung verschieben? Der Schüler hat ohne eigenes Verschulden so viel versäumt, dass ein Erfolg nicht zu erwarten ist.
    * @key 10009600/p20/abs3/satz1 -/
def stundungNoetig (k : Klasse) (ohneVerschulden erfolgZuErwarten : Wertung) : Wertung :=
  und (ofBool (gilt k .feststellungspruefung)) (und ohneVerschulden (nicht erfolgZuErwarten))

/-- § 20 Abs 3 Satz 1: Liegt der neue Termin im erlaubten Zeitraum? Mindestens acht und höchstens zwölf Wochen nach dem ursprünglichen Termin. An lehrgangsmäßigen Berufsschulen darf es bis zum Beginn des nächsten passenden Lehrgangs dauern (`naechsterLehrgang`; fehlt er, bleibt die Grenze offen). `verhindert`: Der Schüler konnte an einem Nachtragstermin gerechtfertigt nicht antreten; die Grenze bestimmt dann die Leistungsbeurteilungsverordnung, das Ergebnis ist offen.
    * @key 10009600/p20/abs3/satz1 -/
def nachtragsterminErlaubt (k : Klasse) (verhindert : Bool) (urspruenglich termin : Datum) (naechsterLehrgang : Option Datum) : Wertung :=
  if termin.toTag < urspruenglich.toTag + 7 * 8 then .nein
  else if verhindert then .offen
  else if k = .lehrgangsberufsschule then
    match naechsterLehrgang with
    | some beginn => ofBool (Datum.le termin beginn)
    | none => .offen
  else (Rueckwaertsfrist.mitOderOhneVerlaengerung (urspruenglich.toTag + 7 * 12)).rechtzeitig termin.toTag

/-- § 20 Abs 3 Satz 2 mit § 74: Der letzte Tag für den Antrag, die nicht bestandene Nachtragsprüfung zu wiederholen: der dritte Tag nach der Prüfung, an einem Samstag, Sonntag oder Feiertag der nächste Werktag. Beim Karfreitag offen. -/
def antragsende (pruefung : Datum) : Ende := Regel.art5.ende argKalender (pruefung.toTag + 3)

/-- § 20 Abs 3 Satz 2, Abs 10 Z 3: Muss die Schule zur Wiederholung der Nachtragsprüfung zulassen? In der semestrierten Oberstufe gibt es sie nicht.
    * @key 10009600/p20/abs3/satz2 -/
def wiederholungZuzulassen (k : Klasse) (pruefung antrag : Datum) : Wertung :=
  und (ofBool (gilt k .wiederholungDerNachtragspruefung)) ((antragsende pruefung).rechtzeitig antrag.toTag)

/-- § 20 Abs 3 Satz 2: Liegt die Wiederholung der Nachtragsprüfung in den zwei Wochen? Sicher ist der Zeitraum ab der Prüfung. Ob die Frist erst ab dem Antrag läuft, ist offen.
    * @key 10009600/p20/abs3/satz2 -/
def wiederholungInZweiWochen (pruefung antrag termin : Datum) : Wertung :=
  (Ende.aus (pruefung.toTag + 14) (Rueckwaertsfrist.mitOderOhneVerlaengerung (antrag.toTag + 14)).spaet).rechtzeitig termin.toTag

/-! ### Versäumter praktischer Unterricht (Abs 4) -/

/-- Fächer, für die § 20 Abs 4 gilt. -/
inductive Praxisfach where
  /-- Praktischer Unterricht an einer berufsbildenden mittleren oder höheren Schule. -/
  | praktischerUnterrichtBmhs
  /-- Praxis (etwa Kindergarten, Hort, Heim) oder Sport an einer Bildungsanstalt für Elementar- oder Sozialpädagogik. -/
  | bildungsanstaltPraxisOderSport
  /-- Alle anderen Fächer und Schulen, auch praktische Fächer an Gymnasium, Mittelschule oder Berufsschule. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 20 Abs 4 und Abs 10 Z 4: Hat der Schüler zu viele Stunden versäumt? Die Regel gilt für praktischen Unterricht an berufsbildenden mittleren und höheren Schulen und für Praxis und Sport an Bildungsanstalten für Elementar- oder Sozialpädagogik. Die Grenze ist das Achtfache der Wochenstunden im Jahr, in der semestrierten Oberstufe das Vierfache im Semester.
    * @key 10009600/p20/abs4/satz1
    * @key 10009600/p20/abs10/z4 -/
def zuVielVersaeumt (k : Klasse) (f : Praxisfach) (wochenstunden versaeumt : Nat) : Bool :=
  gilt k .praktischerUnterricht && f != .anderes && decide ((if k = .semestrierteOberstufe then 4 else 8) * wochenstunden < versaeumt)

/-- Wie es im praktischen Fach weitergeht. -/
inductive PraxisFolge where
  /-- Die Regel greift nicht: normale Beurteilung. -/
  | normaleBeurteilung
  /-- Der Schüler darf eine Prüfung ablegen. -/
  | pruefung
  /-- Er muss zuerst eine einschlägige praktische Tätigkeit nachholen, notfalls als Ferialpraxis von vier Wochen. -/
  | zuerstNachholen
  /-- Keine Note in diesem Fach. -/
  | keineNote
  deriving DecidableEq, Repr

/-- § 20 Abs 4: Was gilt nach zu vielen Fehlstunden im praktischen Unterricht? `verzichtet`: Der Schüler legt die Prüfung nicht ab.
    * @key 10009600/p20/abs4/satz1
    * @key 10009600/p20/abs4/satz2
    * @key 10009600/p20/abs4/satz3 -/
def praxisFolge (k : Klasse) (f : Praxisfach) (wochenstunden versaeumt : Nat) (nachgeholt verzichtet : Bool) : PraxisFolge :=
  if !zuVielVersaeumt k f wochenstunden versaeumt then .normaleBeurteilung
  else if verzichtet then .keineNote
  else if nachgeholt then .pruefung
  else .zuerstNachholen

/-! ### Klassenkonferenz (Abs 6, 9 und 10) -/

/-- § 2 Abs 2 Z 2 SchZG: Der Samstag, an dem die Hauptferien beginnen: im Osten vom 28. Juni bis 4. Juli, sonst vom 5. bis 11. Juli. -/
def ferienbeginn (bl : Bundesland) (jahr : Nat) : Datum :=
  let frueh : Datum := if SchZG.Schuljahr.ostregion bl then ⟨jahr, 6, 28⟩ else ⟨jahr, 7, 5⟩
  frueh.plusTage ((12 - frueh.wochentag) % 7)

/-- § 20 Abs 6 Satz 1: Von wann bis wann die Klassenkonferenz über die Jahresnoten berät: Mittwoch bis Freitag der vorletzten Schulwoche.
    * @key 10009600/p20/abs6/satz1 -/
def klassenkonferenz (bl : Bundesland) (jahr : Nat) : Datum × Datum :=
  let samstag := (ferienbeginn bl jahr).toTag
  (Datum.ofTag (samstag - 10), Datum.ofTag (samstag - 8))

/-- § 20 Abs 6 Satz 2: Wurde die Entscheidung rechtzeitig bekanntgegeben? Spätestens am Tag nach der Konferenz. Ist das ein Samstag, Sonntag oder Feiertag, bleibt der nächste Werktag offen: Ob § 74 Abs 4 auch für die Schule gilt, ist nicht entschieden.
    * @key 10009600/p20/abs6/satz2 -/
def bekanntgabeRechtzeitig (konferenz bekannt : Datum) : Wertung :=
  (Rueckwaertsfrist.mitOderOhneVerlaengerung (konferenz.toTag + 1)).rechtzeitig bekannt.toTag

/-! ### Sätze -/

/-- **Feststellungsprüfung:** zwei Wochen vorher angekündigt. An Berufsschulen in Lehrgängen genügt ab 1. September 2027 eine Woche. Für eine Prüfung am 31. Mai 2027 fällt der letzte Tag auf den Pfingstmontag: Bis Freitag, 14. Mai, ist es sicher, bis Dienstag offen. -/
theorem feststellungspruefung_zwei_wochen :
    rechtzeitigAngekuendigt .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧ rechtzeitigAngekuendigt .andere ⟨2027, 6, 2⟩ ⟨2027, 6, 15⟩ = .nein ∧
    rechtzeitigAngekuendigt .lehrgangsberufsschule ⟨2027, 8, 24⟩ ⟨2027, 8, 31⟩ = .nein ∧
    rechtzeitigAngekuendigt .lehrgangsberufsschule ⟨2027, 8, 25⟩ ⟨2027, 9, 1⟩ = .ja ∧
    rechtzeitigAngekuendigt .lehrgangsberufsschule ⟨2027, 8, 26⟩ ⟨2027, 9, 1⟩ = .nein ∧
    rechtzeitigAngekuendigt .andere ⟨2027, 9, 1⟩ ⟨2027, 9, 8⟩ = .nein ∧
    [14, 15, 18, 19].map (fun t => rechtzeitigAngekuendigt .andere ⟨2027, 5, t⟩ ⟨2027, 5, 31⟩) = [.ja, .offen, .offen, .nein] := by decide +kernel

example : feststellungspruefungNoetig .andere .ja .nein = .ja ∧ feststellungspruefungNoetig .andere .ja .ja = .nein ∧
    feststellungspruefungNoetig .andere .nein .nein = .nein ∧ feststellungspruefungNoetig .ersteStufe .ja .nein = .nein ∧
    stundungNoetig .andere .ja .nein = .ja ∧ stundungNoetig .andere .nein .nein = .nein ∧ stundungNoetig .andere .ja .ja = .nein ∧
    stundungNoetig .vorschulstufe .ja .nein = .nein ∧ feststellungspruefungNoetig .semestrierteOberstufe .ja .nein = .ja ∧
    stundungNoetig .semestrierteOberstufe .ja .nein = .ja := by decide

/-- **Verschoben um acht bis zwölf Wochen.** Enden die zwölf Wochen am Pfingstmontag, 17. Mai 2027, ist der Dienstag offen. -/
theorem nachtrag_acht_bis_zwoelf_wochen :
    nachtragsterminErlaubt .andere false ⟨2027, 4, 5⟩ ⟨2027, 5, 30⟩ none = .nein ∧ nachtragsterminErlaubt .andere false ⟨2027, 4, 5⟩ ⟨2027, 5, 31⟩ none = .ja ∧
    nachtragsterminErlaubt .andere false ⟨2027, 4, 5⟩ ⟨2027, 6, 28⟩ none = .ja ∧ nachtragsterminErlaubt .andere false ⟨2027, 4, 5⟩ ⟨2027, 6, 29⟩ none = .nein ∧
    nachtragsterminErlaubt .andere false ⟨2027, 3, 2⟩ ⟨2027, 5, 25⟩ none = .ja ∧ nachtragsterminErlaubt .andere false ⟨2027, 2, 22⟩ ⟨2027, 5, 17⟩ none = .ja ∧
    nachtragsterminErlaubt .andere false ⟨2027, 2, 22⟩ ⟨2027, 5, 18⟩ none = .offen ∧ nachtragsterminErlaubt .andere false ⟨2027, 2, 22⟩ ⟨2027, 5, 19⟩ none = .nein ∧
    nachtragsterminErlaubt .lehrgangsberufsschule false ⟨2027, 4, 5⟩ ⟨2027, 11, 2⟩ (some ⟨2027, 11, 2⟩) = .ja ∧
    nachtragsterminErlaubt .lehrgangsberufsschule false ⟨2027, 4, 5⟩ ⟨2027, 11, 3⟩ (some ⟨2027, 11, 2⟩) = .nein ∧
    nachtragsterminErlaubt .lehrgangsberufsschule false ⟨2027, 4, 5⟩ ⟨2027, 11, 3⟩ none = .offen ∧
    nachtragsterminErlaubt .andere true ⟨2027, 4, 5⟩ ⟨2027, 9, 1⟩ none = .offen ∧ nachtragsterminErlaubt .andere true ⟨2027, 4, 5⟩ ⟨2027, 5, 30⟩ none = .nein := by decide +kernel

/-- **Nachtragsprüfung nicht bestanden:** Der Antrag auf Wiederholung ist bis zum dritten Tag danach möglich. Bei einer Prüfung am Dienstag ist das der Freitag, bei einer Prüfung am Donnerstag der Montag. In der semestrierten Oberstufe gibt es diese Wiederholung nicht. -/
theorem nachtrag_wiederholen :
    wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ = .ja ∧ wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 5⟩ = .nein ∧
    wiederholungZuzulassen .andere ⟨2027, 6, 3⟩ ⟨2027, 6, 7⟩ = .ja ∧ wiederholungZuzulassen .andere ⟨2027, 6, 3⟩ ⟨2027, 6, 8⟩ = .nein ∧
    wiederholungZuzulassen .semestrierteOberstufe ⟨2027, 6, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    wiederholungZuzulassen .andere ⟨2027, 3, 23⟩ ⟨2027, 3, 30⟩ = .offen := by decide +kernel

/-- **Zweiter Versuch in zwei Wochen:** Nach einer Prüfung am Dienstag, 1. Juni 2027, und einem Antrag am Freitag ist ein Termin bis 15. Juni sicher in der Frist, bis 18. Juni ist es offen, am 19. zu spät. -/
theorem nachtrag_zweiter_versuch :
    [15, 16, 18, 19].map (fun t => wiederholungInZweiWochen ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ ⟨2027, 6, t⟩) = [.ja, .offen, .offen, .nein] ∧
    [15, 16].map (fun t => wiederholungInZweiWochen ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, t⟩) = [.ja, .nein] := by decide +kernel

/-- **Fehlstunden im praktischen Unterricht:** Bei drei Wochenstunden sind 24 versäumte Stunden im Jahr noch unschädlich, 25 nicht mehr. In der semestrierten Oberstufe liegt die Grenze bei 12 im Semester. An Gymnasien, Mittelschulen und Berufsschulen gilt die Regel nicht. -/
theorem praxis_fehlstunden :
    zuVielVersaeumt .andere .praktischerUnterrichtBmhs 3 24 = false ∧ zuVielVersaeumt .andere .praktischerUnterrichtBmhs 3 25 = true ∧
    zuVielVersaeumt .semestrierteOberstufe .praktischerUnterrichtBmhs 3 12 = false ∧ zuVielVersaeumt .semestrierteOberstufe .praktischerUnterrichtBmhs 3 13 = true ∧
    zuVielVersaeumt .pflegeLehranstalt .praktischerUnterrichtBmhs 3 25 = false ∧
    praxisFolge .andere .praktischerUnterrichtBmhs 3 24 false false = .normaleBeurteilung ∧ praxisFolge .andere .praktischerUnterrichtBmhs 3 25 false false = .zuerstNachholen ∧
    praxisFolge .andere .praktischerUnterrichtBmhs 3 25 true false = .pruefung ∧ praxisFolge .andere .praktischerUnterrichtBmhs 3 25 true true = .keineNote ∧
    praxisFolge .andere .bildungsanstaltPraxisOderSport 3 25 true false = .pruefung ∧ praxisFolge .andere .anderes 3 25 false true = .normaleBeurteilung ∧
    praxisFolge .lehrgangsberufsschule .praktischerUnterrichtBmhs 3 25 false true = .normaleBeurteilung := by decide

/-- **Wann die Konferenz 2027 tagt:** in Burgenland, Niederösterreich und Wien vom 23. bis 25. Juni, sonst vom 30. Juni bis 2. Juli. -/
theorem klassenkonferenz_2027 :
    ferienbeginn .wien 2027 = ⟨2027, 7, 3⟩ ∧ ferienbeginn .tirol 2027 = ⟨2027, 7, 10⟩ ∧
    klassenkonferenz .wien 2027 = (⟨2027, 6, 23⟩, ⟨2027, 6, 25⟩) ∧
    klassenkonferenz .tirol 2027 = (⟨2027, 6, 30⟩, ⟨2027, 7, 2⟩) ∧
    ferienbeginn .wien 2025 = ⟨2025, 6, 28⟩ ∧ ferienbeginn .wien 2026 = ⟨2026, 7, 4⟩ ∧ ferienbeginn .tirol 2026 = ⟨2026, 7, 11⟩ ∧
    ferienbeginn .tirol 2025 = ⟨2025, 7, 5⟩ := by
  decide +kernel

/-- **Bekanntgabe:** Nach einer Konferenz am Donnerstag ist der Freitag der letzte sichere Tag. Tagt sie am Freitag, ist der Montag danach offen, der Dienstag sicher zu spät. -/
theorem bekanntgabe_am_naechsten_tag :
    bekanntgabeRechtzeitig ⟨2027, 6, 24⟩ ⟨2027, 6, 25⟩ = .ja ∧ bekanntgabeRechtzeitig ⟨2027, 6, 24⟩ ⟨2027, 6, 26⟩ = .nein ∧
    bekanntgabeRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 6, 26⟩ = .ja ∧ bekanntgabeRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 6, 28⟩ = .offen ∧
    bekanntgabeRechtzeitig ⟨2027, 6, 25⟩ ⟨2027, 6, 29⟩ = .nein := by decide +kernel

example : gilt .ersteStufe .jahresleistung = true ∧ gilt .ersteStufe .klassenkonferenz = false ∧ gilt .vorschulstufe .jahresleistung = false ∧
    gilt .informationStattNoten .jahresleistung = false ∧ gilt .erhoehterFoerderbedarf .klassenkonferenz = false ∧
    gilt .semestrierteOberstufe .feststellungspruefung = true ∧ gilt .pflegeLehranstalt .feststellungspruefung = true ∧
    gilt .pflegeLehranstalt .praktischerUnterricht = false ∧ gilt .lehrgangsberufsschule .praktischerUnterricht = false ∧ gilt .lehrgangsberufsschule .klassenkonferenz = true ∧ gilt .andere .praktischerUnterricht = true := by decide

end AustrianLawLean.SchUG.Jahresbeurteilung
