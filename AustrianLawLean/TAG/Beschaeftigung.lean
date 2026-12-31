import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Theaterarbeitsgesetz: Spielgeld, Recht auf Beschäftigung, abgelegte Gegenstände (§§ 8, 18, 21)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 8 (`NOR40123159`), § 18 (`NOR40123169`), § 21 (`NOR40123172`) (alle seit 1. 1. 2011).

Zitate (Wortlaut der Fassung):

* **§ 8 Abs 1:** „Das vereinbarte Spielgeld gebührt dem Mitglied für jede Vorstellung, an der es mitwirkt.“
* **§ 8 Abs 2:** „Ist Spielgeld ohne Gewährleistung eines Mindestmaßes vereinbart, so gelten fünfzehn Spielgelder im Monat als
  gewährleistet.“
* **§ 8 Abs 3:** „so gelten so viele Spielgelder monatlich als gewährleistet, als nach dem Verhältnis dieses Zeitraumes zur Dauer
  eines Monats auf einen Monat entfallen.“
* **§ 18 Abs 2 (Auszug):** „eine angemessene Vergütung begehren, die der/die Richter/in nach billigem Ermessen feststellt, die aber
  den Betrag der festen Bezüge eines Jahres nicht übersteigen darf.“
* **§ 18 Abs 2 (Auszug):** „Ein Mitglied, dessen Arbeitsverhältnis noch mindestens fünf Jahre gedauert hätte, kann überdies eine
  Entschädigung in dem gleichen Betrag verlangen, jedoch nur unter Anrechnung dessen, was es im zweiten Jahr nach der
  Vertragsauflösung infolge Unterbleibens der Arbeitsleistung erspart oder durch anderweitige Verwendung erworben oder absichtlich
  zu erwerben versäumt hat.“
* **§ 18 Abs 3:** „Die Auflösung ist jedoch nur dann zulässig, wenn das Mitglied dem/der Theaterunternehmer/in schriftlich eine
  entsprechende Frist zur Nachholung der angemessenen Beschäftigung erteilt hat und diese Frist fruchtlos abgelaufen ist.“
* **§ 21 Abs 3:** „Die Haftung für Gegenstände, die bei der Aufführung gebraucht werden, erlischt, wenn sie nicht binnen sieben
  Tagen nach der letzten Aufführung, in der sie gebraucht worden sind, abgeholt wurden.“

## Lesarten

* „Gewährleistet“ heißt: Das Spielgeld für diese Zahl ist auch ohne Mitwirkung geschuldet (`spielgeldCent`: die größere Zahl aus
  Mitwirkungen und Gewährleistung). Der Paragraph sagt es nicht ausdrücklich. Bei einer vereinbarten Gewährleistung für einen
  Monat oder weniger gilt die vereinbarte Zahl (`monatlicheGewaehrleistung`).
* Die „gleiche“ Entschädigung des Abs 2 Satz 2 ist die vom Gericht festgesetzte Vergütung, nicht der Jahreshöchstbetrag.
* Die sieben Tage des § 21 Abs 3 zählen ab dem Tag nach der letzten Aufführung. Ob der letzte Tag auf einem Wochenende oder
  Feiertag auf den nächsten Werktag rückt, folgt `Fristende` mit Art 5 EuFrÜb bei offenem Karfreitag (Wertung).

## Rechtsprechung

Abfrage im RIS (29. 12. 2026): OGH-Wortsuche „Theaterarbeitsgesetz“, 15 Treffer, ein Rechtssatz (RS0008979, 1990). Zu den §§ 8, 18
und 21 führt das RIS in dieser Suche keinen Rechtssatz.

## Geltungsbeginn

