import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Anwendungsbereich und örtliche Zuständigkeit (§§ 4 und 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012 (Kinder- und Jugendhilfegesetz, Steiermark,
LGBl. Nr. 138/2013). Dokumentnummern: § 4 `LST40014790`, § 6 `LST40014792` (beide ab 31. 12. 2013). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 4 Abs 1: „Voraussetzung für die Gewährung von Leistungen der Kinder- und Jugendhilfe ist der Hauptwohnsitz, mangels eines
solchen der gewöhnliche Aufenthalt, bei Gefahr im Verzug der Aufenthalt, von (werdenden) Eltern, Kindern, Jugendlichen oder
jungen Erwachsenen in der Steiermark.“

§ 4 Abs 2: „Leistungen der Kinder- und Jugendhilfe werden auch dann gewährt, wenn Kinder oder Jugendliche im Rahmen der vollen
Erziehung (§ 28) in einem anderen Bundesland oder im Ausland untergebracht werden, es sei denn, wichtige Gründe sprechen
dagegen.“

§ 6 Abs 1: „Die örtliche Zuständigkeit der Bezirksverwaltungsbehörde richtet sich nach dem Hauptwohnsitz, mangels eines solchen
nach dem gewöhnlichen Aufenthalt von betroffenen (werdenden) Eltern, Kindern, Jugendlichen oder jungen Erwachsenen in der
Steiermark.“

§ 6 Abs 2 Satz 1 und 3: „Bei Gefahr im Verzug ist jene Bezirksverwaltungsbehörde örtlich zuständig, in deren Wirkungsbereich die
erforderlichen Veranlassungen zu treffen sind.“ „Mit der Verständigung geht die Zuständigkeit über.“

§ 6 Abs 5: „Eine bestehende örtliche Zuständigkeit der Bezirksverwaltungsbehörde bleibt aufrecht, wenn Kinder oder Jugendliche
im Rahmen der vollen Erziehung (§ 28) in einem anderen Bezirk untergebracht werden oder in den Fällen des § 4 Abs. 2, es sei
denn, wichtige Gründe sprechen dagegen.“

## Rechtsprechung

* Suchen (28. 12. 2026) nach der Norm `StKJHG` (Vwgh, Lvwg, Justiz) und den Wörtern ‚Kinder- und Jugendhilfegesetz
  Steiermark‘: keine Entscheidung zu §§ 4 oder 6 unter den angezeigten Treffern.
* Auch die Suche nach der Norm `KJHG Stmk 2013` (Vwgh, Lvwg) zeigt keinen Rechtssatz zu §§ 4 oder 6.

## Lesarten

* **Hauptwohnsitz und gewöhnlicher Aufenthalt.** „Mangels eines solchen“ kann heißen: Jeder Hauptwohnsitz verdrängt den
  gewöhnlichen Aufenthalt, oder nur ein Hauptwohnsitz in der Steiermark. `wohnsitzErfuellt` lässt den Fall `offen`; die
  Bezirksfunktionen geben dann `BezirkErgebnis.offen` (außer dem Handlungsbezirk bei Gefahr im Verzug vor der Verständigung),
  bei fehlendem Bezug zur Steiermark dagegen `keiner`. Der Wortlaut nennt mehrere Personen (Eltern, Kinder, junge Erwachsene); das
  Modell prüft eine Person, auf deren Wohnsitz es im Einzelfall ankommt (Eingabe).
* **Gefahr im Verzug (§ 4 Abs 1).** Dann genügt der tatsächliche Aufenthalt in der Steiermark, auch bei Hauptwohnsitz anderswo.

## Geltungsbeginn

Beide Paragraphen seit 31. 12. 2013 (Stammfassung; § 51 Abs 1). Vor diesem Tag geben die Funktionen `offen`
(Jugendwohlfahrtsgesetz 1991, nicht modelliert).

## Nicht modelliert

* § 6 Abs 2 Satz 2 (unverzügliche Verständigung) als Frist: Der Text nennt keine Dauer; nur ihre Wirkung (Satz 3) ist modelliert.
* Welche Gründe ‚wichtig‘ sind (§ 4 Abs 2, § 6 Abs 5): Wertung.
-/

-- Modultabelle: §§ 4, 6 StKJHG | `stkjhg_ohne_bezug_nein`, `stkjhg_gefahr_genuegt_aufenthalt`

namespace AustrianLawLean.StKJHG.Zustaendigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wo eine betroffene Person lebt: Bezirke als Nummern, `none` heißt „nicht in der Steiermark“. Ob irgendwo ein
Hauptwohnsitz besteht, ist getrennt geführt. -/
structure Wohnlage where
  /-- Es besteht irgendwo ein Hauptwohnsitz. -/
  hatHauptwohnsitz : Bool
  /-- Bezirk des Hauptwohnsitzes, `none` außerhalb der Steiermark. -/
  hauptwohnsitzBezirk : Option Nat
  /-- Bezirk des gewöhnlichen Aufenthalts, `none` außerhalb der Steiermark. -/
  gewoehnlicherAufenthaltBezirk : Option Nat
  /-- Bezirk, in dem sich die Person tatsächlich aufhält, `none` außerhalb der Steiermark. -/
  aufenthaltBezirk : Option Nat

/-- Ergebnis einer Bezirksfrage: ein Bezirk, keine Behörde in der Steiermark, oder offen (vom Text oder Stichtag her). -/
inductive BezirkErgebnis where
  /-- Dieser Bezirk. -/
  | bezirk (nummer : Nat)
  /-- Keine Bezirksverwaltungsbehörde in der Steiermark. -/
  | keiner
  /-- Der Text lässt es offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und § 6 Abs 1: der maßgebende Bezirk ohne Gefahr im Verzug: Hauptwohnsitz, mangels eines solchen der gewöhnliche
Aufenthalt. Hauptwohnsitz anderswo mit gewöhnlichem Aufenthalt in der Steiermark ist `offen` (siehe Lesarten). -/
def massgebenderBezirk (w : Wohnlage) : BezirkErgebnis :=
  if w.hatHauptwohnsitz then
    match w.hauptwohnsitzBezirk with
    | some b => .bezirk b
    | none => if w.gewoehnlicherAufenthaltBezirk.isSome then .offen else .keiner
  else
    match w.gewoehnlicherAufenthaltBezirk with
    | some b => .bezirk b
    | none => .keiner

/-- § 4 Abs 1: Ist die Voraussetzung des Wohnsitzes in der Steiermark erfüllt? Liegt der maßgebende Wohnsitz in der
Steiermark, ja; bei Gefahr im Verzug auch bei bloßem Aufenthalt. Hauptwohnsitz anderswo mit gewöhnlichem Aufenthalt in der
Steiermark ist ohne Gefahr `offen` (siehe Lesarten). `offen` auch vor dem 31. 12. 2013. -/
def wohnsitzErfuellt (stichtag : Datum) (gefahrImVerzug : Bool) (w : Wohnlage) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else if gefahrImVerzug && w.aufenthaltBezirk.isSome then .ja
  else match massgebenderBezirk w with
    | .bezirk _ => .ja
    | .offen => .offen
    | .keiner => .nein

/-- § 4 Abs 2: Werden Leistungen trotz Unterbringung außerhalb der Steiermark (anderes Bundesland oder Ausland) im Rahmen der
vollen Erziehung gewährt? Ja, außer wichtige Gründe sprechen dagegen. Ohne volle Erziehung sagt Abs 2 nichts: `offen`. -/
def leistungTrotzUnterbringung (stichtag : Datum) (volleErziehung : Bool) (gruendeDagegen : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ || !volleErziehung then .offen else Wertung.nicht gruendeDagegen

/-- § 6 Abs 2: Zuständiger Bezirk bei Gefahr im Verzug. Vor der Verständigung der nach Abs 1 zuständigen Behörde ist jene
zuständig, in deren Bereich zu handeln ist (`handlungsbezirk`); mit der Verständigung geht die Zuständigkeit auf den Bezirk
nach Abs 1 über. Ohne maßgebenden Wohnsitz in der Steiermark bleibt es beim Handlungsbezirk (Lesart: es gibt keine nach Abs 1
zuständige Behörde). Bei Hauptwohnsitz außerhalb und gewöhnlichem Aufenthalt in der Steiermark ist nach der Verständigung
offen, ob es eine solche Behörde gibt. `offen` auch vor dem 31. 12. 2013. -/
def zustaendig (stichtag : Datum) (gefahrImVerzug verstaendigt : Bool) (handlungsbezirk : Nat) (w : Wohnlage) : BezirkErgebnis :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else if !gefahrImVerzug then massgebenderBezirk w
  else if !verstaendigt then .bezirk handlungsbezirk
  else match massgebenderBezirk w with
    | .keiner => .bezirk handlungsbezirk
    | e => e

/-- § 6 Abs 5: Bleibt die bestehende Zuständigkeit aufrecht, wenn das Kind in voller Erziehung anderswo untergebracht wird
(anderer Bezirk oder Fälle des § 4 Abs 2)? `offen`, wenn Abs 5 den Fall nicht regelt. -/
def zustaendigkeitBleibt (stichtag : Datum) (volleErziehung andererOrt : Bool) (gruendeDagegen : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ || !(volleErziehung && andererOrt) then .offen
  else Wertung.nicht gruendeDagegen

/-- § 6 Abs 3 und 4: Zuständigkeit für die Eignungsfeststellung (Pflegepersonen, Adoptivwerber) und das Verfahren der
Pflegebewilligung: Hauptwohnsitz der Pflegeperson bzw. der Werber, mangels eines solchen ihr gewöhnlicher Aufenthalt. -/
def eignungsBezirk (stichtag : Datum) (w : Wohnlage) : BezirkErgebnis :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen else massgebenderBezirk w

/-! ## Sätze und Beispiele -/

/-- Ohne Wohnsitz und ohne gewöhnlichen Aufenthalt in der Steiermark und ohne Gefahr im Verzug ist die Voraussetzung nicht
erfüllt. -/
theorem stkjhg_ohne_bezug_nein (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (w : Wohnlage)
    (ha : w.hauptwohnsitzBezirk = none) (hg : w.gewoehnlicherAufenthaltBezirk = none) :
    wohnsitzErfuellt stichtag false w = .nein := by
  cases hw : w.hatHauptwohnsitz <;> simp [wohnsitzErfuellt, h, massgebenderBezirk, ha, hg, hw]

/-- Bei Gefahr im Verzug genügt der Aufenthalt in der Steiermark, gleich wo der Hauptwohnsitz liegt. -/
theorem stkjhg_gefahr_genuegt_aufenthalt (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (w : Wohnlage)
    (b : Nat) (ha : w.aufenthaltBezirk = some b) : wohnsitzErfuellt stichtag true w = .ja := by
  simp [wohnsitzErfuellt, h, ha]

/-- Beispiel: Hauptwohnsitz in Wien, gewöhnlicher Aufenthalt und Aufenthalt in Bezirk 3: ohne Gefahr offen, bei Gefahr ja. -/
def beispielBesuch : Wohnlage := ⟨true, none, some 3, some 3⟩

/-- Beispiel: Hauptwohnsitz in Wien, nur auf Besuch in Bezirk 3. -/
def beispielDurchreise : Wohnlage := ⟨true, none, none, some 3⟩

example : wohnsitzErfuellt ⟨2026, 5, 1⟩ false beispielBesuch = .offen := by decide
example : wohnsitzErfuellt ⟨2026, 5, 1⟩ false beispielDurchreise = .nein :=
  stkjhg_ohne_bezug_nein ⟨2026, 5, 1⟩ (by decide) beispielDurchreise rfl rfl
example : wohnsitzErfuellt ⟨2026, 5, 1⟩ true beispielBesuch = .ja :=
  stkjhg_gefahr_genuegt_aufenthalt ⟨2026, 5, 1⟩ (by decide) beispielBesuch 3 rfl
example : wohnsitzErfuellt ⟨2013, 12, 30⟩ true beispielBesuch = .offen := by decide
example : wohnsitzErfuellt ⟨2013, 12, 31⟩ false ⟨false, none, some 2, none⟩ = .ja := by decide

/-- Gefahr im Verzug in Bezirk 7, Hauptwohnsitz in Bezirk 2: erst 7, nach der Verständigung 2. -/
def beispielNotfall : Wohnlage := ⟨true, some 2, some 7, some 7⟩

example : zustaendig ⟨2026, 5, 1⟩ true false 7 beispielNotfall = .bezirk 7 := by decide
example : zustaendig ⟨2026, 5, 1⟩ true true 7 beispielNotfall = .bezirk 2 := by decide
example : zustaendig ⟨2026, 5, 1⟩ false false 7 beispielNotfall = .bezirk 2 := by decide
example : zustaendig ⟨2026, 5, 1⟩ true true 7 beispielBesuch = .offen := by decide
example : zustaendig ⟨2026, 5, 1⟩ true false 7 beispielBesuch = .bezirk 7 := by decide
example : zustaendig ⟨2026, 5, 1⟩ true true 7 beispielDurchreise = .bezirk 7 := by decide
example : eignungsBezirk ⟨2026, 5, 1⟩ beispielNotfall = .bezirk 2 := by decide
/-! Ohne Gefahr: Besuch mit Hauptwohnsitz anderswo ist offen, bei bloßer Durchreise gibt es keine Behörde. -/
example : massgebenderBezirk beispielBesuch = .offen := by decide
example : massgebenderBezirk beispielDurchreise = .keiner := by decide
example : zustaendig ⟨2026, 5, 1⟩ false false 7 beispielDurchreise = .keiner := by decide
example : eignungsBezirk ⟨2013, 12, 30⟩ beispielNotfall = .offen := by decide
example : zustaendig ⟨2013, 12, 31⟩ false false 7 beispielNotfall = .bezirk 2 := by decide
example : zustaendig ⟨2013, 12, 30⟩ false false 7 beispielNotfall = .offen := by decide
example : eignungsBezirk ⟨2013, 12, 31⟩ beispielNotfall = .bezirk 2 := by decide
example : zustaendigkeitBleibt ⟨2026, 5, 1⟩ true true .nein = .ja := by decide
example : zustaendigkeitBleibt ⟨2026, 5, 1⟩ true true .ja = .nein := by decide
example : zustaendigkeitBleibt ⟨2026, 5, 1⟩ false true .nein = .offen := by decide
example : leistungTrotzUnterbringung ⟨2026, 5, 1⟩ true .nein = .ja := by decide
example : leistungTrotzUnterbringung ⟨2026, 5, 1⟩ true .ja = .nein := by decide
example : leistungTrotzUnterbringung ⟨2026, 5, 1⟩ false .nein = .offen := by decide

end AustrianLawLean.StKJHG.Zustaendigkeit
