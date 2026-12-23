import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Unterstützungsfondsgesetz – Alleinerziehende: Begünstigte (§§ 2, 4, 7 UFG-AE)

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

* **Volljährige Kinder brauchen keine aufrechte Obsorge** (`kindGilt`, `volljaehrig_ohne_obsorge`): § 2 Z 2 Satz 1 verlangt die
  Zuständigkeit für Obsorge oder Pflege und Erziehung bei den minderjährigen Kindern; nach dem 18. Lebensjahr besteht
  die Kindeseigenschaft unter den Bedingungen des Satz 2 fort. „Fort“ setzt voraus, dass sie bis dahin bestand
  (`volljaehrig_nur_fortbestand`, Eingabe `kindBisVolljaehrigkeit`). Auch die ErläutRV 503 BlgNR XXVIII. GP, ‚Zu § 2‘,
  nennen die Obsorge nur bei den Kindern unter 18 Jahren.
* **Waisen ohne Wartezeit** (`waise_ohne_pension_ja`): § 4 Abs 2 Z 2 ist eine eigene Alternative neben Z 1; liegt sie
  vor und wird weder Unterhalt noch Unterhaltsvorschuss geleistet, bleiben die Leistungen aus, ohne dass
  Aussichtslosigkeit oder Unzumutbarkeit geprüft werden. Wird an die Waise geleistet, ist das Ergebnis `offen`
  (§ 4 Abs 3, siehe unten).
* **Ausschluss schlägt offen** (`unterhalt_schlaegt_offen`): Wird Unterhalt oder Unterhaltsvorschuss geleistet (und
  liegt Z 2 nicht vor), ist das Ergebnis `nein`, auch wenn Aussichtslosigkeit und Unzumutbarkeit offen sind.
* **Aussichtslosigkeit und Unzumutbarkeit** (`aussichtslos`, `unzumutbar`): In den „jedenfalls“-Fällen ist die
  Voraussetzung erfüllt (`.ja`); sonst entscheidet die Eingabe `aussichtslosSonst` bzw. `unzumutbarSonst`
  (ausgewiesen: das folgt unmittelbar aus den Definitionen).
* **Altersgrenzen** (`erstausbildung_grenze_19`): Die Ausbildung verlängert die Kindeseigenschaft nur bis zur
  Vollendung des 19. Lebensjahres; der Tag vor und der Tag des 19. Geburtstags liegen beiderseits der Grenze.

## Spannungen

### Ausbildung nach Volljährigkeit: die Materialien nennen auch einen Beginn vor dem 18. Lebensjahr
**Art:** Materialien

**Wortlaut:** § 2 Z 2 UFG-AE: „wenn und solange sich das Kind in einer zielstrebig verfolgten Schul- oder
Berufsausbildung zur Absolvierung einer Erstausbildung befindet“ (NOR40278806)

**Materialien:** ErläutRV 503 BlgNR XXVIII. GP, ‚Zu § 2‘: ‚Gleiches soll für die Dauer einer – vor dem 18. Lebensjahr –
begonnenen Schul- oder Berufsausbildung oder bis zum Abschluss einer Erstausbildung gelten‘.

**Modell:** folgt dem Wortlaut; ein Beginn vor dem 18. Lebensjahr wird nicht verlangt (`Kind.erstausbildung`). Der
zitierte Satz nennt daneben ‚bis zum Abschluss einer Erstausbildung‘.

### Unzumutbarkeit: die Materialien nennen mehr ‚jedenfalls‘-Fälle als der Text
**Art:** Materialien

**Wortlaut:** § 2 Z 4 UFG-AE: „wenn glaubhaft gemacht werden kann, dass die Rechtsverfolgung die Gefahr von Gewalt
durch die Unterhaltsschuldnerin bzw. den Unterhaltsschuldner nach sich ziehen würde“ (NOR40278806)

