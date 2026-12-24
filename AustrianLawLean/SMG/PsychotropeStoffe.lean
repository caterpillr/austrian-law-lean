import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Suchtgift

/-!
# Gerichtliche Strafbestimmungen für psychotrope Stoffe (§§ 30, 31, 31a, 31b SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Suchtmittelgesetz (Gesetzesnummer `10011040`): § 30
(`NOR40093187`), § 31 (`NOR40093188`), § 31a (`NOR40093189`), § 31b (`NOR40176835`). Die §§ 30 bis 31a lauten so seit dem
1. Jänner 2008 (§ 47 Abs 9); für frühere Taten geben die Funktionen keine Antwort (frühere Fassungen `NOR12141039`,
`NOR12141040`, nicht modelliert).

Zitate:
* **§ 30 SMG:**
  * § 30 Abs 1: „Wer vorschriftswidrig einen psychotropen Stoff erwirbt, besitzt, erzeugt, befördert, einführt, ausführt oder einem anderen anbietet, überlässt oder verschafft, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
  * § 30 Abs 2: „Wer jedoch die Straftat ausschließlich zum persönlichen Gebrauch begeht, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
  * § 30 Abs 3 Satz 1: „Nach Abs. 1 und 2 ist nicht zu bestrafen, wer Arzneimittel, die einen psychotropen Stoff enthalten, sofern es sich nicht um eine die Grenzmenge (§ 31b) übersteigende Menge handelt,“
  * § 30 Abs 3 Z 1: „für den persönlichen Gebrauch oder für den Bedarf eines Tieres erwirbt, besitzt, befördert, einführt oder ausführt oder“
  * § 30 Abs 3 Z 2: „einem anderen anbietet, überlässt oder verschafft, ohne daraus einen Vorteil zu ziehen.“
* **§ 31 SMG:**
  * § 31 Abs 1: „Wer vorschriftswidrig einen psychotropen Stoff in einer die Grenzmenge (§ 31b) übersteigenden Menge mit dem Vorsatz erwirbt, besitzt oder befördert, dass er in Verkehr gesetzt werde, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
  * § 31 Abs 2: „Mit Freiheitsstrafe bis zu fünf Jahren ist zu bestrafen, wer die Straftat nach Abs. 1 in Bezug auf einen psychotropen Stoff in einer das Fünfzehnfache der Grenzmenge (§ 31b) übersteigenden Menge (großen Menge) begeht.“
  * § 31 Abs 3: „Mit Freiheitsstrafe von einem Jahr bis zu zehn Jahren ist zu bestrafen, wer die Straftat nach Abs. 1 als Mitglied einer kriminellen Vereinigung begeht.“
  * § 31 Abs 4: „Unter den in § 27 Abs. 5 genannten Voraussetzungen ist der Täter jedoch im Fall des Abs. 1 nur mit Freiheitsstrafe bis zu einem Jahr, im Fall des Abs. 2 nur mit Freiheitsstrafe bis zu drei Jahren und im Fall des Abs. 3 nur mit Freiheitsstrafe bis zu fünf Jahren zu bestrafen.“
* **§ 31a SMG:**
  * § 31a Abs 1: „Wer vorschriftswidrig einen psychotropen Stoff in einer die Grenzmenge (§ 31b) übersteigenden Menge erzeugt, einführt, ausführt oder einem anderen anbietet, überlässt oder verschafft, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
  * § 31a Abs 2: „Mit Freiheitsstrafe bis zu fünf Jahren ist zu bestrafen, wer die Straftat nach Abs. 1 in Bezug auf einen psychotropen Stoff in einer das Fünfzehnfache der Grenzmenge (§ 31b) übersteigenden Menge (großen Menge) begeht.“
  * § 31a Abs 3: „Mit Freiheitsstrafe von einem Jahr bis zu zehn Jahren ist zu bestrafen, wer die Straftat nach Abs. 1 als Mitglied einer kriminellen Vereinigung begeht.“
  * § 31a Abs 4: „Unter den in § 27 Abs. 5 genannten Voraussetzungen ist der Täter jedoch im Fall des Abs. 1 nur mit Freiheitsstrafe bis zu einem Jahr, im Fall des Abs. 2 nur mit Freiheitsstrafe bis zu drei Jahren und im Fall des Abs. 3 nur mit Freiheitsstrafe bis zu fünf Jahren zu bestrafen.“
