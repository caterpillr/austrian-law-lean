import AustrianLawLean.KDDG.Strafen
import AustrianLawLean.GOGNR.FristenAllaussagen

/-!
# Allaussagen zu Strafrahmen, Zwangsgeld und RTR-Anteil (Ergänzung zu `KDDG/Strafen.lean`)

Fassung: wie `KDDG/Strafen.lean` (RIS, geltende Fassung am 9. Dezember 2026, Koordinator-für-digitale-Dienste-Gesetz, BGBl. I Nr. 182/2023, Gesetzesnummer
20012478; § 6 `NOR40258863`, § 10 `NOR40258867`; die Wortlaute stehen im Kopf von `KDDG/Strafen.lean` und wurden am 13. Dezember 2026 gegen das RIS
nachgelesen, § 6 unverändert). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. `KDDG/Strafen.lean` prüft einzelne Beträge und
Daten (`decide`); hier stehen Aussagen **für alle Beträge, Tageszahlen und gültigen Daten ab dem Jahr 2000**.

Wortlaut, auf den sich die Sätze beziehen: § 6 Abs 1 („in Höhe von bis zu 1 % des jährlichen Einkommens oder weltweiten Jahresumsatzes“, „bis zu 6 %
des weltweiten Jahresumsatzes“), § 6 Abs 2 Satz 2 („eine Geldstrafe als Zwangsgeld von bis zu 5 % des durchschnittlichen weltweiten Tagesumsatzes […]
für jeden Tag der Nichtbefolgung von einem in diesem Bescheid genannten Datum an“), § 6 Abs 6 („Insgesamt ist der RTR-GmbH jährlich die Hälfte der
Summe der verhängten Geldstrafen […] zu überweisen“), § 10 Abs 1 (Inkrafttreten am 17. Februar 2024, „Gleichzeitig tritt“ das KoPl-G „außer Kraft“).

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Rahmen:** die Rundung des Höchstbetrags ist scharf, `hoechststrafe` ist die größte ganze Centzahl, die den Prozentsatz nicht überschreitet
  (`hoechststrafe_scharf`), wächst mit der Bemessungsgrundlage (`hoechststrafe_monoton`) und der 6-%-Rahmen ist das Sechsfache des 1-%-Rahmens bis auf höchstens
  5 Cent (`sechs_prozent_gegen_ein_prozent`, beide Enden erreicht). Bei einer Grundlage in ganzen Euro ist die Rundung ohne Wirkung (`hoechststrafe_ganze_euro`).
* **Zwangsgeld:** über ein ganzes Geschäftsjahr sind es genau 5 % des Jahresumsatzes (`zwangsgeld_ganzes_jahr`, Folge der Rechnung mit Jahresumsatz geteilt
  durch Tage des Geschäftsjahrs); ein Geschäftsjahr mit 366 statt 365 Tagen ergibt nie mehr (`zwangsgeld_tage_geschaeftsjahr_monoton`); Tageszahl
  und Umsatz wirken monoton (`zwangsgeld_monoton_umsatz`). Die **einzige Abrundung am Ende** (Lesart des Moduls `Strafen`) weicht von einer tageweisen Abrundung
  um weniger als einen Cent je Tag ab, und zwar nur nach oben (`zwangsgeld_gegen_tageweise`); ein Zeitraum in zwei Teilen wird um höchstens einen Cent
  anders gerechnet als in einem Stück (`zwangsgeld_teilen`).
* **Tage der Nichtbefolgung:** der im Bescheid genannte Tag zählt mit (`tage_erster_tag`, Lesart des Moduls `Strafen`), ein Tag mehr gibt einen Tag mehr
  (`tage_folgetag`), je späterem Tag nie weniger (`tage_monoton`), davor null (`tage_vor_beginn`). Über die Kette `tage_monoton` und `zwangsgeld_monoton`
  gilt: je später der Tag der Beurteilung, desto nie weniger Zwangsgeld (`zwangsgeld_monoton_im_datum`).
