import AustrianLawLean.Grundlagen.Fristende

/-!
# Unterbrechung der verfahrensrechtlichen Fristen im Frühjahr 2020 (§ 1 1. COVID-19-JuBG)

Ein gemeinsamer Baustein für die Fristen in gerichtlichen Verfahren: Er entscheidet, ob eine Frist unterbrochen war und neu läuft, und liefert den letzten Tag. Die Fachmodule (ZPO, AußStrG, EO, KartG) geben ihre Rechnung als Funktion vom Auslösetag auf den letzten Tag samt Verschiebung an freien Tagen hinein, der Baustein ruft sie je nach Lage mit dem Auslösetag oder mit dem 1. Mai 2020 auf.

Fassung: RIS, Fassung vom 1. Mai 2020, CC BY 4.0. 1. COVID-19-Justiz-Begleitgesetz § 1 (`NOR40222702`). Das Gesetz ist außer Kraft; für Fristen aus dem Frühjahr 2020 bleibt die Regel maßgebend.

* **§ 1 Abs 1:** „In gerichtlichen Verfahren werden alle verfahrensrechtlichen Fristen, deren fristauslösendes Ereignis in die Zeit nach Inkrafttreten dieses Bundesgesetzes fällt, sowie verfahrensrechtliche Fristen, die bis zum Inkrafttreten dieses Bundesgesetzes noch nicht abgelaufen sind, bis zum Ablauf des 30. April 2020 unterbrochen. Sie beginnen neu zu laufen. Bei der Berechnung einer Frist nach § 125 Abs. 1 ZPO gilt der 1. Mai 2020 als Tag, in den der Zeitpunkt oder das Ereignis fällt, wonach sich der Anfang der Frist richten soll. Bei der Berechnung einer Frist nach § 125 Abs. 2 ZPO gilt der 1. Mai 2020 als Tag, an dem die Frist begonnen hat. Dies gilt nicht für Verfahren, in denen das Gericht über die Rechtmäßigkeit eines aufrechten Freiheitsentzuges nach dem Unterbringungsgesetz, BGBl. Nr. 155/1990, nach dem Heimaufenthaltsgesetz, BGBl. I Nr. 11/2004, nach dem Tuberkulosegesetz, BGBl. Nr. 127/1968, oder nach dem Epidemiegesetz 1950, BGBl. Nr. 186/1950, entscheidet, sowie für Leistungsfristen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Fassung ab 22. März 2020 bis 4. April 2020 lautete an dieser Stelle ‚Sie beginnen mit 1. Mai 2020 neu zu laufen.‘; die Sätze zu § 125 ZPO kamen mit BGBl. I Nr. 24/2020 (in Kraft mit 5. April 2020) und gelten für jeden Neubeginn am 1. Mai.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Freie Endtage vor dem Inkrafttreten:** ‚Noch nicht abgelaufen‘ fragt nach dem letzten Tag der Frist. Ist der rechnerische Endtag ein Samstag oder Sonntag (21. und 22. März 2020), endet die Frist erst am nächsten Werktag (§ 126 Abs 2 ZPO); der Baustein vergleicht deshalb den verschobenen letzten Tag (Lesart).

## Befunde

* **Befund:** Eine Gerichtsfrist, die am 22. März 2020 noch lief oder bis 30. April ausgelöst wurde, begann am 1. Mai 2020 von vorn: Aus zwei Wochen ab Anfang März wurde der 15. Mai (`gerichtsfrist_2020_beispiele`).
* **Befund:** Was schon am 20. März abgelaufen war, blieb abgelaufen; ein rechnerisches Ende am Wochenende darauf zählte noch als offen (`gerichtsfrist_neubeginn_grenzen`).

## Annahmen

