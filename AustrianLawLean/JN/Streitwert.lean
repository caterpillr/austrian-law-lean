import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Besetzung

/-!
# Bewertung des Streitgegenstands (§§ 55 bis 59 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 55 (`NOR40057868`), § 56 (`NOR40106050`), § 57 (`NOR12020836`), § 58 (`NOR12020837`), § 59 (`NOR12020838`).

§ 55 gilt seit 1. Jänner 2005, § 56 seit 1. Juli 2009, § 58 seit 1. Mai 1983, §§ 57 und 59 seit 1898. § 55 in der Fassung vom 1. August 1989 bis 2001 (`NOR12020834`) hatte zusätzlich die Untergrenze von 60 000 Schilling für abgetretene Geldforderungen in Verbandsklagen nach dem KSchG, in der Fassung 2002 bis 2004 (`NOR40021753`) 4 500 Euro. Schilling werden nicht umgerechnet (`JN.Besetzung.Betrag`). Beginn: Art. 41 Z 7 lit a BGBl. Nr. 343/1989 wendet Art. IX Z 3 (§ 55 JN) auf Klagen nach dem 31. Juli 1989 an. § 56 hatte vom 1. Jänner 2002 bis 30. Juni 2009 4 000 Euro statt 5 000 Euro (`NOR40021754`); Übergang: Artikel 16 (`NOR40106052`) Abs 5. Klagen vor 2002 sind für den Zweifelswert des § 56 nicht gerechnet, Klagen vor dem 1. August 1989 auch für die Untergrenze des § 55 nicht.

Zitate:
* **§ 55 JN:**
  * § 55 Abs 1 Satz 1: „Mehrere in einer Klage geltend gemachte Ansprüche sind zusammenzurechnen, wenn“
  * § 55 Abs 1 Z 1: „sie von einer einzelnen Partei gegen eine einzelne Partei erhoben werden und in einem tatsächlichen oder rechtlichen Zusammenhang stehen oder“
  * § 55 Abs 1 Z 2: „sie von mehreren Parteien oder gegen mehrere Parteien erhoben werden, die Streitgenossen nach § 11 Z 1 ZPO sind.“
  * § 55 Abs 2: „Wird der gleiche Anspruch durch oder gegen mehrere Personen geltend gemacht, denen der Anspruch solidarisch zusteht oder für den sie solidarisch haften, so richtet sich der Wert nach der Höhe des einfachen Anspruchs.“
  * § 55 Abs 3: „Wird nur ein Teil einer Kapitalsforderung begehrt, so ist der Gesamtbetrag der noch unberichtigten Kapitalsforderung maßgebend.“
  * § 55 Abs 4: „Die Abs. 1 bis 3 sind auch für die Besetzung des Gerichts (§ 7a), die Zulässigkeit von Rechtsmitteln und die Berufungsgründe (§ 501 ZPO) maßgebend.“
* **§ 56 JN:**
  * § 56 Abs 1: „Erbietet sich der Kläger an Stelle der angesprochenen Sache eine bestimmte Geldsumme anzunehmen oder stellt er ein alternatives Begehren auf Zuerkennung einer Geldsumme, so ist die in der Klage angegebene Geldsumme für die Beurtheilung der Zuständigkeit und für die Besetzung des Gerichtes (§ 7a) maßgebend.“
  * § 56 Abs 2 Satz 1: „In allen anderen Fällen hat der Kläger den Wert eines nicht in einem Geldbetrag bestehenden vermögensrechtlichen Streitgegenstandes in der Klage anzugeben.“
  * § 56 Abs 2 Satz 2: „Dies gilt insbesondere auch in Ansehung von Feststellungsklagen.“
  * § 56 Abs 2 Satz 3: „Unterläßt der Kläger eine Bewertung in einer Klage, so gilt der Betrag von 5 000 Euro als Streitwert.“
  * § 56 Abs 3: „Bei der Bewertung des Streitgegenstandes sind die dem Kläger etwa obliegenden Gegenleistungen nicht in Abzug zu bringen.“