* **§ 31b SMG:**
  * § 31b Satz 1: „Der Bundesminister oder die Bundesministerin für Gesundheit hat im Einvernehmen mit dem Bundesminister oder der Bundesministerin für Justiz mit Verordnung für die einzelnen psychotropen Stoffe, bezogen auf die Reinsubstanz des Wirkstoffes, die Untergrenze jener Menge festzusetzen, die geeignet ist, in großem Ausmaß eine Gefahr für das Leben oder die Gesundheit von Menschen herbeizuführen (Grenzmenge).“
  * § 31b Satz 2: „§ 28b zweiter Satz gilt dem Sinn nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze je Paragraph: § 30 (5 Treffer), § 31 (5), § 31a (6), § 31b (0). VwGH und
VfGH nicht abgefragt.
* § 30, OGH **RS0131857** (`ECLI:AT:OGH0002:2017:RS0131857`, 12Os21/17f; 11Os23/18v; 14Os131/18y; 14Os112/19f; 14Os46/22d; 15Os55/22k; 12Os133/22h; 11Os121/22m; 11Os115/23f; 14Os127/23t; 13Os8/24m; 11Os15/25b; 15Os61/26y; 2026-06-11): »Das SMG sieht in §§ 27 Abs 2 und Abs 5, 30 Abs 2 SMG sowie in (den auf § 27 Abs 5 SMG verweisenden) §§ 28 Abs 4, 28a Abs 3, 31 Abs 4, 31a Abs 4 SMG geringere Strafdrohungen für denjenigen vor, der das jeweilige strafbare Verhalten für den ‚persönlichen Gebrauch‘ verbotener Substanzen setzt. Diese Bestimmungen beziehen sich auf den Strafsatz und nicht auf die – dem Subsumtionsvorgang nachgelagerte – Strafbefugnis. Die genannten Vorschriften sind daher Gegenstand des Schuldspruchs (§ 260 Abs 1 Z 2 StPO) und einer darauf bezogenen Subsumtionsrüge (§ 281 Abs 1 Z 10 StPO).«
* § 30, OGH **RS0128204** (`ECLI:AT:OGH0002:2012:RS0128204`, 12Os154/11f (12Os155/11b, 12Os156/11z, 12Os157/11x); 15Os105/14a; 12Os93/20y; 11Os49/20w; 12Os3/21i; 2021-02-25): »Die bloße Nennung der Anzahl und der Bezeichnung von (allenfalls einen psychotropen Stoff enthaltenden) Tabletten ersetzt nicht die erforderlichen Feststellungen über Wirkstoff und Menge des psychotropen Stoffes.«
* § 31, OGH **RS0113820** (`ECLI:AT:OGH0002:2000:RS0113820`, 15Os58/00; 11Os81/02; 14Os138/02; 13Os9/06g; 11Os21/07h; 13Os45/11h; 13Os67/11v; 13Os130/12k; 12Os148/17g; 14Os26/19h; 13Os12/20v; 11Os131/22g; 12Os68/24b; 14Os81/24d; 14Os71/24h; 12Os132/24i; 11Os130/24p; 12Os134/24h; 14Os72/24f; 12Os68/25d; 13Os21/26a; 2026-05-27): »1. Ein Schuldspruch wegen des Vergehens nach § 28 Abs 1 SMG hat zur Voraussetzung, dass der Täter ein Suchtgift in einer großen Menge (Abs 6) mit dem Vorsatz erwirbt, dass es in Verkehr gesetzt werde. Dies stellt eine zum Inverkehrsetzen des § 28 Abs 2 vierter Fall SMG selbständig vertypte Vorbereitungshandlung dar. Versucht der Täter das Verbrechen nach § 28 Abs 2 vierter Fall SMG, indem er beginnt, diesen Suchtgiftvorrat tatsächlich in Verkehr zu setzen, ist das Vergehen nach § 28 Abs 1 SMG hinsichtlich derselben Suchtgiftmenge nicht selbständig strafbar, weil es gegenüber dem Verbrechen nach Abs 2 subsidiär ist. 2. Überlässt (verkauft) der Täter, der eine große Suchtgiftmenge mit dem Vorsatz erworben hat oder besitzt, dass diese in Verkehr gesetzt werde, davon kleine Mengen einem anderen, stellt dies keine straflose "typische Begleittat" dar. 3. Beschließt der Täter, nachdem er eine große Menge Suchtgift mit dem Vorsatz erworben hat und besitzt, dass es in Verkehr gesetzt werde, nur einen die große Menge nach § 28 Abs 6 SMG nicht erreichenden Teil hievon anderen zu überlassen (zu veräußern), den Rest aber selbst zu konsumieren oder zu vernichten, hat er ab diesem Zeitpunkt für den Besitz (auch einer großen Menge) nur das Vergehen nach § 27 Abs 1 SMG zu vertreten. Da nämlich durch den fortgesetzten Besitz kein weiteres Rechtsgut verletzt wird und die dadurch bewirkte Rechtsgutverletzung über jene des Vergehens nach § 28 Abs 1 SMG nicht hinausgeht, stellt diesfalls das Vergehen nach § 27 Abs 1 zweiter Fall SMG eine straflose Nachtat zum Vergehen nach § 28 Abs 1 SMG dar. 4. Überlässt der Täter ab dem Zeitpunkt des geänderten Vorsatzes kleine Mengen von Suchtgiftstoffen anderen Personen, wird die zunächst auf den Erwerb oder Besitz beschränkte Rechtsgutverletzung erweitert. Die Grenzen von straflosen (besser "mitbestraften") Nachtaten sind eng zu ziehen. Durch das Privileg der Nachtat werden nur durch die Vortaten bereits persönlich und sachlich individualisierte Rechtsgüter gedeckt. Nur dann, wenn das Angriffsobjekt der Nachtat mit dem der Vortat entweder übereinstimmt oder diesem gegenüber ein quantitatives Minus darstellt, und wenn durch die Nachtat nicht neue Träger des individualisierten Rechtsgutes, also neue Inhaber des konkreten Angriffsobjektes, in Mitleidenschaft gezogen werden, liegt eine mitbestrafte Nachtat vor. Wird somit zunächst eine große Suchtgiftmenge mit auf deren Inverkehrsetzen gerichtetem Vorsatz erworben oder besessen, werden danach aber unter Änderung des Vorsatzes kleine Mengen davon anderen Personen überlassen, ändert sich auch das Angriffsobjekt der konkreten Nachtat. Der Täter hat daher unter diesen Prämissen das Vergehen nach § 27 SMG (in allen seinen Formen) zusätzlich zu vertreten.«
* § 31, OGH **RS0119836** (`ECLI:AT:OGH0002:2005:RS0119836`, 11Os7/05x; 13Os9/06g; 11Os104/12x; 12Os93/12m; 15Os65/13t; 14Os122/13t; 14Os113/13v; 12Os65/14x; 12Os12/17g; 2017-03-02): »Die zu § 28 SMG mit Blick auf die Qualifikation der Gewerbsmäßigkeit nach § 28 Abs 3 erster Fall SMG entwickelte Judikatur ist bei § 31 SMG mangels einer dort bestehenden Qualifikation der Gewerbsmäßigkeit nicht anzuwenden.«
* § 31a, OGH **RS0130720** (`ECLI:AT:OGH0002:2016:RS0130720`, 15Os100/15t; 15Os146/19p; 13Os24/24i; 2024-09-11): »Vorschriftswidriges Überlassen von Suchtmitteln (im Sinn einer Übertragung der Verfügungsgewalt an eine Person, die vorher noch keinen Gewahrsam an der Substanz hatte) ist unabhängig davon strafbar, ob eine konkrete Gefahr des Missbrauchs der übergebenen Substanz durch den Übernehmer oder Dritte und ein darauf gerichteter Vorsatz des Täters bestehen.«
* § 31a, OGH **RS0130721** (`ECLI:AT:OGH0002:2016:RS0130721`, 15Os100/15t; 2016-03-14): »Auch betreffend vor dem 1. Jänner 2008 gesetzte Taten ist die Qualifikationsnorm des § 31a Abs 2 SMG idF BGBl I 2007/110 anzuwenden, war doch die vormalige Bestimmung des § 31 Abs 2 SMG idF BGBl I 1997/112 (bis zu fünf Jahre Freiheitsstrafe) für den Angeklagten nicht günstiger.«

