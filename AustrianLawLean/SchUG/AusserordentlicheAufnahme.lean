import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Außerordentliche Schüler und Deutschförderung (§§ 4, 12 Abs 6a SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 4 (`NOR40270628`), § 12 (`NOR40275504`). § 4 gilt so seit 1. September 2025, auch das Orientierungsgespräch und der Orientierungsunterricht, § 12 Abs 6a seit 1. Oktober 2026. Vom 19. Februar bis 30. September 2026 galt § 12 in der Fassung `NOR40275503`.

* **Zu wenig Deutsch:** Ein Test entscheidet, ob ein schulpflichtiges Kind ordentlicher Schüler wird, einen Deutschförderkurs oder eine Deutschförderklasse besucht. In den beiden letzten Fällen ist es außerordentlicher Schüler.
* **Höchstens zwölf Monate**, bei Deutschförderung höchstens weitere zwölf, wenn das Kind ohne eigenes Verschulden noch zu wenig Deutsch gelernt hat. Beginnt der Besuch im zweiten Semester, laufen die Monate erst ab dem folgenden 1. September.
* **Danach** wird das Kind ordentlicher Schüler, egal wie gut es Deutsch kann.
* **Orientierungsunterricht:** Kinder, die nie in einem Kindergarten oder kaum in einer Schule waren, können bis zu sechs Monate nur diesen Unterricht haben.
* **Sommerschule:** Sie ist Pflicht, wenn das Kind am ersten Tag des zweiten Semesters Deutschförderung besucht oder im Sommersemester wegen zu wenig Deutsch neu aufgenommen wird. An der Berufsschule gilt das nicht.

Wie groß die Gruppen sind und wie lange eine Deutschförderklasse dauert, rechnet `SchOG.Mindestzahlen`.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Zu § 4 beim VwGH 6 Treffer, keiner zur Deutschförderung; beim VfGH 0; beim BVwG 26, meist zu Schulreife und Untersagung des häuslichen Unterrichts. Zu § 12: überall 0.

* **BVwG W227 2354746-1, 1. 12. 2026** (`ECLI:AT:BVWG:2026:W227.2354746.1.00`): Ein Kind wurde am 13. Februar 2023 als außerordentlicher Schüler aufgenommen. Die Frist begann am 1. September 2023, »Mit Ablauf des 31. August 2025 war somit die gesetzlich höchstzulässige Dauer des außerordentlichen Schulbesuches ausgeschöpft.« Danach ist ein Kind auch während des Unterrichtsjahres als ordentlicher Schüler aufzunehmen (`bvwg_hoechstdauer`).

## Zweifel

* **Aufnahme im zweiten Semester (§ 4 Abs 3):** Das Modell lässt die zwölf Monate dann am folgenden 1. September beginnen. Die Monate davor zählen nicht mit. So rechnet auch das BVwG (W227 2354746-1).
* **Meldung beim Schulwechsel (§ 4 Abs 4a Satz 2):** Der Satz steht im Absatz über den Orientierungsunterricht. Ob er für jeden außerordentlichen Schüler gilt, ist offen. Dafür spricht, dass die Schule auch die Testergebnisse weitergeben muss. Für ordentliche Schüler sagt der Satz nichts, das Ergebnis ist auch dann `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p4/abs2b/satz3: Welche Fähigkeiten im Orientierungsgespräch zählen; Eingabe `foerderbedarfOrientierung`.
* @nicht-modelliert 10009600/p4/abs2b/z1: ebenso.
* @nicht-modelliert 10009600/p4/abs2b/z2: ebenso.
* @nicht-modelliert 10009600/p4/abs2b/z3: ebenso.
* @nicht-modelliert 10009600/p4/abs2b/z4: ebenso.
* @nicht-modelliert 10009600/p4/abs2b/s1: Wer das Gespräch führt.
* @nicht-modelliert 10009600/p4/abs2a/satz1: Wer den Test durchführt.
* @nicht-modelliert 10009600/p4/abs4a/satz3: Die bisherige Schule gibt Daten an die neue weiter.
* @nicht-modelliert 10009600/p4/abs7: Wie weit das übrige Gesetz für außerordentliche Schüler gilt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 12 Abs 6a SchUG: außerordentliche Schüler, Deutschförderung, Höchstdauer, Orientierungsunterricht, Sommerschule | `deutsch_test`, `ausserordentlich_dauer`, `bvwg_hoechstdauer`, `orientierung`, `sommerschule_pflicht`

namespace AustrianLawLean.SchUG.AusserordentlicheAufnahme

open Grundlagen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Schulpflichtige Kinder (§ 4 Abs 2, 2a) -/

/-- § 4 Abs 2a: Ergebnis des Deutschtests.
    * @key 10009600/p4/abs2a/satz2
    * @key 10009600/p4/abs2a/s1 -/
inductive Test where
  /-- Das Kind wird ordentlicher Schüler.
      * @key 10009600/p4/abs2a/z1 -/
  | genuegend
  /-- Es besucht einen Deutschförderkurs.
      * @key 10009600/p4/abs2a/z2 -/
  | foerderkurs
  /-- Es besucht eine Deutschförderklasse.
      * @key 10009600/p4/abs2a/z3 -/
  | foerderklasse
  deriving DecidableEq, Repr

/-- Warum ein schulpflichtiges Kind außerordentlicher Schüler ist. -/
inductive Grund where
  /-- Es kann nach dem Test zu wenig Deutsch.
      * @key 10009600/p4/abs2/lita -/
  | sprache
  /-- Es bereitet sich auf eine Einstufungsprüfung vor.
      * @key 10009600/p4/abs2/litb -/
  | einstufungspruefung
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Darf ein schulpflichtiges Kind als außerordentlicher Schüler aufgenommen werden, und warum? `none`: nein. Zur Einstufungsprüfung siehe `Aufnahme.zurEinstufungspruefung`.
    * @key 10009600/p4/abs2/satz1 -/
def grund (t : Test) (zurEinstufungspruefungZugelassen : Bool) : Option Grund :=
  if t ≠ .genuegend then some .sprache else if zurEinstufungspruefungZugelassen then some .einstufungspruefung else none

/-- § 4 Abs 3: Höchstens so viele Monate. `weiterNoetigOhneVerschulden`: Die Voraussetzungen liegen weiter vor, und das Kind konnte Deutsch ohne eigenes Verschulden nicht ausreichend lernen.
    * @key 10009600/p4/abs3/satz1 -/
def monateHoechstens : Grund → (weiterNoetigOhneVerschulden : Bool) → Nat
  | .sprache, true => 24
  | _, _ => 12

/-- § 4 Abs 3: Ab wann laufen diese Monate? Bei Aufnahme im zweiten Semester erst ab dem folgenden 1. September. -/
def beginn (aufnahme : Datum) (imZweitenSemester : Bool) : Datum := if imZweitenSemester then ⟨aufnahme.jahr, 9, 1⟩ else aufnahme

/-- § 4 Abs 3: Spätestens ab diesem Tag ist das Kind kein außerordentlicher Schüler mehr.
    * @key 10009600/p4/abs3/satz2 -/
def spaetestensVorbei (g : Grund) (aufnahme : Datum) (imZweitenSemester weiterNoetigOhneVerschulden : Bool) : Datum :=
  (beginn aufnahme imZweitenSemester).plusMonate (monateHoechstens g weiterNoetigOhneVerschulden)

/-- § 4 Abs 4: Welche Pflichtgegenstände besucht ein schulpflichtiger außerordentlicher Schüler? -/
inductive Umfang where
  | deutschfoerderung
  | allePflichtgegenstaende
  /-- Auf Ansuchen kann die Schule von einzelnen Gegenständen befreien, denen das Kind nicht folgen kann. -/
  | teilbefreiungMoeglich
  deriving DecidableEq, Repr

/-- § 4 Abs 4. `inDeutschfoerderung`: Das Kind ist gerade in einer Deutschförderklasse oder einem Deutschförderkurs.
    * @key 10009600/p4/abs4/satz1
    * @key 10009600/p4/abs4/satz2 -/
def umfang (g : Grund) (inDeutschfoerderung ansuchen vorkenntnisseFehlen : Bool) : Umfang :=
  match g with
  | .sprache => if inDeutschfoerderung then .deutschfoerderung else .allePflichtgegenstaende
  | .einstufungspruefung => if ansuchen && vorkenntnisseFehlen then .teilbefreiungMoeglich else .allePflichtgegenstaende

/-! ### Orientierungsunterricht (§ 4 Abs 2b, 4a) -/

/-- § 4 Abs 2b: Muss die Schule mit Kind und Eltern ein Orientierungsgespräch führen? `none` vor 1. September 2025, diese Fassung ist nicht gelesen. `nachUnterrichtsjahr`: Die Aufnahme liegt nach dem Ende des vorigen Unterrichtsjahres.
    * @key 10009600/p4/abs2b/satz1
    * @key 10009600/p4/abs2b/satz2 -/
def orientierungsgespraech (stichtag : Datum) (t : Test) (schulpflichtig nachUnterrichtsjahr ohneKindergarten : Bool) (schulbesuchUnzureichendOderUnklar : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then none
  else some (und (ofBool (t == .foerderklasse && schulpflichtig && nachUnterrichtsjahr)) (oder (ofBool ohneKindergarten) schulbesuchUnzureichendOderUnklar))

/-- § 4 Abs 4a, seit 1. September 2025: Darf die Schule das Kind so viele Monate nur im Orientierungsunterricht unterrichten? Sie muss es nicht.
    * @key 10009600/p4/abs4a/satz1 -/
def nurOrientierungZulaessig (foerderbedarfOrientierung : Bool) (monate : Nat) : Bool := foerderbedarfOrientierung && decide (monate ≤ 6)

/-- § 4 Abs 4a: Müssen die Eltern nach einem Schulwechsel der bisherigen Schule die neue nennen? Sicher ist das nur bei Kindern mit Förderbedarf im Orientierungsunterricht.
    * @key 10009600/p4/abs4a/satz2 -/
def neueSchuleMelden (ausserordentlicherSchueler schulwechsel foerderbedarfOrientierung : Bool) : Wertung :=
  if !schulwechsel then nein else if ausserordentlicherSchueler && foerderbedarfOrientierung then ja else offen

/-! ### Sommerschule (§ 12 Abs 6a) -/

/-- § 12 Abs 6a: Muss das Kind in die Sommerschule? `amErstenTagDesZweitenSemesters`: Was es an diesem Tag besucht. `imSommersemesterAufgenommen`: Testergebnis, wenn es erst im Sommersemester dazukommt, sonst `.genuegend`. Bis 30. September 2026 zählte nur die Deutschförderklasse, seither auch der Deutschförderkurs. `none` vor 19. Februar 2026, diese Fassung ist nicht gelesen.
    * @key 10009600/p12/abs6a -/
def sommerschulePflicht (stichtag : Datum) (berufsschule : Bool) (amErstenTagDesZweitenSemesters imSommersemesterAufgenommen : Test) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 2, 19⟩ then none
  else
    let zaehlt (t : Test) : Bool := t == .foerderklasse || (t == .foerderkurs && Datum.le ⟨2026, 10, 1⟩ stichtag)
    some (!berufsschule && (zaehlt amErstenTagDesZweitenSemesters || zaehlt imSommersemesterAufgenommen))

/-! ### Alle anderen (§ 4 Abs 1, 5, 6) -/

/-- Wer nicht schulpflichtig ist und außerordentlicher Schüler werden will. -/
structure Freiwillig where
  /-- Nach Alter und geistiger Reife geeignet. -/
  geeignet : Wertung
  /-- Wichtige persönliche Gründe rechtfertigen die Aufnahme. -/
  wichtigeGruende : Wertung
  privatschule : Bool
  /-- Alle Bewerber, die ordentliche Schüler sein können, sind schon aufgenommen. -/
  ordentlicheSindAufgenommen : Bool
  nurEinzelneGegenstaende : Bool
  /-- Wegen dieser Aufnahme müsste eine Klasse geteilt werden. -/
  klasseMuessteGeteiltWerden : Bool
  /-- Will in eine höhere Stufe derselben Schulart, nachdem eine Stufe als ordentlicher Schüler ohne Erfolg geblieben ist. -/
  hoehereStufeNachMisserfolg : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 5 und 6: Darf die Schule so jemanden aufnehmen?
    * @key 10009600/p4/abs1/satz1
    * @key 10009600/p4/abs1/satz2
    * @key 10009600/p4/abs4/satz3
    * @key 10009600/p4/abs5/satz1
    * @key 10009600/p4/abs5/satz2
    * @key 10009600/p4/abs5/satz3
    * @key 10009600/p4/abs6 -/
def freiwilligZulaessig (f : Freiwillig) : Wertung :=
  und (ofBool (!f.hoehereStufeNachMisserfolg && (f.privatschule || (f.ordentlicheSindAufgenommen && !(f.nurEinzelneGegenstaende && f.klasseMuessteGeteiltWerden)))))
    (und f.geeignet f.wichtigeGruende)

/-! ### Sätze -/

/-- Nur wer im Test zu wenig Deutsch zeigt oder eine Einstufungsprüfung ablegt, wird außerordentlicher Schüler. -/
theorem deutsch_test :
    grund .genuegend false = none ∧ grund .foerderkurs false = some .sprache ∧ grund .foerderklasse false = some .sprache ∧
    grund .genuegend true = some .einstufungspruefung ∧ grund .foerderkurs true = some .sprache := by
  decide

/-- Befund: Beginnt der Besuch im zweiten Semester, dauert der außerordentliche Status länger als zwölf Monate. Aufnahme am 1. März 2027: spätestens am 1. September 2028 ist er vorbei. -/
theorem ausserordentlich_dauer :
    spaetestensVorbei .sprache ⟨2026, 9, 7⟩ false false = ⟨2027, 9, 7⟩ ∧ spaetestensVorbei .sprache ⟨2026, 9, 7⟩ false true = ⟨2028, 9, 7⟩ ∧
    spaetestensVorbei .sprache ⟨2027, 3, 1⟩ true false = ⟨2028, 9, 1⟩ ∧ spaetestensVorbei .sprache ⟨2027, 3, 1⟩ true true = ⟨2029, 9, 1⟩ ∧
    spaetestensVorbei .einstufungspruefung ⟨2026, 9, 7⟩ false true = ⟨2027, 9, 7⟩ := by
  decide

/-- Der Fall des BVwG W227 2354746-1: Aufnahme am 13. Februar 2023 im zweiten Semester, mit Verlängerung vorbei am 1. September 2025. -/
theorem bvwg_hoechstdauer : beginn ⟨2023, 2, 13⟩ true = ⟨2023, 9, 1⟩ ∧ spaetestensVorbei .sprache ⟨2023, 2, 13⟩ true true = ⟨2025, 9, 1⟩ := by decide

/-- In der Deutschförderung entfallen die übrigen Pflichtgegenstände, danach sind alle zu besuchen. Vor einer Einstufungsprüfung ist eine Befreiung nur auf Ansuchen möglich. -/
theorem ausserordentlich_umfang :
    umfang .sprache true false false = .deutschfoerderung ∧ umfang .sprache false true true = .allePflichtgegenstaende ∧ umfang .einstufungspruefung false true true = .teilbefreiungMoeglich ∧
    umfang .einstufungspruefung false false true = .allePflichtgegenstaende ∧ umfang .einstufungspruefung false true false = .allePflichtgegenstaende := by
  decide

/-- Das Orientierungsgespräch gibt es nur bei Ergebnis Deutschförderklasse und wenn Kindergarten oder Schulbesuch fehlen. -/
theorem orientierung :
    orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse true true true nein = some ja ∧ orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse true true false ja = some ja ∧ orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse true true false nein = some nein ∧
    orientierungsgespraech ⟨2026, 9, 7⟩ .foerderkurs true true true ja = some nein ∧ orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse false true true ja = some nein ∧ orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse true false true ja = some nein ∧
    orientierungsgespraech ⟨2026, 9, 7⟩ .foerderklasse true true false offen = some offen ∧ orientierungsgespraech ⟨2025, 9, 1⟩ .foerderklasse true true true nein = some ja ∧ orientierungsgespraech ⟨2025, 8, 31⟩ .foerderklasse true true true nein = none := by
  decide

/-- Nur Orientierungsunterricht geht höchstens sechs Monate lang. -/
theorem orientierung_sechs_monate : nurOrientierungZulaessig true 6 = true ∧ nurOrientierungZulaessig true 7 = false ∧ nurOrientierungZulaessig false 1 = false := by decide

/-- Nach einem Schulwechsel nennen die Eltern der bisherigen Schule die neue. Sicher gilt das beim Orientierungsunterricht. -/
theorem schulwechsel_melden :
    neueSchuleMelden true true true = ja ∧ neueSchuleMelden true true false = offen ∧ neueSchuleMelden false true true = offen ∧ neueSchuleMelden true false true = nein := by
  decide

/-- Befund: Wer am ersten Tag des zweiten Semesters in Deutschförderung ist, muss in die Sommerschule. Im Schuljahr 2026/27 zählt dafür erstmals auch der Deutschförderkurs. Berufsschulen sind ausgenommen. -/
theorem sommerschule_pflicht :
    sommerschulePflicht ⟨2027, 2, 15⟩ false .foerderklasse .genuegend = some true ∧ sommerschulePflicht ⟨2027, 2, 15⟩ false .foerderkurs .genuegend = some true ∧
    sommerschulePflicht ⟨2027, 5, 3⟩ false .genuegend .foerderkurs = some true ∧ sommerschulePflicht ⟨2027, 2, 15⟩ false .genuegend .genuegend = some false ∧
    sommerschulePflicht ⟨2027, 2, 15⟩ true .foerderklasse .genuegend = some false ∧ sommerschulePflicht ⟨2026, 10, 1⟩ false .foerderkurs .genuegend = some true ∧
    sommerschulePflicht ⟨2026, 9, 30⟩ false .foerderkurs .genuegend = some false ∧ sommerschulePflicht ⟨2026, 9, 30⟩ false .genuegend .foerderklasse = some true ∧
    sommerschulePflicht ⟨2026, 2, 19⟩ false .foerderklasse .genuegend = some true ∧ sommerschulePflicht ⟨2026, 2, 18⟩ false .foerderklasse .genuegend = none := by
  decide

/-- Ein Bewerber, bei dem alles passt. -/
def freiwilligMuster : Freiwillig := ⟨ja, ja, false, true, false, false, false⟩

/-- Nicht Schulpflichtige kommen an öffentlichen Schulen erst nach den ordentlichen Schülern dran. An Privatschulen gilt dieser Vorrang nicht. -/
theorem freiwillig_nachrang :
    freiwilligZulaessig freiwilligMuster = ja ∧ freiwilligZulaessig { freiwilligMuster with ordentlicheSindAufgenommen := false } = nein ∧
    freiwilligZulaessig { freiwilligMuster with ordentlicheSindAufgenommen := false, privatschule := true } = ja ∧
    freiwilligZulaessig { freiwilligMuster with nurEinzelneGegenstaende := true, klasseMuessteGeteiltWerden := true } = nein ∧
    freiwilligZulaessig { freiwilligMuster with nurEinzelneGegenstaende := true } = ja ∧ freiwilligZulaessig { freiwilligMuster with klasseMuessteGeteiltWerden := true } = ja ∧
    freiwilligZulaessig { freiwilligMuster with hoehereStufeNachMisserfolg := true, privatschule := true } = nein ∧
    freiwilligZulaessig { freiwilligMuster with geeignet := nein } = nein ∧ freiwilligZulaessig { freiwilligMuster with wichtigeGruende := offen } = offen := by
  decide

end AustrianLawLean.SchUG.AusserordentlicheAufnahme