Die §§ 8, 18 und 21 gelten seit 1. 1. 2011 für Arbeitsverhältnisse, deren vertraglicher Beginn nach dem 31. 12. 2010 liegt (§ 46
Abs 1), dazu nach § 46 Abs 3 für Arbeitsverhältnisse nach dem Schauspielergesetz mit früherem Beginn. `anwendbar` bildet das ab.
§ 41 Abs 4 nimmt Gastverträge von § 8 Abs 2 und 3 und § 18 aus (`TAG.Gastvertrag`); § 21 gilt auch für Gäste.

## Fristen im Frühjahr 2020

Die Frist des § 21 Abs 3 ist keine Frist vor einem Gericht oder einer Behörde; die COVID-19-Hemmungen sind hier nicht gerechnet.

## Nicht modelliert

* § 18 Abs 1 (angemessene Beschäftigung) und die Höhe der „angemessenen“ Vergütung: Wertungen; nur die Obergrenze ist gerechnet.
* § 21 Abs 1, 2 und 4: nur die Entscheidung, ob eine Haftung überhaupt in Betracht kommt (`haftungBesondererWert`); den
  Entlastungsbeweis des Abs 1 und die Ortsbestimmung entscheidet der Aufrufer.
* §§ 33 und 38 (Rechtsfolgen und Frist zur Geltendmachung nach der Auflösung).

## Stellen

@nicht-modelliert 20007012/p18/abs1: angemessene Beschäftigung, eine Wertung.
@nicht-modelliert 20007012/p21/abs1: Verwahrerhaftung mit Entlastungsbeweis und Ortsbestimmung, Wertungen.
@nicht-modelliert 20007012/p21/abs4: Ausdehnung der Haftung nach Abs 1 und 2 auf Beförderungen, ohne eigene Zahl.
@nicht-modelliert 20007012/p46/abs2: Inkrafttreten des § 27, in `TAG.Kuendigung`.
@nicht-modelliert 20007012/p46/abs4: Fortgelten von Bestimmungen des Schauspielergesetzes, hier nicht gerechnet.
@nicht-modelliert 20007012/p46/abs5: Außerkrafttreten des § 32 SchauspG.
@nicht-modelliert 20007012/p46/abs6: Verweisungen in anderen Gesetzen.
@nicht-modelliert 20007012/p46/abs7: Fortgelten von Kollektivverträgen zur Ruhezeit, deren Inhalt offen ist.
@nicht-modelliert 20007012/p46/abs1/satz2: Übergang zu § 9 (Arbeitsverhinderung), der nicht ausgearbeitet ist.
@nicht-modelliert 20007012/p46/abs1/satz3: Übergang zu § 15 Abs 1, 2 und 9 (Urlaub), der nicht ausgearbeitet ist.
@nicht-modelliert 20007012/p46/abs8/satz2: Übergang zu § 42 (Vermittlung), der nicht ausgearbeitet ist.
@nicht-modelliert 20007012/p46/abs8/satz3: Inkrafttreten der §§ 34 und 45 in neuer Fassung, deren Inhalt nicht ausgearbeitet ist.

## Befunde

* **Die zweite Entschädigung hat eine Schwelle von 60 Monaten Restdauer (`entschaedigung_unter_fuenf_jahren`):** Bei 59 Monaten
  Restdauer gibt es sie nicht, bei 60 gibt es sie in Höhe der Vergütung, gekürzt um die Vorteile im zweiten Jahr.
-/

-- Modultabelle: §§ 8, 18, 21 TAG (Spielgeld, Beschäftigung, Gegenstände) | `spielgeldCent`, `aufloesungZulaessig`, `abholfristEnde`

namespace AustrianLawLean.TAG.Beschaeftigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)

/-- § 46 Abs 1 und 3: gilt das Gesetz für das Arbeitsverhältnis? `schauspielerVertrag`: ein Arbeitsverhältnis nach § 1 Abs 1
    Schauspielergesetz (§ 46 Abs 3).
    * @key 20007012/p46/abs1/satz1
    * @key 20007012/p46/abs3/satz1 -/