**Materialien:** ErläutRV 503 BlgNR XXVIII. GP, ‚Zu § 2‘: ‚jedenfalls dann, wenn die alleinerziehende Person bereits Gewalt
durch die Unterhaltsschuldnerin bzw. den Unterhaltsschuldner erfahren hat‘ (ferner die Angst, erst das Einschreiten
könne Gewalt auslösen, und Strafverfahren mit Anspruch auf Prozessbegleitung nach § 66b StPO).

**Modell:** `ja` aus dem Text nur bei `Fall.gewaltGlaubhaft`; weitere Fälle der Materialien sind in
`Fall.unzumutbarSonst` einzugeben.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 4 Abs 3 schließt den „Bezug einer wiederkehrenden Leistung nach Abs. 2“ aus; Abs 2 nennt neben den
  Waisenleistungen auch Unterhalt und Unterhaltsvorschuss. Trifft die Waisenlücke der Z 2 mit geleistetem Unterhalt
  zusammen, gibt das Modell `offen`.
* § 4 Abs 4 verlangt bei fehlendem Unterhalt und fehlender Waisenpension, glaubhaft zu machen, dass die
  Geltendmachung „aussichtslos oder unzumutbar ist“; Abs 2 Z 2 verlangt das nicht. Das Modell folgt Abs 2 Z 2, wie
  die ErläutRV, die die Z 2 dem Ausbleiben von Unterhalt ‚gleichzuhalten‘ nennen.

## Nicht modelliert

* Die Altersgrenzen 21 und 25 für den Eintritt der Behinderung: Sie sind Teil der Eingabe
  `behinderungFruehOderBerufsausbildung` und werden nicht aus einem Datum berechnet.
* Der Nachweis der Behinderung (§ 8 Abs 6 FLAG) und ob sie ‚voraussichtlich dauernd‘ besteht: Eingabe, nicht geprüft.
* § 4 Abs 4 bis 6 (Darlegung, Glaubhaftmachung, Erklärung, Nachprüfung) und § 5 Abs 5 (keine Anrechnung).
* § 4 Abs 1 Z 5 (Einkommen nach § 6) wird hier nicht geprüft; dazu `Zuwendung.lean`.
* § 5 Abs 2 (Starthilfe bis 4 000 Euro) und § 5 Abs 3 (Zuwendungen in Härtefällen abweichend von § 4): Ermessen.
  Ein `nein` hier schließt eine Zuwendung nach § 5 Abs 3 nicht aus.
* §§ 1, 3 und 8 bis 15 (Fonds, Zuständigkeit, Antrag und Befristung nach § 9, Verfahren), §§ 16 und 17 (Meldepflicht,
  Einstellung, Rückforderung), §§ 18 bis 22 (Amtshilfe, Datenschutz, Schlussbestimmungen).
* Mehrere Kinder: Die Funktionen prüfen je ein Kind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 7 UFG-AE (Unterstützungsfondsgesetz – Alleinerziehende) | `beguenstigt`, `volljaehrig_ohne_obsorge`, `waise_ohne_pension_ja`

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
  /-- § 2 Z 2 Satz 1: Kind, Wahlkind oder Enkelkind der alleinerziehenden Person. -/
  kindWahlkindOderEnkel : Bool
  /-- § 2 Z 2 Satz 1: die alleinerziehende Person ist für Obsorge bzw. Pflege und Erziehung zuständig. Gelesen wird
      das Feld nur bei Minderjährigen. -/
  obsorgeBeiDerPerson : Bool
  /-- § 2 Z 2 Satz 2 („besteht nach der Vollendung des 18. Lebensjahres fort“): Bis zur Volljährigkeit war es ein Kind
      nach Satz 1, die Person war also für Obsorge bzw. Pflege und Erziehung zuständig. Gelesen wird das Feld nur bei
      Volljährigen. -/
  kindBisVolljaehrigkeit : Bool
  /-- § 2 Z 2 zweiter Satz: zielstrebig verfolgte Schul- oder Berufsausbildung zur Erstausbildung. -/
  erstausbildung : Bool
  /-- § 2 Z 2 zweiter Satz: wegen einer Behinderung nachweislich (§ 8 Abs 6 FLAG oder gleichwertig) voraussichtlich
      dauernd außerstande, sich selbst den Unterhalt zu verschaffen. -/
  behinderungNachgewiesen : Bool
  /-- § 2 Z 2 zweiter Satz: die Behinderung ist vor Vollendung des 21. Lebensjahres eingetreten, oder während einer
      späteren Berufsausbildung und spätestens vor Vollendung des 25. Lebensjahres. Das Alter ist das bei Eintritt;
      am Stichtag selbst gibt es keine Altersgrenze für die Behinderung. -/
  behinderungFruehOderBerufsausbildung : Bool
  /-- § 7: auf Grund einer Maßnahme der Sozial- oder Behindertenhilfe oder der vollen Erziehung bei Pflegepersonen, in
      einer sozialpädagogischen Einrichtung oder in einer sonstigen Einrichtung mit Vollversorgung untergebracht. -/
  untergebracht : Bool

