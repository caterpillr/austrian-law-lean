import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Feiertage nach dem Feiertagsruhegesetz und der persönliche Feiertag

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Feiertagsruhegesetz 1957 (Gesetzesnummer `10008168`): Art 1 § 1
(`NOR40213432`); Arbeitsruhegesetz (Gesetzesnummer `10008541`): § 7a (`NOR40213425`).

Die Feiertage des § 7 Abs 2 ARG stehen in `AustrianLawLean.ARG.Feiertage`; hier steht die eigene Liste des Feiertagsruhegesetzes und der
Beweis, dass beide in jedem Jahr dieselben Tage sind.

Zitate:
* **Art 1 § 1 Feiertagsruhegesetz 1957:**
  * Abs 1: „Als Feiertage im Sinne dieses Bundesgesetzes gelten folgende Tage: 1. Jänner (Neujahr), 6. Jänner (Heilige Drei Könige), Ostermontag, 1. Mai (Staatsfeiertag), Christi Himmelfahrt, Pfingstmontag, Fronleichnam, 15. August (Mariä Himmelfahrt), 26. Oktober (Nationalfeiertag), 1. November (Allerheiligen), 8. Dezember (Mariä Empfängnis), 25. Dezember (Weihnachten) und 26. Dezember (Stephanstag).“
  * Abs 2: „Für öffentlich Bedienstete, deren Dienstverhältnis bundesgesetzlich geregelt ist, sind § 7a und § 33a Abs. 29 Arbeitsruhegesetz – ARG, BGBl. Nr. 144/1983 idF BGBl. I Nr. 22/2019, sinngemäß anzuwenden.“
  * Abs 3: „Auf Ausbildungsverhältnisse im Bundesdienst ist Abs. 2 sinngemäß anzuwenden.“
* **§ 7a ARG („persönlicher Feiertag“):**
  * Abs 1: „Der Arbeitnehmer kann den Zeitpunkt des Antritts eines Tages des ihm zustehenden Urlaubs einmal pro Urlaubsjahr einseitig bestimmen. Der Arbeitnehmer hat den Zeitpunkt spätestens drei Monate im Vorhinein schriftlich bekannt zu geben.“
  * Abs 2: „Es steht dem Arbeitnehmer frei, auf Ersuchen des Arbeitgebers den bekannt gegebenen Urlaubstag nicht anzutreten. In diesem Fall hat der Arbeitnehmer weiterhin Anspruch auf diesen Urlaubstag. Weiters hat er für den bekannt gegebenen Tag außer dem Urlaubsentgelt Anspruch auf das für die geleistete Arbeit gebührende Entgelt, insgesamt daher das doppelte Entgelt, womit das Recht gemäß Abs. 1 erster Satz konsumiert ist.“
  * Abs 3: „Abweichend von § 1 Abs. 2 Z 2 bis 9 gilt diese Bestimmung auch für diese Personen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesem Modul nicht abgefragt; die Rechtsprechung zu den Feiertagen des ARG steht in `AustrianLawLean.ARG.Feiertage`.

## Geltungszeit

§ 7a ARG gilt in dieser Fassung seit dem 22. März 2019 (BGBl. I Nr. 22/2019); davor geben `giltFuer`, `bekanntgabe` und `folge` keine
Antwort. Eine frühere Bestimmung § 7a ist 1995 außer Kraft getreten und nicht modelliert.

## Befunde

* **Verspätet (`folge_verspaetet`):** Wer den Tag nicht rechtzeitig und schriftlich bekannt gibt, kann ihn nach § 7a nicht einseitig
  antreten; dann gelten die allgemeinen Urlaubsregeln.
* **Gleiche Tage (`feiertageFrg_wie_arg`, `istFeiertag_wie_arg`):** Die Liste des Feiertagsruhegesetzes und die des § 7 Abs 2 ARG nennen in
  jedem Jahr dieselben dreizehn Tage. Der Karfreitag, der 24. und der 31. Dezember fehlen in beiden.
