import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Wettgesetz: Wettterminalabgabe (§§ 21 bis 23, § 30 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20001287 (NÖ Wettgesetz), geltende Fassung am
29. Dezember 2026. § 21 (LNO40049326), § 22 (LNO40070063), § 23 (LNO40049328), § 30 (LNO40049335).
Der vierte Abschnitt (Abgabe) tritt nach § 30 Abs 2 am 1. Jänner 2021 in Kraft.

Zitate (wörtlich, gekürzt mit …):
* **§ 21 Abs 1**: „Für aufgestellte oder in Betrieb genommene Wettterminals gemäß § 11 ist eine Wettterminalabgabe zu entrichten.“
* **§ 22 Abs 1**: „Die Wettterminalabgabe beträgt pro Wettterminal für jeden Kalendermonat € 175,-- .“
* **§ 22 Abs 2**: „Der im Abs. 1 genannte Betrag verändert sich jährlich mit dem Beginn eines neuen Kalenderjahres, erstmals mit Beginn des Jahres 2022 …“
* **§ 22 Abs 2 zweiter Satz**: „Dabei ist der valorisierte Betrag kaufmännisch auf ganze Euro zu runden und von der Landesregierung im Landesgesetzblatt kundzumachen.“
* **§ 22 Abs 3**: „Zur Entrichtung der Wettterminalabgabe ist die Wettunternehmerin oder der Wettunternehmer verpflichtet …“
* **§ 23 Abs 2**: „Ist das Wettterminal zumindest die Hälfte der Kalendertage eines Monats aufgestellt oder in Betrieb genommen, ist die Wettterminalabgabe für den gesamten Kalendermonat zu entrichten.“ Und: „Ist das Wettterminal an weniger als der Hälfte der Kalendertage eines Monats aufgestellt oder in Betrieb genommen, ist die Wettterminalabgabe dem Anteil der Kalendertage entsprechend anteilig zu entrichten.“
* **§ 23 Abs 3**: „… bis zum 15. Des zweitfolgenden Kalendermonats dem Landesabgabenamt eine Abrechnung samt einem Verzeichnis … vorzulegen und die Wettterminalabgabe hiefür auf Grund eigener Bemessung bis zu diesem Zeitpunkt … zu entrichten.“
* **§ 30 Abs 2**: „Der vierte Abschnitt dieses Gesetzes tritt am 1. Jänner 2021 in Kraft.“

## Beträge und Valorisierung

§ 22 Abs 1 nennt 175 Euro. Die Anmerkungen des RIS zu § 22 nennen die valorisierten Beträge ab 2022 (181 Euro),
2023 (197), 2024 (212), 2025 (217), 2026 (226) und 2027 (233). Diese Anmerkungen sind nicht der Gesetzestext;
die Kundmachung im Landesgesetzblatt nach § 22 Abs 2 ist im Modell nicht geprüft. Deshalb nimmt jede Funktion den Betrag
als **Eingabe** an. `anmerkungsBetrag` gibt nur die Werte der Anmerkungen wieder, nicht als gesicherte Rechtsfolge.

## Lesarten

* **Rundung der anteiligen Abgabe.** § 23 Abs 2 sagt „dem Anteil der Kalendertage entsprechend anteilig“, ohne Rundung.
  Ob kaufmännisch gerundet oder abgeschnitten wird, ist `offen`: Geht die Teilung nicht in ganzen Cent auf,
  gibt `monatsAbgabeCent` `none`.
* **Kalendertage.** Gezählt werden Kalendertage, in denen das Terminal aufgestellt oder in Betrieb genommen war. Das Modell nimmt die Zahl als Eingabe.
* **Frist.** § 23 Abs 3 nennt den 15. Tag. Die Wettterminalabgabe ist eine Landesabgabe, für die die Bundesabgabenordnung gilt
  (BAO § 1; Lesart, § 24 nennt die Abgabenbehörde). Fällt der 15. auf einen Samstag, Sonntag, Feiertag, Karfreitag oder
  24. Dezember, endet die Frist nach § 108 Abs 3 BAO am nächsten Werktag (`abrechnungsFrist`).

## Geltungsbeginn

Die Abgabe gilt nach § 30 Abs 2 ab dem 1. Jänner 2021 (`abgabeAb`). Vor diesem Tag gibt das Modell
keine Abgabe an: `abgabeGilt` ist dann falsch. Das ist der Wortlaut des § 30 Abs 2, nicht eine Aussage über Terminals,
die vor 2021 aufgestellt waren (die Übergangsregel des § 31 Abs 1 bis 7 ist nicht modelliert).

## Befunde

* **Die Abgabe ist eine Schwelle, kein Mittel.** Zählt das Terminal in einem Monat mit 30 Tagen an 15 Tagen (aufgestellt oder in Betrieb), ist die volle Abgabe fällig,
  bei 14 Tagen nur 14/30 davon. Bei einem Monat mit 31 Tagen liegt die Schwelle bei 16 Tagen (2 · 15 = 30 < 31).
  Die Schwelle ist „zumindest die Hälfte“, also `2 · tage ≥ monatsTage` (siehe `halbe_schwelle_31`).
* **Der Betrag hängt am Jahr.** § 22 Abs 2 valorisiert; nach den Anmerkungen des RIS (nicht gegen die Kundmachung geprüft) sind es
  2026 und 2027 verschiedene Beträge. Ohne Eingabe des Betrags gibt es keine Euro-Aussage.

## Nicht modelliert

* § 21 Abs 2 bis 4 (Zweckbindung, Aufteilung zwischen Land und Gemeinden durch Verordnung, Anrechnung, Verordnung mit rückwirkender Kraft):
  Verteilung des Ertrags, keine Rechtsfolge für die Abgabepflichtigen.
* § 22 Abs 4 (Haftung der Inhaberin oder des Inhabers der Räumlichkeiten zur ungeteilten Hand): eine Haftungsregel, nicht modelliert.
* § 31 (Übergangsbestimmungen, 18 Monate, Bekanntgabe bis 15. November 2020): Vorgänge vor 2021, nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 23, 30 NÖ Wettgesetz | `monatsAbgabe_voll`, `monatsAbgabe_le`

namespace AustrianLawLean.NOeWettG

open AustrianLawLean.Grundlagen

/-- Die Abgabe gilt ab dem 1. Jänner 2021 (§ 30 Abs 2). -/
def abgabeAb : Datum := ⟨2021, 1, 1⟩

/-- Gilt die Abgabe am Tag `d`? Nur ab dem 1. Jänner 2021 (§ 30 Abs 2). -/
def abgabeGilt (d : Datum) : Bool := Datum.le abgabeAb d

/-- Beträge je Kalenderjahr: 2021 (§ 22 Abs 1, Gesetzestext) und ab 2022 die Anmerkungen des RIS zu § 22 (keine Rechtsfolge,
    nicht gegen die Kundmachung im Landesgesetzblatt geprüft). Die Eingabe der Funktionen bleibt der Betrag. -/
def anmerkungsBetrag : Nat → Option Nat
  | 2021 => some 175
  | 2022 => some 181
  | 2023 => some 197
  | 2024 => some 212
  | 2025 => some 217
  | 2026 => some 226
  | 2027 => some 233
  | _ => none

/-- Abgabe für einen Kalendermonat und ein Terminal in Cent (§ 23 Abs 2).
    `betragCent`: Monatsbetrag in Cent (Eingabe, siehe Kopf); `tage`: Kalendertage, an denen das Terminal aufgestellt oder in Betrieb war;
    `monatsTage`: Kalendertage des Monats. Zumindest die Hälfte der Tage (`monatsTage ≤ 2 * tage`):
    voller Betrag. Sonst anteilig.
    `none` bei unmöglichen Eingaben (ein Monat hat 28 bis 31 Tage, mehr gezählte Tage als Monatstage gibt es nicht) und wo der
    Anteil nicht in ganzen Cent aufgeht (Rundung offen, siehe Kopf). -/
def monatsAbgabeCent (betragCent tage monatsTage : Nat) : Option Nat :=
  if monatsTage < 28 ∨ 31 < monatsTage ∨ monatsTage < tage then none
  else if monatsTage ≤ 2 * tage then some betragCent
  else if betragCent * tage % monatsTage = 0 then some (betragCent * tage / monatsTage) else none

/-- Abgabe für den Kalendermonat von `stichtag` in Cent; die Zahl der Monatstage folgt aus dem Datum. `none`, wenn die
    Abgabe an diesem Tag nicht gilt (vor dem 1. Jänner 2021), die Eingaben unmöglich sind oder die Rundung offen ist. -/
def monatsAbgabeAm (stichtag : Datum) (betragCent tage : Nat) : Option Nat :=
  if abgabeGilt stichtag then monatsAbgabeCent betragCent tage (Datum.tageImMonat stichtag.jahr stichtag.monat) else none

/-- Ende der Frist für Abrechnung und Entrichtung (§ 23 Abs 3): der 15. des zweitfolgenden Kalendermonats,
    verschoben nach § 108 Abs 3 BAO (Lesart, siehe Kopf). `none` für Monate vor 2021. -/
def abrechnungsFrist (monat : Datum) : Option Datum :=
  if Datum.lt monat abgabeAb then none
  else some (Fristende.fristendeBao108 { Datum.plusMonate { monat with tag := 1 } 2 with tag := 15 })

/-! ## Sätze und Beispiele -/

example : abrechnungsFrist ⟨2020, 12, 1⟩ = none := by decide

/-- Beispiel: Die Abgabe gilt am 1. Jänner 2021 und nicht am 31. Dezember 2020. -/
example : abgabeGilt { jahr := 2021, monat := 1, tag := 1 } = true := by decide
example : abgabeGilt { jahr := 2020, monat := 12, tag := 31 } = false := by decide

/-- Beispiel Stichtag: vor dem 1. Jänner 2021 keine Abgabe, danach die volle Monatsabgabe. -/
example : monatsAbgabeAm { jahr := 2020, monat := 12, tag := 1 } 17500 16 = none := by decide
example : monatsAbgabeAm { jahr := 2021, monat := 1, tag := 1 } 17500 16 = some 17500 := by decide

/-- Beispiel Valorisierung: 2026 sind es 226 Euro (Anmerkung des RIS, nicht Gesetzestext). -/
example : anmerkungsBetrag 2026 = some 226 := by decide

/-- Beispiel Abrechnungsfrist: Für April 2027 ist der 15. Juni 2027 (Dienstag) der letzte Tag. -/
example : abrechnungsFrist { jahr := 2027, monat := 4, tag := 1 } = some { jahr := 2027, monat := 6, tag := 15 } := by
  decide +kernel

/-- Beispiel Verschiebung: Für März 2027 fällt der 15. Mai 2027 auf einen Samstag vor Pfingsten; die Frist endet am
    Dienstag, 18. Mai 2027. -/
example : abrechnungsFrist { jahr := 2027, monat := 3, tag := 1 } = some { jahr := 2027, monat := 5, tag := 18 } := by
  decide +kernel

/-- Beispiel Schwelle, 30 Tage: 15 Tage ergeben den vollen Monatsbetrag, 12 Tage von 175 Euro genau 70 Euro. Bei 14 Tagen
    und 226 Euro geht die Teilung nicht auf; die Rundung ist offen. -/
example : monatsAbgabeCent 22600 15 30 = some 22600 := by decide
example : monatsAbgabeCent 17500 12 30 = some 7000 := by decide
example : monatsAbgabeCent 22600 14 30 = none := by decide

/-- Beispiel: 31 gezählte Tage in einem Monat mit 30 Tagen sind unmöglich. -/
example : monatsAbgabeCent 22600 31 30 = none := by decide

/-- Befund Schwelle, 31 Tage: 15 Tage sind zu wenig (2 · 15 = 30 < 31), 16 Tage ergeben den vollen Betrag. -/
theorem halbe_schwelle_31 :
    monatsAbgabeCent 31000 15 31 = some 15000 ∧ monatsAbgabeCent 31000 16 31 = some 31000 := by
  decide

/-- Ist zumindest die Hälfte der Tage erreicht, ist der Betrag voll (§ 23 Abs 2 erster Satz). -/
theorem monatsAbgabe_voll (b t n : Nat) (hn : 28 ≤ n) (hn' : n ≤ 31) (ht : t ≤ n) (h : n ≤ 2 * t) :
    monatsAbgabeCent b t n = some b := by
  unfold monatsAbgabeCent
  rw [ite_eq_right (by omega), ite_eq_left h]

/-- Die Abgabe für einen Monat ist nie höher als der Monatsbetrag. -/
theorem monatsAbgabe_le (b t n x : Nat) (h : monatsAbgabeCent b t n = some x) : x ≤ b := by
  unfold monatsAbgabeCent at h
  split at h
  · cases h
  split at h
  · cases h; exact Nat.le_refl b
  split at h
  · cases h
    exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm n b]
      exact Nat.mul_le_mul (Nat.le_refl b) (by omega))
  · cases h

end AustrianLawLean.NOeWettG