/-- Kindeseigenschaft nach § 2 Z 2 am Stichtag: Kind, Wahlkind oder Enkelkind; minderjährig mit Obsorge bei der Person,
    oder volljährig, bis zur Volljährigkeit schon Kind nach Satz 1 („besteht … fort“) und entweder in Erstausbildung bis
    zur Vollendung des 19. Lebensjahres oder behindert (Eintritt nach § 2 Z 2, Feld
    `behinderungFruehOderBerufsausbildung`).
-/
def kindGilt (k : Kind) (stichtag : Datum) : Bool :=
  let alter := Datum.lebensalter k.geburt stichtag
  k.kindWahlkindOderEnkel &&
    ((decide (alter < 18) && k.obsorgeBeiDerPerson) ||
      (decide (18 ≤ alter) && k.kindBisVolljaehrigkeit &&
        ((k.erstausbildung && decide (alter < 19)) ||
          (k.behinderungNachgewiesen && k.behinderungFruehOderBerufsausbildung))))

/-- § 23: Das Gesetz tritt mit 1. Juli 2026 in Kraft. -/
def inKraft : Datum := ⟨2026, 7, 1⟩

/-- Ein Fall: die Tatsachen zur alleinerziehenden Person und zu einem Kind. Die Wertungen `aussichtslosSonst` und
    `unzumutbarSonst` decken nur das ab, was die „jedenfalls“-Tatbestände nicht erfassen. Kein Feld hat eine
    Voreinstellung; solange eine Wertung nicht entschieden ist, ist `.offen` einzugeben. -/