* **Persönlicher Feiertag (`persoenlicherFeiertag_beispiele`, `folge_arbeit_doppelt`):** Er ist kein zusätzlicher freier Tag, sondern ein
  Urlaubstag, dessen Zeitpunkt man selbst bestimmt. Wer auf Ersuchen doch arbeitet, behält den Urlaubstag und bekommt Urlaubsentgelt
  und Arbeitsentgelt, das Recht ist für dieses Urlaubsjahr aber verbraucht.

**Annahmen:**

* `folge` setzt voraus, dass man den Tag überhaupt noch bestimmen kann (`bestimmbar`): einmal pro Urlaubsjahr und nur solange Urlaub zusteht.
* Mit dem Antritt oder der Arbeit auf Ersuchen ist das Recht für dieses Urlaubsjahr verbraucht (Abs 2).
* „Drei Monate im Vorhinein“: derselbe Monatstag drei Monate vor dem Urlaubstag, fehlt er, der letzte Tag jenes Monats (wie § 902 Abs 2 ABGB).
* Fällt dieser letzte Tag auf einen Sonn- oder Feiertag, ist offen, ob die Erklärung schon am Werktag davor zugehen muss
  (zurückberechnete Frist, `Grundlagen.Fristende`).

## Nicht modelliert

* Die §§ 2 bis 7 des Feiertagsruhegesetzes (Ruhe und Entgelt, soweit nicht das ARG gilt, Bergbau, Außerkrafttreten, Vollziehung).
* Was gilt, wenn die Bekanntgabe verspätet oder mündlich ist (nur das allgemeine Urlaubsrecht), was gilt, wenn jemand ohne Ersuchen des Arbeitgebers arbeitet, und Regeln des Landesrechts für Bedienstete der Länder und Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 1 § 1 Feiertagsruhegesetz 1957, § 7a ARG | `feiertageFrg_wie_arg`, `persoenlicherFeiertag_beispiele`, `folge_arbeit_doppelt`, `folge_verspaetet`

namespace AustrianLawLean.FeiertagsruheG.Feiertage

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.ARG.Feiertage (osterTag)

/-- Art 1 § 1 Abs 1: die dreizehn Feiertage des Jahres `j` als Tageszahlen, in der Reihenfolge des Gesetzes.
    * @key 10008168/art1p1/abs1 -/
def feiertage (j : Nat) : List Tag :=
  [ tagNr j 1 1, tagNr j 1 6, osterTag j + 1, tagNr j 5 1, osterTag j + 39, osterTag j + 50,
    osterTag j + 60, tagNr j 8 15, tagNr j 10 26, tagNr j 11 1, tagNr j 12 8, tagNr j 12 25,
    tagNr j 12 26 ]

/-- Ist das Datum ein Feiertag nach Art 1 § 1 Abs 1?
    * @key 10008168/art1p1/abs1 -/
def istFeiertag (d : Datum) : Bool := (feiertage d.jahr).contains d.toTag

/-- Das Feiertagsruhegesetz und § 7 Abs 2 ARG nennen in jedem Jahr dieselben Tage. -/
theorem feiertageFrg_wie_arg (j : Nat) : feiertage j = AustrianLawLean.ARG.Feiertage.feiertage j := rfl

/-- Ein Datum ist nach beiden Gesetzen ein Feiertag oder nach keinem. -/
theorem istFeiertag_wie_arg (d : Datum) : istFeiertag d = AustrianLawLean.ARG.Feiertage.istFeiertag d := rfl

/-- 2026: dreizehn Tage; der 8. Dezember zählt, Karfreitag (3. April), 24. und 31. Dezember zählen nicht. -/
theorem feiertage_2026_beispiele :
    (feiertage 2026).length = 13 ∧ istFeiertag ⟨2026, 1, 1⟩ = true ∧ istFeiertag ⟨2026, 1, 6⟩ = true ∧
    istFeiertag ⟨2026, 12, 8⟩ = true ∧ istFeiertag ⟨2026, 4, 3⟩ = false ∧
    istFeiertag ⟨2026, 12, 24⟩ = false ∧ istFeiertag ⟨2026, 12, 31⟩ = false := by decide +kernel