def anwendbar (vertragsbeginn : Datum) (schauspielerVertrag : Bool) : Bool :=
  schauspielerVertrag || Datum.lt ⟨2010, 12, 31⟩ vertragsbeginn

/-- **§ 8 Abs 2 und 3:** als monatlich gewährleistet geltende Spielgelder. `vereinbart = none`: Spielgeld ohne Gewährleistung
    eines Mindestmaßes (15). `some (zahl, monate)`: Gewährleistung von `zahl` Spielgeldern für `monate` Monate (Abs 3 rechnet das
    Verhältnis). Bei Gastverträgen gilt Abs 2 und 3 nicht (§ 41 Abs 4): `gastvertrag` gibt `none`. `stichtag` ist der vertragliche Beginn; `none`, wenn das Gesetz nicht gilt, und bei null Monaten. Für Gastverträge mit Beginn vor 2011
    gilt § 52 SchauspG (§ 46 Abs 3), das Modell prüft das nicht.
    * @key 20007012/p8/abs2
    * @key 20007012/p8/abs3 -/
def monatlicheGewaehrleistung (stichtag : Datum) (schauspielerVertrag : Bool) (vereinbart : Option (Nat × Nat))
    (gastvertrag : Bool) : Option Rat :=
  if gastvertrag || !anwendbar stichtag schauspielerVertrag then none else
  match vereinbart with
  | none => some 15
  | some (zahl, monate) => if monate = 0 then none else some ((zahl : Rat) / (monate : Rat))

/-- **§ 8 Abs 1:** Spielgeld eines Monats in Cent bei einer ganzen Zahl gewährleisteter Spielgelder: für jede Mitwirkung, mindestens
    für die gewährleistete Zahl (Lesart).
    * @key 20007012/p8/abs1 -/
def spielgeldCent (mitwirkungen gewaehrleistet satzCent : Nat) : Nat :=
  max mitwirkungen gewaehrleistet * satzCent

/-- **§ 18 Abs 2 und 3:** ist die vorzeitige Auflösung wegen Nichtbeschäftigung zulässig? `aufforderungen`: das Mitglied hat
    wiederholt zur angemessenen Beschäftigung aufgefordert (Pflichtfeld). `ohneWichtigenGrund`: Wertung. `fristSchriftlich`,
    `fristAngemessen`, `fristFruchtlosAbgelaufen` (Wertung: ob in der Frist angemessen beschäftigt wurde): Abs 3. Bei Gastverträgen gilt § 18 nicht (§ 41 Abs 4): `gastvertrag` gibt `none`. Alle Bedingungen sind notwendig; ist eine sicher nicht erfüllt, `nein`. `stichtag` ist der vertragliche Beginn; `none`,
    wenn das Gesetz nicht gilt.
    * @key 20007012/p18/abs2/satz1
    * @key 20007012/p18/abs3 -/
def aufloesungZulaessig (stichtag : Datum) (schauspielerVertrag aufforderungWiederholt : Bool)
    (ohneWichtigenGrund : Wertung) (fristSchriftlich : Bool) (fristAngemessen fristFruchtlosAbgelaufen : Wertung) (gastvertrag : Bool) :
    Option Wertung :=
  if gastvertrag || !anwendbar stichtag schauspielerVertrag then none else some <|
  if !aufforderungWiederholt || !fristSchriftlich then .nein
  else Wertung.und ohneWichtigenGrund (Wertung.und fristAngemessen fristFruchtlosAbgelaufen)

/-- **§ 18 Abs 2 Satz 1:** die Vergütung darf die festen Bezüge eines Jahres nicht übersteigen; `festgesetzt` ist der Betrag des
    Gerichts (Eingabe), gekappt auf den Höchstbetrag.
    * @key 20007012/p18/abs2/satz1 -/
def verguetungCent (festgesetzt jahresbezuegeCent : Nat) : Nat :=
  min festgesetzt jahresbezuegeCent

