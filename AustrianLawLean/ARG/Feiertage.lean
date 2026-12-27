import AustrianLawLean.AVG.Fristen
import AustrianLawLean.EFZG.Krankenstand

/-!
# Feiertage, Feiertagsruhe und Feiertagsentgelt (§§ 7, 9 ARG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Arbeitsruhegesetz (ARG) § 7 (`NOR40213419`), § 9
(`NOR40243257`), CC BY 4.0.

Zitate:
* **§ 7 Abs 1 ARG:** „Der Arbeitnehmer hat an Feiertagen Anspruch auf eine ununterbrochene Ruhezeit von
  mindestens 24 Stunden, die frühestens um 0 Uhr und spätestens um 6 Uhr des Feiertages beginnen muß.“
* **§ 7 Abs 2 ARG:** „Feiertage im Sinne dieses Bundesgesetzes sind: 1. Jänner (Neujahr), 6. Jänner (Heilige
  Drei Könige), Ostermontag, 1. Mai (Staatsfeiertag), Christi Himmelfahrt, Pfingstmontag, Fronleichnam,
  15. August (Mariä Himmelfahrt), 26. Oktober (Nationalfeiertag), 1. November (Allerheiligen), 8. Dezember
  (Mariä Empfängnis), 25. Dezember (Weihnachten), 26. Dezember (Stephanstag).“
* **§ 7 Abs 6 ARG:** „Ist für die Normalarbeitszeit (§ 3 Arbeitszeitgesetz) an Feiertagen Zeitausgleich
  vereinbart, so muß dieser mindestens einen Kalendertag oder 36 Stunden umfassen.“
* **§ 7 Abs 7 ARG:** „Fällt ein Feiertag auf einen Sonntag, so sind die §§ 3 bis 5 anzuwenden.“
* **§ 9 Abs 1 ARG:** „Der Arbeitnehmer behält für die infolge eines Feiertages oder der Ersatzruhe (§ 6)
  ausgefallene Arbeit seinen Anspruch auf Entgelt.“
* **§ 9 Abs 2 ARG:** „Dem Arbeitnehmer gebührt jenes Entgelt, das er erhalten hätte, wenn die Arbeit nicht
  aus den im Abs. 1 genannten Gründen ausgefallen wäre.“
* **§ 9 Abs 3 ARG:** „Bei Akkord-, Stück- oder Gedinglöhnen, akkordähnlichen oder sonstigen
  leistungsbezogenen Prämien oder Entgelten ist das fortzuzahlende Entgelt nach dem Durchschnitt der letzten
  13 voll gearbeiteten Wochen unter Ausscheidung nur ausnahmsweise geleisteter Arbeiten zu berechnen. Hat
  der Arbeitnehmer nach Antritt des Arbeitsverhältnisses noch keine 13 Wochen voll gearbeitet, so ist das
  Entgelt nach dem Durchschnitt der seit Antritt des Arbeitsverhältnisses voll gearbeiteten Zeiten zu
  berechnen.“
* **§ 9 Abs 5 ARG:** „Der Arbeitnehmer, der während der Feiertagsruhe beschäftigt wird, hat außer dem
  Entgelt nach Abs. 1 Anspruch auf das für die geleistete Arbeit gebührende Entgelt, es sei denn, es wird
  Zeitausgleich im Sinne des § 7 Abs. 6 vereinbart.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 9 ARG (22 Treffer am 4. 12. 2026).
* **OGH RS0133338** (`ECLI:AT:OGH0002:2020:RS0133338`, 9ObA29/20k): »Ein Arbeitnehmer hat für die von ihm an
  einem Feiertag, der gleichzeitig ein Sonntag ist, geleistete Arbeit keinen Anspruch auf
  Feiertagsarbeitsentgelt nach § 9 Abs 5 ARG, weil in diesem Fall keine Beschäftigung während der
  Feiertagsruhe vorliegt (§ 7 Abs 7 ARG).« Umgesetzt in `feiertagsentgelt`.