structure Fall where
  /-- § 2 Z 1: lebt mit zumindest einem Kind, nicht mit Ehepartnerin bzw. -partner, eingetragener Partnerin bzw.
      -partner oder Lebensgefährtin bzw. -gefährte im gemeinsamen Haushalt. -/
  alleinerziehend : Bool
  /-- § 2 Z 5: gemeinsamer Haushalt (Zusammenleben in einer Wohneinheit). Er gilt nicht als aufgehoben, wenn das
      Kind für eine Schul- oder Berufsausbildung notwendigerweise eine Zweitunterkunft im Bundesgebiet bewohnt, oder
      wenn sich die Person oder das Kind nur vorübergehend außerhalb aufhalten (z. B. wegen häuslicher Gewalt). -/
  gemeinsamerHaushalt : Bool
  /-- § 4 Abs 1 Z 4: gemeinsamer Hauptwohnsitz im Bundesgebiet. -/
  hauptwohnsitz : Bool
  /-- § 4 Abs 1 Z 3: Aufenthalt der alleinerziehenden Person. -/
  aufenthalt : Aufenthalt
  /-- § 4 Abs 1 Z 3: Aufenthalt des Kindes. Lesart: Jede der beiden muss einen der Buchstaben a bis f erfüllen, nicht
      notwendig denselben. -/
  aufenthaltKind : Aufenthalt
  /-- Das Kind (§ 2 Z 2, § 7). -/
  kind : Kind
  /-- § 4 Abs 2 Z 2: Halb- oder Vollwaise, die mangels Erfüllung der Wartezeit durch den verstorbenen Elternteil keine
      Waisenpension (keinen Waisenversorgungsgenuss) bezieht. -/
  waiseWartezeitLuecke : Bool
  /-- § 4 Abs 3: Bezug einer wiederkehrenden Hinterbliebenenleistung nach § 4 Abs 2, einer gleichzuhaltenden Leistung
      (Sozialentschädigungsgesetze oder andere Rechtsgrundlagen) oder einer entsprechenden ausländischen Leistung.
      Dann kann keine Zuwendung gewährt werden. -/
  waisenleistungBezogen : Bool
  /-- § 4 Abs 2 Z 1: `true`, wenn für das Kind Unterhalt (§ 231 ABGB) geleistet wird; Z 1 verlangt `false`. -/
  unterhaltGeleistet : Bool
  /-- § 4 Abs 2 Z 1: `true`, wenn für das Kind Unterhaltsvorschuss (UVG) geleistet wird; Z 1 verlangt `false`. -/
  uvgGeleistet : Bool
  /-- § 2 Z 3, erster „jedenfalls“-Fall: Schuldnerin bzw. Schuldner nachweislich nicht leistungsfähig oder nicht greifbar. -/
  schuldnerNichtLeistungsfaehigOderNichtGreifbar : Bool
  /-- § 2 Z 3, zweiter „jedenfalls“-Fall: Rechtsverfolgung im Ausland ohne Aussicht auf Erfolg. -/
  auslandOhneAussicht : Bool
  /-- § 2 Z 4 „jedenfalls“-Fall: glaubhaft zu machen, dass die Rechtsverfolgung die Gefahr von Gewalt nach sich zöge. -/
  gewaltGlaubhaft : Bool
  /-- Aussichtslosigkeit außerhalb der „jedenfalls“-Fälle (§ 2 Z 3): Wertung. -/
  aussichtslosSonst : Wertung
  /-- Unzumutbarkeit außerhalb der „jedenfalls“-Fälle (§ 2 Z 4): Wertung. -/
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

/-- § 4 Abs 2: Ausbleiben von Unterhalt oder Hinterbliebenenleistungen. Z 2 (Waise ohne Pension mangels Wartezeit) genügt
    für sich; wird daneben Unterhalt oder Unterhaltsvorschuss geleistet, ist wegen § 4 Abs 3 `offen`. Sonst Z 1: Wird Unterhalt oder Unterhaltsvorschuss geleistet, `nein`; wird keines geleistet, kommt es
    darauf an, ob die Geltendmachung aussichtslos oder unzumutbar ist.
-/
def ausbleiben (f : Fall) : Wertung :=
  if f.waiseWartezeitLuecke = true then
    if (f.unterhaltGeleistet || f.uvgGeleistet) = true then .offen else .ja
  else if (f.unterhaltGeleistet || f.uvgGeleistet) = true then .nein
  else Wertung.oder (aussichtslos f) (unzumutbar f)

/-- Die Tatsachen-Voraussetzungen (§ 2 Z 1, 2 und 5, § 4 Abs 1 Z 3 und 4, § 4 Abs 3, § 7) und das Inkrafttreten (§ 23)
    stehen fest. Reines Tatsachen-Bool; die Wertungen des § 2 Z 3 und 4 kommen erst in `ausbleiben` dazu. -/
def voraussetzungenFestgestellt (f : Fall) (stichtag : Datum) : Bool :=
  !decide (Datum.lt stichtag inKraft) && f.alleinerziehend && f.gemeinsamerHaushalt && f.hauptwohnsitz &&
    f.aufenthalt.erfuellt && f.aufenthaltKind.erfuellt &&
    kindGilt f.kind stichtag && !f.kind.untergebracht && !f.waisenleistungBezogen

/-- § 4 Abs 1 Z 1 bis 4, Abs 2 und 3, § 7: die Voraussetzungen für ein Kind, ohne das Einkommen (§ 4 Abs 1 Z 5 und
    § 6, siehe `Zuwendung.lean`). Fehlt eine Tatsache, `nein`; sonst das Ergebnis von `ausbleiben`. Ein Rechtsanspruch
    besteht nicht (§ 5 Abs 4).