* **§ 57 JN:**
  * § 57: „Bei Streitigkeiten, welche nur die Sicherstellung einer Forderung oder ein Pfandrecht zum Gegenstande haben, ist der Betrag der Forderung, oder wenn der Pfandgegenstand einen geringeren Wert hat, dessen Wert für die Bewertung des Streitgegenstandes maßgebend.“
* **§ 58 JN:**
  * § 58 Abs 1: „Als Wert des Rechtes auf den Bezug von Zinsen, Renten, Früchten oder anderen wiederkehrenden Nutzungen und Leistungen ist bei immerwährender Dauer das Zwanzigfache, bei unbestimmter oder auf Lebenszeit beschränkter Dauer das Zehnfache, sofern es sich um Ansprüche auf Unterhalts- oder Versorgungsbeträge und auf Zahlung von Renten wegen Körperbeschädigung oder Tötung eines Menschen handelt, das Dreifache der Jahresleistung, bei bestimmter Dauer aber der Gesamtbetrag der künftigen Bezüge, jedoch in keinem Fall mehr als das Zwanzigfache der Jahresleistung anzunehmen.“
  * § 58 Abs 2: „Ist das Bestehen eines Pacht- oder Mietverhältnisses streitig, so ist der Betrag des auf die gesammte streitige Zeit fallenden Zinses der Bewertung zugrunde zu legen.“
* **§ 59 JN:**
  * § 59: „Bei Klagen auf Vornahme von Arbeiten oder anderen persönlichen Leistungen, auf Duldung oder Unterlassung, auf Abgabe von Willenserklärungen ist die vom Kläger angegebene Höhe seines Interesses als Wert des Streitgegenstandes anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. § 55 Abs 1 ist die Ausnahme: im Zweifel wird nicht zusammengerechnet (RS0122950).
2. § 58 Abs 1: ‚bei immerwährender Dauer das Zwanzigfache‘ steht vor dem ‚sofern‘-Satz; er hängt an der unbestimmten oder lebenslangen
   Dauer. Daher zählt auch Unterhalt auf immerwährende Dauer das Zwanzigfache. Gegenlesart: RS0046544 sagt »immer mit dem Dreifachen
   der Jahresleistung«; das Beispiel `jn58_immerwaehrend` zeigt den Unterschied.
3. § 55 Abs 2: Der gleiche solidarische Anspruch durch oder gegen mehrere Personen ist eine Eingabezeile je Person mit derselben Kennung; er
   zählt einmal.
4. § 58 Abs 1: ‚bei unbestimmter oder auf Lebenszeit beschränkter Dauer das Zehnfache, sofern …, das Dreifache‘ wird so gelesen, dass das
   Dreifache bei Unterhalt und Körperschadensrenten das Zehnfache ersetzt.

## Spannungen

### § 55 Abs 4 JN und die Rechtsprechung zur Revision
Art: Wortlaut und Rechtsprechung

§ 55 Abs 4 erklärt die Abs 1 bis 3 auch für die Zulässigkeit von Rechtsmitteln für maßgebend. Nach OGH **RS0042348** ist »Die
Teileinklagungsregel des § 55 Abs 3 JN« für die Revisionszulässigkeit »nicht anwendbar.« Das Modell lässt die Revision offen.

### § 58 Abs 1 JN bei bestimmter Dauer
Art: Wortlaut und Rechtsprechung

§ 58 Abs 1 gibt bei bestimmter Dauer den Gesamtbetrag. Nach OGH **RS0046544** sind Unterhalts- und Rentenansprüche »immer mit dem
Dreifachen der Jahresleistung zu bewerten.« Nach **RS0121008** übersteigt die Bewertung den titulierten befristeten Betrag nicht. Bei
befristetem Unterhalt über dem Dreifachen ist das Ergebnis offen.