* **OGH RS0101803** (`ECLI:AT:OGH0002:1996:RS0101803`): »Für einen in einen Krankenstand fallenden Feiertag
  ist das Entgelt weiter zu bezahlen, dieser Tag ist jedoch nicht vom Entgeltfortzahlungsanspruch gemäß
  § 2 Abs 1 EFZG in Abzug zu bringen.« Umgesetzt in `krankenstandstageVerbraucht` (Anschluss an
  `EFZG.Krankenstand`).
* **OGH RS0132547** (`ECLI:AT:OGH0002:2019:RS0132547`, 9ObA11/19m): Die frühere Karfreitagsregel
  (Feiertag nur für Angehörige bestimmter Kirchen) sei eine mit Art 21 GRC unvereinbare unmittelbare
  Diskriminierung gewesen. Seit der Aufhebung des Abs 3 (Anmerkung im RIS: „Abs. 3 aufgehoben durch Art. 1
  Z 2, BGBl. I Nr. 22/2019“) ist der Karfreitag kein Feiertag im Sinn des Abs 2 (`karfreitag_kein_feiertag`).

## Befunde

* **Dreizehn Feiertage, Karfreitag nicht (`dreizehn_feiertage`, `karfreitag_kein_feiertag`):** Abs 2 zählt
  dreizehn Feiertage auf; der Karfreitag steht nicht darunter. Die beweglichen (Ostermontag, Christi
  Himmelfahrt, Pfingstmontag, Fronleichnam) rechnet das Modell aus dem Osterdatum
  (`ostern_ist_sonntag`, `feiertage_2026`).
* **Feiertag auf Sonntag (`ruhe_sonntag_feiertag`, `feiertagsentgelt_sonntag`):** Fällt ein Feiertag auf
  einen Sonntag (2025: der Nationalfeiertag), gelten die Regeln der Wochenendruhe; Arbeit an diesem Tag gibt
  kein Feiertagsarbeitsentgelt (RS0133338).
* **Arbeit am Feiertag zahlt doppelt (`feiertagsarbeit_doppelt`):** Wer an einem Feiertag, der kein
  Sonntag ist, arbeitet, bekommt das Feiertagsentgelt (Abs 1) und das Entgelt für die geleistete Arbeit
  (Abs 5), also bei gleichem Entgelt das Doppelte; mit Zeitausgleich nach Abs 6 nur das Feiertagsentgelt.
* **Zeitausgleich (`zeitausgleich_mindestens`):** Ein Zeitausgleich für den Feiertag muss mindestens einen
  Kalendertag oder 36 Stunden umfassen.
* **Feiertag im Krankenstand (`krankenstand_feiertag_zaehlt_nicht`):** Der Feiertag im Krankenstand wird
  nicht vom Anspruch nach § 2 EFZG abgezogen.
* **Gleiche Durchschnittsrechnung (`akkord_feiertag_wie_efzg`):** Das Feiertagsentgelt bei Akkord rechnet wie
  § 3 Abs 4 EFZG.

**Annahmen:** Datum ab 2000 (Modul `AVG.Fristen`); das Osterdatum folgt dem gregorianischen Algorithmus
(anonymer Algorithmus nach Meeus, Jones und Butcher; geprüft an den Jahren 2000 bis 2060 als Sonntag und
an bekannten Daten). Das Entgelt „das er erhalten hätte“ (Abs 2) liefert der Aufrufer (Ausfallprinzip,
RS0058728).

## Nicht modelliert

* Die Ausnahmen von der Feiertagsruhe (§§ 10 bis 18 ARG, `ARG.SonntagsarbeitGruende10`), die Feiertagsruhe in
  durchlaufenden mehrschichtigen Betrieben (§ 7 Abs 5) und die Anrechnung auf die Wochenruhe (§ 7 Abs 4; beide in
  `ARG.SchichtUndErsatzruhe5`), Feiertage nach
  Kollektivvertrag oder Landesrecht (etwa Landesfeiertage), Karfreitag und 24. Dezember als bezahlte
  Tage nach Kollektivvertrag, Entlohnung nach Kollektivvertrag (Abs 4).