* Das Gericht hat nichts nach § 1 Abs 2 ausgesprochen (keine neue angemessene Frist statt der Unterbrechung).
* Das Verfahren ist kein Verfahren über die Rechtmäßigkeit eines aufrechten Freiheitsentzuges (Abs 1 letzter Satz), und die Frist ist keine Leistungsfrist; die Fachmodule rufen den Baustein nur für solche Fristen auf.
* Die Frist ist nach Tagen, Wochen, Monaten oder Jahren bestimmt und läuft ab einem Ereignis. Für eine Frist mit festem Kalendertag sagt § 1 Abs 1 nicht, wie sie neu läuft; der Baustein rechnet sie nicht.

## Nicht modelliert

* @nicht-modelliert 20011087/p1/abs2/satz1: Der Ausspruch des Gerichts, dass eine Frist nicht unterbrochen wird, ist eine Entscheidung im einzelnen Verfahren; der Baustein nimmt an, dass es keinen gibt.
* @nicht-modelliert 20011087/p1/abs2/satz2: Die dabei festzusetzende neue Frist bestimmt das Gericht; sie ist keine gesetzliche Rechenregel.
* @nicht-modelliert 20011087/p1/abs2/satz3: Die Anfechtbarkeit dieses Beschlusses.
* @nicht-modelliert 20011087/p1/abs3: Die Abwägung, unter der das Gericht nach Abs 2 vorgehen darf.
* § 1 Abs 2 und 3 (Ausspruch des Gerichts) und die Verlängerung nach § 8 durch Verordnung.
* § 2 (Fortlaufhemmung der Fristen für Klage, Antrag und Erklärung), `AHG.Haftung.covidTage`; §§ 3 bis 7 (Anhörungen, Einstellung der Tätigkeit eines Gerichts, Insolvenz, Entscheidungsfristen, Unterhaltsvorschuss).
* Strafsachen (§ 9, Verordnungen) und Verwaltungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 1. COVID-19-JuBG (Unterbrechung der verfahrensrechtlichen Fristen, Neubeginn am 1. Mai 2020) | `gerichtsfrist_neubeginn_grenzen`, `gerichtsfrist_2020_beispiele`, `letzterTag_nach_dem_30_april`, `letzterTag_nie_frueher`

namespace AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-- § 1 Abs 1 (§ 12 Abs 1): der Tag des Inkrafttretens, 22. März 2020. -/
def inKraft : Tag := tagNr 2020 3 22

/-- § 1 Abs 1: der letzte Tag der Unterbrechung, „bis zum Ablauf des 30. April 2020“. -/
def unterbrochenBis : Tag := tagNr 2020 4 30

/-- § 1 Abs 1: der Tag, der beim Neubeginn als Ereignistag (§ 125 Abs 1 ZPO) oder als Beginntag (§ 125 Abs 2 ZPO) gilt. -/
def neuerBeginn : Tag := tagNr 2020 5 1

/-- **§ 1 Abs 1 Satz 1:** War die Frist unterbrochen? `ab` ist der Tag des fristauslösenden Ereignisses, `ende` der letzte Tag, an dem die Frist ohne die Unterbrechung geendet hätte: ja, wenn das Ereignis spätestens am 30. April 2020 lag und die Frist am 22. März 2020 noch nicht abgelaufen war.
    * @key 20011087/p1/abs1 -/
def unterbrochen (ab ende : Tag) : Bool := decide (ab ≤ unterbrochenBis) && decide (inKraft ≤ ende)

/-- **§ 1 Abs 1 Satz 2 bis 4:** Der Tag, ab dem die Frist läuft: war sie unterbrochen, der 1. Mai 2020, sonst der Tag des auslösenden Ereignisses.
    * @key 20011087/p1/abs1 -/
def beginnNach (ab ende : Tag) : Tag := if unterbrochen ab ende then neuerBeginn else ab

/-- **§ 1 Abs 1 Satz 2 bis 4:** Der letzte Tag einer Frist im gerichtlichen Verfahren, die nach Tagen, Wochen, Monaten oder Jahren ab einem Ereignis läuft. `ende` rechnet den letzten Tag (samt Verschiebung an freien Tagen) aus dem Auslösetag; war die Frist unterbrochen, rechnet er von 1. Mai 2020 neu.
    * @key 20011087/p1/abs1 -/