* **RTR-GmbH:** die Hälfte ist abgerundet, der Bund behält mindestens die Hälfte und höchstens einen Cent mehr (`rtr_anteil_scharf`, `bund_rest_mindestens_haelfte`); die
  Rundung der Summe weicht von einer Rundung je Strafe bei zwei Strafen um höchstens einen Cent nach oben ab (`rtr_summe_gegen_einzeln`), bei den Strafen einer beliebig langen Liste um höchstens die abgerundete Hälfte ihrer Zahl, und das ist scharf (`rtr_liste_gegen_einzeln`, `rtr_liste_scharf`).
* **KoPl-G (Lesart: „gleichzeitig“ heißt, dass das KoPl-G am Tag des Inkrafttretens nicht mehr gilt):** es gibt genau einen letzten Tag, an dem es noch gilt: den 16. Februar 2024 (`kopl_g_letzter_tag`).

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `KDDG/Strafen.lean` (KDD-G: VwGH, VfGH, BVwG je 0 Treffer). Die Sätze dieses Moduls sind Aussagen über das
Modell (Rechnung in Cent mit Tageszahlen), keine Rechtsprechungssätze.

## Befunde

* **Die Rundung des Modells ändert den Rahmen nie um einen vollen Cent** (`hoechststrafe_scharf`): Der abgerundete Höchstbetrag liegt um weniger als einen
  Cent unter dem Prozentsatz der Grundlage. Das Gesetz sagt zur Rundung nichts; die Abrundung ist eine Lesart des Moduls `Strafen`.
* **Der 6-%-Rahmen ist nicht exakt das Sechsfache des 1-%-Rahmens**, wenn die Grundlage nicht durch 100 teilbar ist: Bei einer Grundlage von 199 Cent sind es
  1 Cent und 11 Cent (`sechs_prozent_gegen_ein_prozent`). Bei Grundlagen in ganzen Euro stimmt es genau (`hoechststrafe_ganze_euro`). Annahme: gleiche Grundlage
  für beide Rahmen; § 6 Abs 1 Z 1 nennt „jährlichen Einkommens oder weltweiten Jahresumsatzes“, Z 2 nur den Jahresumsatz, die Grundlagen können verschieden sein.
* **Das Zwangsgeld für ein ganzes Geschäftsjahr ist 5 % des Jahresumsatzes, gleich ob das Jahr 365 oder 366 Tage hat** (`zwangsgeld_ganzes_jahr`). Das folgt aus der Lesart,
  den durchschnittlichen Tagesumsatz als Jahresumsatz geteilt durch die Tage des Geschäftsjahrs zu nehmen (Modul `Strafen`); das Gesetz sagt es nicht ausdrücklich. Für
  einen Zeitraum, der kürzer ist als das Geschäftsjahr, ergibt ein 366-Tage-Jahr nie einen größeren Höchstbetrag als ein 365-Tage-Jahr
  (`zwangsgeld_tage_geschaeftsjahr_monoton`; im Beispiel mit 30 Tagen und 10 Milliarden Euro einen kleineren).
* **Rundung beim Zwangsgeld:** Wer jeden Tag auf ganze Cent abrundet, kommt auf weniger als einen Cent je Tag weniger (bei `d` Tagen weniger als `d` Cent) als das Modell mit einer Abrundung am Ende
  (`zwangsgeld_gegen_tageweise`; Beispiel: Jahresumsatz 100 000 Euro, 365 Tage, 365 Tage Nichtbefolgung: 5 000 Euro gegenüber 4 996,85 Euro tageweise,
  also 315 Cent Abweichung, kleiner als die 365 Tage). Welche Rechnung gemeint ist, sagt das Gesetz nicht; beide sind Lesarten.
* **Abs 6 sagt nicht, wo gerundet wird**: „jährlich“ und „Summe der verhängten Geldstrafen“ lassen offen, ob je Strafe oder je Jahressumme
  gerundet wird. Der Unterschied beträgt bei zwei Strafen höchstens einen Cent (`rtr_summe_gegen_einzeln`); bei `n` Strafen höchstens `n / 2` Cent (ganzzahlig abgerundet), und das ist scharf (`rtr_liste_gegen_einzeln`, `rtr_liste_scharf`); die Richtung gilt für die Abrundung der Hälfte (Lesart des Moduls `Strafen`), bei Aufrundung kehrte sie sich um.

## Nicht modelliert

