import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Unterstützungsfondsgesetz – Alleinerziehende: Begünstigte (§§ 2, 4, 7 UFAEG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bundesrecht, „Unterstützungsfondsgesetz – Alleinerziehende“, BGBl. I Nr. 44/2026, Fassung vom
23. 12. 2026 (Abfrage über das RIS, CC BY 4.0). Dokumentnummern: § 2 NOR40278806, § 4 NOR40278808,
§ 7 NOR40278811, § 23 (Inkrafttreten 1. 7. 2026) NOR40278827.

Wortlaut, Auszüge:
- § 4 Abs 1: „Empfängerinnen bzw. Empfänger von Zuwendungen sind alleinerziehende Personen, sofern“ (Z 1 bis 5).
- § 2 Z 3: „Aussichtslos ist die Geltendmachung von Unterhaltsansprüchen jedenfalls, wenn“ die Schuldnerin bzw.
  der Schuldner nachweislich nicht leistungsfähig oder nicht greifbar ist oder eine Rechtsverfolgung im Ausland
  keine Aussicht auf Erfolg hat.
- § 2 Z 4: „Unzumutbar ist die Geltendmachung von Unterhaltsansprüchen jedenfalls, wenn“ glaubhaft gemacht
  werden kann, dass die Rechtsverfolgung die Gefahr von Gewalt durch die Schuldnerin bzw. den Schuldner nach
  sich ziehen würde.
- § 7: „Keine Zuwendung nach diesem Gesetz kann für Kinder gewährt werden, die […] untergebracht sind“.

## Rechtsprechung

Keine Rechtsprechung gefunden, abgefragt am 23. 12. 2026 über das RIS: Justiz (Rechtssätze und Entscheidungstexte),
Vwgh (Entscheidungstexte) und Vfgh (Rechtssätze und Entscheidungstexte) mit dem Gesetzesnamen ‚Unterstützungsfonds für
Alleinerziehende‘, jeweils 0 Treffer. Das Gesetz gilt seit 1. 7. 2026. Null Treffer heißen nur, dass unter dieser Abfrage
nichts verzeichnet ist.

## Befunde

* **Ausschluss schlägt offen** (`unterhalt_schlaegt_offen`): Wird Unterhalt oder Unterhaltsvorschuss geleistet,
  ist die Zuwendung `nein`, auch wenn die Aussichtslosigkeit nach § 2 Z 3 außerhalb der „jedenfalls“-Fälle offen
  ist. Die Tatfrage (geleistet oder nicht) entscheidet vor der Rechtsfrage.
* **Aussichtslosigkeit und Unzumutbarkeit** (`aussichtslos`, `unzumutbar`): In den „jedenfalls“-Fällen des
  Gesetzes ist die Voraussetzung erfüllt (`.ja`); sonst entscheidet die Eingabe `aussichtslosSonst` bzw.
  `unzumutbarSonst`, deren Voreinstellung `.offen` ist. Die Abgrenzung außerhalb der „jedenfalls“-Fälle ist
  eine offene Lesart des Wortlauts (Eingabe, nicht im Code entschieden).
* **Kindeseigenschaft nach Altersgrenzen** (`kindGilt`, `erstausbildung_grenze_19`): Die Ausbildung verlängert die
  Kindeseigenschaft nur bis zur Vollendung des 19. Lebensjahres. Das Alter wird in vollendeten Lebensjahren nach
  § 903 ABGB gerechnet (`Grundlagen.Lebensalter.lebensalter`); der Tag vor und der Tag des 19. Geburtstags
  liegen beide Seiten der Grenze.
* **Aufenthalt** (`Aufenthalt`): Die Stufen der Z 3 sind eigene Tatsachen. Die Ausnahme für Aufenthaltsbewilligungen
  nach § 8 Abs 1 Z 12 NAG ist eine eigene Eingabe.

## Nicht modelliert

* § 2 Z 2 zweiter Satz, Behinderung: Der Nachweis (§ 8 Abs 6 FLAG) ist eine Eingabe, nicht geprüft.
* § 4 Abs 2 Z 2 (Waisenlücke): Die Eingabe `waiseWartezeitLuecke` macht die Lage `offen`; die Verknüpfung mit
  Abs 4 (Unterhalt und Unterhaltsvorschuss fehlen) ist noch nicht gelesen.
* § 4 Abs 4 bis 6 (Darlegung und Erklärung der Unterhaltslage) und § 5 Abs 5 (Anrechnung): nicht modelliert.
* § 5 Abs 1 (Befristung nach § 9 Abs 2): nicht modelliert.
* § 6 Abs 6 (Befreiung von der Einkommensgrenze) steht in `Zuwendung.lean`, nicht hier.
* § 5 Abs 2 (Starthilfe bis 4 000 Euro bei Gewaltbetroffenheit) und § 5 Abs 3 (Zuwendungen zur Vermeidung sozialer
  Härtefälle, abweichend von § 4): Ermessen, nicht modelliert.
* § 9 (Antrag, gesetzliche Vertretung), § 10 (Clearingstelle), § 16 (Meldepflicht), § 17 (Rückforderung).
* Mehrere Kinder: Die Funktionen rechnen je ein Kind; eine Aggregation über mehrere Kinder ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 7 UFG-AE (Unterstützungsfondsgesetz – Alleinerziehende) | `beguenstigt`, `unterhalt_schlaegt_offen`, `erstausbildung_grenze_19`

namespace AustrianLawLean.UFAEG.Beguenstigte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 4 Abs 1 Z 3: Aufenthalt der alleinerziehenden Person und des Kindes. Jede Stufe ist eine Tatsache; es gibt
    keine Voreinstellung. -/
inductive Aufenthalt where
  /-- Z 3 lit a: österreichische Staatsbürgerschaft. -/
  | staatsbuerger
  /-- Z 3 lit b: EU-, EWR- oder Schweizer Bürgerin bzw. Bürger, nach §§ 51 bis 57 NAG zum Aufenthalt berechtigt und
      seit mehr als drei Monaten in Österreich aufhältig. -/
  | unionsbuerger (nagBerechtigt : Bool) (mehrAlsDreiMonate : Bool)
  /-- Z 3 lit c: rechtmäßiger Aufenthalt nach § 8 NAG; `ausnahmeZ12` ist wahr, wenn es eine Aufenthaltsbewilligung
      nach § 8 Abs 1 Z 12 NAG ist (dann ausgenommen). -/
  | rechtmaessigNachNAG (ausnahmeZ12 : Bool)
  /-- Z 3 lit c: rechtmäßiger Aufenthalt nach §§ 54 ff AsylG 2005. -/
  | rechtmaessigNachAsylG
  /-- Z 3 lit d bis f: Asyl, subsidiärer Schutz oder Vertriebenen-Status (AsylG 2005). -/
  | asylOderSchutz
  /-- Keine der Stufen der Z 3. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Aufenthaltsstufe erfüllt § 4 Abs 1 Z 3. Reines Tatsachen-Bool, keine Wertung. -/
def Aufenthalt.erfuellt : Aufenthalt → Bool
  | .staatsbuerger => true
  | .unionsbuerger nag mehr => nag && mehr
  | .rechtmaessigNachNAG ausnahme => !ausnahme
  | .rechtmaessigNachAsylG => true
  | .asylOderSchutz => true
  | .keiner => false

/-- Ein Kind im Sinn des § 2 Z 2 und die Tatsachen des § 7. Alle Felder sind Pflichtangaben. -/
structure Kind where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- § 2 Z 2: Obsorge bzw. Pflege und Erziehung liegen bei der alleinerziehenden Person. -/
  obsorgeBeiDerPerson : Bool
  /-- § 2 Z 2 zweiter Satz: zielstrebig verfolgte Schul- oder Berufsausbildung zur Erstausbildung. -/
  erstausbildung : Bool
  /-- § 2 Z 2 zweiter Satz: Behinderung, nachgewiesen nach § 8 Abs 6 FLAG, die das Kind voraussichtlich dauernd
      außerstande macht, sich selbst den Unterhalt zu verschaffen. -/
  behinderungNachgewiesen : Bool
  /-- § 2 Z 2 zweiter Satz: die Behinderung ist vor Vollendung des 21. Lebensjahres eingetreten, oder während einer
      späteren Berufsausbildung und spätestens vor Vollendung des 25. Lebensjahres. Das Alter ist das bei Eintritt;
      am Stichtag selbst gibt es keine Altersgrenze für die Behinderung. -/
  behinderungFruehOderBerufsausbildung : Bool
  /-- § 7: Unterbringung im Sinn der Vorschrift (Maßnahme der Sozial- oder Behindertenhilfe, volle Erziehung,
      Pflegeperson, sozialpädagogische Einrichtung oder Vollversorgung). -/
  untergebracht : Bool

/-- Kindeseigenschaft nach § 2 Z 2 am Stichtag: die Obsorge liegt bei der Person, und das Kind ist minderjährig,
    oder in Erstausbildung bis zur Vollendung des 19. Lebensjahres, oder behindert (Eintritt nach § 2 Z 2, vgl.
    das Feld `behinderungFruehOderBerufsausbildung`). Die Obsorge gilt nach dem Wortlaut für alle drei Fälle. -/
def kindGilt (k : Kind) (stichtag : Datum) : Bool :=
  let alter := Datum.lebensalter k.geburt stichtag
  k.obsorgeBeiDerPerson &&
    (decide (alter < 18) || (k.erstausbildung && decide (alter < 19)) ||
      (k.behinderungNachgewiesen && k.behinderungFruehOderBerufsausbildung))

/-- Ein Fall: die Tatsachen zur alleinerziehenden Person und zu einem Kind. Die Wertungen `aussichtslosSonst` und
    `unzumutbarSonst` decken nur das ab, was die „jedenfalls“-Tatbestände nicht erfassen; ihre Eingabe ist
    `.offen`, nie `.ja` oder `.nein`, solange der Fall nicht entschieden ist. -/
structure Fall where
  /-- § 2 Z 1: lebt mit zumindest einem Kind, nicht mit Ehepartnerin bzw. -partner, eingetragener Partnerin bzw.
      -partner oder Lebensgefährtin bzw. -gefährte im gemeinsamen Haushalt. -/
  alleinerziehend : Bool
  /-- § 2 Z 5: gemeinsamer Haushalt (Zusammenleben in einer Wohneinheit; die Zweitunterkunft für die Ausbildung
      hebt ihn nicht auf). -/
  gemeinsamerHaushalt : Bool
  /-- § 4 Abs 1 Z 4: gemeinsamer Hauptwohnsitz im Bundesgebiet. -/
  hauptwohnsitz : Bool
  /-- § 4 Abs 1 Z 3: Aufenthalt. -/
  aufenthalt : Aufenthalt
  /-- Das Kind (§ 2 Z 2, § 7). -/
  kind : Kind
  /-- § 4 Abs 2 Z 2: Halb- oder Vollwaise, die mangels Erfüllung der Wartezeit des verstorbenen Elternteils keine
      Waisenpension (oder gleichzuhaltenden Genuss) bezieht. Der Ausbleiben-Tatbestand ist damit nicht vollständig
      gelesen; siehe `ausbleiben`. -/
  waiseWartezeitLuecke : Bool
  /-- § 4 Abs 3: Bezug einer wiederkehrenden Leistung nach § 4 Abs 2 oder gleichzuhaltender Leistung. Dann kann keine
      Zuwendung gewährt werden. -/
  waisenleistungBezogen : Bool
  /-- § 4 Abs 2 Z 1: für das Kind wird kein Unterhalt (§ 231 ABGB) geleistet. -/
  unterhaltGeleistet : Bool
  /-- § 4 Abs 2 Z 1: für das Kind wird kein Unterhaltsvorschuss (UVG) geleistet. -/
  uvgGeleistet : Bool
  /-- § 2 Z 3, erster „jedenfalls“-Fall: Schuldnerin bzw. Schuldner nachweislich nicht leistungsfähig oder nicht greifbar. -/
  schuldnerNichtLeistungsfaehigOderNichtGreifbar : Bool
  /-- § 2 Z 3, zweiter „jedenfalls“-Fall: Rechtsverfolgung im Ausland ohne Aussicht auf Erfolg. -/
  auslandOhneAussicht : Bool
  /-- § 2 Z 4 „jedenfalls“-Fall: glaubhaft zu machen, dass die Rechtsverfolgung die Gefahr von Gewalt nach sich zöge. -/
  gewaltGlaubhaft : Bool
  /-- Aussichtslosigkeit außerhalb der „jedenfalls“-Fälle (§ 2 Z 3): Lesart, Eingabe, Voreinstellung `.offen`. -/
  aussichtslosSonst : Wertung
  /-- Unzumutbarkeit außerhalb der „jedenfalls“-Fälle (§ 2 Z 4): Lesart, Eingabe, Voreinstellung `.offen`. -/
  unzumutbarSonst : Wertung

/-- § 2 Z 3: „jedenfalls“-Tatbestand erfüllt. -/
def jedenfallsAussichtslos (f : Fall) : Bool :=
  f.schuldnerNichtLeistungsfaehigOderNichtGreifbar || f.auslandOhneAussicht

/-- § 2 Z 3: Geltendmachung aussichtslos. Ist ein „jedenfalls“-Tatbestand erfüllt, ist das `.ja`; sonst entscheidet
    die Eingabe `aussichtslosSonst` (offen, solange sie es ist). -/
def aussichtslos (f : Fall) : Wertung :=
  if jedenfallsAussichtslos f = true then .ja else f.aussichtslosSonst

/-- § 2 Z 4: Geltendmachung unzumutbar. Die glaubhaft gemachte Gewaltgefahr ist ein „jedenfalls“-Tatbestand. -/
def unzumutbar (f : Fall) : Wertung :=
  if f.gewaltGlaubhaft = true then .ja else f.unzumutbarSonst

/-- § 4 Abs 2: Ausbleiben von Unterhalt oder Hinterbliebenenleistungen. Die Lücke der Waisenleistung (Z 2) ist nach
    dem Wortlaut hier nicht vollständig gelesen, daher `offen`. Sonst (Z 1): Ist für das Kind Unterhalt oder
    Unterhaltsvorschuss geleistet, ist das Ausbleiben `nein` (Tatfrage vor der Rechtsfrage); sonst gilt: aussichtslos
    oder unzumutbar. -/
def ausbleiben (f : Fall) : Wertung :=
  if f.waiseWartezeitLuecke = true then .offen
  else if (f.unterhaltGeleistet || f.uvgGeleistet) = true then .nein
  else Wertung.oder (aussichtslos f) (unzumutbar f)

/-- Die Tatsachen-Voraussetzungen des § 2 Z 1 und 5, § 4 Abs 1 Z 3 und 4, § 2 Z 2 und § 7 liegen fest. Reines
    Tatsachen-Bool; die Wertungen des § 2 Z 3 und 4 kommen erst in `ausbleiben` dazu. -/
def voraussetzungenFestgestellt (f : Fall) (stichtag : Datum) : Bool :=
  f.alleinerziehend && f.gemeinsamerHaushalt && f.hauptwohnsitz && f.aufenthalt.erfuellt &&
    kindGilt f.kind stichtag && !f.kind.untergebracht && !f.waisenleistungBezogen

/-- § 4 Abs 1 und 2 Z 1, § 2 Z 1 bis 5, § 7: begünstigt im Sinn des Gesetzes (für ein Kind). Fehlt eine
    Voraussetzung, ist das `nein`; sonst das Ergebnis von `ausbleiben`. -/
def beguenstigt (f : Fall) (stichtag : Datum) : Wertung :=
  if voraussetzungenFestgestellt f stichtag = true then ausbleiben f else .nein

/-! ## Sätze -/

/-- Muster: Kind mit Geburt 24. 12. 2007 in Erstausbildung, sonst ohne Tatsache (§ 2 Z 2). -/
def musterKind19 : Kind :=
  { geburt := ⟨2007, 12, 24⟩
    obsorgeBeiDerPerson := true
    erstausbildung := true
    behinderungNachgewiesen := false
    behinderungFruehOderBerufsausbildung := false
    untergebracht := false }


/-- Feststehender Ausschluss schlägt offen: Wird Unterhalt geleistet (und liegt keine Waisenlücke vor), ist die
    Zuwendung `nein`, auch wenn Aussichtslosigkeit und Unzumutbarkeit offen sind. -/
theorem unterhalt_schlaegt_offen (f : Fall) (stichtag : Datum) (h : f.unterhaltGeleistet = true)
    (hw : f.waiseWartezeitLuecke = false) : beguenstigt f stichtag = .nein := by
  unfold beguenstigt ausbleiben
  split <;> simp [h, hw]

/-- § 4 Abs 3: Bezug einer Waisenleistung schließt die Zuwendung aus, auch bei sonst offener Lage. -/
theorem waisenleistung_schliesst_aus (f : Fall) (stichtag : Datum) (h : f.waisenleistungBezogen = true) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h]