* OGH **RS0124621** (`ECLI:AT:OGH0002:2008:RS0124621`, 12Os102/08d und weitere; 2025-04-01): Gewöhnung (§§ 31 Abs 4, 31a Abs 4
  SMG) ist der regelmäßige Konsum ohne besonderen Anlass oder der Missbrauch, der nur unter äußerster Anstrengung
  unterlassen werden kann; krankheitswertige Sucht ist nicht nötig. Teil der Eingabe `gewoehntBeschaffung`.
* OGH **RS0129963** (`ECLI:AT:OGH0002:2015:RS0129963`, 15Os21/15z; 11Os75/17i): Der psychotrope Stoff Cathin ist mit dem Abernten
  erzeugt (§§ 30 Abs 1, 31a Abs 1 SMG); Teil der Eingabe `handlung`.

Eingearbeitet: Menge und Grenzmenge sind Reinsubstanz (RS0128204, die Zahl der Tabletten genügt nicht); Überlassen ist ohne
Missbrauchsgefahr strafbar (RS0130720). RS0113820 (straflose Nachtat, Subsidiarität bei Versuch) betrifft die alte Fassung
des § 28 und die Konkurrenz, die nicht modelliert ist.

## Spannungen

Keine eigene Spannung zwischen Gesetz und Rechtsprechung gefunden.