## Rechtsprechung

Abfragen ‚JN §55‘ (133), ‚JN §56‘ (38), ‚JN §57‘ (25), ‚JN §58‘ (52), ‚JN §59‘ (6 Treffer), Justiz mit Text, 23. Dezember 2026; bei
mehr als zehn Treffern die ersten dreißig gelesen. VwGH und VfGH: nicht abgefragt.
* § 56, OGH **RS0046480** und **RS0041580** zur Unterbewertung gehören zu § 60 (nächstes Paket) und sind hier nicht berechnet.
  **RS0125733**: beim Sicherungsanspruch nach § 382b EO »gilt nicht der Zweifelsstreitwert des § 56 (2) JN«.
* § 57, OGH **RS0046494**: bei persönlicher und Sachhaftung zugleich ist »§ 57 JN nicht anzuwenden.«
* § 58, OGH **RS0111964**: die Regel gilt nur, »wenn es um die wiederkehrende Leistung als Ganzes« geht; **RS0046547**: bei einem
  Teilbetrag ist »dieser für den Streitwert maßgebend.« **RS0046497**: ohne behauptete Zinshöhe gilt § 56 Abs 2.
* § 59, OGH **RS0046484**: »§ 59 JN stellt einen Spezialfall zu § 56 Abs 2 JN dar.«

## Annahmen

Beträge in Cent, Schillingbeträge in Groschen. Zusammenhang, Streitgenossenschaft und Art der Leistung werden eingegeben.

## Nicht modelliert

§ 54 (Modul zu §§ 49 bis 54), § 60 (Überprüfung der Bewertung), § 500 ZPO und das Rechtsanwaltstarifgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55 bis 59 JN, OGH RS0122950, RS0042348, RS0125733, RS0046494, RS0046544, RS0121008, RS0111964, RS0046547, RS0046497, RS0046484 | `jn55_zusammenrechnung`, `jn58_wiederkehrende_leistungen`

namespace AustrianLawLean.JN.Streitwert

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 55: Zusammenrechnung -/

/-- Zwischen wem die Ansprüche bestehen. -/
inductive Parteien where
  | einzelnGegenEinzeln (zusammenhang : Wertung)
  | mehrere (streitgenossenNach11Z1 : Wertung)
  deriving DecidableEq, Repr

inductive Rechnung where
  | zusammen
  | getrennt
  | imZweifelGetrennt
  deriving DecidableEq, Repr

/-- § 55 Abs 1: Zusammenrechnen bei Zusammenhang zwischen zwei einzelnen Parteien oder bei materieller Streitgenossenschaft; im Zweifel
    nicht (RS0122950).
    @key p55/abs1/satz1
    @key p55/abs1/z1
    @key p55/abs1/z2 -/
def zusammenrechnung : Parteien → Rechnung
  | .einzelnGegenEinzeln z | .mehrere z => match z with
    | .ja => .zusammen
    | .nein => .getrennt
    | .offen => .imZweifelGetrennt

/-- Eine Eingabezeile je geltend gemachtem Anspruch. Macht derselbe solidarische Anspruch mehrere Personen oder trifft er mehrere, tragen die
    Zeilen dieselbe `kennung`. -/
structure Anspruch where
  kennung : Nat
  betrag : Nat
  solidarisch : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 2: Der gleiche solidarische Anspruch bleibt nur einmal stehen. -/
def einmal : List Anspruch → List Anspruch
  | [] => []
  | x :: xs => if x.solidarisch = true ∧ x ∈ xs then einmal xs else x :: einmal xs

/-- Die Werte, mit denen das Gericht rechnet: die Summe, oder jeder für sich. Der gleiche solidarische Anspruch zählt einmal.
    @key p55/abs2 -/
