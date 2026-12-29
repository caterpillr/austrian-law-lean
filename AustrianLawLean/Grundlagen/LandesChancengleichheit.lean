import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Landes-Chancengleichheit: gemeinsame Regeln für Kärnten und Vorarlberg

Keine Rechtsauskunft. Siehe README.

Gemeinsam genutzt von `KtnChancG.Leistungen` (Kärntner Chancengleichheitsgesetz, K-ChG, Gesetzesnummer 20000218) und
`VbgChancG.Integrationshilfe` (Vorarlberger Chancengesetz, Gesetzesnummer 20000414). Zwei Regeln sind in beiden Gesetzen gleich:

* **Dauer (‚nicht nur vorübergehend‘).** K-ChG § 2 Abs 1: „Als nicht nur vorübergehend gilt ein Zeitraum von
  voraussichtlich mehr als sechs Monaten.“ Vbg. ChancenG § 2 Abs 1: „Als nicht nur vorübergehend gilt ein Zeitraum von
  mehr als voraussichtlich sechs Monaten.“ (`nichtNurVoruebergehend`)
* **Verlegung des Hauptwohnsitzes.** K-ChG § 5 Abs 8 bis 12 und Vbg. ChancenG § 6 Abs 1 bis 5 stimmen im Aufbau überein:

  | K-ChG | Vbg. ChancenG | Regel |
  | --- | --- | --- |
  | § 5 Abs 8 | § 6 Abs 1 | Leistung auch nach Verlegung, wenn die Verlegung durch die Leistung bedingt ist |
  | § 5 Abs 9 | § 6 Abs 2 | Einzelarbeitsplatz: höchstens weitere sechs Monate, wenn das andere Land erst danach gleichartige Leistungen gewährt |
  | § 5 Abs 10 | § 6 Abs 3 | Zuzug, Einzelarbeitsplatz: erst nach einem Zeitraum von sechs Monaten |
  | § 5 Abs 11 | § 6 Abs 4 | sonst bis zum Ende des Monats der Verlegung, sofern das andere Land erst ab diesem Zeitpunkt gewährt |
  | § 5 Abs 12 | § 6 Abs 5 | Zuzug, sonst: erst nach Ablauf des Monats der Verlegung |
  | § 5 Abs 13 | § 6 Abs 6 | die Regeln gelten nur, soweit Gegenseitigkeit mit dem anderen Land besteht |

  Der Unterschied liegt nur in der Bezeichnung der Arbeit (K-ChG „geschützte Arbeit“, Vbg. ChancenG „geförderte Arbeit“).

## Geltungsbeginn

Die Fassung ist die des RIS-Abrufs vom 29. 12. 2026. Für Kärnten gelten § 5 Abs 8 bis 13 in dieser Fassung seit 1. 5. 2023
(RIS-Index; davor andere Fassung, nicht verglichen). Für Vorarlberg gilt § 6 seit dem Inkrafttreten des Gesetzes nach § 18 Abs 1,
1. 9. 2006 (RIS-Kopf: 14. 7. 2006, Kundmachung). Die Funktionen nehmen das Datum der Fassung als Parameter `fassungAb`
und geben für ein früheres Datum `none` aus: ‚nicht geprüft‘, nie ‚nein‘.

## Zählweise (Annahmen, im Gesetz nicht ausdrücklich)

* ‚Sechs Monate‘ ab einem Tag `t`: der Zeitraum endet am Vortag des Tages `t + 6 Monate` (`Datum.plusMonate`, Klemmregel:
  30. August + 6 Monate = 28. Februar). Die Frist endet also am Vortag und nicht am selben Kalendertag. **Lesart**; der Wortlaut
  sagt nicht, ob der Tag der Verlegung mitzählt.
* ‚Ende des Monats der Verlegung‘: der letzte Kalendertag dieses Monats (`monatsEnde`).
* ‚Ab diesem Zeitpunkt‘ (Ktn § 5 Abs 11, Vbg § 6 Abs 4) schließt den Tag der Verlegung ein.
* Das Ende „höchstens weitere sechs Monate“ (Abs 9) ist eine Obergrenze. Liegt der Beginn des anderen Landes davor, endet die
  Leistung nach dem Wortlaut zwischen beiden Tagen: `offen`.

## Befunde

* **Einzelarbeitsplatz: höchstens sechs Monate nach dem Wegzug.** Beginnt das andere Land erst nach der Frist, endet die Leistung
  am Vortag von `plusMonate tag 6` (Beispiel `wegzug … = some (.bisTag ⟨2027, 9, 14⟩)`); liegt der Beginn dazwischen, ist es `offen`.