* Alles, was in `KDDG/Strafen.lean` unter »Nicht modelliert« steht (Tatbestände des § 5, Bemessung nach § 6 Abs 4, Schätzung nach Abs 3, Haftung nach Abs 5).
* Die Alternative „durchschnittlichen weltweiten Tageseinnahmen“ in § 6 Abs 2 (das Modell rechnet nur mit dem Umsatz) und die Unionsobergrenzen (Art 52, 74 der
  Verordnung (EU) 2022/2065).
* Die Frage, ob die Zwangsgeld-Tageszahl in einem 366-Tage-Jahr mit 366 gerechnet wird: Das Modell nimmt die Tage des vorangegangenen Geschäftsjahrs als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KDDG.StrafenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.GOGNR.FristenAllaussagen (Brauchbar le_iff_toTag lt_iff_toTag folgetag_gueltig)
open AustrianLawLean.NISG.Einstufung (euro)
open AustrianLawLean.KDDG.Strafen

/-! ## Rahmen der Geldstrafe (§ 6 Abs 1) -/

/-- Die Rundung des Höchstbetrags ist scharf (Hilfssatz zu § 6 Abs 1): `hoechststrafe` ist die größte Centzahl, die den Prozentsatz der Grundlage nicht überschreitet.
    Für die Gegenstände der Z 1 ist `100 * h ≤ u < 100 * h + 100` (1 %), für Z 2 gilt `100 * h ≤ 6 * u < 100 * h + 100` (6 %). -/
theorem hoechststrafe_scharf (g : Gegenstand) (u : Nat) :
    100 * hoechststrafe g u ≤ (match g with | .sonstigerVerstoss => 6 * u | _ => u) ∧
    (match g with | .sonstigerVerstoss => 6 * u | _ => u) < 100 * hoechststrafe g u + 100 := by
  cases g <;> simp only [hoechststrafe] <;> omega

/-- Der Höchstbetrag wächst mit der Bemessungsgrundlage (Hilfssatz zu § 6 Abs 1: „bis zu 1 %“, „bis zu 6 %“). -/
theorem hoechststrafe_monoton (g : Gegenstand) (u u' : Nat) (h : u ≤ u') :
    hoechststrafe g u ≤ hoechststrafe g u' := by
  cases g <;> simp only [hoechststrafe] <;> omega

/-- Der 6-%-Rahmen (Z 2) ist das Sechsfache des 1-%-Rahmens (Z 1) bei gleicher Grundlage, bis auf die Rundung: nie weniger, höchstens fünf Cent mehr. -/
theorem sechs_prozent_gegen_ein_prozent (u : Nat) :
    6 * hoechststrafe .unrichtigeInformation u ≤ hoechststrafe .sonstigerVerstoss u ∧
    hoechststrafe .sonstigerVerstoss u ≤ 6 * hoechststrafe .unrichtigeInformation u + 5 := by
  simp only [hoechststrafe]; omega

/-- Beide Enden von `sechs_prozent_gegen_ein_prozent` werden erreicht: bei 100 Cent genau das Sechsfache (1 und 6 Cent), bei 199 Cent fünf Cent mehr (1 und 11 Cent). -/
example :
    (6 * hoechststrafe .unrichtigeInformation 100 = hoechststrafe .sonstigerVerstoss 100) ∧
    (hoechststrafe .unrichtigeInformation 199 = 1 ∧ hoechststrafe .sonstigerVerstoss 199 = 11) := by
  decide

/-- Bei einer Grundlage in ganzen Euro ist die Rundung ohne Wirkung: 1 % sind `n` Cent, 6 % sind `6 * n` Cent, für jedes `n`. -/
theorem hoechststrafe_ganze_euro (n : Nat) :
    hoechststrafe .unrichtigeInformation (euro n) = n ∧ hoechststrafe .sonstigerVerstoss (euro n) = 6 * n := by
  simp only [hoechststrafe, euro]; omega

/-- Beispiel zu `hoechststrafe_ganze_euro`: Grundlage 2 000 000 000 Euro (wie `rahmen_information_ein_prozent`). -/
example : hoechststrafe .unrichtigeInformation (euro 2000000000) = 2000000000 ∧
    hoechststrafe .sonstigerVerstoss (euro 2000000000) = 12000000000 := by decide