-/
def beguenstigt (f : Fall) (stichtag : Datum) : Wertung :=
  if voraussetzungenFestgestellt f stichtag = true then ausbleiben f else .nein

/-! ## Sätze -/

/-- Muster: Kind mit Geburt 24. 12. 2007 in Erstausbildung, sonst ohne Tatsache (§ 2 Z 2). -/
def musterKind19 : Kind :=
  { geburt := ⟨2007, 12, 24⟩
    kindWahlkindOderEnkel := true
    obsorgeBeiDerPerson := false
    kindBisVolljaehrigkeit := true
    erstausbildung := true
    behinderungNachgewiesen := false
    behinderungFruehOderBerufsausbildung := false
    untergebracht := false }


/-- Feststehender Ausschluss schlägt offen: Wird Unterhalt oder Unterhaltsvorschuss geleistet (und liegt § 4 Abs 2 Z 2
    nicht vor), ist das Ergebnis `nein`, auch wenn Aussichtslosigkeit und Unzumutbarkeit offen sind. -/
theorem unterhalt_schlaegt_offen (f : Fall) (stichtag : Datum)
    (h : (f.unterhaltGeleistet || f.uvgGeleistet) = true)
    (hw : f.waiseWartezeitLuecke = false) : beguenstigt f stichtag = .nein := by
  unfold beguenstigt ausbleiben
  rw [hw, h]
  simp

/-- § 4 Abs 2 Z 2: Die Waise ohne Pension mangels Wartezeit, für die auch nichts geleistet wird, erfüllt das
    Ausbleiben, auch wenn die Wertungen offen sind. -/
theorem waise_ohne_pension_ja (f : Fall) (stichtag : Datum) (h : f.waiseWartezeitLuecke = true)
    (hu : (f.unterhaltGeleistet || f.uvgGeleistet) = false)
    (hv : voraussetzungenFestgestellt f stichtag = true) : beguenstigt f stichtag = .ja := by
  unfold beguenstigt ausbleiben
  rw [hv, h, hu]
  simp

/-- § 2 Z 2: Bei Volljährigen kommt es auf eine Obsorge am Stichtag nicht an (wohl aber darauf, dass die
    Kindeseigenschaft bis zur Volljährigkeit bestand: `volljaehrig_nur_fortbestand`). -/
theorem volljaehrig_ohne_obsorge (k : Kind) (stichtag : Datum) (h : 18 ≤ Datum.lebensalter k.geburt stichtag) :
    kindGilt { k with obsorgeBeiDerPerson := false } stichtag = kindGilt k stichtag := by
  have h' : ¬ Datum.lebensalter k.geburt stichtag < 18 := by omega
  simp [kindGilt, h']

/-- § 2 Z 2 Satz 2: Bei Volljährigen besteht die Kindeseigenschaft nur „fort“; wer bis zur Volljährigkeit nicht Kind nach
    Satz 1 war, wird es danach nicht, auch nicht bei Ausbildung oder Behinderung. -/
theorem volljaehrig_nur_fortbestand (k : Kind) (stichtag : Datum) (h : 18 ≤ Datum.lebensalter k.geburt stichtag)
    (hf : k.kindBisVolljaehrigkeit = false) : kindGilt k stichtag = false := by
  have h' : ¬ Datum.lebensalter k.geburt stichtag < 18 := by omega
  simp [kindGilt, h', hf]

/-- § 23: Vor dem 1. Juli 2026 gibt es keine Zuwendung. -/
theorem vor_inkrafttreten_nein (f : Fall) (stichtag : Datum) (h : Datum.lt stichtag inKraft) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h]

/-- § 4 Abs 3: Bezug einer Leistung nach Abs 3 schließt die Zuwendung aus, auch bei sonst offener Lage. -/
theorem waisenleistung_schliesst_aus (f : Fall) (stichtag : Datum) (h : f.waisenleistungBezogen = true) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h]