def werte (p : Parteien) (ansprueche : List Anspruch) : List Nat :=
  let a := (einmal ansprueche).map (·.betrag)
  if zusammenrechnung p == .zusammen then [a.sum] else a

/-- Wofür der Wert gebraucht wird (Abs 4). -/
inductive Zweck where
  | zustaendigkeit
  | besetzung
  | rechtsmittelOhneRevision
  | berufungsgruende
  | revision
  deriving DecidableEq, Repr

/-- § 55 Abs 3 und 4: Bei einer Teilforderung zählt die ganze offene Kapitalforderung; für die Revision ist das nach RS0042348 anders
    als der Wortlaut und daher offen (`none`).
    @key p55/abs3
    @key p55/abs4 -/
def wertBeiTeilforderung (zweck : Zweck) (begehrt offeneGesamtforderung : Nat) : Option Nat :=
  match zweck with
  | .revision => if begehrt < offeneGesamtforderung then none else some begehrt
  | _ => some (max begehrt offeneGesamtforderung)

/-- § 55 Abs 4 in den Fassungen 1989 bis 2004: Die abgetretene Forderung in der Verbandsklage zählt mit mindestens 60 000 Schilling (bis 2001)
    oder 4 500 Euro (2002 bis 2004), wenn die Bewertung darunter liegt. Ab 2005 gilt der Wert selbst. `none`: Klage vor dem 1. August 1989
    (nicht gelesen) oder Betrag in der falschen Währung.
@key 10001697/art16@NOR40057871/abs2/satz1 -/
def verbandsklageUntergrenze (klageAm : Datum) (wert : Besetzung.Betrag) : Option Besetzung.Betrag :=
  if Datum.lt klageAm ⟨1989, 8, 1⟩ then none
  else if Datum.lt klageAm ⟨2002, 1, 1⟩ then
    match wert with
    | .schilling g => some (.schilling (max g 6000000))
    | .euro _ => none
  else if Datum.lt klageAm ⟨2005, 1, 1⟩ then
    match wert with
    | .euro c => some (.euro (max c 450000))
    | .schilling _ => none
  else some wert

/-! ## § 56: Sachen ohne Geldbetrag -/

/-- Der Zweifelsstreitwert nach dem Tag der Klage in Cent; vor 2002 nicht gerechnet.
@key 10001697/art16@NOR40106052/abs5/satz1
@key 10001697/art96/z13/satz1 -/
def zweifelswert (klageAm : Datum) : Option Nat :=
  if Datum.lt klageAm ⟨2002, 1, 1⟩ then none
  else if Datum.lt klageAm ⟨2009, 7, 1⟩ then some 400000 else some 500000

/-- § 56 Abs 1 bis 3: Alternativ angebotene Geldsumme geht vor; sonst bei vermögensrechtlichem Streitgegenstand die Bewertung des Klägers,
    ohne Bewertung der Zweifelswert. Zu einem nicht vermögensrechtlichen Gegenstand sagt Abs 2 nichts (`none`). Gegenleistungen werden nicht abgezogen. Für den Sicherungsanspruch nach § 382b EO ist der Zweifelswert nicht anzuwenden (RS0125733).
    @key p56/abs1
    @key p56/abs2/satz1
    @key p56/abs2/satz2
    @key p56/abs2/satz3
    @nicht-modelliert p56/abs3: Gegenleistungen sind keine Eingabe; das Modell zieht nichts ab. -/
def wertOhneGeldbetrag (klageAm : Datum) (alternativeGeldsumme bewertung : Option Nat) (vermoegensrechtlich sicherungsanspruch382bEO : Bool) :
    Option Nat :=
  match alternativeGeldsumme with
  | some g => some g
  | none =>
    if !vermoegensrechtlich then none
    else match bewertung with
      | some b => some b
      | none => if sicherungsanspruch382bEO then none else zweifelswert klageAm

/-! ## § 57: Sicherstellung und Pfandrecht -/