## Befunde

* **Ohne Vorsatz des Inverkehrsetzens bleibt es beim § 30 (`smgPsychotropOhneVorsatzNie31`):** Erwerb, Besitz und Beförderung
  auch großer Mengen sind ohne diesen Vorsatz nur § 30.
* **Genau die Grenzmenge ist noch nicht „übersteigend“ (`smgPsychotropBisGrenzmengeNur30`).**
* **Arzneimittel (`smgArzneimittelErzeugenNieStraflos`, `smgArzneimittelGewinnBleibtStrafbar`):** Erzeugen steht in keiner der
  beiden Ziffern des § 30 Abs 3; Weitergabe mit Vorteil bleibt strafbar.

**Annahmen:** (1) Menge und Grenzmenge in Milligramm Reinsubstanz; die Grenzmenge (Verordnung nach § 31b) ist ein Parameter.
(2) „Freiheitsstrafe bis zu …“ ist als Höchstmaß mit Mindestmaß 0 modelliert, die Geldstrafe daneben (§ 30) nicht (wie
`Suchtgift`; zur Geldstrafe neben Freiheitsstrafe § 37 StGB). (3) Bei mehreren Absätzen gilt die höhere Drohung; § 30 Abs 2
setzt voraus, dass kein Vorsatz des Inverkehrsetzens besteht („ausschließlich zum persönlichen Gebrauch“).
(4) „Vorschriftswidrig“ ist ein Eingabewert (siehe `ErlaubterVerkehr.vorschriftswidrig`); ist die Tat es nicht, sagen diese
Normen nichts über andere Gesetze. (5) Die Voraussetzungen des § 27 Abs 5 (an Suchtmittel gewöhnt und vorwiegend zur
Beschaffung für den eigenen Gebrauch) sind `Tat.gewoehntBeschaffung`.