* Die Höhe des Feiertagsentgelts bei Ersatzruhe (§ 9 Abs 1 mit § 6) und die Berechnung der Arbeitstage
  je Woche.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 9 ARG, OGH RS0133338, RS0101803 | `dreizehn_feiertage`, `karfreitag_kein_feiertag`, `feiertagsarbeit_doppelt`, `feiertagsentgelt_sonntag`

namespace AustrianLawLean.ARG.Feiertage

open AVG.Fristen EFZG.Krankenstand

/-- Tageszahl des Ostersonntags im Jahr `j` (gregorianischer Algorithmus nach Meeus, Jones und Butcher). -/
def osterTag (j : Nat) : Tag :=
  let a := j % 19
  let b := j / 100
  let c := j % 100
  let d := b / 4
  let e := b % 4
  let f := (b + 8) / 25
  let g := (b - f + 1) / 3
  let h := (19 * a + b - d - g + 15) % 30
  let i := c / 4
  let k := c % 4
  let l := (32 + 2 * e + 2 * i - h - k) % 7
  let m := (a + 11 * h + 22 * l) / 451
  tagNr j ((h + l - 7 * m + 114) / 31) ((h + l - 7 * m + 114) % 31 + 1)

/-- § 7 Abs 2 ARG: die dreizehn Feiertage des Jahres `j` als Tageszahlen: Neujahr, Heilige Drei Könige,
    Ostermontag, Staatsfeiertag, Christi Himmelfahrt (39 Tage nach Ostern), Pfingstmontag (50 Tage nach
    Ostern), Fronleichnam (60 Tage nach Ostern), Mariä Himmelfahrt, Nationalfeiertag, Allerheiligen, Mariä
    Empfängnis, Weihnachten, Stephanstag.
    @key 10008541/p7/abs2/satz1 -/
def feiertage (j : Nat) : List Tag :=
  [ tagNr j 1 1, tagNr j 1 6, osterTag j + 1, tagNr j 5 1, osterTag j + 39, osterTag j + 50,
    osterTag j + 60, tagNr j 8 15, tagNr j 10 26, tagNr j 11 1, tagNr j 12 8, tagNr j 12 25,
    tagNr j 12 26 ]

/-- Ist das Datum ein Feiertag nach § 7 Abs 2 ARG? -/
def istFeiertag (d : Datum) : Bool := (feiertage d.jahr).contains d.toTag

/-- Ist das Datum ein Sonntag? (Wochentag 6 nach `AVG.Fristen.wtNr`.) -/
def istSonntag (d : Datum) : Bool := decide (wtNr d.toTag = 6)

/-- Welche Ruhe an einem Tag gilt (§ 7 Abs 1 und 7 ARG). -/
inductive Ruhe where
  /-- Weder Feiertag noch Sonntag. -/
  | keine
  /-- Feiertagsruhe von mindestens 24 Stunden (§ 7 Abs 1). -/
  | feiertagsruhe
  /-- Wochenendruhe nach §§ 3 bis 5 (Sonntag; Feiertag auf Sonntag nach § 7 Abs 7). -/
  | wochenendruhe
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 7: An einem Feiertag gilt die Feiertagsruhe, fällt er auf einen Sonntag, gelten die
    §§ 3 bis 5; ein Sonntag allein bringt die Wochenendruhe.
    @key 10008541/p7/abs7 -/
def ruhe (d : Datum) : Ruhe :=
  if istSonntag d then .wochenendruhe
  else if istFeiertag d then .feiertagsruhe
  else .keine

/-- § 7 Abs 1: Die 24 Stunden Feiertagsruhe beginnen frühestens um 0 Uhr und spätestens um 6 Uhr des
    Feiertages (`beginnMinute` Minuten ab 0 Uhr des Feiertages) und dauern mindestens 24 Stunden.
    @key 10008541/p7/abs1 -/