/-- 2027: die dreizehn Tage als Daten; Ostersonntag ist der 28. März. -/
theorem feiertage_2027 :
    feiertage 2027 =
      [tagNr 2027 1 1, tagNr 2027 1 6, tagNr 2027 3 29, tagNr 2027 5 1, tagNr 2027 5 6,
       tagNr 2027 5 17, tagNr 2027 5 27, tagNr 2027 8 15, tagNr 2027 10 26, tagNr 2027 11 1,
       tagNr 2027 12 8, tagNr 2027 12 25, tagNr 2027 12 26] := by decide +kernel

/-! ## Der persönliche Feiertag (§ 7a ARG) -/

/-- Für wen § 7a gilt. Die Gruppen schließen einander aus. -/
inductive Gruppe where
  /-- Arbeitnehmer im Geltungsbereich des ARG (auch Bedienstete von Ländern und Gemeinden in Betrieben). -/
  | arbeitnehmerArg
  /-- Personen nach § 1 Abs 2 Z 2 bis 9 ARG, die sonst vom ARG ausgenommen sind. -/
  | ausgenommenZ2bis9
  /-- Öffentlich Bedienstete, deren Dienstverhältnis bundesgesetzlich geregelt ist (auch Landeslehrpersonen nach dem LDG). -/
  | bundesDienstrecht
  /-- Ausbildungsverhältnisse im Bundesdienst. -/
  | ausbildungBund
  /-- Bedienstete eines Landes oder einer Gemeinde außerhalb der Betriebe, deren Dienstverhältnis landesgesetzlich geregelt ist. -/
  | landesDienstrecht
  deriving DecidableEq, Repr

/-- Die Antwort, ob § 7a für jemanden gilt. -/
inductive Anwendung where
  /-- § 7a gilt, unmittelbar oder sinngemäß. -/
  | gilt
  /-- Die beiden Bestimmungen sagen nichts; es kommt auf das Dienstrecht des Landes an. -/
  | eigenesRecht
  /-- Vor dem 22. März 2019: die Fassung gibt es noch nicht. -/
  | nichtInGeltung
  deriving DecidableEq, Repr

/-- Galt § 7a am Tag `am` (seit dem 22. März 2019)?
    * @key 10008541/p7a/abs1/satz1 -/
def inGeltung (am : Datum) : Bool := decide (tagNr 2019 3 22 ≤ am.toTag)

/-- Gilt der persönliche Feiertag am Tag `am` für die Gruppe? Für landesrechtlich Bedienstete sagen die beiden Bestimmungen nichts.
    * @key 10008541/p7a/abs3
    * @key 10008168/art1p1/abs2
    * @key 10008168/art1p1/abs3 -/
def giltFuer (am : Datum) (g : Gruppe) : Anwendung :=
  if inGeltung am then
    match g with
    | .arbeitnehmerArg => .gilt
    | .ausgenommenZ2bis9 => .gilt
    | .bundesDienstrecht => .gilt
    | .ausbildungBund => .gilt
    | .landesDienstrecht => .eigenesRecht
  else .nichtInGeltung

/-- § 7a Abs 1 Satz 1: Man kann den Tag bestimmen, wenn man das Recht in diesem Urlaubsjahr noch nicht ausgeübt hat und noch Urlaub zusteht.
    * @key 10008541/p7a/abs1/satz1 -/
def bestimmbar (schonBestimmt : Bool) (offeneUrlaubstage : Nat) : Bool :=
  !schonBestimmt && decide (0 < offeneUrlaubstage)

/-- Der rechnerisch letzte Tag der Bekanntgabe: derselbe Monatstag drei Monate vor dem Urlaubstag, fehlt er, der letzte Tag jenes Monats.
    * @key 10008541/p7a/abs1/satz2 -/
def spaetestens (urlaubstag : Datum) : Datum :=
  let jahr := if urlaubstag.monat ≤ 3 then urlaubstag.jahr - 1 else urlaubstag.jahr
  let monat := if urlaubstag.monat ≤ 3 then urlaubstag.monat + 9 else urlaubstag.monat - 3
  ⟨jahr, monat, min urlaubstag.tag (Datum.tageImMonat jahr monat)⟩