/-- Ein fehlender Aufenthalt (§ 4 Abs 1 Z 3, Stufe `keiner`) schließt aus, auch wenn die Wertungen offen sind. -/
theorem keiner_schlaegt_offen (f : Fall) (stichtag : Datum) (h : f.aufenthalt = .keiner) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h, Aufenthalt.erfuellt]

/-- § 7: Ein untergebrachtes Kind ist ausgeschlossen, auch wenn alle anderen Voraussetzungen erfüllt sind. -/
theorem untergebracht_schliesst_aus (f : Fall) (stichtag : Datum) (h : f.kind.untergebracht = true) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h]

/-- Die „jedenfalls“-Tatbestände des § 2 Z 3 machen die Aussichtslosigkeit fest, egal was die Eingabe sagt. -/
theorem jedenfalls_aussichtslos_ja (f : Fall) (h : jedenfallsAussichtslos f = true) :
    aussichtslos f = .ja := by
  unfold aussichtslos
  simp [h]

/-- Die Grenze der Kindeseigenschaft (§ 2 Z 2): Eine Erstausbildung hält das Kind am Tag vor seinem 19. Geburtstag
    im Kreis der Kinder und am Tag des 19. Geburtstags nicht mehr. -/
theorem erstausbildung_grenze_19 :
    kindGilt musterKind19 ⟨2026, 12, 23⟩ = true ∧ kindGilt musterKind19 ⟨2026, 12, 24⟩ = false := by
  decide