def feiertagsruheOk (beginnMinute dauerMinuten : Nat) : Bool :=
  decide (beginnMinute ≤ 6 * 60) && decide (24 * 60 ≤ dauerMinuten)

/-- § 7 Abs 6: Ein Zeitausgleich für die Normalarbeitszeit an Feiertagen muss einen Kalendertag oder
    mindestens 36 Stunden umfassen.
    @key 10008541/p7/abs6 -/
def zeitausgleichZulaessig (umfasstKalendertag : Bool) (stunden : Nat) : Bool :=
  umfasstKalendertag || decide (36 ≤ stunden)

/-- § 9 Abs 1, 2 und 5 ARG mit RS0133338: Entgelt für einen Tag in Cent. `none`: Der Tag ist kein Feiertag
    und kein Sonntag-Feiertag im Sinn des § 7 Abs 2 (§ 9 greift nicht). Sonst: das Feiertagsentgelt
    (`entgeltOhneFeiertag`: Entgelt, das ohne den Feiertag gebührt hätte, § 9 Abs 2) und, wer an einem
    Feiertag arbeitet, zusätzlich das Entgelt für die geleistete Arbeit (`arbeitsentgelt`), außer es wird
    Zeitausgleich nach § 7 Abs 6 vereinbart (Abs 5) oder der Feiertag fällt auf einen Sonntag (RS0133338,
    § 7 Abs 7).
    @key 10008541/p9/abs5 -/
def feiertagsentgelt (d : Datum) (entgeltOhneFeiertag arbeitsentgelt : Nat) (gearbeitet zeitausgleich : Bool) :
    Option Nat :=
  if istFeiertag d then
    some (entgeltOhneFeiertag +
      (if gearbeitet && !zeitausgleich && !istSonntag d then arbeitsentgelt else 0))
  else none

/-- § 9 Abs 3: Feiertagsentgelt in Cent je Tag bei leistungsbezogenem Entgelt: der Durchschnitt der Wochenentgelte
    der letzten 13 voll gearbeiteten Wochen (Cent, jüngste zuerst), geteilt durch die Arbeitstage je Woche.
    @key 10008541/p9/abs3/satz1
    @key 10008541/p9/abs3/satz2 -/
def akkordFeiertagsentgelt (wochenentgelte : List Nat) (arbeitstageJeWoche : Nat) : Nat :=
  leistungsentgeltDurchschnitt wochenentgelte / arbeitstageJeWoche

/-- RS0101803: Verbrauchte Krankenstandstage für den Anspruch nach § 2 EFZG: Feiertage im Krankenstand werden
    nicht abgezogen (aber bezahlt). -/
def krankenstandstageVerbraucht (krankenstandstage feiertageImKrankenstand : Nat) : Nat :=
  krankenstandstage - feiertageImKrankenstand

/-! ### Beispiele -/

/-- Beispiele: Ostern 2024 am 31. März, 2025 am 20. April, 2026 am 5. April, 2027 am 28. März. -/
example :
    osterTag 2024 = tagNr 2024 3 31 ∧ osterTag 2025 = tagNr 2025 4 20 ∧
    osterTag 2026 = tagNr 2026 4 5 ∧ osterTag 2027 = tagNr 2027 3 28 := by
  decide

/-- Beispiele: Der 8. Dezember 2026 (Dienstag) ist ein Feiertag, der 4. Dezember 2026 nicht; der
    26. Oktober 2025 war ein Sonntag und Feiertag. -/
example :
    istFeiertag ⟨2026, 12, 8⟩ = true ∧ istFeiertag ⟨2026, 12, 4⟩ = false ∧
    istFeiertag ⟨2025, 10, 26⟩ = true ∧ istSonntag ⟨2025, 10, 26⟩ = true := by
  decide

/-- Beispiele zu § 7 Abs 1 und 6: Beginn 5 Uhr mit 24 Stunden in Ordnung; Beginn 7 Uhr oder 23 Stunden nicht;
    Zeitausgleich von 24 Stunden ohne Kalendertag nicht, mit ganzem Kalendertag oder 36 Stunden ja. -/