/-- § 7a Abs 1 Satz 2: Ist die am Tag `am` zugegangene Bekanntgabe für den Urlaubstag in Ordnung? Ohne Schriftform nein; sonst
    zurückberechnete Frist (`offen`, wenn der letzte Tag auf einen Sonn- oder Feiertag fällt und die Erklärung genau dazwischen liegt).
    Für einen Urlaubstag vor dem 22. März 2019 keine Antwort (`none`).
    * @key 10008541/p7a/abs1/satz2 -/
def bekanntgabe (urlaubstag : Datum) (schriftlich : Bool) (am : Datum) : Option Wertung :=
  if inGeltung urlaubstag then
    some (if schriftlich then
      (Fristfunktion.rueckwaerts.ende (argKalender .offen) (spaetestens urlaubstag).toTag).rechtzeitig am.toTag
    else .nein)
  else none

/-- Was aus dem bestimmten Tag wird. -/
structure Folge where
  /-- Entgelt für diesen Tag in Cent. -/
  entgelt : Nat
  /-- Bleibt der Anspruch auf den Urlaubstag? -/
  urlaubstagBleibt : Bool
  /-- Ist das Recht für dieses Urlaubsjahr verbraucht? -/
  rechtVerbraucht : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis des § 7a für den bestimmten Tag. -/
inductive Ergebnis where
  /-- Die Bekanntgabe war zu spät oder nicht schriftlich: § 7a greift nicht. -/
  | nichtWirksam
  /-- Ob die Bekanntgabe rechtzeitig war, ist offen. -/
  | offen
  /-- § 7a greift mit dieser Folge. -/
  | wirkt (f : Folge)
  /-- Arbeit ohne Ersuchen: nicht geregelt. -/
  | nichtGeregelt
  /-- Urlaubstag vor dem 22. März 2019. -/
  | nichtInGeltung
  deriving DecidableEq, Repr

/-- § 7a Abs 1 und 2: Zuerst die Bekanntgabe, dann die Folge: Wer nicht arbeitet, hat den Urlaubstag verbraucht und bekommt das
    Urlaubsentgelt; wer auf Ersuchen arbeitet, behält den Urlaubstag und bekommt beide Entgelte.
    * @key 10008541/p7a/abs1/satz2
    * @key 10008541/p7a/abs2 -/
def folge (urlaubstag : Datum) (schriftlich : Bool) (am : Datum) (urlaubsentgelt arbeitsentgelt : Nat) (ersucht gearbeitet : Bool) :
    Ergebnis :=
  match bekanntgabe urlaubstag schriftlich am with
  | none => .nichtInGeltung
  | some .nein => .nichtWirksam
  | some .offen => .offen
  | some .ja =>
    match ersucht, gearbeitet with
    | _, false => .wirkt ⟨urlaubsentgelt, false, true⟩
    | true, true => .wirkt ⟨urlaubsentgelt + arbeitsentgelt, true, true⟩
    | false, true => .nichtGeregelt

/-- Rechtzeitig bekannt gegeben, auf Ersuchen gearbeitet, bei gleich hohem Urlaubs- und Arbeitsentgelt: das Doppelte, und der Urlaubstag bleibt. -/
theorem folge_arbeit_doppelt (u am : Datum) (e : Nat) (h : bekanntgabe u true am = some .ja) :
    folge u true am e e true true = .wirkt ⟨2 * e, true, true⟩ := by
  simp only [folge, h, Nat.two_mul]

/-- Rechtzeitig und ohne Arbeit: das einfache Entgelt und der Urlaubstag ist weg, ob nun gefragt wurde oder nicht. -/
theorem folge_ohne_arbeit (u am : Datum) (e a : Nat) (ersucht : Bool) (h : bekanntgabe u true am = some .ja) :
    folge u true am e a ersucht false = .wirkt ⟨e, false, true⟩ := by
  cases ersucht <;> simp only [folge, h]

/-- Arbeit ohne Ersuchen ist nicht geregelt. -/
theorem folge_ohne_ersuchen (u am : Datum) (e a : Nat) (h : bekanntgabe u true am = some .ja) :
    folge u true am e a false true = .nichtGeregelt := by
  simp only [folge, h]