## Nicht modelliert

* Die Grenzmengen selbst (Psychotropen-Grenzmengenverordnung), § 5 JGG (Halbierung der Strafrahmen, siehe
  `JGG.Strafdrohung`), Versuch, Konkurrenzen, Strafbemessung, Zuständigkeit, Rücktritt (siehe `Ruecktritt`).
* @nicht-modelliert p31b/t1/satz1: Verordnungsermächtigung; die Grenzmenge ist Eingabewert
* @nicht-modelliert p31b/t1/satz2: Verweis auf die Wirkstoffbasis des § 28b; steckt in den Mengen (Reinsubstanz)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31, 31a, 31b SMG, OGH RS0130720 | `smgPsychotropBisGrenzmengeNur30`, `smgArzneimittelGewinnBleibtStrafbar`

namespace AustrianLawLean.SMG.PsychotropeStoffe

open AustrianLawLean.Grundlagen StGB.AllgemeinerTeil
open AustrianLawLean.SMG.Suchtgift (Handlung Menge Tat hoechstMonate)

/-- Sachverhalt zu einem psychotropen Stoff: die Tat wie in `Suchtgift.Tat` und die Umstände des § 30 Abs 3. -/
structure Fall where
  /-- Handlung, Menge, Vorsatz und die übrigen Umstände. -/
  tat : Tat
  /-- § 30 Abs 3: Es geht um ein Arzneimittel, das einen psychotropen Stoff enthält. -/
  arzneimittel : Bool
  /-- § 30 Abs 3 Z 1: für den Bedarf eines Tieres. -/
  bedarfTier : Bool
  /-- § 30 Abs 3 Z 2: Der Täter zieht aus der Weitergabe einen Vorteil. -/
  vorteil : Bool
  deriving DecidableEq, Repr

/-- Beispielfall ohne Arzneimittel, Tier und Vorteil. -/
def muster (t : Tat) : Fall := ⟨t, false, false, false⟩

/-- § 30 Abs 3 Z 1 nennt: erwerben, besitzen, befördern, einführen, ausführen. -/
def nachAbs3Z1 : Handlung → Bool
  | .erwerben | .besitzen | .befoerdern | .einfuehren | .ausfuehren => true
  | _ => false

/-- § 30 Abs 3 Z 2 nennt: anbieten, überlassen, verschaffen. -/
def nachAbs3Z2 : Handlung → Bool
  | .anbieten | .ueberlassen | .verschaffen => true
  | _ => false

/-- § 30 Abs 3: Arzneimittel bis zur Grenzmenge, für den eigenen Gebrauch oder ein Tier (Z 1) oder unentgeltlich an
    andere (Z 2).

    * @key p30/abs3/satz1
    * @key p30/abs3/z1
    * @key p30/abs3/z2 -/
def arzneimittelStraflos (f : Fall) : Bool :=
  f.arzneimittel && !f.tat.menge.uebersteigt &&
    ((nachAbs3Z1 f.tat.handlung && (f.tat.persoenlicherGebrauch || f.bedarfTier))
      || (nachAbs3Z2 f.tat.handlung && !f.vorteil))

/-- § 30 Abs 1 und 2: Höchstmaß ein Jahr, ausschließlich zum persönlichen Gebrauch sechs Monate.

    * @key p30/abs1
    * @key p30/abs2 -/
def drohung30 (t : Tat) : Strafdrohung :=
  if t.persoenlicherGebrauch && !t.vorsatzInverkehrsetzen then .freiheitsstrafeMonate 0 6
  else .freiheitsstrafeMonate 0 12