example :
    feiertagsruheOk 300 1440 = true ∧ feiertagsruheOk 420 1440 = false ∧ feiertagsruheOk 300 1380 = false ∧
    zeitausgleichZulaessig false 24 = false ∧ zeitausgleichZulaessig true 24 = true ∧
    zeitausgleichZulaessig false 36 = true := by
  decide

/-- Beispiele zu § 9: Am Feiertag 8. Dezember 2026 (Entgelt ohne Feiertag 100 Euro = 10 000 Cent) zahlt die
    Arbeit doppelt (20 000 Cent), ohne Arbeit 10 000, mit Zeitausgleich 10 000; am 4. Dezember 2026 greift
    § 9 nicht (`none`). Am Sonntag-Feiertag 26. Oktober 2025: kein Ausfall (0 Cent Entgelt ohne Feiertag) und
    kein Zuschlag für die Arbeit. -/
example :
    feiertagsentgelt ⟨2026, 12, 8⟩ 10000 10000 true false = some 20000 ∧
    feiertagsentgelt ⟨2026, 12, 8⟩ 10000 10000 false false = some 10000 ∧
    feiertagsentgelt ⟨2026, 12, 8⟩ 10000 10000 true true = some 10000 ∧
    feiertagsentgelt ⟨2026, 12, 4⟩ 10000 10000 true false = none ∧
    feiertagsentgelt ⟨2025, 10, 26⟩ 0 10000 true false = some 0 := by
  decide

/-! ### Sätze -/

/-- Befund (§ 7 Abs 2): Es gibt dreizehn Feiertage. -/
theorem dreizehn_feiertage (j : Nat) : (feiertage j).length = 13 := rfl

/-- Befund (Anmerkung zu § 7 Abs 3): Ostern fällt in den Jahren 2000 bis 2060 auf einen Sonntag (das prüft
    den Algorithmus). -/
theorem ostern_ist_sonntag :
    (List.range 61).all (fun i => decide (wtNr (osterTag (2000 + i)) = 6)) = true := by
  decide

/-- Befund (§ 7 Abs 2, Aufhebung des Abs 3 durch BGBl. I Nr. 22/2019): Der Karfreitag (zwei Tage vor Ostern)
    ist in den Jahren 2020 bis 2060 kein Feiertag.
    @key 10008541/p7/abs2/satz2 -/
theorem karfreitag_kein_feiertag :
    (List.range 41).all
      (fun i => !(feiertage (2020 + i)).contains (osterTag (2020 + i) - 2)) = true := by
  decide

/-- Befund: Die Feiertage des Jahres 2026: 1. Jänner, 6. Jänner, 6. April (Ostermontag), 1. Mai, 14. Mai
    (Christi Himmelfahrt), 25. Mai (Pfingstmontag), 4. Juni (Fronleichnam), 15. August, 26. Oktober,
    1. November, 8. Dezember, 25. und 26. Dezember. -/
theorem feiertage_2026 :
    feiertage 2026 =
      [tagNr 2026 1 1, tagNr 2026 1 6, tagNr 2026 4 6, tagNr 2026 5 1, tagNr 2026 5 14,
       tagNr 2026 5 25, tagNr 2026 6 4, tagNr 2026 8 15, tagNr 2026 10 26, tagNr 2026 11 1,
       tagNr 2026 12 8, tagNr 2026 12 25, tagNr 2026 12 26] := by
  decide

/-- Befund (§ 7 Abs 7): Fällt ein Feiertag auf einen Sonntag, gilt die Wochenendruhe (§§ 3 bis 5); an
    einem Werktags-Feiertag die Feiertagsruhe. -/
theorem ruhe_sonntag_feiertag :
    ruhe ⟨2025, 10, 26⟩ = .wochenendruhe ∧ ruhe ⟨2026, 12, 8⟩ = .feiertagsruhe ∧
    ruhe ⟨2026, 12, 4⟩ = .keine ∧ ruhe ⟨2026, 12, 6⟩ = .wochenendruhe := by
  decide