/-- Verspätet oder mündlich: § 7a greift nicht. Für den 4. September 2026 ist der 5. Juni zu spät, der 3. Juni mit mündlicher Erklärung ebenso. -/
theorem folge_verspaetet :
    folge ⟨2026, 9, 4⟩ true ⟨2026, 6, 5⟩ 10000 10000 true true = .nichtWirksam ∧
    folge ⟨2026, 9, 4⟩ false ⟨2026, 6, 3⟩ 10000 10000 false false = .nichtWirksam ∧
    folge ⟨2026, 9, 4⟩ true ⟨2026, 6, 4⟩ 10000 10000 false false = .offen ∧
    folge ⟨2026, 9, 4⟩ true ⟨2026, 6, 3⟩ 10000 10000 true true = .wirkt ⟨20000, true, true⟩ := by decide +kernel

/-- Vor dem 22. März 2019 gibt es keine Antwort, ab diesem Tag schon. -/
theorem vor_geltung_keine_antwort :
    bekanntgabe ⟨2019, 3, 21⟩ true ⟨2018, 12, 1⟩ = none ∧
    bekanntgabe ⟨2019, 3, 22⟩ true ⟨2018, 12, 1⟩ = some .ja ∧
    folge ⟨2019, 3, 21⟩ true ⟨2018, 12, 1⟩ 1 1 false false = .nichtInGeltung ∧
    giltFuer ⟨2019, 3, 21⟩ .arbeitnehmerArg = .nichtInGeltung ∧
    giltFuer ⟨2019, 3, 22⟩ .arbeitnehmerArg = .gilt := by decide +kernel

/-- Grenztage: Für den Urlaubstag 4. September 2026 ist der 4. Juni 2026 (Fronleichnam) der rechnerisch letzte Tag: bis 3. Juni rechtzeitig,
    am 4. Juni offen, am 5. Juni verspätet. Mündlich genügt nie. -/
theorem persoenlicherFeiertag_beispiele :
    bekanntgabe ⟨2026, 9, 4⟩ true ⟨2026, 6, 3⟩ = some .ja ∧
    bekanntgabe ⟨2026, 9, 4⟩ true ⟨2026, 6, 4⟩ = some .offen ∧
    bekanntgabe ⟨2026, 9, 4⟩ true ⟨2026, 6, 5⟩ = some .nein ∧
    bekanntgabe ⟨2026, 9, 4⟩ false ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

/-- Monatsende und Jahreswechsel: zum 31. Mai 2027 ist es der 28. Februar, zum 15. Februar 2027 der 15. November 2026, zum 31. März 2028
    der 31. Dezember 2027, zum 1. April 2027 der 1. Jänner 2027. -/
theorem spaetestens_beispiele :
    spaetestens ⟨2027, 5, 31⟩ = ⟨2027, 2, 28⟩ ∧
    spaetestens ⟨2027, 2, 15⟩ = ⟨2026, 11, 15⟩ ∧
    spaetestens ⟨2028, 3, 31⟩ = ⟨2027, 12, 31⟩ ∧
    spaetestens ⟨2027, 4, 1⟩ = ⟨2027, 1, 1⟩ := by decide +kernel

/-- Einmal im Urlaubsjahr, und nur solange Urlaub offen ist. -/
theorem bestimmbar_iff (s : Bool) (n : Nat) : bestimmbar s n = true ↔ s = false ∧ 0 < n := by
  cases s <;> simp [bestimmbar]

/-- Nur beim landesrechtlichen Dienstverhältnis sagen die Bestimmungen nichts. -/
theorem giltFuer_eigenesRecht_iff (am : Datum) (g : Gruppe) (h : inGeltung am = true) :
    giltFuer am g = .eigenesRecht ↔ g = .landesDienstrecht := by
  cases g <;> simp [giltFuer, h]

/-- Jede andere Gruppe hat das Recht. -/
theorem giltFuer_sonst (am : Datum) (g : Gruppe) (h : inGeltung am = true) (hg : g ≠ .landesDienstrecht) :
    giltFuer am g = .gilt := by
  cases g <;> first | exact absurd rfl hg | simp [giltFuer, h]

end AustrianLawLean.FeiertagsruheG.Feiertage