/-! ## Muster und Beispiele

Die folgenden Definitionen sind ausdrückliche Muster für Beispiele und Tests. Sie sind keine Voreinstellungen für
echte Fälle. -/

/-- Muster: ein Kind, geboren 1. 3. 2015, ohne Sonderfälle. -/
def musterKind2015 : Kind :=
  { geburt := ⟨2015, 3, 1⟩
    obsorgeBeiDerPerson := true
    erstausbildung := false
    behinderungNachgewiesen := false
    behinderungFruehOderBerufsausbildung := false
    untergebracht := false }

/-- Muster: alleinerziehende Person mit einem Kind (Geburt 1. 3. 2015), Unterhalt nicht geleistet, Schuldner
    nicht auffindbar (§ 2 Z 3 „jedenfalls“), österreichische Staatsbürgerschaft. -/
def musterFall : Fall :=
  { alleinerziehend := true
    gemeinsamerHaushalt := true
    hauptwohnsitz := true
    aufenthalt := .staatsbuerger
    kind := musterKind2015
    unterhaltGeleistet := false
    uvgGeleistet := false
    schuldnerNichtLeistungsfaehigOderNichtGreifbar := true
    auslandOhneAussicht := false
    gewaltGlaubhaft := false
    aussichtslosSonst := .offen
    unzumutbarSonst := .offen
    waiseWartezeitLuecke := false
    waisenleistungBezogen := false }