* **Gegenseitigkeit ist eine Voraussetzung der Sonderregeln, kein Ausschluss von Leistungen.** Fehlt sie, gelten die
  Sonderregeln nicht; die allgemeine Hauptwohnsitz-Regel bleibt (Satz `wegzug_ohne_gegenseitigkeit`).
* **Der Tag der Verlegung zählt beim Monatsende mit.** Liegt der Beginn des anderen Landes am Tag der Verlegung, endet die Leistung
  am Monatsende (Ktn § 5 Abs 11, Vbg § 6 Abs 4), nicht am Tag der Verlegung.

## Nicht modelliert

* Die Verlegung innerhalb des Landes und der Begriff ‚Aufenthalt‘ (K-ChG § 5 Abs 7, Krankenhaus- und Rehabilitationsaufenthalte)
  stehen nicht hier; die Tatsache, ob die Voraussetzung noch erfüllt ist, ist Eingabe des jeweiligen Gesetzes.
* Die Ausnahme vom Aufenthalt in Pflegeheimen (Vbg § 8 Abs 2) ist nicht modelliert.

-/

namespace AustrianLawLean.Grundlagen.LandesChancengleichheit

open AustrianLawLean.Grundlagen

/-- Dauer nach § 2 Abs 1 (K-ChG und Vbg. ChancenG): ‚mehr als voraussichtlich sechs Monate‘. Die voraussichtliche Dauer
    ist Eingabe (`ende` ist der voraussichtliche letzte Tag der Beeinträchtigung). -/
def nichtNurVoruebergehend (beginn ende : Datum) : Bool :=
  Datum.lt (Datum.plusMonate beginn 6) ende

/-- Der letzte Kalendertag des Monats von `d` (K-ChG § 5 Abs 11, Vbg. ChancenG § 6 Abs 4). -/
def monatsEnde (d : Datum) : Datum :=
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Was nach einem Wegzug mit der Leistung geschieht. -/
inductive Ausgang where
  /-- Die Leistung läuft unverändert weiter (Ktn § 5 Abs 8, Vbg. ChancenG § 6 Abs 1). -/
  | weiter
  /-- Die Leistung läuft bis einschließlich dem genannten Tag. -/
  | bisTag (letzter : Datum)
  /-- Keine Leistung aus diesem Gesetz nach dem Tag der Verlegung: die Hauptwohnsitz-Regel greift, und kein
      Sonderfall erlaubt die Fortsetzung. -/
  | keine
  /-- Der Wortlaut entscheidet den Fall nicht eindeutig (siehe Kopf, Zählweise). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen eines Wegzugs. Die Tatsachen (`tag`, `anderesLandAb`, `einzelarbeitsplatz`) sind
    Pflichtfelder: ohne Angabe gibt es kein Ergebnis. -/
structure Wegzug where
  /-- Tag, an dem der Hauptwohnsitz verlegt wird. -/
  tag : Datum
  /-- Tatsache: Tag, ab dem das andere Land vergleichbare Leistungen gewährt; `none`, wenn unbekannt. -/
  anderesLandAb : Option Datum
  /-- Tatsache: Hilfe durch geschützte bzw. geförderte Arbeit auf einem Einzelarbeitsplatz. -/
  einzelarbeitsplatz : Bool
  /-- Wertung: die Verlegung ist durch die Leistung bedingt (K-ChG § 5 Abs 8, Vbg. ChancenG § 6 Abs 1). -/
  durchLeistungBedingt : Wertung.Wertung
  /-- Wertung: Gegenseitigkeit mit dem anderen Land (K-ChG § 5 Abs 13, Vbg. ChancenG § 6 Abs 6). -/
  gegenseitigkeit : Wertung.Wertung
  deriving Repr

/-- Die Fortsetzung nach dem Wegzug (K-ChG § 5 Abs 8 bis 11, Vbg. ChancenG § 6 Abs 1, 2, 4, 6). Gilt die Fassung
    nicht schon am Tag der Verlegung (`fassungAb`), ist das Ergebnis `none`. -/