/-- § 57: Der Betrag der Forderung oder, wenn der Pfandgegenstand weniger wert ist, dessen Wert; mit persönlicher Haftung in derselben Klage
    gilt § 57 nicht (RS0046494). `pfandwert = none`: Es gibt keinen Pfandgegenstand (bloße Sicherstellung), dann zählt die Forderung.
    @key p57/t1 -/
def wertPfand (nurSicherungOderPfandrecht : Bool) (forderung : Nat) (pfandwert : Option Nat) : Option Nat :=
  if nurSicherungOderPfandrecht then
    some (match pfandwert with | some w => min forderung w | none => forderung)
  else none

/-! ## § 58: Wiederkehrende Leistungen und Bestandverhältnisse -/

inductive Dauer where
  | immerwaehrend
  | unbestimmtOderLebenslang
  | bestimmt (gesamtbetrag : Nat)
  deriving DecidableEq, Repr

inductive Leistungsart where
  | unterhaltOderRente
  | sonstige
  deriving DecidableEq, Repr

/-- § 58 Abs 1 (Streit um das Recht im Ganzen, RS0111964). `none`: offen.
    @key p58/abs1 -/
def wertWiederkehrend (art : Leistungsart) (dauer : Dauer) (jahresleistung : Nat) : Option Nat :=
  match art, dauer with
  | .sonstige, .immerwaehrend => some (20 * jahresleistung)
  | .sonstige, .unbestimmtOderLebenslang => some (10 * jahresleistung)
  | .sonstige, .bestimmt g => some (min g (20 * jahresleistung))
  | .unterhaltOderRente, .unbestimmtOderLebenslang => some (3 * jahresleistung)
  | .unterhaltOderRente, .bestimmt g => if g ≤ 3 * jahresleistung then some g else none
  | .unterhaltOderRente, .immerwaehrend => some (20 * jahresleistung)

/-- RS0046547: Wird nur ein Teilbetrag eingeklagt, zählt er. -/
def wertEingeklagterTeil (teilbetrag : Option Nat) (ganzesRecht : Option Nat) : Option Nat :=
  match teilbetrag with
  | some t => some t
  | none => ganzesRecht

/-- § 58 Abs 2: Zins der ganzen streitigen Zeit; ohne behauptete Zinshöhe nach § 56 (RS0046497).
    @key p58/abs2 -/
def wertBestand (klageAm : Datum) (zinsDerStreitigenZeit bewertung : Option Nat) : Option Nat :=
  match zinsDerStreitigenZeit with
  | some z => some z
  | none => wertOhneGeldbetrag klageAm none bewertung true false

/-! ## § 59: Arbeiten, Duldung, Unterlassung, Willenserklärungen -/

/-- § 59: Das vom Kläger angegebene Interesse; Sonderfall des § 56 Abs 2 (RS0046484), daher dieselbe Funktion und dieselbe Voraussetzung.
    @key p59/t1 -/
def wertInteresse (klageAm : Datum) (vermoegensrechtlich : Bool) (angegebenesInteresse : Option Nat) : Option Nat :=
  wertOhneGeldbetrag klageAm none angegebenesInteresse vermoegensrechtlich false

/-! ## Sätze -/

/-- Zusammengerechnet wird nur bei Zusammenhang oder Streitgenossenschaft; im Zweifel nicht. Der gleiche solidarische Anspruch zählt einmal,
    ein anderer bleibt stehen. -/
