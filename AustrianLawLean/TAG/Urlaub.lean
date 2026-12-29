import AustrianLawLean.Grundlagen.Datum

/-!
# Theaterarbeitsgesetz: Urlaubsanspruch (§ 15 Abs 1, § 46 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 15 `NOR40123166` (seit 1. 1. 2011), § 46 `NOR40263210` (seit 19. 7. 2024; Abs 1 unverändert seit 1. 1. 2011).

Zitate (Wortlaut der Fassung):
* **§ 15 Abs 1:** „Dem Mitglied gebührt für jedes Arbeitsjahr ein ununterbrochener bezahlter Urlaub im Ausmaß von mindestens vier Wochen (24 Werktage). Der Urlaubsanspruch erhöht sich für jedes weitere begonnene Arbeitsjahr um zwei Werktage bis zum Höchstausmaß von sechs Wochen (36 Werktage).“
* **§ 46 Abs 1 (Auszug):** „§ 15 Abs. 1, 2 und 9 gilt ab dem Urlaubsjahr, das nach dem 31. Dezember 2010 beginnt.“

Die Zahl der Werktage ist die Eingabe in der Zählung der Arbeitsjahre: `n = 1` ist das erste Arbeitsjahr, `n = 2` das
zweite begonnene usw. Werktage zählt das Modell als Tage ohne Sonntag und gesetzliche Feiertage (Lesart; das Gesetz definiert sie nicht).
§ 15 Abs 1 setzt 24 Werktage gleich vier Wochen.

Nicht gerechnet: die anteilige Entstehung in den ersten sechs Monaten (§ 15 Abs 2, „im Verhältnis zu der im Arbeitsjahr
zurückgelegten Arbeitszeit“): Das Modell sagt nichts darüber, wie viel vom Jahresanspruch schon entstanden ist.

## Rechtsprechung

Abfrage im RIS (29. 12. 2026, Nachtabruf und Leser): OGH-Wortsuche „Theaterarbeitsgesetz“ 15 Treffer (ein Rechtssatz, RS0008979, 1990, und 14 Entscheidungen von 2008 bis 2025), VwGH und VfGH 0, BVwG 8 und LVwG 40 (nur gezählt).

Normsuche OGH für § 9, 15, 17, 25, 26, 27 und 44: je 0 Treffer. Von den zehn jüngsten wurden die Stellen zu den modellierten Paragraphen durchsucht; einschlägig sind 9 ObA 11/22s, 8 ObA 58/22w und 9 ObA 77/22x. Die übrigen sind nicht gelesen und können zu den Lesarten etwas sagen. Die Lesarten sind eigene Lesarten.

## Geltungsbeginn

Die Fassung des § 15 gilt seit 1. 1. 2011 für Urlaubsjahre, die nach dem 31. 12. 2010 beginnen (§ 46 Abs 1). Für frühere
Urlaubsjahre gibt `urlaubWerktage` `none`: Nach § 46 Abs 4 gilt für das Urlaubsjahr, das vor dem 1. 1. 2011 begonnen hat, § 18 Abs 1 und 2
des Schauspielergesetzes; das ist hier nicht modelliert.

## Nicht modelliert

* § 15 Abs 2 erster Satz (anteiliger Urlaub in den ersten sechs Monaten des ersten Arbeitsjahres): eine Verhältnisrechnung
  nach der Arbeitszeit, deren Eingaben es nicht gibt.
* § 15 Abs 2 zweiter und dritter Satz (Entstehen des vollen Anspruchs ab dem zweiten Arbeitsjahr, Ruhen durch Zeiten ohne
  feste Bezüge): Wortlaut „sofern gesetzlich nichts anderes bestimmt wird“ nennt einen Vorbehalt, der hier nicht geprüft ist.
* § 15 Abs 3 bis 5 (Lage des Urlaubs, Verbrauch im Urlaubsjahr, Erkrankung während des Urlaubs nach § 5 UrlG): Ermessen und Verweisung.
* § 15 Abs 4 (Verbot, den Urlaub in Verhinderungszeiten zu legen): keine Zahl, sondern eine Bedingung über die Kenntnis bei Vertragsschluss.
* § 15 Abs 6 bis 8 (Aufzeichnungen, Verwaltungsstrafe bis 218 Euro): Pflicht ohne Rechenregel, eigener Verwaltungsstraf-Befund.
* § 15 Abs 9 (§§ 4 Abs 3 und 5, 7, 10 Abs 1 bis 5 UrlG): Verweis auf das Urlaubsgesetz, nicht hier nachgebaut.

## Befunde