def letzterTag (ende : Tag → Tag) (ab : Tag) : Tag := ende (beginnNach ab (ende ab))

/-- Die Grenztage: Eine Frist, die am 20. März (Freitag) endete, blieb abgelaufen; eine mit dem letzten Tag 23. März (rechnerisch 21. oder 22.) begann neu; ein Ereignis vom 30. April beginnt neu, eines vom 1. Mai nicht. -/
theorem gerichtsfrist_neubeginn_grenzen :
    unterbrochen (tagNr 2020 3 6) (tagNr 2020 3 20) = false ∧ unterbrochen (tagNr 2020 3 7) (tagNr 2020 3 23) = true ∧
    unterbrochen (tagNr 2020 3 7) (tagNr 2020 3 21) = false ∧ unterbrochen (tagNr 2020 3 7) (tagNr 2020 3 22) = true ∧
    unterbrochen (tagNr 2020 4 30) (tagNr 2020 5 14) = true ∧ unterbrochen (tagNr 2020 5 1) (tagNr 2020 5 15) = false := by
  decide

/-- Ein Ereignis nach dem 30. April 2020 lässt die Rechnung unberührt. -/
theorem letzterTag_nach_dem_30_april (ende : Tag → Tag) (ab : Tag) (h : unterbrochenBis < ab) : letzterTag ende ab = ende ab := by
  simp [letzterTag, beginnNach, unterbrochen, Nat.not_le.mpr h]

/-- Der Neubeginn liegt nie vor dem Ereignis. -/
theorem le_beginnNach (ab ende : Tag) : ab ≤ beginnNach ab ende := by
  unfold beginnNach
  split
  · next h =>
    simp only [unterbrochen, Bool.and_eq_true, decide_eq_true_eq] at h
    exact Nat.le_trans h.1 (by decide)
  · exact Nat.le_refl _

/-- Verkürzt die Rechnung eine Frist von `n` Tagen nicht, verkürzt sie auch der Neubeginn nicht. -/
theorem letzterTag_nie_frueher (ende : Tag → Tag) (ab n : Tag) (h : ∀ a, a + n ≤ ende a) : ab + n ≤ letzterTag ende ab :=
  Nat.le_trans (Nat.add_le_add_right (le_beginnNach _ _) _) (h _)

/-- Ein Ereignis nach dem 30. April 2020 verschiebt den Beginn nicht. -/
theorem beginnNach_nach_dem_30_april (ab ende : Tag) (h : unterbrochenBis < ab) : beginnNach ab ende = ab := by
  simp [beginnNach, unterbrochen, Nat.not_le.mpr h]

/-- War die Frist am 22. März 2020 schon abgelaufen, bleibt ihr letzter Tag. -/
theorem letzterTag_abgelaufen (ende : Tag → Tag) (ab : Tag) (h : ende ab < inKraft) : letzterTag ende ab = ende ab := by
  simp [letzterTag, beginnNach, unterbrochen, Nat.not_le.mpr h]

/-- **§ 1 Abs 1, Grenztage an einer 14-tägigen Frist:** Zustellung am 6. 3. 2020: Ende 20. 3., vor dem Inkrafttreten abgelaufen. Zustellung am 7. 3.: rechnerisches Ende Samstag, 21. 3., verschoben auf den 23. 3., also noch offen: neu, bis 15. 5. Zustellung am 30. 4.: 15. 5. (unterbrochen); am 1. 5.: 15. 5. (gewöhnlich); am 2. 5.: 16. 5. ist ein Samstag, also 18. 5. -/
theorem gerichtsfrist_2020_beispiele :
    letzterTag (fun a => AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false (a + 14)) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    letzterTag (fun a => AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false (a + 14)) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 7) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    letzterTag (fun a => AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false (a + 14)) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 30) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    letzterTag (fun a => AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false (a + 14)) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 1) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    letzterTag (fun a => AustrianLawLean.Grundlagen.Fristende.Regel.zpo126.verschiebe (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false (a + 14)) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 2) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 18) := by decide +kernel

end AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