/-! ## Zwangsgeld (§ 6 Abs 2) -/

/-- Für den Umsatz gilt dasselbe wie für die Tage: Je höher der Jahresumsatz, desto nie weniger Zwangsgeld. -/
theorem zwangsgeld_monoton_umsatz (u u' t d : Nat) (h : u ≤ u') :
    zwangsgeldHoechstens u t d ≤ zwangsgeldHoechstens u' t d := by
  unfold zwangsgeldHoechstens
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))

/-- Über ein ganzes Geschäftsjahr (so viele Tage der Nichtbefolgung wie Tage des Geschäftsjahrs, `0 < t`) sind es genau 5 % des Jahresumsatzes (abgerundet),
    für jeden Umsatz und jede Länge des Geschäftsjahrs. -/
theorem zwangsgeld_ganzes_jahr (u t : Nat) (ht : 0 < t) :
    zwangsgeldHoechstens u t t = u * 5 / 100 := by
  unfold zwangsgeldHoechstens
  rw [show u * 5 * t = (u * 5) * t from rfl, Nat.mul_comm t 100, Nat.mul_div_mul_right _ _ ht]

/-- Beispiel zu `zwangsgeld_ganzes_jahr`: Umsatz 10 Milliarden Euro, 365 und 366 Tage: in beiden Jahren 500 Millionen Euro. -/
example : zwangsgeldHoechstens (euro 10000000000) 365 365 = euro 500000000 ∧
    zwangsgeldHoechstens (euro 10000000000) 366 366 = euro 500000000 := by decide

/-- Ein Geschäftsjahr mit mehr Tagen ergibt bei gleicher Zahl von Tagen der Nichtbefolgung nie mehr Zwangsgeld (der Tagesumsatz ist kleiner; `0 < t`). -/
theorem zwangsgeld_tage_geschaeftsjahr_monoton (u t t' d : Nat) (ht : 0 < t) (h : t ≤ t') :
    zwangsgeldHoechstens u t' d ≤ zwangsgeldHoechstens u t d := by
  unfold zwangsgeldHoechstens
  exact Nat.div_le_div_left (Nat.mul_le_mul_right _ h) (Nat.mul_pos ht (by omega))

/-- Beispiel zu `zwangsgeld_tage_geschaeftsjahr_monoton`: 30 Tage Nichtbefolgung bei 10 Milliarden Euro Jahresumsatz: im Jahr mit 366 Tagen 40 983 606,55 Euro,
    im Jahr mit 365 Tagen 41 095 890,41 Euro (Cent abgerundet), also weniger bei mehr Tagen. -/
example : zwangsgeldHoechstens (euro 10000000000) 366 30 = 4098360655 ∧
    zwangsgeldHoechstens (euro 10000000000) 365 30 = 4109589041 ∧
    zwangsgeldHoechstens (euro 10000000000) 366 30 < zwangsgeldHoechstens (euro 10000000000) 365 30 := by decide

/-- Hilfssatz: Division nach Multiplikation gegen Multiplikation nach Division (`0 < b`): `d * (a / b) ≤ a * d / b < d * (a / b) + d` für `0 < d`. -/
theorem mul_div_gegen (a b d : Nat) (hb : 0 < b) (hd : 0 < d) :
    d * (a / b) ≤ a * d / b ∧ a * d / b < d * (a / b) + d := by
  have h1 := Nat.div_add_mod a b
  have h2 := Nat.mod_lt a hb
  generalize a / b = q at *
  generalize a % b = r at *
  have h3 : a * d = r * d + b * (q * d) := by
    rw [← h1, Nat.add_mul, Nat.mul_assoc]; omega
  have h4 : r * d / b < d := (Nat.div_lt_iff_lt_mul hb).2 (by rw [Nat.mul_comm d b]; exact Nat.mul_lt_mul_of_pos_right h2 hd)
  have h5 : a * d / b = q * d + r * d / b := by
    rw [h3, Nat.add_mul_div_left _ _ hb]
    omega
  rw [h5, Nat.mul_comm d q]
  exact ⟨Nat.le_add_right _ _, Nat.add_lt_add_left h4 _⟩