* **Der Anspruch steigt bis zum siebten Arbeitsjahr (`urlaubWerktage`):** 24 Werktage im ersten Jahr, dann je zwei mehr,
  34 im sechsten und 36 im siebten Jahr. Ab dem siebten Jahr gibt es nicht mehr; die Grenze liegt bei 36 Werktagen, nicht bei
  einer Zahl von Wochen.
* **Der Stichtag ist das Urlaubsjahr, nicht der Vertragsbeginn (§ 46 Abs 1):** Ein Urlaubsjahr, das am 31. 12. 2010 beginnt,
  ist nicht erfasst; das erste Urlaubsjahr nach dem 1. 1. 2011 ist es.
-/

-- Modultabelle: § 15 Abs 1, § 46 Abs 1 TAG | `urlaubWerktage`, `urlaub_hoechstens_36`, `urlaub_ab_siebtem_jahr`

namespace AustrianLawLean.TAG.Urlaub

open AustrianLawLean.Grundlagen (Datum)

/-- Urlaubsanspruch in Werktagen im `n`-ten begonnenen Arbeitsjahr (`n` ab 1), § 15 Abs 1: 24 Werktage, je weiteres
begonnenes Arbeitsjahr zwei mehr, höchstens 36. `none` für `n = 0` und für Urlaubsjahre, die nicht nach dem 31. 12. 2010
beginnen (§ 46 Abs 1; frühere Fassung nicht modelliert). -/
def urlaubWerktage (stichtag : Datum) (n : Nat) : Option Nat :=
  if n = 0 then none
  else if Datum.lt ⟨2010, 12, 31⟩ stichtag = true then some (min 36 (24 + 2 * (n - 1)))
  else none

/-! ## Beispiele und Grenzen -/

example : urlaubWerktage ⟨2011, 1, 1⟩ 1 = some 24 := by decide
example : urlaubWerktage ⟨2011, 1, 1⟩ 2 = some 26 := by decide
example : urlaubWerktage ⟨2011, 1, 1⟩ 6 = some 34 := by decide
example : urlaubWerktage ⟨2011, 1, 1⟩ 7 = some 36 := by decide
example : urlaubWerktage ⟨2011, 1, 1⟩ 8 = some 36 := by decide
/-- Stichtag: ein Urlaubsjahr, das am 31. 12. 2010 beginnt, ist nicht mehr erfasst (`none`, nicht 24). -/
example : urlaubWerktage ⟨2010, 12, 31⟩ 1 = none := by decide
example : urlaubWerktage ⟨2011, 1, 1⟩ 0 = none := by decide

/-- Die Formel von `urlaubWerktage` für `n ≥ 1` und einen Urlaubsjahr-Beginn nach dem Stichtag. -/
theorem urlaub_formel (b : Datum) (n : Nat) (hn : 1 ≤ n) (hb : Datum.lt ⟨2010, 12, 31⟩ b = true) :
    urlaubWerktage b n = some (min 36 (24 + 2 * (n - 1))) := by
  have h0 : n ≠ 0 := by omega
  unfold urlaubWerktage
  simp [h0, hb]

/-- Der Anspruch geht nie über 36 Werktage hinaus (§ 15 Abs 1: Höchstausmaß). -/
theorem urlaub_hoechstens_36 (b : Datum) (n w : Nat) (h : urlaubWerktage b n = some w) : w ≤ 36 := by
  unfold urlaubWerktage at h
  split at h
  · cases h
  · split at h
    · cases h
      exact Nat.min_le_left _ _
    · cases h

/-- Ab dem siebten begonnenen Arbeitsjahr sind es genau 36 Werktage (sechs Wochen), für jedes Urlaubsjahr nach dem Stichtag. -/
theorem urlaub_ab_siebtem_jahr (b : Datum) (n : Nat) (hn : 7 ≤ n) (hb : Datum.lt ⟨2010, 12, 31⟩ b = true) :
    urlaubWerktage b n = some 36 := by
  rw [urlaub_formel b n (by omega) hb]
  congr 1
  simp only [Nat.min_def]
  split <;> omega

/-- Je später das Arbeitsjahr, desto nicht weniger Werktage: monoton in `n` (ab dem ersten Jahr). -/
theorem urlaub_monoton (b : Datum) (m n : Nat) (hm : 1 ≤ m) (hmn : m ≤ n) (hb : Datum.lt ⟨2010, 12, 31⟩ b = true)
    (x y : Nat) (hx : urlaubWerktage b m = some x) (hy : urlaubWerktage b n = some y) : x ≤ y := by
  rw [urlaub_formel b m hm hb] at hx
  rw [urlaub_formel b n (by omega) hb] at hy
  simp only [Option.some.injEq] at hx hy
  subst hx
  subst hy
  simp only [Nat.min_def]
  split <;> split <;> omega

end AustrianLawLean.TAG.Urlaub