/-- Ein fehlender Aufenthalt (§ 4 Abs 1 Z 3, Stufe `keiner`) schließt aus, auch wenn die Wertungen offen sind. -/
theorem keiner_schlaegt_offen (f : Fall) (stichtag : Datum) (h : f.aufenthalt = .keiner) :
    beguenstigt f stichtag = .nein := by
  unfold beguenstigt voraussetzungenFestgestellt
  simp [h, Aufenthalt.erfuellt]

/-- § 4 Abs 1 Z 3 verlangt den Aufenthalt auch für das Kind. -/
theorem kind_ohne_aufenthalt_nein (f : Fall) (stichtag : Datum) (h : f.aufenthaltKind = .keiner) :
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
    kindWahlkindOderEnkel := true
    obsorgeBeiDerPerson := true
    kindBisVolljaehrigkeit := true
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
    aufenthaltKind := .staatsbuerger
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

/-- Beispiel zu `unterhalt_schlaegt_offen`: Unterhaltsvorschuss allein genügt für `nein`. -/
example : beguenstigt { musterFall with uvgGeleistet := true } musterStichtag = .nein :=
  unterhalt_schlaegt_offen _ _ (by decide) (by decide)

/-- Muster: weder ein „jedenfalls“-Fall noch eine entschiedene Wertung. -/
def musterOffen : Fall :=
  { musterFall with schuldnerNichtLeistungsfaehigOderNichtGreifbar := false }

/-- Beispiele: offen ohne feststehenden Grund; mit Unterhalt oder Vorschuss `nein`; Waise ohne Pension `ja`; Waise ohne
    Pension mit Unterhalt `offen`; beide Wertungen `nein` ergeben `nein`. -/
example :
    beguenstigt musterOffen musterStichtag = .offen ∧
    beguenstigt { musterOffen with uvgGeleistet := true } musterStichtag = .nein ∧
    beguenstigt { musterOffen with waiseWartezeitLuecke := true } musterStichtag = .ja ∧
    beguenstigt { musterOffen with waiseWartezeitLuecke := true, unterhaltGeleistet := true } musterStichtag = .offen ∧
    beguenstigt { musterOffen with aussichtslosSonst := .nein, unzumutbarSonst := .nein } musterStichtag = .nein := by
  decide

example : beguenstigt { musterOffen with waiseWartezeitLuecke := true } musterStichtag = .ja :=
  waise_ohne_pension_ja _ _ (by decide) (by decide) (by decide)

/-- Beispiele zu den Ausschlüssen, je mit offenen Wertungen: keine Person nach § 2 Z 1, kein gemeinsamer Haushalt,
    kein Hauptwohnsitz, kein Kind, untergebracht, Leistung nach § 4 Abs 3, Kind ohne Aufenthalt. -/
example :
    beguenstigt { musterOffen with alleinerziehend := false } musterStichtag = .nein ∧
    beguenstigt { musterOffen with gemeinsamerHaushalt := false } musterStichtag = .nein ∧
    beguenstigt { musterOffen with hauptwohnsitz := false } musterStichtag = .nein ∧
    beguenstigt { musterOffen with kind := { musterKind2015 with kindWahlkindOderEnkel := false } } musterStichtag
      = .nein := by decide

example : beguenstigt { musterOffen with kind := { musterKind2015 with untergebracht := true } } musterStichtag = .nein :=
  untergebracht_schliesst_aus _ _ (by decide)

example : beguenstigt { musterOffen with waisenleistungBezogen := true } musterStichtag = .nein :=
  waisenleistung_schliesst_aus _ _ (by decide)

example : beguenstigt { musterOffen with aufenthaltKind := .keiner } musterStichtag = .nein :=
  kind_ohne_aufenthalt_nein _ _ (by decide)

/-- Die Grenze 18: Geboren 24. 12. 2008, ohne Ausbildung und Behinderung. Am 23. 12. 2026 minderjährig und mit Obsorge
    ein Kind, am 24. 12. 2026 trotz Obsorge nicht mehr; ohne Obsorge am Tag davor auch nicht. -/