/-- **Einmalige gegen tageweise Abrundung** (Lesart des Moduls `Strafen`: eine Abrundung am Ende). Wer den Betrag eines Tages auf ganze Cent abrundet und mit der Zahl
    der Tage malnimmt, kommt nie auf mehr, aber auf weniger als einen Cent je Tag weniger (`0 < d`, sonst sind beide null). -/
theorem zwangsgeld_gegen_tageweise (u t d : Nat) (hd : 0 < d) :
    d * zwangsgeldHoechstens u t 1 ≤ zwangsgeldHoechstens u t d ∧
    zwangsgeldHoechstens u t d < d * zwangsgeldHoechstens u t 1 + d := by
  unfold zwangsgeldHoechstens
  by_cases ht : t = 0
  · subst ht; simp; omega
  · have hb : 0 < t * 100 := Nat.mul_pos (Nat.pos_of_ne_zero ht) (by omega)
    have := mul_div_gegen (u * 5) (t * 100) d hb hd
    rw [Nat.mul_one, Nat.mul_comm d]
    simpa [Nat.mul_comm] using this

/-- Beispiel zu `zwangsgeld_gegen_tageweise`: Jahresumsatz 100 000 Euro, Geschäftsjahr mit 365 Tagen, 365 Tage Nichtbefolgung: eine Abrundung am Ende ergibt 5 000 Euro
    (500 000 Cent), tageweise abgerundet 1 369 Cent je Tag, zusammen 499 685 Cent; die Abweichung (315 Cent) ist kleiner als die 365 Tage. -/
example : zwangsgeldHoechstens (euro 100000) 365 1 = 1369 ∧ zwangsgeldHoechstens (euro 100000) 365 365 = 500000 ∧
    365 * 1369 = 499685 := by decide

/-- Hilfssatz: Eine Summe, durch `b` geteilt, ist die Summe der Quotienten, höchstens um 1 größer (`0 < b`). -/
theorem div_summe_gegen (x y b : Nat) (hb : 0 < b) :
    x / b + y / b ≤ (x + y) / b ∧ (x + y) / b ≤ x / b + y / b + 1 := by
  have hx := Nat.div_add_mod x b
  have hy := Nat.div_add_mod y b
  have hx2 := Nat.mod_lt x hb
  have hy2 := Nat.mod_lt y hb
  refine ⟨?_, ?_⟩
  · rw [Nat.le_div_iff_mul_le hb, Nat.add_mul, Nat.mul_comm (x / b) b, Nat.mul_comm (y / b) b]
    omega
  · have : (x + y) / b < x / b + y / b + 2 := by
      rw [Nat.div_lt_iff_lt_mul hb, Nat.add_mul, Nat.add_mul, Nat.mul_comm (x / b) b, Nat.mul_comm (y / b) b]
      omega
    omega

/-- **Ein Zeitraum in zwei Teilen** (Lesart: eine Abrundung am Ende): Das Zwangsgeld für `d + d'` Tage ist nie kleiner als die Summe der Beträge für `d` und für `d'` Tage und
    höchstens um einen Cent größer (`0 < t`). Wer die Tage in zwei Bescheide oder Zeiträume teilt, kommt also um höchstens einen Cent anders. -/