/-- **§ 18 Abs 2 Satz 2:** zusätzliche Entschädigung in Höhe der Vergütung, gekürzt um das im zweiten Jahr Ersparte oder Erworbene;
    „in dem gleichen Betrag“ wird als die festgesetzte Vergütung gelesen (Lesart; die andere Lesart wäre der
    Höchstbetrag eines Jahresbezugs); nur bei einer Restdauer von mindestens fünf Jahren (60 Monate). `none`, wenn die Restdauer darunter liegt.
    Vorausgesetzt ist eine zulässige Auflösung nach Satz 1; die Funktion prüft sie nicht.
    * @key 20007012/p18/abs2/satz2 -/
def entschaedigungCent (restMonate verguetung anrechnungCent : Nat) : Option Nat :=
  if restMonate < 60 then none else some (verguetung - anrechnungCent)

/-- **§ 21 Abs 2:** Haftung für Gegenstände von besonderem Wert: nur bei Anordnung zur Verwendung in der Aufführung oder
    Übernahme durch die bestimmte Person in Kenntnis des Werts (`uebernommenInKenntnis`; ohne Bestimmung gilt der/die
    Garderobier/e, wenn das Mitglied ihn informiert hat). Die Haftung im Übrigen richtet sich nach Abs 1; der Text
    nennt nur eine notwendige Bedingung („nur, wenn“), daher nie `ja`.
    * @key 20007012/p21/abs2 -/
def haftungBesondererWert (anordnungZurVerwendung uebernommenInKenntnis : Bool) : Wertung :=
  if anordnungZurVerwendung || uebernommenInKenntnis then .offen else .nein

/-- **§ 21 Abs 3:** letzter Tag, an dem die Abholung die Haftung erhält (sieben Tage nach der letzten Aufführung).
    * @key 20007012/p21/abs3 -/
def abholfristEnde (stichtag : Datum) : Option Ende :=
  if Datum.lt stichtag ⟨2011, 1, 1⟩ then none
  else some (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusTage stichtag 7).toTag)

/-- **§ 21 Abs 3:** wurde rechtzeitig abgeholt? `stichtag` ist die letzte Aufführung; vor 2011 `none`.
    * @key 20007012/p21/abs3 -/
def rechtzeitigAbgeholt (stichtag abholung : Datum) : Option Wertung :=
  (abholfristEnde stichtag).map fun e => e.rechtzeitig abholung.toTag

/-! ## Sätze -/

/-- Unter fünf Jahren Restdauer gibt es die zweite Entschädigung nie, egal wie hoch die Vergütung ist. -/
theorem entschaedigung_unter_fuenf_jahren (r v a : Nat) (h : r < 60) : entschaedigungCent r v a = none := by
  simp [entschaedigungCent, h]

/-- Die Vergütung ist nie höher als die festen Bezüge eines Jahres. -/
theorem verguetung_hoechstens_jahr (f j : Nat) : verguetungCent f j ≤ j := Nat.min_le_right _ _

/-- Vergütung und Entschädigung zusammen sind höchstens zwei Jahresbezüge. -/
theorem zusammen_hoechstens_zwei_jahre (r f j a e : Nat) (h : entschaedigungCent r (verguetungCent f j) a = some e) :
    verguetungCent f j + e ≤ 2 * j := by
  have hv := verguetung_hoechstens_jahr f j
  unfold entschaedigungCent at h
  split at h
  · cases h
  · injection h with h; omega

/-- Ohne schriftliche Fristsetzung ist die Auflösung nie zulässig, auch wenn alle Wertungen „ja“ sind. -/
theorem ohne_schriftform_nein (t : Datum) (p a : Bool) (w v f : Wertung) (h : anwendbar t p = true) :
    aufloesungZulaessig t p a w false v f false = some .nein := by
  cases a <;> simp [aufloesungZulaessig, h]