theorem jn55_zusammenrechnung :
    werte (.einzelnGegenEinzeln .ja) [⟨1, 700000, false⟩, ⟨2, 900000, false⟩] = [1600000] ∧
      werte (.einzelnGegenEinzeln .nein) [⟨1, 700000, false⟩, ⟨2, 900000, false⟩] = [700000, 900000] ∧
      werte (.mehrere .offen) [⟨1, 700000, false⟩, ⟨2, 900000, false⟩] = [700000, 900000] ∧
      werte (.mehrere .ja) [⟨1, 900000, true⟩, ⟨1, 900000, true⟩] = [900000] ∧
      werte (.mehrere .ja) [⟨1, 900000, true⟩, ⟨1, 900000, true⟩, ⟨2, 100000, false⟩] = [1000000] ∧
      werte (.mehrere .ja) [⟨1, 500, true⟩, ⟨2, 900, true⟩] = [1400] ∧
      werte (.mehrere .ja) [⟨1, 500, false⟩, ⟨1, 500, false⟩] = [1000] ∧
      zusammenrechnung (.mehrere .offen) = .imZweifelGetrennt := by decide

/-- Die Reihenfolge der Eingabezeilen ändert das Ergebnis des Abs 2 nicht. -/
theorem jn55_einmal_reihenfolge {a b : List Anspruch} (h : a.Perm b) : (einmal a).Perm (einmal b) := by
  induction h with
  | nil => exact .nil
  | cons x h ih =>
    simp only [einmal, h.mem_iff]
    split
    · exact ih
    · exact ih.cons x
  | swap x y l =>
    by_cases hxy : x = y
    · subst hxy; exact .refl _
    · have hyx : y ≠ x := fun h => hxy h.symm
      simp only [einmal, List.mem_cons, hxy, hyx, false_or]
      split <;> split <;> first | exact .refl _ | exact List.Perm.swap _ _ _
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- Auch die Werte, mit denen das Gericht rechnet, hängen nicht von der Reihenfolge der Zeilen ab. -/
theorem jn55_werte_reihenfolge (p : Parteien) {a b : List Anspruch} (h : a.Perm b) : (werte p a).Perm (werte p b) := by
  have hm := (jn55_einmal_reihenfolge h).map (·.betrag)
  unfold werte
  simp only
  split
  · rw [hm.sum_nat]
  · exact hm

/-- Bei Teilforderung zählt das Ganze, außer für die Revision, wo es offen ist. -/
theorem jn55_teilforderung :
    wertBeiTeilforderung .zustaendigkeit 500000 2000000 = some 2000000 ∧
      wertBeiTeilforderung .besetzung 500000 2000000 = some 2000000 ∧
      wertBeiTeilforderung .revision 500000 2000000 = none ∧ wertBeiTeilforderung .revision 500000 500000 = some 500000 ∧
      verbandsklageUntergrenze ⟨2003, 1, 1⟩ (.euro 100000) = some (.euro 450000) ∧
      verbandsklageUntergrenze ⟨2001, 12, 31⟩ (.schilling 100000) = some (.schilling 6000000) ∧
      verbandsklageUntergrenze ⟨2005, 1, 1⟩ (.euro 100000) = some (.euro 100000) ∧
      verbandsklageUntergrenze ⟨2003, 1, 1⟩ (.euro 500000) = some (.euro 500000) := by decide

/-- Die Stichtage der alten Beträge, je am Tag davor und am Tag selbst; ohne Zusammenhang wird getrennt. -/
theorem jn56_stichtage :
    verbandsklageUntergrenze ⟨1989, 7, 31⟩ (.schilling 1) = none ∧
      verbandsklageUntergrenze ⟨1989, 8, 1⟩ (.schilling 1) = some (.schilling 6000000) ∧
      verbandsklageUntergrenze ⟨2001, 12, 31⟩ (.euro 1) = none ∧ verbandsklageUntergrenze ⟨2002, 1, 1⟩ (.schilling 1) = none ∧
      verbandsklageUntergrenze ⟨2002, 1, 1⟩ (.euro 1) = some (.euro 450000) ∧
      verbandsklageUntergrenze ⟨2004, 12, 31⟩ (.euro 1) = some (.euro 450000) ∧
      verbandsklageUntergrenze ⟨2005, 1, 1⟩ (.euro 1) = some (.euro 1) ∧
      verbandsklageUntergrenze ⟨1997, 1, 1⟩ (.schilling 7000000) = some (.schilling 7000000) ∧
      zweifelswert ⟨2001, 12, 31⟩ = none ∧ zweifelswert ⟨2002, 1, 1⟩ = some 400000 ∧
      zusammenrechnung (.einzelnGegenEinzeln .nein) = .getrennt := by decide