/-- Befund (§ 9 Abs 5, RS0133338): Arbeit an einem Sonntag-Feiertag gibt kein zusätzliches Entgelt. -/
theorem feiertagsentgelt_sonntag (d : Datum) (e a : Nat) (z : Bool) (hf : istFeiertag d = true)
    (hs : istSonntag d = true) : feiertagsentgelt d e a true z = some e := by
  simp [feiertagsentgelt, hf, hs]

/-- Befund (§ 9 Abs 1 und 5): Wer an einem Feiertag, der kein Sonntag ist, arbeitet und keinen Zeitausgleich
    hat, bekommt das Feiertagsentgelt und das Entgelt für die Arbeit, bei gleichem Entgelt das Doppelte. -/
theorem feiertagsarbeit_doppelt (d : Datum) (e : Nat) (hf : istFeiertag d = true)
    (hs : istSonntag d = false) : feiertagsentgelt d e e true false = some (2 * e) := by
  simp [feiertagsentgelt, hf, hs]
  omega

/-- Befund (§ 9 Abs 1): Auch wer nicht arbeitet, behält das Entgelt. Arbeit am Feiertag bringt nie weniger
    als Nichtarbeit. -/
theorem arbeit_nie_weniger (d : Datum) (e a : Nat) (z : Bool) :
    ∀ x, feiertagsentgelt d e a false z = some x → ∀ y, feiertagsentgelt d e a true z = some y → x ≤ y := by
  intro x hx y hy
  by_cases hf : istFeiertag d = true
  · simp [feiertagsentgelt, hf] at hx hy
    split at hy <;> omega
  · simp [feiertagsentgelt, hf] at hx

/-- Befund (§ 7 Abs 6): Ein Zeitausgleich unter 36 Stunden ist nur zulässig, wenn er einen Kalendertag
    umfasst. -/
theorem zeitausgleich_mindestens (k : Bool) (h : Nat) (hh : h < 36)
    (z : zeitausgleichZulaessig k h = true) : k = true := by
  simp only [zeitausgleichZulaessig, Bool.or_eq_true, decide_eq_true_eq] at z
  rcases z with z | z
  · exact z
  · omega

/-- Befund (RS0101803): Der Feiertag im Krankenstand zählt nicht für den Anspruch nach § 2 EFZG: Mit einem
    Feiertag im Krankenstand sind es einen Tag weniger verbraucht; die Feiertage (höchstens alle
    Krankenstandstage) werden vollständig abgezogen, ohne Feiertag ändert sich nichts. -/
theorem krankenstand_feiertag_zaehlt_nicht (k f : Nat) :
    (f ≤ k → krankenstandstageVerbraucht k f + f = k) ∧
    (0 < f → f ≤ k → krankenstandstageVerbraucht k f < k) ∧
    krankenstandstageVerbraucht k 0 = k := by
  unfold krankenstandstageVerbraucht
  omega

/-- Befund (§ 9 Abs 3 ARG und § 3 Abs 4 EFZG): Das Feiertagsentgelt bei Akkord rechnet mit demselben
    Durchschnitt wie das Krankenstandsentgelt. -/
theorem akkord_feiertag_wie_efzg (ws : List Nat) (n : Nat) :
    akkordFeiertagsentgelt ws n = leistungsentgeltDurchschnitt ws / n := rfl

/-- Beispiel: Wochenentgelte 700, 800 und 900 Euro, fünf Arbeitstage: 160 Euro (16 000 Cent) je Feiertag. -/
example : akkordFeiertagsentgelt [70000, 80000, 90000] 5 = 16000 := by decide

/-- Beispiel: Ein Feiertag im Krankenstand von 10 Tagen verbraucht nur 9. -/
example : krankenstandstageVerbraucht 10 1 = 9 := by decide

end AustrianLawLean.ARG.Feiertage