example :
    kindGilt { musterKind2015 with geburt := ⟨2008, 12, 24⟩ } ⟨2026, 12, 23⟩ = true ∧
    kindGilt { musterKind2015 with geburt := ⟨2008, 12, 24⟩ } ⟨2026, 12, 24⟩ = false ∧
    kindGilt { musterKind2015 with geburt := ⟨2008, 12, 24⟩, obsorgeBeiDerPerson := false } ⟨2026, 12, 23⟩ = false := by
  decide

/-- Beispiel: Ohne nachgewiesene Behinderung hilft ihr rechtzeitiger Eintritt nicht. -/
example :
    kindGilt { musterKind2015 with geburt := ⟨1990, 1, 1⟩, behinderungFruehOderBerufsausbildung := true }
      musterStichtag = false := by decide

/-- Beispiele zu § 4 Abs 1 Z 3 lit c bis f. -/
example :
    Aufenthalt.rechtmaessigNachAsylG.erfuellt = true ∧ Aufenthalt.asylOderSchutz.erfuellt = true := by decide

/-- Beispiel: 18 Jahre, Erstausbildung, keine Obsorge. -/
example : kindGilt musterKind19 ⟨2026, 12, 23⟩ = true := by decide

/-- Beispiel: Dasselbe Kind, das bis zur Volljährigkeit nicht in der Obsorge der Person stand, zählt nicht. -/
example : kindGilt { musterKind19 with kindBisVolljaehrigkeit := false } ⟨2026, 12, 23⟩ = false :=
  volljaehrig_nur_fortbestand _ _ (by decide) rfl

/-- Beispiel: Ein Minderjähriger ohne Obsorge bei der Person ist kein Kind im Sinn des § 2 Z 2. -/
example : kindGilt { musterKind2015 with obsorgeBeiDerPerson := false } musterStichtag = false := by decide

/-- Beispiel: Ein Pflegekind, das weder Kind, Wahlkind noch Enkelkind ist, zählt nicht. -/
example : kindGilt { musterKind2015 with kindWahlkindOderEnkel := false } musterStichtag = false := by decide

/-- Beispiel: volljährig und behindert, keine Obsorge. -/
example :
    kindGilt { musterKind19 with
      geburt := ⟨1990, 1, 1⟩, erstausbildung := false,
      behinderungNachgewiesen := true, behinderungFruehOderBerufsausbildung := true } musterStichtag = true := by decide

/-- Beispiel: Ist die Behinderung zu spät eingetreten, zählt sie nicht. -/
example :
    kindGilt { musterKind19 with
      geburt := ⟨1990, 1, 1⟩, erstausbildung := false,
      behinderungNachgewiesen := true, behinderungFruehOderBerufsausbildung := false } musterStichtag = false := by decide

/-- Beispiel: Auslandsfall ohne Aussicht und Gewaltgefahr ergeben je für sich `ja`. -/
example :
    beguenstigt { musterFall with schuldnerNichtLeistungsfaehigOderNichtGreifbar := false, auslandOhneAussicht := true }
      musterStichtag = .ja ∧
    beguenstigt { musterFall with schuldnerNichtLeistungsfaehigOderNichtGreifbar := false, gewaltGlaubhaft := true }
      musterStichtag = .ja := by decide

/-- Beispiele zu § 4 Abs 1 Z 3 lit b und c: Beide Bedingungen der lit b sind nötig; die Aufenthaltsbewilligung nach
    § 8 Abs 1 Z 12 NAG ist ausgenommen. -/
example :
    (Aufenthalt.unionsbuerger true true).erfuellt = true ∧ (Aufenthalt.unionsbuerger false true).erfuellt = false ∧
    (Aufenthalt.unionsbuerger true false).erfuellt = false ∧ (Aufenthalt.rechtmaessigNachNAG true).erfuellt = false ∧
    (Aufenthalt.rechtmaessigNachNAG false).erfuellt = true := by decide

/-- Beispiel zum Inkrafttreten: am 30. 6. 2026 `nein`, am 1. 7. 2026 `ja`. -/
example : beguenstigt musterFall ⟨2026, 6, 30⟩ = .nein ∧ beguenstigt musterFall ⟨2026, 7, 1⟩ = .ja := by decide

end AustrianLawLean.UFAEG.Beguenstigte