/-- § 31 Abs 1: über der Grenzmenge erwerben, besitzen oder befördern mit dem Vorsatz des Inverkehrsetzens. -/
def erfuellt31 (t : Tat) : Bool :=
  t.menge.uebersteigt && t.handlung.nachAbs28 && t.vorsatzInverkehrsetzen

/-- § 31a Abs 1: über der Grenzmenge erzeugen, einführen, ausführen, anbieten, überlassen oder verschaffen. -/
def erfuellt31a (t : Tat) : Bool := t.menge.uebersteigt && t.handlung.nachAbs28a

/-- Die Strafsätze der Abs 1 bis 4, die in §§ 31 und 31a bis auf Abs 1 (`grund` Monate) gleich sind: kriminelle
    Vereinigung ein bis zehn Jahre, große Menge fünf Jahre, mit den Voraussetzungen des § 27 Abs 5 milder.

    * @key p31/abs2
    * @key p31/abs3
    * @key p31/abs4
    * @key p31a/abs2
    * @key p31a/abs3
    * @key p31a/abs4 -/
def drohungHandel (grund : Nat) (t : Tat) : Strafdrohung :=
  if t.kriminelleVereinigung then
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 60 else .freiheitsstrafeMonate 12 120)
  else if t.menge.uebersteigtVielfaches 15 then
    (if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 36 else .freiheitsstrafeMonate 0 60)
  else if t.gewoehntBeschaffung then .freiheitsstrafeMonate 0 12
  else .freiheitsstrafeMonate 0 grund

/-- Die tragende Norm. -/
inductive Norm where
  | s30
  | s31
  | s31a
  deriving DecidableEq, Repr

/-- Ergebnis für §§ 30 bis 31a. -/
inductive Ergebnis where
  /-- Nicht vorschriftswidrig: §§ 30 bis 31a sind nicht erfüllt. -/
  | nichtVorschriftswidrig
  /-- § 30 Abs 3: nach § 30 Abs 1 und 2 nicht zu bestrafen. -/
  | straflosArzneimittel
  /-- Strafbar. -/
  | strafbar (norm : Norm) (drohung : Strafdrohung)
  deriving DecidableEq, Repr

/-- Einordnung nach heutigem Wortlaut.

    * @key p31/abs1
    * @key p31a/abs1 -/
def einordnung (f : Fall) : Ergebnis :=
  if !f.tat.vorschriftswidrig then .nichtVorschriftswidrig
  else if erfuellt31a f.tat then .strafbar .s31a (drohungHandel 36 f.tat)
  else if erfuellt31 f.tat then .strafbar .s31 (drohungHandel 24 f.tat)
  else if arzneimittelStraflos f then .straflosArzneimittel
  else .strafbar .s30 (drohung30 f.tat)

/-- Einordnung einer am Tag `tag` begangenen Tat; vor dem 1. Jänner 2008 keine Antwort. -/
def ergebnis (tag : Datum) (f : Fall) : Option Ergebnis := Geltung.ab Geltung.abStraf2008 tag (einordnung f)

/-! ## Sätze -/

/-- Bis zur Grenzmenge gibt es weder § 31 noch § 31a. -/
theorem smgPsychotropBisGrenzmengeNur30 (f : Fall) (h : f.tat.menge.uebersteigt = false) (d : Strafdrohung) :
    einordnung f ≠ .strafbar .s31 d ∧ einordnung f ≠ .strafbar .s31a d := by
  unfold einordnung erfuellt31a erfuellt31
  rw [h]
  simp only [Bool.false_and, Bool.false_eq_true, ite_false]
  cases f.tat.vorschriftswidrig <;> cases arzneimittelStraflos f <;> simp

/-- Ohne Vorsatz des Inverkehrsetzens gibt es kein § 31. -/
theorem smgPsychotropOhneVorsatzNie31 (f : Fall) (h : f.tat.vorsatzInverkehrsetzen = false) (d : Strafdrohung) :
    einordnung f ≠ .strafbar .s31 d := by
  unfold einordnung erfuellt31
  rw [h]
  simp only [Bool.and_false, Bool.false_eq_true, ite_false]
  cases f.tat.vorschriftswidrig <;> cases erfuellt31a f.tat <;> cases arzneimittelStraflos f <;> simp

