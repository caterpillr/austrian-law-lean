import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Entgelt bei Dienstverhinderung und Ende durch lange Verhinderung (§§ 40, 60 Abs 1 lit d und Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am
25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 40 (`LNO40071281`, in Kraft seit
30. Jänner 2024), § 60 (`LNO40084240`, seit 6. Jänner 2026), § 71 Abs 19 (`LNO40085439`).

Zitate:
* **§ 40 Abs 1**: „Ist der Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder frühestens 14 Tage nach Dienstantritt durch
  Krankheit an der Dienstleistung verhindert, ohne daß er die Verhinderung vorsätzlich oder grob fahrlässig herbeigeführt hat, so
  behält er den Anspruch auf das Monatsentgelt“ und weitere Zulagen „bis zur Dauer von 42 Kalendertagen, wenn aber das
  Dienstverhältnis fünf Jahre gedauert hat, bis zur Dauer von 91 Kalendertagen, und wenn es zehn Jahre gedauert hat, bis zur Dauer
  von 182 Kalendertagen.“
* **§ 40 Abs 2**: „derart, daß das Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen nur zu zwei Dritteln auf
  die im Abs. 1 angeführten Zeiträume angerechnet wird, wenn jedoch die Minderung der Erwerbsfähigkeit mindestens 70 v.H. beträgt,
  derart, daß das Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen nur zur Hälfte“ (bei Rente nach dem
  Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz und Minderung von mindestens 50 v.H.).
* **§ 40 Abs 3**: „Dauert die Dienstverhinderung über die in den Abs. 1 und 2 bestimmten Zeiträume hinaus, so gebühren dem
  Vertragsbediensteten für die gleichen Zeiträume 40 v.H. der Leistungen gemäß Abs. 1.“
* **§ 40 Abs 5**: „Bei der Ermittlung der Anspruchsdauer nach den Abs. 1 bis 3 sind Dienstverhinderungen mit Unterbrechungen von
  weniger als 6 Monaten innerhalb der letzten 5 Jahre zusammenzurechnen.“
* **§ 40 Abs 6**: „behält der Vertragsbedienstete abweichend von Abs. 1 bis 3 den Anspruch auf den Dienstbezug und den Kinderzuschuss
  bis zur Dauer von einem Jahr.“ (Unfall im Dienst, nicht selbst vorsätzlich oder grob fahrlässig herbeigeführt)
* **§ 40 Abs 7**: „Wird der Vertragsbedienstete nach wenigstens einmonatiger Dienstleistung durch andere wichtige, seine Person
  betreffende Gründe ohne sein Verschulden an der Dienstleistung verhindert, so gebühren ihm die Leistungen gemäß Abs. 1 für die
  ersten 15 Kalendertage in voller Höhe, für weitere 15 Kalendertage in halber Höhe.“
* **§ 40 Abs 8**: „Ist dies nicht der Fall, so gebührt ihnen ein Ergänzungsbetrag auf diese Leistungen, höchstens jedoch im Ausmaß
  von 49 v.H. dieser Leistungen.“
* **§ 40 Abs 9**: „in der Höhe des Unterschiedsbetrages zwischen diesen und 80 v.H. der im Abs. 1 genannten Leistungen. Dieser
  Zuschuss darf 20 v.H. der im Abs. 1 genannten Leistungen nicht übersteigen.“
* **§ 60 Abs 1 lit d**: „durch eine Dienstverhinderung in der gemäß § 40 Abs. 5 zu ermittelnden Dauer eines Jahres wegen eines Unfalles
  oder einer Krankheit oder wegen anderer wichtiger die Person des Vertragsbediensteten betreffender, jedoch nicht von ihm
  verschuldeter Umstände, sofern nicht vorher die Fortsetzung des Dienstverhältnisses vereinbart wurde;“
* **§ 60 Abs 2**: „endet, unbeschadet der Bestimmungen des Abs. 1 lit.a bis c und e bis g, mit Ablauf der einjährigen
  Dienstverhinderung gemäß Abs. 1 lit.d, soferne er Anspruch auf Leistungen aus der gesetzlichen Pensionsversicherung hat;
  ansonsten mit dem Zeitpunkt der Feststellung dieses Anspruches, spätestens aber mit dem Wegfall des Anspruches auf laufende
  Geldleistungen aus dem Versicherungsfall der Arbeitsunfähigkeit infolge Krankheit“.

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Funktionen nehmen den Tag, an dem die Verhinderung beginnt (bei § 60 den Tag, an dem sie beurteilt wird), und geben vor dem
30. Jänner 2024 `none`: Die früheren Fassungen des § 40 lauten anders (Abs 6 vor 2024: keine Fortzahlung beim Dienstunfall von
Rechts wegen; 2015: höhere Sätze im Abs 9). § 71 Abs 19 lässt für Verhinderungen, die bei Inkrafttreten von LGBl. Nr. 11/2024
liefen, den alten Abs 6 weiter gelten; auch diese gibt das Modell als `none`. Die reinen Rechenschritte `hoeheAmTag`,
`ergaenzungCent` und `zuschussCent` haben keinen Stichtag.

## Rechtsprechung

Abgefragt am 25. 12. 2026 mit ‚NÖ LVBG‘ (Justiz sieben, Vwgh zwei Rechtssätze). Einschlägig: OGH RS0125344 (ECLI:AT:OGH0002:2009:RS0125344,
zuletzt 9 ObA 12/24s): »Wenn der Vertragsbedienstete rechtzeitig vor Ablauf der Jahresfrist des § 60 Abs 2 NÖ LVBG einen Antrag auf
Zuweisung einer anderen zumutbaren Aufgabe im Sinne des § 58 NÖ LVBG stellt, der Arbeitgeber diese Verpflichtung aber verletzt, und der
Vertragsbedienstete bei der gemäß § 58 NÖ LVBG zuzuweisenden Aufgabe keinen Krankenstand gehabt hätte, kann sich der Arbeitgeber
nicht auf das Auslaufen der Frist nach § 60 Abs 2 NÖ LVBG berufen.« Zu § 40 kein Rechtssatz (Suche ‚LVBG NÖ §40‘: null).

## Befunde

* **Die Anspruchsdauer springt** von 42 auf 91 Kalendertage mit dem Ablauf von fünf Jahren und auf 182 mit zehn Jahren
  (`anspruchstage_grenzen`), sie sinkt mit längerer Dienstzeit nie (`anspruchstage_monoton`).
* **Frühere Krankenstände verbrauchen den Anspruch** (`abs1_und_abs3_beispiel`): 42 Tage voll, 42 Tage mit 40 v.H., danach nichts;
  nach 40 verbrauchten Tagen sind nur noch zwei volle Tage übrig.
* **Kriegs- und Opferrenten verlängern** die Zeiträume: Bei 70 v.H. zählt ein Tag der Schädigung nur halb (`abs1_und_abs3_beispiel`).
* **Der Dienstunfall verbraucht nichts.** Tage eines Dienstunfalls zählen für spätere Verhinderungen nicht (`verbraucht`).
* **Mutterschutz und Zuschuss sind gedeckelt**: höchstens 49 v.H. (`ergaenzung_gedeckelt`) und 20 v.H. (`zuschuss_gedeckelt`).

## Lesarten

* „Fünf Jahre gedauert“ und „zehn Jahre“: 60 und 120 vollendete Monate am Beginn der Verhinderung; ob eine Schwelle während der
  Verhinderung noch erreicht werden kann, ist nicht geregelt.
* „frühestens 14 Tage nach Dienstantritt“: Krankheit ab dem 14. Tag nach dem Antrittstag (Abstand mindestens 14).
* § 40 Abs 5 als **Kette**: Zurückgerechnet wird von der jetzigen Verhinderung, solange jede Unterbrechung unter sechs Monaten liegt.
  Die Gegenlesart (jede frühere Verhinderung mit Abstand unter sechs Monaten zur jetzigen) zählt weniger.
* § 40 Abs 6: „ein Jahr“ als 365 Kalendertage ist nicht festgelegt, daher ist der 366. Tag `offen`.

## Nicht modelliert

* In `Frueher` gehören nur Verhinderungen nach Abs 1 bis 3; Zeiten eines Beschäftigungsverbots nach Abs 8 sind keine
  Dienstverhinderung. § 49 Abs 2 (Sonderurlaub kann für dienstzeitabhängige Rechte unberücksichtigt bleiben): Die Monate sind Eingabe.
* Die Zulagen, aus denen sich die Leistungen zusammensetzen (Eingabe als Betrag); § 40 Abs 4 (Ende mit dem Dienstverhältnis) als
  eigene Prüfung; § 40 Abs 10 (Anrechnung von Dienstzeiten, siehe `NOeLVBG.Kuendigung`; die Monate sind Eingabe).
* § 16 Abs 3 (Verlust der Geldleistungen bei versäumter Meldung), § 41 (Legalzession).
* Sonderverträge nach § 3 (sie können abweichen).
* Ob die Voraussetzungen des § 1 und des § 70a (Option zum NÖ Landes-Bedienstetengesetz) das Gesetz überhaupt anwenden lassen (Abschnitt „Für wen“).
-/

-- Modultabelle: §§ 40, 60 Abs 1 lit d und Abs 2 NÖ LVBG (Entgelt bei Dienstverhinderung), ein Rechtssatz des OGH | `anspruchstage_grenzen`, `abs1_und_abs3_beispiel`, `ergaenzung_gedeckelt`, `zuschuss_gedeckelt`

namespace AustrianLawLean.NOeLVBG.Dienstverhinderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 40, die modelliert ist (LGBl. Nr. 11/2024, in Kraft seit 30. Jänner 2024). -/
def fassungsbeginn : Datum := ⟨2024, 1, 30⟩

/-- Gilt die modellierte Fassung am `stichtag`? -/
def imZeitraum (stichtag : Datum) : Bool := Datum.le fassungsbeginn stichtag

/-- § 40 Abs 1: Anspruchsdauer in Kalendertagen nach der Dauer des Dienstverhältnisses in vollendeten Monaten (Lesart, siehe Kopf). -/
def anspruchstage (dienstMonate : Nat) : Nat :=
  if dienstMonate < 60 then 42 else if dienstMonate < 120 then 91 else 182

/-- Grenzen der Staffel: 59 Monate 42 Tage, 60 Monate 91, 119 Monate 91, 120 Monate 182. -/
theorem anspruchstage_grenzen :
    anspruchstage 59 = 42 ∧ anspruchstage 60 = 91 ∧ anspruchstage 119 = 91 ∧ anspruchstage 120 = 182 := by decide

/-- Eine längere Dienstzeit verkürzt die Anspruchsdauer nie. -/
theorem anspruchstage_monoton (a b : Nat) (h : a ≤ b) : anspruchstage a ≤ anspruchstage b := by
  unfold anspruchstage
  repeat' split
  all_goals omega

example : anspruchstage 30 ≤ anspruchstage 200 := anspruchstage_monoton 30 200 (by omega)

/-- § 40 Abs 2: Gewicht eines Tages der auf die Schädigung zurückzuführenden Verhinderung in Sechsteln: ganz (6), bei Rente und
Minderung der Erwerbsfähigkeit ab 50 v.H. zwei Drittel (4), ab 70 v.H. die Hälfte (3). Ohne Rente zählt der Tag ganz. -/
def gewichtSechstel (renteKovgOderOfg : Bool) (minderungProzent : Nat) : Nat :=
  if renteKovgOderOfg = false ∨ minderungProzent < 50 then 6 else if minderungProzent < 70 then 4 else 3

/-- Grenzen der Gewichte bei 50 und 70 v.H.; ohne Rente keine Verlängerung. -/
theorem gewicht_grenzen :
    gewichtSechstel true 49 = 6 ∧ gewichtSechstel true 50 = 4 ∧ gewichtSechstel true 69 = 4 ∧ gewichtSechstel true 70 = 3 ∧
    gewichtSechstel false 100 = 6 := by decide

/-- Eine frühere Dienstverhinderung. `unterbrechungMonate` ist der Abstand zur nächstjüngeren (bei der jüngsten: zur jetzigen). -/
structure Frueher where
  /-- Kalendertage der früheren Verhinderung. -/
  tage : Nat
  /-- Volle Monate Unterbrechung danach. -/
  unterbrechungMonate : Nat
  /-- Liegt sie innerhalb der letzten fünf Jahre (Tatsache)? -/
  inLetztenFuenfJahren : Bool
  /-- Unfall im Dienst (§ 40 Abs 6 letzter Satz)? -/
  dienstunfall : Bool
  /-- Gewicht der Tage nach Abs 2 in Sechsteln (`gewichtSechstel`). -/
  gewicht : Nat

/-- § 40 Abs 2, 5 und 6 letzter Satz: die auf den Anspruch anzurechnenden Tage früherer Verhinderungen nach Abs 1 bis 3, in
Sechsteltagen, jüngste zuerst (Lesart Kette, siehe Kopf). -/
def verbraucht : List Frueher → Nat
  | [] => 0
  | f :: rest =>
    if f.unterbrechungMonate < 6 && f.inLetztenFuenfJahren then
      (if f.dienstunfall then 0 else f.tage * f.gewicht) + verbraucht rest
    else 0

/-- Kette: eine Unterbrechung von sechs Monaten beendet die Zusammenrechnung, auch für ältere Zeiten; ein Dienstunfall zählt nicht. -/
theorem verbraucht_beispiel :
    verbraucht [⟨10, 5, true, false, 6⟩, ⟨7, 2, true, true, 6⟩, ⟨20, 6, true, false, 6⟩, ⟨99, 0, true, false, 6⟩] = 60 ∧
    verbraucht [⟨10, 5, true, false, 3⟩] = 30 := by decide

/-- Wie viel von den Leistungen nach Abs 1 gebührt. -/
inductive Hoehe where
  /-- Volle Leistungen. -/
  | voll
  /-- 40 v.H. (Abs 3). -/
  | vierzig
  /-- Halbe Höhe (Abs 7). -/
  | haelfte
  /-- Kein Anspruch aus dieser Bestimmung. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 40 Abs 1 bis 3: die Höhe am `tag` (1 ist der erste Kalendertag) der jetzigen Verhinderung. `angerechnet` sind die nach Abs 5
schon verbrauchten Sechsteltage (`verbraucht`), `gewicht` das der jetzigen Verhinderung nach Abs 2. -/
def hoeheAmTag (dienstMonate angerechnet gewicht tag : Nat) : Hoehe :=
  if tag * gewicht + angerechnet ≤ 6 * anspruchstage dienstMonate then .voll
  else if tag * gewicht + angerechnet ≤ 12 * anspruchstage dienstMonate then .vierzig
  else .nichts

/-- Unter fünf Jahren Dienst: Tag 42 voll, Tag 43 und 84 mit 40 v.H., Tag 85 nichts; mit 40 verbrauchten Tagen nur noch zwei volle.
Bei Rente und 70 v.H. (Gewicht 3) sind 84 Tage voll. -/
theorem abs1_und_abs3_beispiel :
    hoeheAmTag 12 0 6 42 = .voll ∧ hoeheAmTag 12 0 6 43 = .vierzig ∧ hoeheAmTag 12 0 6 84 = .vierzig ∧
    hoeheAmTag 12 0 6 85 = .nichts ∧ hoeheAmTag 12 240 6 2 = .voll ∧ hoeheAmTag 12 240 6 3 = .vierzig ∧
    hoeheAmTag 12 0 3 84 = .voll ∧ hoeheAmTag 12 0 3 85 = .vierzig := by decide

/-- Art der jetzigen Verhinderung. -/
inductive Grund where
  /-- Unfall außerhalb des Dienstes. -/
  | unfall
  /-- Krankheit. -/
  | krankheit
  /-- Unfall im Dienst (§ 40 Abs 6). -/
  | dienstunfall
  /-- Anderer wichtiger, die Person betreffender Grund (§ 40 Abs 7). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Lage der jetzigen Verhinderung. Alle Angaben sind Tatsachen. -/
structure Lage where
  /-- Art. -/
  grund : Grund
  /-- Kalendertage zwischen Dienstantritt und Beginn der Verhinderung. -/
  tageSeitAntritt : Nat
  /-- Vollendete Monate des Dienstverhältnisses am Beginn (mit Anrechnung nach § 40 Abs 10). -/
  dienstMonate : Nat
  /-- Nach § 40 Abs 5 schon verbrauchte Sechsteltage (`verbraucht`). -/
  angerechnet : Nat
  /-- Gewicht der jetzigen Verhinderung nach Abs 2 (`gewichtSechstel`, ohne Schädigung 6). -/
  gewicht : Nat
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt (Abs 7: verschuldet). -/
  verschuldet : Wertung

/-- Ergebnis: die Höhe, eine offene Frage oder nicht geregelt. -/
inductive Ergebnis where
  /-- Höhe steht fest. -/
  | hoehe (h : Hoehe)
  /-- Hängt von einer offenen Wertung oder Lesart ab. -/
  | offen
  /-- Von den Absätzen dieser Funktion nicht erfasst. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 40 Abs 1, 3, 6 und 7: was am `tag` der Verhinderung gebührt. Ohne Dienstantritt-Voraussetzung (Krankheit vor dem 14. Tag,
Abs 7 ohne einmonatige Dienstleistung) `nichtErfasst`, nicht „nichts“. `none` vor dem Fassungsbeginn und bei unmöglichen Eingaben
(Tag 0, Gewicht nach Abs 2 nicht 6, 4 oder 3 Sechstel). -/
def anspruch (beginn : Datum) (l : Lage) (tag : Nat) : Option Ergebnis :=
  if imZeitraum beginn = false ∨ tag = 0 ∨ (l.gewicht ≠ 6 ∧ l.gewicht ≠ 4 ∧ l.gewicht ≠ 3) then none else
  some <|
    let regulaer : Ergebnis := .hoehe (hoeheAmTag l.dienstMonate l.angerechnet l.gewicht tag)
    let ohneSchuld (e : Ergebnis) : Ergebnis :=
      match l.verschuldet with
      | .ja => .nichtErfasst
      | .nein => e
      | .offen => .offen
    match l.grund with
    | .unfall => ohneSchuld regulaer
    | .krankheit => if l.tageSeitAntritt < 14 then .nichtErfasst else ohneSchuld regulaer
    | .dienstunfall =>
      -- bei Verschulden gilt weder Abs 6 noch Abs 1
      match l.verschuldet with
      | .ja => .nichtErfasst
      | .offen => .offen
      | .nein => if tag ≤ 365 then .hoehe .voll else .offen
    | .sonstiger =>
      if l.dienstMonate < 1 then .nichtErfasst
      else ohneSchuld (.hoehe (if tag ≤ 15 then .voll else if tag ≤ 30 then .haelfte else .nichts))

/-- Ein unverschuldeter Krankenstand ab dem 14. Tag: Tag 42 voll. -/
def beispielKrank : Lage := ⟨.krankheit, 14, 12, 0, 6, .nein⟩

/-- Beide Seiten der 14-Tage-Grenze, das Verschulden und der Geltungsbeginn. -/
theorem anspruch_beispiele_noelvbg :
    anspruch ⟨2026, 3, 2⟩ beispielKrank 42 = some (.hoehe .voll) ∧
    anspruch ⟨2026, 3, 2⟩ { beispielKrank with tageSeitAntritt := 13 } 1 = some .nichtErfasst ∧
    anspruch ⟨2026, 3, 2⟩ { beispielKrank with verschuldet := .ja } 1 = some .nichtErfasst ∧
    anspruch ⟨2026, 3, 2⟩ { beispielKrank with verschuldet := .offen } 1 = some .offen ∧
    anspruch ⟨2024, 1, 29⟩ beispielKrank 1 = none ∧
    anspruch ⟨2024, 1, 30⟩ beispielKrank 1 = some (.hoehe .voll) := by decide

/-- Unmögliche Eingaben: Tag 0 und ein Gewicht außerhalb von Abs 2 ergeben keine Antwort. -/
theorem anspruch_unmoeglich_noelvbg :
    anspruch ⟨2026, 3, 2⟩ beispielKrank 0 = none ∧ anspruch ⟨2026, 3, 2⟩ { beispielKrank with gewicht := 0 } 1 = none ∧
    anspruch ⟨2026, 3, 2⟩ { beispielKrank with gewicht := 4 } 1 = some (.hoehe .voll) ∧
    anspruch ⟨2026, 3, 2⟩ { beispielKrank with gewicht := 3 } 1 = some (.hoehe .voll) := by decide

/-- Dienstunfall und sonstiger Grund: ein Jahr voll (der 366. Tag offen); 15 Tage voll, 15 Tage halb. -/
theorem dienstunfall_und_sonstiger_beispiele :
    anspruch ⟨2026, 3, 2⟩ ⟨.dienstunfall, 0, 0, 0, 6, .nein⟩ 365 = some (.hoehe .voll) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.dienstunfall, 0, 0, 0, 6, .nein⟩ 366 = some .offen ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 100, 3, 0, 6, .nein⟩ 15 = some (.hoehe .voll) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 100, 3, 0, 6, .nein⟩ 16 = some (.hoehe .haelfte) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 100, 3, 0, 6, .nein⟩ 31 = some (.hoehe .nichts) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 20, 0, 0, 6, .nein⟩ 1 = some .nichtErfasst ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 20, 1, 0, 6, .nein⟩ 1 = some (.hoehe .voll) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.sonstiger, 100, 3, 0, 6, .nein⟩ 30 = some (.hoehe .haelfte) ∧
    anspruch ⟨2026, 3, 2⟩ ⟨.dienstunfall, 0, 0, 0, 6, .ja⟩ 1 = some .nichtErfasst := by decide

/-- § 40 Abs 8 (Mutterschutz): Ergänzungsbetrag in Cent auf die Barleistung der Sozialversicherung, höchstens 49 v.H. der Leistungen
`bezugCent` (abgerundet; die Rundung regelt der Text nicht). -/
def ergaenzungCent (bezugCent barleistungCent : Nat) : Nat :=
  min (bezugCent - barleistungCent) (bezugCent * 49 / 100)

/-- Der Ergänzungsbetrag übersteigt 49 v.H. nie und entfällt, wenn die Barleistung die Leistungen erreicht. -/
theorem ergaenzung_gedeckelt (b l : Nat) : ergaenzungCent b l * 100 ≤ b * 49 ∧ (b ≤ l → ergaenzungCent b l = 0) := by
  unfold ergaenzungCent
  constructor
  · omega
  · intro h
    omega

/-- Beide Seiten: bei 3 000 Euro und 2 000 Euro Barleistung 1 000 Euro; bei 1 000 Euro Barleistung nur 1 470 Euro (49 v.H.). -/
theorem ergaenzung_beispiel : ergaenzungCent 300000 200000 = 100000 ∧ ergaenzungCent 300000 100000 = 147000 := by decide

/-- § 40 Abs 9: Zuschuss in Cent für unkündbare Vertragsbedienstete (und gesundheitlich nicht übernommene) nach Ablauf der Frist des
§ 60 Abs 1 lit d: Unterschied zwischen Krankengeld und 80 v.H., höchstens 20 v.H. der Leistungen (abgerundet). Für am Stichtag des
§ 71 Abs 18 laufende Zuschüsse gilt der frühere § 40 Abs 9; das ist nicht gerechnet. -/
def zuschussCent (bezugCent krankengeldCent : Nat) : Nat :=
  min (bezugCent * 80 / 100 - krankengeldCent) (bezugCent * 20 / 100)

/-- Der Zuschuss übersteigt 20 v.H. nie. -/
theorem zuschuss_gedeckelt (b k : Nat) : zuschussCent b k * 100 ≤ b * 20 := by
  unfold zuschussCent
  omega

/-- Bei 3 000 Euro Leistungen: Krankengeld 2 000 Euro gibt 400 Euro, 1 000 Euro gibt den Deckel 600 Euro, 2 400 Euro gibt nichts. -/
theorem zuschuss_beispiel :
    zuschussCent 300000 200000 = 40000 ∧ zuschussCent 300000 100000 = 60000 ∧ zuschussCent 300000 240000 = 0 := by decide

/-- § 60 Abs 1 lit d und Abs 2 mit RS0125344: Endet das Dienstverhältnis durch die Verhinderung? -/
structure Langzeit where
  /-- Ist die nach § 40 Abs 5 ermittelte Dauer eines Jahres erreicht (Tatsache)? -/
  jahrErreicht : Bool
  /-- Wurde vorher die Fortsetzung vereinbart? -/
  fortsetzungVereinbart : Bool
  /-- Unkündbar oder aus gesundheitlichen Gründen nicht in das unkündbare Dienstverhältnis übernommen (Abs 2)? -/
  abs2Gruppe : Bool
  /-- Besteht ein Anspruch auf Pension? -/
  pensionsanspruch : Bool
  /-- RS0125344: Antrag nach § 58 rechtzeitig gestellt, Pflicht verletzt und ohne Krankenstand bei der anderen Aufgabe? -/
  berufungAufFristVerwehrt : Wertung

/-- Wie das Dienstverhältnis steht. -/
inductive Folge where
  /-- Endet mit Ablauf des Jahres. -/
  | endetMitAblauf
  /-- Endet nach Abs 2 später: mit Feststellung des Pensionsanspruchs, spätestens mit dem Ende des Krankengeldes. -/
  | endetSpaeter
  /-- Endet aus diesem Grund nicht. -/
  | endetNicht
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 60 Abs 1 lit d, Abs 2. Die Ausnahme „vereinbarte Fortsetzung“ steht in Abs 1 lit d; ob sie auch Abs 2 erfasst, folgt aus dem
Verweis auf „Abs. 1 lit.d“ (**Lesart**). RS0125344 betrifft nur die Frist des Abs 2; ob der Gedanke auch bei kündbaren Bediensteten
(Abs 1 lit d) gilt, wäre eine **Analogie** und bleibt `offen`. `none` vor dem Fassungsbeginn des § 40. -/
def folge (beurteilungstag : Datum) (l : Langzeit) : Option Folge :=
  if imZeitraum beurteilungstag = false then none else
  some <|
    if l.jahrErreicht = false || l.fortsetzungVereinbart then .endetNicht
    else if l.abs2Gruppe = false then (if l.berufungAufFristVerwehrt = .nein then .endetMitAblauf else .offen)
    else match l.berufungAufFristVerwehrt with
      | .ja => .endetNicht
      | .offen => .offen
      | .nein => if l.pensionsanspruch then .endetMitAblauf else .endetSpaeter

/-- Ein Jahr Krankenstand: kündbar endet es, unkündbar ohne Pensionsanspruch erst später, mit verletzter § 58-Pflicht gar nicht
(kündbar: offen). -/
theorem folge_beispiele_noelvbg :
    folge ⟨2026, 3, 2⟩ ⟨true, false, false, false, .nein⟩ = some .endetMitAblauf ∧
    folge ⟨2026, 3, 2⟩ ⟨true, false, false, false, .ja⟩ = some .offen ∧
    folge ⟨2026, 3, 2⟩ ⟨true, true, false, false, .nein⟩ = some .endetNicht ∧
    folge ⟨2026, 3, 2⟩ ⟨false, false, false, false, .nein⟩ = some .endetNicht ∧
    folge ⟨2026, 3, 2⟩ ⟨true, false, true, true, .nein⟩ = some .endetMitAblauf ∧
    folge ⟨2026, 3, 2⟩ ⟨true, false, true, false, .nein⟩ = some .endetSpaeter ∧
    folge ⟨2026, 3, 2⟩ ⟨true, false, true, true, .ja⟩ = some .endetNicht ∧
    folge ⟨2026, 3, 2⟩ ⟨true, false, true, true, .offen⟩ = some .offen := by decide

end AustrianLawLean.NOeLVBG.Dienstverhinderung
