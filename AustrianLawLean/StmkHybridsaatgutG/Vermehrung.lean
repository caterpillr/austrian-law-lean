import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Hybridsaatgutvermehrungsgesetz: Meldung, Schutzstreifen, Entfernung, Strafe (§§ 1 Abs 2, 2 Abs 1, 8 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 2. Jänner 2027 (Gesetzesnummer 20000863). Die hier modellierten Bestimmungen stehen in der Fassung
nach LGBl. Nr. 7/2026, in Kraft am 27. Jänner 2026 (§ 10 Abs 5). Fassung: § 1 (`LST40035641`), § 2 (`LST40035642`), § 8 (`LST40035648`).
Die frühere Fassung bis 26. Jänner 2026 (RIS, Fassung vom 26. 1. 2026, ohne Dokumentnummer zitiert) hat einen anderen Umfang:
Mais und Roggen, Meldung bei Hybridmais nach Kreuzungsart (10 ha Doppelkreuzung, 4 ha Einfachkreuzung), Roggen 20 ha, Roggenmeldung bis 1. Juni, feste
Schutzstreifen von 200 m (Mais) und 300 m (Roggen) und Strafe bis 220 Euro für das Anbauen ohne Wiederholungsfall und ohne Entfernungspflicht.
Für Vorgänge und Anbaujahre vor dem 27. Jänner 2026 geben Meldung, Schutzstreifen und Entfernung `offen` aus, die Strafe nur die Grenze der früheren Fassung (`some 22000` für das Anbauen, sonst `none`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 1 Abs 2** (`LST40035641`): „deren Vermehrungsflächen das folgende Mindestausmaß überschreiten“; „bis zum nachstehenden Ende der Meldefrist“.
* **§ 2 Abs 1** (`LST40035642`): „Die Kammer hat rund um die gemeldeten Saatgut-Anbaugebiete einen Schutzstreifen je Kulturart mit folgender Mindestbreite“.
* **§ 8 Abs 1** (`LST40035648`): „mit einer Geldstrafe bis zu 3 500 Euro, im Wiederholungsfall bis zu 7 000 Euro zu bestrafen“.

Tabellen (§ 1 Abs 2, § 2 Abs 1): Mindestausmaß und Meldefrist je Kulturart, Mindestbreite und Entfernungszeitpunkt je Kulturart. Die Zahlen stehen im Modell
wörtlich, wie der Text sie nennt (Hektar werden in Quadratmetern, Meter in Metern gerechnet).

## Geltungsbeginn

Die Funktionen fragen nach dem Tag der Handlung oder des Ereignisses (`stichtag`) und, für Meldung und Entfernung, nach dem Jahr der Frist (`jahr`). Für Anbaujahre vor 2026 und Vorgänge vor dem 27. Jänner 2026 geben Meldung, Schutzstreifen und Entfernung `offen` aus. Die Strafe nennt für Taten ab dem 1. Jänner 2002 die Grenze der früheren Fassung (220 Euro für das Anbauen, ohne Wiederholungsrahmen), davor `none`. Für Jahre vor 2000 rechnet das Modell nicht (Datumsrechnung).

## Annahmen

* **Meldung „überschreiten“** (§ 1 Abs 2): Lesart, dass genau das Mindestausmaß nicht gemeldet wird. Das Gesetz sagt „überschreiten“, nicht „erreichen“.
* **Kalenderjahr der Frist**: Der Text nennt nur Tag und Monat. Lesart: die Meldefrist und der Entfernungszeitpunkt liegen im Kalenderjahr des Anbaujahres.
* **Fixe Daten ohne Verschiebung**: Der Text verschiebt weder die Meldefrist noch den Entfernungszeitpunkt. Der Rahmen einer Verschiebung (Wochenende,
  Feiertag) ist ein Parameter `Regel` des Aufrufers; `Regel.keine` rechnet den Tag wörtlich.
* **Mindestbreite** (§ 2 Abs 1): Die Kammer darf nicht unter die Mindestbreite gehen; eine größere Breite ist nach dem Text nicht ausgeschlossen, eine
  Obergrenze ist nicht geregelt.
* **Wiederholungsfall** (§ 8 Abs 1) ist eine Tatsache und wird als Eingabe gemeldet, nicht geschätzt.
* **Jahr der Frist** (`jahr`) ist Eingabe des Aufrufers: das Kalenderjahr, in dem die Meldefrist oder der Entfernungszeitpunkt liegt. Der Text sagt nicht, welches Jahr zu einem Anbaujahr gehört (bei Winterungen kann es das Folgejahr sein); das Modell entscheidet das nicht.
* **Geldstrafe „bis zu“** ist eine Obergrenze, keine feste Strafe; das Modell nennt nur die Grenze in Cent.

## Nicht modelliert

* § 1 Abs 1 (Betrauung der Landeskammer): Zuständigkeit.
* § 1 Abs 2 (wer Saatgutvermehrer ist, Vermehrerlandwirte, Genossenschaften und Vereine): Personenkreis, keine Rechnung.
* § 1 Abs 3 (Liste der Saatgut-Anbaugebiete): Verwaltungspflicht ohne Rechtsfolge.
* § 2 Abs 2 (Ausweisung mit der Festlegung des Schutzstreifens): Rechtsfolge ohne Zahl.
* § 3 (Einvernehmen, Meldung der Landwirte ohne Einvernehmen, Übereinkommen): Verfahren ohne Frist.
* § 4 (Untersagung mit Bescheid, keine aufschiebende Wirkung der Beschwerde): Verfahren, keine Zahl.
* § 5 (Ersatzsaatgut, Unterschiedsbetrag, Entschädigung für Mindererträge): Beträge werden im Verfahren nach § 6 bemessen.
* § 6 Abs 2 (Bemessung bis 1. Dezember des Anbaujahres): Ordnungsfrist der Kammer, der Text knüpft keine Rechtsfolge daran.
* § 6 Abs 3 (Einwand binnen 4 Wochen): Der Text sagt nicht, ab wann die Frist läuft (Zustellung, Bemessung?). Offen, nicht gerechnet.
* § 7 (Verweis auf das Eisenbahn-Enteignungsentschädigungsgesetz): Verfahren, Verweis.
* § 8 Abs 2 (Schadenersatz im Zivilrechtsweg): Zivilrecht, keine Zahl.
* § 8a (personenbezogene Bezeichnungen), § 9 und § 10 Abs 1 bis 4 (frühere Inkrafttretensregeln): ohne eigene Rechtsfolge für die Rechnung.

## Rechtsprechung

Im RIS nach „Hybridsaatgut“ und „Saatgutvermehrung“ bei OGH, VwGH, VfGH und LVwG gesucht (2. 1. 2027): kein Treffer.

## Befunde

* **Mais und Roggen haben verschiedene Fristen (`meldung_mais_roggen_verschieden`)**: Mais bis 1. Februar, Roggen bis 1. Juli.
* **Genau das Mindestausmaß wird nicht gemeldet (`meldepflichtig_grenze`)**: 4 ha Mais sind nach dem Wortlaut „überschreiten“ nicht meldepflichtig.
* **Roggen hat den größten Schutzstreifen (`roggen_schutzstreifen_groesster`)**: 500 m, alle anderen Kulturarten weniger.
* **Vor dem 27. Jänner 2026 keine Strafe für das Nichtentfernen (`alt_keine_strafe_nichtEntfernen`)**: die frühere Fassung nennt keine Entfernungspflicht; die Strafe dafür ist `none`.

## Übersicht

keine: Nischenregel für Saatgutvermehrer (Meldung bis 1. Februar, Mais, sonst 1. Juli, § 1 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Stmk. Hybridsaatgutvermehrung §§ 1 Abs 2, 2 Abs 1, 8 Abs 1 (Mindestausmaß, Fristen, Schutzstreifen, Strafe ab 27. 1. 2026) | `meldepflichtig`, `mindestbreiteEingehalten`

namespace AustrianLawLean.StmkHybridsaatgutG.Vermehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Kulturarten der Tabellen in § 1 Abs 2 und § 2 Abs 1. -/
inductive Kulturart where
  | mais
  | roggen
  | gerste
  | winterkoernerraps
  | weizen
  | triticale
  deriving DecidableEq, Repr

/-- Der neue Wortlaut gilt ab dem 27. Jänner 2026 (LGBl. Nr. 7/2026, § 10 Abs 5). Für frühere Tage rechnet das Modell nicht. -/
def fassungNeu (d : Datum) : Bool := Datum.le ⟨2026, 1, 27⟩ d

/-- Das Mindestausmaß der Vermehrungsfläche in Quadratmetern (§ 1 Abs 2: Mais 4 ha, Roggen 20 ha, Gerste 20 ha, Winterkörnerraps 4 ha, Weizen 20 ha,
    Triticale 20 ha). -/
def mindestausmass : Kulturart → Nat
  | .mais => 40000
  | .roggen => 200000
  | .gerste => 200000
  | .winterkoernerraps => 40000
  | .weizen => 200000
  | .triticale => 200000

/-- § 1 Abs 2: Ein Saatgut-Anbaugebiet ist zu melden, wenn seine Vermehrungsfläche das Mindestausmaß „überschreitet“ (Lesart: echt größer).
    Vor dem 27. Jänner 2026 `offen`.

    @key 20000863/p1@LST40035641/abs2/satz1 -/
def meldepflichtig (stichtag : Datum) (k : Kulturart) (flaecheM2 : Nat) : Wertung :=
  if !fassungNeu stichtag then .offen
  else Wertung.ofBool (decide (mindestausmass k < flaecheM2))

/-- Das Ende der Meldefrist im Kalenderjahr `jahr` (§ 1 Abs 2: Mais 1. Februar, sonst 1. Juli). -/
def meldefrist (jahr : Nat) : Kulturart → Datum
  | .mais => ⟨jahr, 2, 1⟩
  | _ => ⟨jahr, 7, 1⟩

/-- Das Fristende der Meldung nach dem Rahmen `r` (Annahme des Aufrufers: `Regel.keine` rechnet den Tag wörtlich). -/
def meldefristEnde (r : Fristende.Regel) (jahr : Nat) (_hj : 2000 ≤ jahr) (k : Fristende.Fristkalender) (kult : Kulturart) : Fristende.Ende :=
  Fristende.Regel.ende r k (Datum.toTag (meldefrist jahr kult))

/-- Ist die Meldung am Tag `eingang` rechtzeitig? Vor dem 27. Jänner 2026 `offen`.

    @key 20000863/p1@LST40035641/abs2/satz1 -/
def meldungRechtzeitig (r : Fristende.Regel) (jahr : Nat) (k : Fristende.Fristkalender) (kult : Kulturart) (stichtag : Datum) : Wertung :=
  if !fassungNeu stichtag || decide (jahr < 2026) then .offen
  else if hj : 2000 ≤ jahr then (meldefristEnde r jahr hj k kult).rechtzeitig (Datum.toTag stichtag)
  else .offen

/-- § 2 Abs 1: Die Mindestbreite des Schutzstreifens in Metern (Mais 200, Roggen 500, Gerste 50, Winterkörnerraps 300, Weizen 25, Triticale 25). -/
def mindestbreite : Kulturart → Nat
  | .mais => 200
  | .roggen => 500
  | .gerste => 50
  | .winterkoernerraps => 300
  | .weizen => 25
  | .triticale => 25

/-- § 2 Abs 1: Hält ein festgelegter Schutzstreifen der Breite `breiteM` die Mindestbreite ein? Eine größere Breite ist nicht ausgeschlossen
    (eine Obergrenze nennt der Text nicht). Vor dem 27. Jänner 2026 `offen`.

    @key 20000863/p2@LST40035642/abs1/satz1 -/
def mindestbreiteEingehalten (stichtag : Datum) (k : Kulturart) (breiteM : Nat) : Wertung :=
  if !fassungNeu stichtag then .offen
  else Wertung.ofBool (decide (mindestbreite k ≤ breiteM))

/-- § 2 Abs 1, Spalte „Entfernung bis“: Mais 1. Juni, Winterkörnerraps 15. März, sonst 1. April. -/
def entfernungsfrist (jahr : Nat) : Kulturart → Datum
  | .mais => ⟨jahr, 6, 1⟩
  | .winterkoernerraps => ⟨jahr, 3, 15⟩
  | _ => ⟨jahr, 4, 1⟩

/-- Ist das sortenfremde Saatgut am Tag `tag` noch rechtzeitig entfernt? Das Fristende folgt dem Rahmen `r` wie bei der Meldung.
    Vor dem 27. Jänner 2026 `offen`: die frühere Fassung kennt keine Entfernungspflicht.

    @key 20000863/p2@LST40035642/abs1/satz1 -/
def entfernungRechtzeitig (r : Fristende.Regel) (jahr : Nat) (k : Fristende.Fristkalender) (kult : Kulturart) (stichtag : Datum) : Wertung :=
  if !fassungNeu stichtag || decide (jahr < 2026) then .offen
  else if 2000 ≤ jahr then (Fristende.Regel.ende r k (Datum.toTag (entfernungsfrist jahr kult))).rechtzeitig (Datum.toTag stichtag)
  else .offen

/-- Die Taten des § 8 Abs 1: Anbauen sortenfremden Saatguts im Schutzstreifen, und das Nichtentfernen bis zum Entfernungszeitpunkt. -/
inductive Tat where
  | anbau
  | nichtEntfernt
  deriving DecidableEq, Repr

/-- § 8 Abs 1: die Geldstrafe in Cent, Obergrenze (350 000 Cent, im Wiederholungsfall 700 000 Cent). `none` heißt „nicht geregelt“. Vor dem 27. Jänner 2026
    nennt die frühere Fassung (ab 1. Jänner 2002) nur das Anbauen, bis zu 220 Euro (22 000 Cent), ohne Wiederholungsrahmen (die Grenze gilt dann für jede
    Tat) und ohne Entfernungspflicht; `nichtEntfernt` ist dort `none`, davor alles `none`. Die Arreststrafe der früheren Fassung ist nicht modelliert.

    @key 20000863/p8@LST40035648/abs1/satz1
    @nicht-modelliert 20000863/p1@LST40035641/abs1: Betrauung der Landeskammer, Zuständigkeit
    @nicht-modelliert 20000863/p1@LST40035641/abs2: wer Saatgutvermehrer ist, Personenkreis, keine Rechnung
    @nicht-modelliert 20000863/p1@LST40035641/abs3: Liste der Saatgut-Anbaugebiete, Verwaltungspflicht ohne Rechtsfolge mit Zahl
    @nicht-modelliert 20000863/p2@LST40035642/abs2: Ausweisung mit der Festlegung, keine Zahl
    @nicht-modelliert 20000863/p3: Einvernehmen, Meldung ohne Einvernehmen, Übereinkommen, Verfahren ohne Frist
    @nicht-modelliert 20000863/p4: Untersagung mit Bescheid, aufschiebende Wirkung, Verfahren
    @nicht-modelliert 20000863/p5: Ersatzsaatgut und Entschädigung, Beträge im Verfahren nach § 6
    @nicht-modelliert 20000863/p6: Bemessung bis 1. Dezember (Ordnungsfrist ohne Rechtsfolge); Einwand binnen vier Wochen, Beginn der Frist im Text nicht genannt, offen
    @nicht-modelliert 20000863/p7: Verweis auf das Eisenbahn-Enteignungsentschädigungsgesetz, Verfahren
    @nicht-modelliert 20000863/p8/abs2: Schadenersatz im Zivilrecht, keine Zahl
    @nicht-modelliert 20000863/p8a: personenbezogene Bezeichnungen, Sprache
    @nicht-modelliert 20000863/p9: Stammfassung, Inkrafttreten
    @nicht-modelliert 20000863/p10: Inkrafttreten der Novellen, ohne Rechtsfolge für die Rechnung -/
def strafobergrenzeCent (stichtag : Datum) (t : Tat) (wiederholung : Bool) : Option Nat :=
  if fassungNeu stichtag then some (if wiederholung then 700000 else 350000)
  else if Datum.le ⟨2002, 1, 1⟩ stichtag then
    match t with
    | .anbau => some 22000
    | .nichtEntfernt => none
  else none

/-! ## Sätze und Beispiele -/

theorem meldepflichtig_grenze (d : Datum) (h : fassungNeu d = true) (k : Kulturart) (f : Nat) :
    meldepflichtig d k f = .ja ↔ mindestausmass k < f := by
  unfold meldepflichtig
  simp [h, Wertung.ofBool]
  split <;> simp_all

/-- Ein Saatgut-Anbaugebiet ist wörtlich nicht meldepflichtig, wenn es genau das Mindestausmaß hat. -/
theorem genau_mindestausmass_nicht_meldepflichtig (d : Datum) (h : fassungNeu d = true) (k : Kulturart) :
    meldepflichtig d k (mindestausmass k) = .nein := by
  unfold meldepflichtig
  simp [h, Wertung.ofBool]

example : meldepflichtig ⟨2027, 3, 1⟩ .mais 40001 = .ja := by decide
example : meldepflichtig ⟨2027, 3, 1⟩ .mais 40000 = .nein := by decide
example : meldepflichtig ⟨2025, 3, 1⟩ .mais 400000 = .offen := by decide

/-- Die Meldefrist für Mais (1. Februar) und Roggen (1. Juli) ist verschieden: derselbe Tag gilt für eine Kulturart und nicht für die andere. -/
example : meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 2, 1⟩ = .ja := by decide
example : meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 2, 2⟩ = .nein := by decide
example : meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .roggen ⟨2027, 2, 2⟩ = .ja := by decide
example : meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .roggen ⟨2027, 7, 2⟩ = .nein := by decide

theorem meldung_mais_roggen_verschieden :
    meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 2, 2⟩ ≠
      meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .roggen ⟨2027, 2, 2⟩ := by
  decide

theorem mindestbreite_grenze (d : Datum) (h : fassungNeu d = true) (k : Kulturart) :
    mindestbreiteEingehalten d k (mindestbreite k) = .ja ∧
      (∀ b, b < mindestbreite k → mindestbreiteEingehalten d k b = .nein) := by
  constructor
  · unfold mindestbreiteEingehalten
    simp [h, Wertung.ofBool]
  · intro b hb
    unfold mindestbreiteEingehalten
    simp only [h]
    have : ¬ (mindestbreite k ≤ b) := by omega
    simp [Wertung.ofBool, this]

example : mindestbreiteEingehalten ⟨2027, 3, 1⟩ .mais 100 = .nein := by decide
example : mindestbreiteEingehalten ⟨2027, 3, 1⟩ .mais 200 = .ja := by decide
example : mindestbreiteEingehalten ⟨2025, 3, 1⟩ .mais 100 = .offen := by decide

/-- Roggen hat den größten Mindestabstand aller Kulturarten (§ 2 Abs 1: 500 m). -/
theorem roggen_schutzstreifen_groesster : ∀ k : Kulturart, mindestbreite k ≤ mindestbreite .roggen := by
  intro k
  cases k <;> decide

/-- Vor dem 27. Jänner 2026 gibt es keine Strafe für das Nichtentfernen (frühere Fassung ohne „Entfernung bis“): `none`. -/
theorem alt_keine_strafe_nichtEntfernen (d : Datum) (h : fassungNeu d = false) (w : Bool) :
    strafobergrenzeCent d .nichtEntfernt w = none := by
  unfold strafobergrenzeCent
  simp only [h, Bool.false_eq_true, ite_false]
  split <;> simp_all

/-- Ab dem 27. Jänner 2026 liegt die Obergrenze im Wiederholungsfall bei 7 000 Euro, sonst bei 3 500 Euro. -/
theorem strafe_neu (d : Datum) (h : fassungNeu d = true) (t : Tat) :
    strafobergrenzeCent d t true = some 700000 ∧ strafobergrenzeCent d t false = some 350000 := by
  unfold strafobergrenzeCent
  simp [h]

example : strafobergrenzeCent ⟨2027, 3, 1⟩ .anbau false = some 350000 := by decide
example : strafobergrenzeCent ⟨2025, 6, 1⟩ .anbau false = some 22000 := by decide
example : strafobergrenzeCent ⟨2025, 6, 1⟩ .anbau true = some 22000 := by decide
example : strafobergrenzeCent ⟨2001, 6, 1⟩ .anbau false = none := by decide

/-- Beispiele zu § 2 Abs 1, „Entfernung bis“. -/
example : entfernungsfrist 2027 .mais = ⟨2027, 6, 1⟩ ∧ entfernungsfrist 2027 .winterkoernerraps = ⟨2027, 3, 15⟩ ∧
    entfernungsfrist 2027 .roggen = ⟨2027, 4, 1⟩ := by decide
example : entfernungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 6, 1⟩ = .ja := by decide
example : entfernungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 6, 2⟩ = .nein := by decide
example : entfernungRechtzeitig .keine 2025 (Fristende.argKalender .offen) .mais ⟨2027, 6, 1⟩ = .offen := by decide

end AustrianLawLean.StmkHybridsaatgutG.Vermehrung