def wegzug (fassungAb stichtag : Datum) (v : Wegzug) : Option Ausgang :=
  if Datum.lt stichtag fassungAb then none
  else if v.gegenseitigkeit = .nein then some .keine
  else if v.gegenseitigkeit = .offen then some .offen
  else match v.durchLeistungBedingt with
    | .offen => some .offen
    | .ja =>
        -- § 5 Abs 8 („auch dann“) und Abs 9 (Einzelarbeitsplatz) zugleich: der Wortlaut sagt nicht, welcher vorgeht.
        if v.einzelarbeitsplatz then some .offen else some .weiter
    | .nein =>
        if v.einzelarbeitsplatz then
          -- Abs 9: „nur dann … höchstens weitere sechs Monate“, wenn das andere Land erst danach gewährt.
          match v.anderesLandAb with
          | none => some .offen
          | some ab =>
              if Datum.lt v.tag ab then
                if Datum.le (Datum.plusMonate v.tag 6) ab then
                  some (.bisTag (Datum.vortag (Datum.plusMonate v.tag 6)))
                else some .offen
              else if Datum.lt ab v.tag then some .keine
              else some .offen
        else
          -- Abs 11: ‚bis zum Ende des Monats der Verlegung, sofern das andere Land erst ab diesem Zeitpunkt gewährt‘.
          match v.anderesLandAb with
          | none => some .offen
          | some ab =>
              if Datum.le v.tag ab then some (.bisTag (monatsEnde v.tag))
              else some .offen

/-- Der erste Tag, an dem nach einem Zuzug in das Land wieder geleistet wird (K-ChG § 5 Abs 10 und 12,
    Vbg. ChancenG § 6 Abs 3 und 5). Einzelarbeitsplatz: der Zeitraum von sechs Monaten ist abgelaufen, sonst: der
    Monat der Verlegung ist abgelaufen. -/
def zuzugBeginn (einzelarbeitsplatz : Bool) (tag : Datum) : Datum :=
  if einzelarbeitsplatz then Datum.plusMonate tag 6
  else Datum.folgetag (monatsEnde tag)

/-! ## Sätze -/

/-- Ohne Gegenseitigkeit gibt es keine Fortsetzung: `keine`, wenn die Fassung gilt (Ktn § 5 Abs 13: „nur insoweit“). -/
theorem wegzug_ohne_gegenseitigkeit (fassungAb stichtag : Datum) (v : Wegzug)
    (hf : Datum.lt stichtag fassungAb = false) (hg : v.gegenseitigkeit = .nein) :
    wegzug fassungAb stichtag v = some .keine := by
  simp [wegzug, hf, hg]

/-- Beispiel Einzelarbeitsplatz: Verlegung am 15. März 2027, das andere Land beginnt am 1. Dezember 2027; die Leistung endet
    am 14. September 2027 (Vortag des Tages sechs Monate nach der Verlegung). -/
example : wegzug ⟨2006, 9, 1⟩ ⟨2027, 3, 15⟩
    ⟨⟨2027, 3, 15⟩, some ⟨2027, 12, 1⟩, true, .nein, .ja⟩ = some (.bisTag ⟨2027, 9, 14⟩) := by
  decide

/-- Beispiel Monatsende: Verlegung am 10. Mai 2027, anderes Land ab demselben Tag: Leistung bis 31. Mai 2027. -/
example : wegzug ⟨2006, 9, 1⟩ ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, some ⟨2027, 5, 10⟩, false, .nein, .ja⟩ = some (.bisTag ⟨2027, 5, 31⟩) := by
  decide

/-- Beispiel offen: das andere Land gewährt schon vor der Verlegung; der Wortlaut sagt dann nichts. -/
example : wegzug ⟨2006, 9, 1⟩ ⟨2027, 5, 10⟩
    ⟨⟨2027, 5, 10⟩, some ⟨2027, 5, 1⟩, false, .nein, .ja⟩ = some .offen := by
  decide

/-- Beispiel vor der Fassung: `none`, nicht ‚nein‘. -/
example : wegzug ⟨2023, 5, 1⟩ ⟨2023, 4, 30⟩
    ⟨⟨2023, 4, 30⟩, some ⟨2023, 4, 30⟩, false, .nein, .ja⟩ = none := by
  decide

/-- Beispiel Zuzug in einen Einzelarbeitsplatz: erst nach sechs Monaten, am 1. September 2027 nach einer Verlegung
    am 1. März 2027. -/
example : zuzugBeginn true ⟨2027, 3, 1⟩ = ⟨2027, 9, 1⟩ := by decide

/-- Beispiel Zuzug sonst: Verlegung am 10. Mai 2027, Leistung erst ab 1. Juni 2027. -/
example : zuzugBeginn false ⟨2027, 5, 10⟩ = ⟨2027, 6, 1⟩ := by decide

end AustrianLawLean.Grundlagen.LandesChancengleichheit