theorem zwangsgeld_teilen (u t d d' : Nat) (ht : 0 < t) :
    zwangsgeldHoechstens u t d + zwangsgeldHoechstens u t d' ≤ zwangsgeldHoechstens u t (d + d') ∧
    zwangsgeldHoechstens u t (d + d') ≤ zwangsgeldHoechstens u t d + zwangsgeldHoechstens u t d' + 1 := by
  unfold zwangsgeldHoechstens
  have := div_summe_gegen (u * 5 * d) (u * 5 * d') (t * 100) (Nat.mul_pos ht (by omega))
  rw [← Nat.mul_add] at this
  exact this

/-- Beispiel zu `zwangsgeld_teilen`: Umsatz 100 000 Euro, 365 Tage Geschäftsjahr, 1 und 1 Tag: je 1 369 Cent, zusammen 2 738, für zwei Tage in einem Stück 2 739 Cent (der
    Höchstwert der Abweichung von einem Cent ist erreicht). -/
example : zwangsgeldHoechstens (euro 100000) 365 1 + zwangsgeldHoechstens (euro 100000) 365 1 = 2738 ∧
    zwangsgeldHoechstens (euro 100000) 365 2 = 2739 := by decide

/-! ## Tage der Nichtbefolgung (§ 6 Abs 2 Satz 2) -/

/-- Für einen Tag der Beurteilung ab dem im Bescheid genannten Tag zählt der genannte Tag mit: Am Tag selbst ist es ein Tag (Lesart des Moduls `Strafen`). -/
theorem tage_erster_tag (ab : Datum) (h : Brauchbar ab) : tageDerNichtbefolgung ab ab = 1 := by
  have := (le_iff_toTag ab ab h h).2 (Nat.le_refl _)
  simp [tageDerNichtbefolgung, this]

/-- Vor dem im Bescheid genannten Tag laufen keine Tage der Nichtbefolgung. -/
theorem tage_vor_beginn (ab bis : Datum) (h : Datum.lt bis ab = true) :
    tageDerNichtbefolgung ab bis = 0 := by
  have h1 : Datum.le ab bis = false := Datum.le_eq_false_of_lt ab bis h
  simp [tageDerNichtbefolgung, h1]

/-- Ab dem genannten Tag sind es genau so viele Tage, wie die Tageszahlen von Anfang bis Ende zählen, den ersten eingerechnet. -/
theorem tage_eq (ab bis : Datum) (h : Datum.le ab bis = true) :
    tageDerNichtbefolgung ab bis = Datum.toTag bis - Datum.toTag ab + 1 := by
  simp [tageDerNichtbefolgung, h]

/-- Der nächste Tag bringt einen Tag mehr (für jeden Tag der Beurteilung ab dem genannten Tag). -/
theorem tage_folgetag (ab bis : Datum) (ha : Brauchbar ab) (hb : Brauchbar bis) (h : Datum.le ab bis = true) :
    tageDerNichtbefolgung ab (Datum.folgetag bis) = tageDerNichtbefolgung ab bis + 1 := by
  have hf : Brauchbar (Datum.folgetag bis) :=
    ⟨folgetag_gueltig bis hb.1, Nat.le_trans hb.2 (AustrianLawLean.GOGNR.FristenAllaussagen.folgetag_jahr bis)⟩
  have h1 := (le_iff_toTag ab bis ha hb).1 h
  have h2 := Datum.toTag_folgetag bis hb.1 hb.2
  have h3 : Datum.le ab (Datum.folgetag bis) = true := (le_iff_toTag ab _ ha hf).2 (by omega)
  rw [tage_eq ab _ h3, tage_eq ab bis h]
  omega

/-- Je späterer Tag der Beurteilung, desto nie weniger Tage der Nichtbefolgung (für gültige Daten ab 2000). -/
theorem tage_monoton (ab bis bis' : Datum) (ha : Brauchbar ab) (hb : Brauchbar bis) (hb' : Brauchbar bis')
    (h : Datum.le bis bis' = true) :
    tageDerNichtbefolgung ab bis ≤ tageDerNichtbefolgung ab bis' := by
  have h1 := (le_iff_toTag bis bis' hb hb').1 h
  unfold tageDerNichtbefolgung
  by_cases a : Datum.le ab bis = true
  · have a' : Datum.le ab bis' = true := (le_iff_toTag ab bis' ha hb').2 (Nat.le_trans ((le_iff_toTag ab bis ha hb).1 a) h1)
    simp [a, a']
    omega
  · simp [a]

/-- Je späterer Tag der Beurteilung, desto nie weniger Zwangsgeld: `tage_monoton` zusammen mit `Strafen.zwangsgeld_monoton`. -/
theorem zwangsgeld_monoton_im_datum (u t : Nat) (ab bis bis' : Datum) (ha : Brauchbar ab) (hb : Brauchbar bis)
    (hb' : Brauchbar bis') (h : Datum.le bis bis' = true) :
    zwangsgeldHoechstens u t (tageDerNichtbefolgung ab bis) ≤ zwangsgeldHoechstens u t (tageDerNichtbefolgung ab bis') :=
  zwangsgeld_monoton u t _ _ (tage_monoton ab bis bis' ha hb hb' h)

/-- Beispiel zu `tage_folgetag` und `zwangsgeld_monoton_im_datum`: Bescheid mit dem 28. Februar 2028 (Schaltjahr): am 28. Februar ein Tag, am 29. Februar zwei, am 1. März drei Tage;
    mit 10 Milliarden Euro Umsatz und 366 Tagen Geschäftsjahr wächst das Zwangsgeld mit jedem Tag. -/
example :
    tageDerNichtbefolgung ⟨2028, 2, 28⟩ ⟨2028, 2, 28⟩ = 1 ∧ tageDerNichtbefolgung ⟨2028, 2, 28⟩ ⟨2028, 2, 29⟩ = 2 ∧
    tageDerNichtbefolgung ⟨2028, 2, 28⟩ ⟨2028, 3, 1⟩ = 3 ∧
    zwangsgeldHoechstens (euro 10000000000) 366 2 < zwangsgeldHoechstens (euro 10000000000) 366 3 := by
  decide +kernel

/-! ## Verteilung der Geldstrafen (§ 6 Abs 6) -/

/-- Der Anteil der RTR-GmbH ist die abgerundete Hälfte der Summe (für jede Summe; Lesart der Rundung). -/
theorem rtr_anteil_scharf (s : Nat) :
    2 * rtrAnteil s ≤ s ∧ s < 2 * rtrAnteil s + 2 := by
  simp only [rtrAnteil]; omega

/-- Lesart (Folgerung aus Abs 6, nicht Wortlaut): Der Bund behält (Summe abzüglich RTR-Anteil) mindestens ebenso viel wie die RTR-GmbH, höchstens einen Cent mehr. -/
theorem bund_rest_mindestens_haelfte (s : Nat) :
    rtrAnteil s ≤ s - rtrAnteil s ∧ s - rtrAnteil s ≤ rtrAnteil s + 1 := by
  simp only [rtrAnteil]; omega

/-- Rundung der Jahressumme gegen Rundung je Strafe (Lesart: das Gesetz sagt nicht, wo gerundet wird): Die Hälfte der Summe ist nie kleiner als die Summe der Hälften je Strafe
    und höchstens einen Cent größer. -/
theorem rtr_summe_gegen_einzeln (s s' : Nat) :
    rtrAnteil s + rtrAnteil s' ≤ rtrAnteil (s + s') ∧ rtrAnteil (s + s') ≤ rtrAnteil s + rtrAnteil s' + 1 := by
  simp only [rtrAnteil]; omega

/-- Beispiel zu `rtr_summe_gegen_einzeln`: Zwei Strafen zu je 1 Cent: je Strafe gerundet 0 Cent, als Summe 1 Cent. -/
example : rtrAnteil 1 + rtrAnteil 1 = 0 ∧ rtrAnteil (1 + 1) = 1 := by decide

/-- Hilfssatz zu `rtr_liste_gegen_einzeln`: Die Summe einer Liste von Strafen ist doppelt die Summe der Hälften je Strafe plus die Zahl der Strafen mit ungerader Centzahl
    (jede Strafe `s` ist `2 * (s / 2) + s % 2`). -/
theorem summe_eq_doppelte_haelften (l : List Nat) :
    l.sum = 2 * (l.map rtrAnteil).sum + (l.map (· % 2)).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, rtrAnteil]
    omega

/-- **Rundung der Jahressumme gegen Rundung je Strafe, für beliebig viele Strafen** (Lesart: das Gesetz sagt nicht, wo gerundet wird, und die Hälfte wird abgerundet, `s / 2`; bei Aufrundung kehrte sich die Richtung um; Verallgemeinerung von `rtr_summe_gegen_einzeln`):
    Der Anteil an der Summe aller Strafen einer Liste ist nie kleiner als die Summe der Anteile je Strafe, und höchstens um die Hälfte der Zahl der Strafen (abgerundet) größer. -/
theorem rtr_liste_gegen_einzeln (l : List Nat) :
    (l.map rtrAnteil).sum ≤ rtrAnteil l.sum ∧ rtrAnteil l.sum ≤ (l.map rtrAnteil).sum + l.length / 2 := by
  have h := summe_eq_doppelte_haelften l
  have hr : (l.map (· % 2)).sum ≤ l.length := by
    clear h
    induction l with
    | nil => simp
    | cons a t ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      have := Nat.mod_lt a (show 0 < 2 by omega)
      omega
  simp only [rtrAnteil] at *
  omega

/-- Die Schranke von `rtr_liste_gegen_einzeln` ist scharf: `n` Strafen zu je 1 Cent geben je Strafe gerundet 0 Cent, als Summe `n / 2` Cent, für jedes `n`. -/
theorem rtr_liste_scharf (n : Nat) :
    (((List.replicate n 1).map rtrAnteil).sum = 0) ∧ rtrAnteil (List.replicate n 1).sum = n / 2 := by
  have h : ∀ m, ((List.replicate m 1).map rtrAnteil).sum = 0 := by
    intro m; induction m with
    | zero => simp
    | succ k ih => simp only [List.replicate_succ, List.map_cons, List.sum_cons, rtrAnteil] at *; omega
  refine ⟨h n, ?_⟩
  simp [rtrAnteil]

/-- Beispiel zu `rtr_liste_gegen_einzeln` und `rtr_liste_scharf`: fünf Strafen zu je 1 Cent (ein Jahr): je Strafe 0 Cent, als Summe 2 Cent (`5 / 2`, die Schranke ist erreicht);
    bei Strafen von 3, 5 und 4 Cent: 1 + 2 + 2 = 5 gegen 6 (`12 / 2`), Abweichung 1 ≤ `3 / 2`. -/
example : ((List.replicate 5 1).map rtrAnteil).sum = 0 ∧ rtrAnteil (List.replicate 5 1).sum = 2 ∧
    ([3, 5, 4].map rtrAnteil).sum = 5 ∧ rtrAnteil [3, 5, 4].sum = 6 := by decide

/-! ## Außerkrafttreten des KoPl-G (§ 10 Abs 1) -/

/-- Es gibt genau einen letzten Tag des KoPl-G: Für jedes gültige Datum ab 2000 gilt das KoPl-G am Tag, aber nicht mehr am Folgetag, genau dann, wenn der Tag der
    16. Februar 2024 ist (§ 10 Abs 1: „Gleichzeitig tritt“ das KoPl-G „außer Kraft“ mit dem Inkrafttreten des KDD-G am 17. Februar 2024; Lesart: gleichzeitig heißt, dass das KoPl-G am
    Tag des Inkrafttretens nicht mehr gilt). -/
theorem kopl_g_letzter_tag (d : Datum) (hd : Brauchbar d) :
    (koplGGilt d = true ∧ koplGGilt (Datum.folgetag d) = false) ↔ d = ⟨2024, 2, 16⟩ := by
  have hf : Brauchbar (Datum.folgetag d) :=
    ⟨folgetag_gueltig d hd.1, Nat.le_trans hd.2 (AustrianLawLean.GOGNR.FristenAllaussagen.folgetag_jahr d)⟩
  have hk : Brauchbar koplGAusserKraft := by unfold koplGAusserKraft Brauchbar; decide
  have h16 : Brauchbar (⟨2024, 2, 16⟩ : Datum) := by unfold Brauchbar; decide
  have hs : Datum.toTag koplGAusserKraft = Datum.toTag (⟨2024, 2, 16⟩ : Datum) + 1 := by
    unfold koplGAusserKraft; decide +kernel
  have hnext := Datum.toTag_folgetag d hd.1 hd.2
  simp only [koplGGilt]
  constructor
  · rintro ⟨h1, h2⟩
    have a := (lt_iff_toTag d _ hd hk).1 h1
    have b : ¬ (Datum.lt (Datum.folgetag d) koplGAusserKraft = true) := by simp [h2]
    have b' : ¬ (Datum.toTag (Datum.folgetag d) < Datum.toTag koplGAusserKraft) := fun h => b ((lt_iff_toTag _ _ hf hk).2 h)
    exact Datum.toTag_inj d _ hd.1 h16.1 hd.2 h16.2 (by omega)
  · intro h
    subst h
    decide +kernel

end AustrianLawLean.KDDG.StrafenAllaussagen