/-- Muster-Stichtag. -/
def musterStichtag : Datum := ⟨2026, 12, 23⟩

example : beguenstigt musterFall musterStichtag = .ja := by decide

example : aussichtslos musterFall = .ja := by decide

/-- Ein Muster, in dem die Aussichtslosigkeit außerhalb der „jedenfalls“-Fälle offen bleibt und kein Tatbestand
    erfüllt ist: das Ergebnis ist offen, nicht `nein` und nicht `ja`. -/
example :
    beguenstigt
      { musterFall with
        schuldnerNichtLeistungsfaehigOderNichtGreifbar := false
        unzumutbarSonst := .nein } musterStichtag = .offen := by decide

/-- Dasselbe Muster mit geleistetem Unterhalt: `nein`, auch wenn die Aussichtslosigkeit offen wäre. -/
example :
    beguenstigt
      { musterFall with
        unterhaltGeleistet := true
        schuldnerNichtLeistungsfaehigOderNichtGreifbar := false
        aussichtslosSonst := .offen } musterStichtag = .nein := by
  decide

/-- Ein Beispiel mit dem Aufenthalt „keiner“ (§ 4 Abs 1 Z 3 nicht erfüllt). -/
example : beguenstigt { musterFall with aufenthalt := .keiner } musterStichtag = .nein := by decide

end AustrianLawLean.UFAEG.Beguenstigte
