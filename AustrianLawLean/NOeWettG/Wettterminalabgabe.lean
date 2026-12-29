import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Wettgesetz: Wettterminalabgabe (§§ 21 bis 23, § 30 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20001287 (NÖ Wettgesetz), geltende Fassung am
29. Dezember 2026. Der vierte Abschnitt (Abgabe) tritt nach § 30 Abs 2 am 1. Jänner 2021 in Kraft.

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
  Das Modell schneidet Cent ab (`monatsAbgabeCent`). Ob kaufmännisch gerundet wird, ist `offen`.
* **Kalendertage.** Gezählt werden Kalendertage, in denen das Terminal aufgestellt oder in Betrieb genommen war. Das Modell nimmt die Zahl als Eingabe.
* **Frist.** § 23 Abs 3 nennt den 15. Tag, ohne zu sagen, was geschieht, wenn er auf einen Samstag, Sonntag oder
  Feiertag fällt. Das Modell gibt den 15. Tag an und sagt nichts über eine Verschiebung (`abrechnungsFrist`).
  Die Verschiebung hängt vom Verfahrensrahmen ab, den das Modell nicht kennt: `offen`.

## Geltungsbeginn

Die Abgabe gilt nach § 30 Abs 2 ab dem 1. Jänner 2021 (`abgabeAb`). Vor diesem Tag gibt das Modell
keine Abgabe an: `abgabeGilt` ist dann falsch. Das ist der Wortlaut des § 30 Abs 2, nicht eine Aussage über Terminals,
die vor 2021 aufgestellt waren (die Übergangsregel des § 31 Abs 1 bis 7 ist nicht modelliert).

## Befunde

* **Die Abgabe ist eine Schwelle, kein Mittel.** Bei einem Monat mit 30 Tagen und 15 Betriebstagen ist die volle Abgabe fällig,
  bei 14 Tagen nur 14/30 davon. Bei einem Monat mit 31 Tagen liegt die Schwelle bei 16 Tagen (2 · 15 = 30 < 31).
  Die Schwelle ist „zumindest die Hälfte“, also `2 · tage ≥ monatsTage` (siehe `halbe_schwelle_31`).
* **Der Betrag hängt am Jahr.** Dieselbe Anzahl Tage ergibt im Jahr 2026 und im Jahr 2027 verschiedene Beträge, weil § 22 Abs 2
  valorisiert. Ohne Eingabe des Betrags gibt es keine Euro-Aussage.

## Nicht modelliert

* § 21 Abs 2 bis 4 (Zweckbindung, Aufteilung zwischen Land und Gemeinden durch Verordnung, Anrechnung, Verordnung mit rückwirkender Kraft):
  Verteilung des Ertrags, keine Rechtsfolge für die Abgabepflichtigen.
* § 22 Abs 4 (Haftung der Inhaberin oder des Inhabers der Räumlichkeiten zur ungeteilten Hand): eine Haftungsregel, nicht modelliert.
* § 23 Abs 3 (Frist, Verschiebung bei Wochenende oder Feiertag): siehe ‚Lesarten‘.
* § 31 (Übergangsbestimmungen, 18 Monate, Bekanntgabe bis 15. November 2020): Vorgänge vor 2021, nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeWettG

open AustrianLawLean.Grundlagen

/-- Die Abgabe gilt ab dem 1. Jänner 2021 (§ 30 Abs 2). -/
def abgabeAb : Datum := { jahr := 2021, monat := 1, tag := 1 }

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

/-- Eingaben mit mehr Tagen als im Monat (`tage > monatsTage`) sind unmöglich; die Funktion prüft das nicht und gibt dann den
    vollen Betrag aus (`offen`, der Aufrufer muss es ausschließen).
    Abgabe für einen Kalendermonat und ein Terminal in Cent (§ 23 Abs 2).
    `betragCent`: Monatsbetrag in Cent (Eingabe, siehe Kopf); `tage`: Kalendertage in Betrieb;
    `monatsTage`: Kalendertage des Monats. Zumindest die Hälfte der Tage (`monatsTage ≤ 2 * tage`):
    voller Betrag. Sonst anteilig, abgeschnitten (Lesart der Rundung, siehe Kopf). -/
def monatsAbgabeCent (betragCent tage monatsTage : Nat) : Nat :=
  if monatsTage ≤ 2 * tage then betragCent else betragCent * tage / monatsTage

/-- Abgabe am Monat `stichtag` in Cent: `none`, wenn die Abgabe an diesem Tag nicht gilt (vor dem 1. Jänner 2021). -/
def monatsAbgabeAm (stichtag : Datum) (betragCent tage monatsTage : Nat) : Option Nat :=
  if abgabeGilt stichtag then some (monatsAbgabeCent betragCent tage monatsTage) else none

/-- Frist der Abrechnung (§ 23 Abs 3): der 15. des zweitfolgenden Kalendermonats, also der Tag des Wortlauts, nicht ein Fristende.
    Ob ein Wochenende oder ein Feiertag verschiebt, ist nicht geregelt und daher `offen`; das Modell gibt keine Verschiebung an. -/
def abrechnungsFrist (monat : Datum) : Datum :=
  let e := Datum.plusMonate { monat with tag := 1 } 2
  { e with tag := 15 }

/-! ## Sätze und Beispiele -/

/-- Beispiel: Die Abgabe gilt am 1. Jänner 2021 und nicht am 31. Dezember 2020. -/
example : abgabeGilt { jahr := 2021, monat := 1, tag := 1 } = true := by decide
example : abgabeGilt { jahr := 2020, monat := 12, tag := 31 } = false := by decide

/-- Beispiel Stichtag: vor dem 1. Jänner 2021 keine Abgabe, danach die volle Monatsabgabe. -/
example : monatsAbgabeAm { jahr := 2020, monat := 12, tag := 1 } 22600 15 30 = none := by decide
example : monatsAbgabeAm { jahr := 2021, monat := 1, tag := 1 } 22600 15 30 = some 22600 := by decide

/-- Beispiel Valorisierung: 2026 sind es 226 Euro (Anmerkung des RIS, nicht Gesetzestext). -/
example : anmerkungsBetrag 2026 = some 226 := by decide

/-- Beispiel Abrechnungsfrist: Abrechnung für Mai 2027 bis 15. Juli 2027. -/
example : abrechnungsFrist { jahr := 2027, monat := 5, tag := 1 } = { jahr := 2027, monat := 7, tag := 15 } := by
  decide

/-- Beispiel Jahreswechsel: Abrechnung für November 2026 bis 15. Jänner 2027. -/
example : abrechnungsFrist { jahr := 2026, monat := 11, tag := 1 } = { jahr := 2027, monat := 1, tag := 15 } := by
  decide

/-- Beispiel Schwelle, 30 Tage: 15 Tage ergeben den vollen Monatsbetrag, 14 Tage nur einen Teil. -/
example : monatsAbgabeCent 22600 15 30 = 22600 := by decide
example : monatsAbgabeCent 22600 14 30 = 10546 := by decide

/-- Befund Schwelle, 31 Tage: 15 Tage sind zu wenig (2 · 15 = 30 < 31), 16 Tage ergeben den vollen Betrag. -/
theorem halbe_schwelle_31 :
    monatsAbgabeCent 22600 15 31 = 10935 ∧ monatsAbgabeCent 22600 16 31 = 22600 := by
  decide

/-- Ist zumindest die Hälfte der Tage erreicht, ist der Betrag voll (§ 23 Abs 2 erster Satz). -/
theorem monatsAbgabe_voll (b t n : Nat) (h : n ≤ 2 * t) : monatsAbgabeCent b t n = b := by
  unfold monatsAbgabeCent
  simp [h]

/-- Bei weniger als der Hälfte der Tage ist der Betrag nie höher als der Monatsbetrag (Tage höchstens ein Monat). -/
theorem monatsAbgabe_le (b t n : Nat) (h : t ≤ n) : monatsAbgabeCent b t n ≤ b := by
  unfold monatsAbgabeCent
  split
  · exact Nat.le_refl b
  · exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm n b]
      exact Nat.mul_le_mul (Nat.le_refl b) h)

end AustrianLawLean.NOeWettG