/-- Ohne Bewertung 5 000 Euro seit dem 1. Juli 2009, davor 4 000; eine Geldsumme geht vor, § 382b EO bleibt offen. Ohne vermögensrechtlichen
    Gegenstand gibt Abs 2 nichts. -/
theorem jn56_bewertung :
    wertOhneGeldbetrag ⟨2009, 7, 1⟩ none none true false = some 500000 ∧ wertOhneGeldbetrag ⟨2009, 6, 30⟩ none none true false = some 400000 ∧
      wertOhneGeldbetrag ⟨2001, 1, 1⟩ none none true false = none ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ (some 100) (some 200) true false = some 100 ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ none (some 200) true false = some 200 ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ none none true true = none ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ none none false false = none ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ none (some 200) false false = none ∧
      wertOhneGeldbetrag ⟨2026, 1, 1⟩ (some 100) none false false = some 100 := by decide

/-- Beim Pfand der kleinere Betrag, ohne Pfandgegenstand die Forderung. -/
theorem jn57_pfand :
    wertPfand true 1000000 (some 800000) = some 800000 ∧ wertPfand true 700000 (some 800000) = some 700000 ∧
      wertPfand true 700000 none = some 700000 ∧ wertPfand false 700000 (some 800000) = none := by decide

/-- 300 Euro im Jahr: immerwährend 6 000, unbestimmt 3 000, Unterhalt 900; befristet höchstens das Zwanzigfache. -/
theorem jn58_wiederkehrende_leistungen :
    wertWiederkehrend .sonstige .immerwaehrend 30000 = some 600000 ∧
      wertWiederkehrend .sonstige .unbestimmtOderLebenslang 30000 = some 300000 ∧
      wertWiederkehrend .unterhaltOderRente .unbestimmtOderLebenslang 30000 = some 90000 ∧
      wertWiederkehrend .sonstige (.bestimmt 100000) 30000 = some 100000 ∧
      wertWiederkehrend .sonstige (.bestimmt 900000) 30000 = some 600000 ∧
      wertWiederkehrend .unterhaltOderRente (.bestimmt 90000) 30000 = some 90000 ∧
      wertWiederkehrend .unterhaltOderRente (.bestimmt 90001) 30000 = none ∧
      wertEingeklagterTeil (some 100) (some 200) = some 100 ∧ wertEingeklagterTeil none (some 200) = some 200 := by decide

/-- Auch Unterhalt auf immerwährende Dauer zählt das Zwanzigfache (Lesart nach dem Wortlaut; RS0046544 wäre beim Dreifachen, 90 000). -/
theorem jn58_immerwaehrend : wertWiederkehrend .unterhaltOderRente .immerwaehrend 30000 = some 600000 := by decide

/-- Beim Bestandverhältnis zählt der Zins der streitigen Zeit, sonst wie bei § 56; § 59 ist § 56 mit dem Interesse. -/
theorem jn58_bestand_und_interesse :
    wertBestand ⟨2026, 1, 1⟩ (some 240000) (some 100) = some 240000 ∧ wertBestand ⟨2026, 1, 1⟩ none (some 100) = some 100 ∧
      wertBestand ⟨2026, 1, 1⟩ none none = some 500000 ∧ wertInteresse ⟨2026, 1, 1⟩ true (some 700000) = some 700000 ∧
      wertInteresse ⟨2026, 1, 1⟩ true none = some 500000 ∧ wertInteresse ⟨2026, 1, 1⟩ false none = none := by decide

end AustrianLawLean.JN.Streitwert