/-- Wer erzeugt, ist nie nach § 30 Abs 3 straflos. -/
theorem smgArzneimittelErzeugenNieStraflos (f : Fall) (h : f.tat.handlung = .erzeugen) :
    arzneimittelStraflos f = false := by
  unfold arzneimittelStraflos nachAbs3Z1 nachAbs3Z2
  rw [h]
  simp

/-- Weitergabe mit Vorteil bleibt strafbar. -/
theorem smgArzneimittelGewinnBleibtStrafbar (f : Fall) (h : nachAbs3Z2 f.tat.handlung = true) (hv : f.vorteil = true) :
    arzneimittelStraflos f = false := by
  have h1 : nachAbs3Z1 f.tat.handlung = false := by
    revert h; cases f.tat.handlung <;> simp [nachAbs3Z1, nachAbs3Z2]
  unfold arzneimittelStraflos
  simp [h1, hv]

/-- Ein Beispiel je Ausgang und die Grenzen: genau die Grenzmenge, Vorsatz, große Menge, Vereinigung mit Gewöhnung. -/
theorem smgPsychotropBeispiele :
    einordnung (muster { handlung := .besitzen, menge := ⟨100, 100⟩, vorschriftswidrig := false })
      = .nichtVorschriftswidrig ∧
    einordnung { muster { handlung := .ueberlassen, menge := ⟨100, 100⟩ } with arzneimittel := true }
      = .straflosArzneimittel ∧
    einordnung { muster { handlung := .ueberlassen, menge := ⟨100, 100⟩ } with arzneimittel := true, vorteil := true }
      = .strafbar .s30 (.freiheitsstrafeMonate 0 12) ∧
    einordnung { muster { handlung := .erwerben, menge := ⟨100, 100⟩ } with arzneimittel := true, bedarfTier := true }
      = .straflosArzneimittel ∧
    einordnung { muster { handlung := .erwerben, menge := ⟨100, 100⟩ } with arzneimittel := true }
      = .strafbar .s30 (.freiheitsstrafeMonate 0 12) ∧
    einordnung (muster { handlung := .besitzen, menge := ⟨101, 100⟩, persoenlicherGebrauch := true })
      = .strafbar .s30 (.freiheitsstrafeMonate 0 6) ∧
    einordnung (muster { handlung := .besitzen, menge := ⟨101, 100⟩, vorsatzInverkehrsetzen := true })
      = .strafbar .s31 (.freiheitsstrafeMonate 0 24) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨101, 100⟩ })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 36) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨1501, 100⟩ })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 60) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨1500, 100⟩ })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 36) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨1501, 100⟩, kriminelleVereinigung := true })
      = .strafbar .s31a (.freiheitsstrafeMonate 12 120) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨1501, 100⟩, kriminelleVereinigung := true,
                          gewoehntBeschaffung := true })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 60) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨1501, 100⟩, gewoehntBeschaffung := true })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 36) ∧
    einordnung (muster { handlung := .einfuehren, menge := ⟨101, 100⟩, gewoehntBeschaffung := true })
      = .strafbar .s31a (.freiheitsstrafeMonate 0 12) := by decide

/-- Der 31. Dezember 2007 gibt keine Antwort, der 1. Jänner 2008 schon. -/
theorem smgPsychotropStichtag :
    ergebnis ⟨2007, 12, 31⟩ (muster { handlung := .besitzen, menge := ⟨1, 100⟩ }) = none ∧
    ergebnis ⟨2008, 1, 1⟩ (muster { handlung := .besitzen, menge := ⟨1, 100⟩ })
      = some (.strafbar .s30 (.freiheitsstrafeMonate 0 12)) := by decide

end AustrianLawLean.SMG.PsychotropeStoffe