/-- Mehr Mitwirkungen geben nie weniger Spielgeld. -/
theorem spielgeld_monoton (m n g s : Nat) (h : m ≤ n) : spielgeldCent m g s ≤ spielgeldCent n g s := by
  unfold spielgeldCent
  exact Nat.mul_le_mul_right _ (by omega)

/-! ## Beispiele an den Grenzen -/

example : anwendbar ⟨2010, 12, 31⟩ false = false := by decide
example : anwendbar ⟨2011, 1, 1⟩ false = true := by decide
example : anwendbar ⟨2005, 1, 1⟩ true = true := by decide

example : monatlicheGewaehrleistung ⟨2026, 9, 1⟩ false none false = some 15 := by decide +kernel
example : monatlicheGewaehrleistung ⟨2026, 9, 1⟩ false (some (150, 12)) false = some (25 / 2) := by decide +kernel
example : monatlicheGewaehrleistung ⟨2026, 9, 1⟩ false (some (15, 0)) false = none := by decide
example : spielgeldCent 10 15 5000 = 75000 := by decide
example : spielgeldCent 16 15 5000 = 80000 := by decide
example : spielgeldCent 0 15 5000 = 75000 := by decide
example : spielgeldCent 4 15 5000 ≤ spielgeldCent 20 15 5000 := spielgeld_monoton 4 20 15 5000 (by decide)

example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .ja true .ja .ja false = some .ja := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .ja false .ja .ja false = some .nein := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .offen true .ja .ja false = some .offen := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false false .ja true .ja .ja false = some .nein := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .nein true .ja .ja false = some .nein := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .ja true .ja .nein false = some .nein := by decide
example : aufloesungZulaessig ⟨2026, 9, 1⟩ false true .ja false .ja .ja false = some .nein :=
  ohne_schriftform_nein ⟨2026, 9, 1⟩ false true .ja .ja .ja (by decide)
example : aufloesungZulaessig ⟨2010, 9, 1⟩ false true .ja true .ja .ja false = none := by decide
example : monatlicheGewaehrleistung ⟨2026, 9, 1⟩ false none true = none := by decide +kernel
example : monatlicheGewaehrleistung ⟨2010, 9, 1⟩ false none false = none := by decide +kernel

example : verguetungCent 5000000 3600000 = 3600000 := by decide
example : verguetungCent 1000000 3600000 = 1000000 := by decide
example : entschaedigungCent 59 1000000 0 = none := by decide
example : entschaedigungCent 60 1000000 400000 = some 600000 := by decide
example : entschaedigungCent 60 1000000 1200000 = some 0 := by decide
example : entschaedigungCent 59 1000000 0 = none := entschaedigung_unter_fuenf_jahren 59 1000000 0 (by decide)
example : verguetungCent 5000000 3600000 + 3600000 ≤ 2 * 3600000 :=
  zusammen_hoechstens_zwei_jahre 60 5000000 3600000 0 3600000 (by decide)
example : verguetungCent 7 3 ≤ 3 := verguetung_hoechstens_jahr 7 3

example : haftungBesondererWert false false = .nein := by decide
example : haftungBesondererWert true false = .offen := by decide
example : haftungBesondererWert false true = .offen := by decide

/-- Letzte Aufführung Montag, 2. März 2026: Abholung bis Montag, 9. März. -/
example : rechtzeitigAbgeholt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja := by decide +kernel
example : rechtzeitigAbgeholt ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel
/-- Letzte Aufführung Samstag, 7. März 2026: der siebte Tag ist Samstag, die Frist rückt auf Montag, den 16. März. -/
example : rechtzeitigAbgeholt ⟨2026, 3, 7⟩ ⟨2026, 3, 16⟩ = some .ja := by decide +kernel
example : rechtzeitigAbgeholt ⟨2026, 3, 7⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
example : rechtzeitigAbgeholt ⟨2010, 12, 31⟩ ⟨2011, 1, 3⟩ = none := by decide +kernel

end AustrianLawLean.TAG.Beschaeftigung
