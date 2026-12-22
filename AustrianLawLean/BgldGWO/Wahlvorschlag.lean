import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GemeindeWahl.Gemeinsam

/-!
# Burgenländische Gemeindewahlordnung 1992: Stichtag, Frist und Unterschriften der Wahlvorschläge (§§ 3, 31 GWO Bgld)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 1992 –
GWO Bgld (Gesetzesnummer `10000304`). Dokumentnummern (NOR): § 3 `LBG40018466`, § 31 `LBG40027753`, § 41 `LBG40024279`,
§ 106 `LBG12004473`, § 110 `LBG40028847`.

**Gilt ab 19. Februar 2025** (`giltAb`). Das ist der Beginn der jüngsten hier verwendeten Fassung (§ 31, LGBl. Nr. 10/2025; § 110
Abs 13); § 3 gilt seit 1. Jänner 2017, § 106 seit 1. Juli 1992. Wahlen mit einem Wahltag davor sind nicht erfasst
(`Einbringung.vorGiltAb`, `stichtagZulaessig` ist `offen`). Die Unterschriftenzahl (`unterschriftenMinimum`) hat keinen Wahltag und
gilt für die Fassung.

Zitate:
* **§ 3 Abs 2 Z 2 GWO Bgld:** „den Stichtag; dieser muß mindestens zwölf Wochen vor dem Wahltag liegen. Er darf aber nicht vor dem
  Tag der Wahlausschreibung liegen;“
* **§ 31 Abs 2 GWO Bgld (Satz 1):** „Die wahlwerbenden Parteien haben ihre Wahlvorschläge für die Wahl des Gemeinderates spätestens
  am 58. Tage vor dem Wahltag bis 13 Uhr der Gemeindewahlbehörde vorzulegen.“
* **§ 31 Abs 3 GWO Bgld:** „Jeder Wahlvorschlag muß in Gemeinden bis zu 500 Wahlberechtigten von wenigstens 5, in Gemeinden von
  501 bis 1000 Wahlberechtigten von wenigstens 10, in Gemeinden von 1001 bis 2000 Wahlberechtigten von wenigstens 15, in Gemeinden
  von 2001 bis 3000 Wahlberechtigten von wenigstens 20 und in Gemeinden von mehr als 3000 Wahlberechtigten von wenigstens 30
  Wahlberechtigten unterzeichnet sein.“
* **§ 106 Abs 1 GWO Bgld:** „Der Beginn und der Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Samstage, Sonntage,
  Feiertage oder den Karfreitag nicht behindert. Fällt das Ende der Frist auf einen solchen Tag, ist der nächste Werktag als
  letzter Tag der Frist anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 22. Dezember 2026 im RIS beim VfGH und beim VwGH mit der Normbezeichnung ‚GdWO Bgld‘ abgefragt (siehe
`BgldGWO.Wahlrecht`): Keine der gelisteten Entscheidungen nennt § 31 oder § 106 in der Normbezeichnung. Ob § 106 Abs 1 eine vom
Wahltag zurückgerechnete Frist verschiebt, ist in keiner gelesenen Stelle entschieden. Die Modelle dieser Datei beruhen daher auf dem
Gesetzeswortlaut und den genannten Lesarten.

## Befunde

* **Die Unterschriftenzahl hängt an der Zahl der Wahlberechtigten (`bgld_unterschriften_grenzen`):** 5, 10, 15, 20 oder 30
  Unterschriften; bei 500 Wahlberechtigten genügen fünf, bei 501 sind zehn nötig.
* **Fällt der 58. Tag auf einen freien Tag, ist die Zeit bis zum nächsten Werktag offen (`bgld_frist_karfreitag`,
  `bgld_einbringung_grenzen`; allgemein bewiesen ist nur ‚nie früher‘, `fristEnde_nie_frueher`):** Anders als in Salzburg und in der
  Steiermark sagt § 106 Abs 1, dass bei einem Fristende auf einem freien Tag der nächste Werktag als letzter Tag gilt. Für die Wahl am
  23. Mai 2027 ist der 58. Tag davor Karfreitag, der 26. März. Wer bis dahin vorlegt (bis 13 Uhr), ist sicher rechtzeitig; vom
  27. März bis Dienstag, 30. März (dort bis 13 Uhr), ist es offen; danach verspätet.
* **Stichtag (`bgld_stichtag_grenzen`):** mindestens 84 Tage vor dem Wahltag und nicht vor dem Tag der Wahlausschreibung.

## Annahmen (Lesarten)

(1) „bis 13 Uhr“: die Uhrzeit ist nicht erfasst; am 58. Tag (und am verschobenen Tag) ist sie offen. (2) „am 58. Tage vor dem
Wahltag“ zählt Kalendertage. (3) Ob § 106 Abs 1 die vom Wahltag zurückgerechnete Frist des § 31 Abs 2 verschiebt, ist offen, und das
Modell rechnet beide Enden. **Lesart A:** § 106 Abs 1 spricht von jeder „in diesem Gesetz vorgesehenen Frist“ und damit auch von dieser; das Ende
rückt auf den nächsten Werktag. **Lesart B:** Eine Rückwärtsfrist („spätestens am 58. Tage vor dem Wahltag“) sichert der Behörde
Zeit; sie rückt nicht nach hinten, und der 58. Tag bleibt der letzte. (4) „Wahlberechtigte“ in § 31 Abs 3 ist eine Tatsache. (5) Die
Gültigkeit der einzelnen Unterschrift wird nicht geprüft. (6) Der Wahltag entscheidet über die anwendbare Fassung.

## Nicht modelliert

Die öffentliche Aufforderung (§ 31 Abs 1), Inhalt und Zustimmungserklärungen des Wahlvorschlags (§ 31 Abs 4 und 5), die Folge,
wenn kein gültiger Vorschlag vorliegt (§ 31 Abs 6), die Prüfung und die Behebung von Mängeln der eingelangten Wahlvorschläge: „Diese
Mängel müssen spätestens am 44. Tage vor dem Wahltag bis 13 Uhr behoben sein.“ (§ 41 Abs 1, eine eigene Rückwärtsfrist mit
eigener Verbesserung), Wahltag und engere Wahl (§ 3 Abs 2 Z 1 und 3), § 106 Abs 2 und 3 (Verweis auf
§ 32 AVG, Postenlauf), die Verlautbarung (§ 3 Abs 4). Übergangsrecht: § 110 Abs 3 (Wiederholung von Wahlverfahren von vor 1992);
das Modell bildet nur die Fassung vom 18. Dezember 2026 ab.

Außerdem nicht modelliert: Wahlbehörden, Wählerverzeichnis, Wahlkarten, Wahlhandlung, Stimmenermittlung, Anfechtung und alle übrigen hier nicht genannten
Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 31, 106 GWO Bgld (Stichtag, Frist 58 Tage mit Verschiebung, Unterschriften) | `bgld_frist_karfreitag`, `fristEnde_nie_frueher`, `bgld_stichtag_grenzen`

namespace AustrianLawLean.BgldGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GemeindeWahl

/-- Beginn der jüngsten verwendeten Fassung (§ 31, LGBl. Nr. 10/2025). -/
def giltAb : Datum := ⟨2025, 2, 19⟩

/-- Mindestzahl der Unterschriften nach § 31 Abs 3 (Stufen nach der Zahl der Wahlberechtigten). -/
def unterschriftenMinimum (wahlberechtigte : Nat) : Nat :=
  if wahlberechtigte ≤ 500 then 5
  else if wahlberechtigte ≤ 1000 then 10
  else if wahlberechtigte ≤ 2000 then 15
  else if wahlberechtigte ≤ 3000 then 20
  else 30

/-- § 31 Abs 3: Der Wahlvorschlag ist mit genug Unterschriften versehen. -/
def unterschriftenGenug (wahlberechtigte unterschriften : Nat) : Bool :=
  decide (unterschriftenMinimum wahlberechtigte ≤ unterschriften)

/-- Der rechnerische Fristtag nach § 31 Abs 2: der 58. Tag vor dem Wahltag (Lesart B). -/
def fristTag (wahltag : Datum) : Datum :=
  Datum.ofTag (Datum.toTag wahltag - 58)

/-- Das nach § 106 Abs 1 verschobene Ende (Lesart A): der 58. Tag vor dem Wahltag; fällt er auf einen Samstag, Sonntag, Feiertag
    oder den Karfreitag, der nächste Werktag. Die Liste der freien Tage ist die des § 126 Abs 2 ZPO (`Regel.zpo126`, ohne den
    24. Dezember), sie deckt sich mit § 106 Abs 1. -/
def fristEnde (wahltag : Datum) : Datum :=
  Datum.ofTag (Fristende.Regel.zpo126.verschiebe Fristende.argKalender true (Datum.toTag wahltag - 58))

/-- Ergebnis der Einbringung nach § 31 Abs 2. Die Uhrzeit (13 Uhr) ist nicht erfasst. -/
inductive Einbringung where
  /-- Wahltag vor `giltAb`: nicht erfasst. -/
  | vorGiltAb
  /-- Vor dem 58. Tag: nach beiden Lesarten rechtzeitig. -/
  | rechtzeitig
  /-- Am 58. Tag: bis 13 Uhr rechtzeitig, die Uhrzeit ist nicht erfasst. -/
  | amFristtagUhrzeitOffen
  /-- Nach dem 58. Tag, aber höchstens am nach § 106 Abs 1 verschobenen Tag: hängt an der Lesart (und dort an der Uhrzeit). -/
  | verschiebungOffen
  /-- Nach dem verschobenen Tag: nach beiden Lesarten verspätet. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 31 Abs 2 mit § 106 Abs 1: Einbringung bis zum 58. Tag vor dem Wahltag. -/
def einbringung (wahltag eingang : Datum) : Einbringung :=
  if Datum.lt wahltag giltAb then .vorGiltAb
  else if Datum.lt (fristEnde wahltag) eingang then .verspaetet
  else if Datum.lt (fristTag wahltag) eingang then .verschiebungOffen
  else if decide (eingang = fristTag wahltag) then .amFristtagUhrzeitOffen
  else .rechtzeitig

/-- § 3 Abs 2 Z 2: Der Stichtag liegt mindestens zwölf Wochen (84 Tage) vor dem Wahltag und nicht vor dem Tag der Wahlausschreibung.
    Für einen Wahltag vor `giltAb` `offen`. -/
def stichtagZulaessig (ausschreibung stichtag wahltag : Datum) : Wertung :=
  abInkrafttreten giltAb wahltag
    (ofBool (Datum.le ausschreibung stichtag && decide (Datum.toTag stichtag + 84 ≤ Datum.toTag wahltag)))

/-! ## Sätze -/

/-- **Satz (Unterschriften, § 31 Abs 3):** Mehr Wahlberechtigte verlangen nie weniger Unterschriften. -/
theorem unterschriftenMinimum_monoton {a b : Nat} (hab : a ≤ b) :
    unterschriftenMinimum a ≤ unterschriftenMinimum b := by
  unfold unterschriftenMinimum
  repeat' split
  all_goals omega

/-- **Satz (Stufen, § 31 Abs 3):** An jeder Stufengrenze gilt der niedrigere Wert bis zur Grenze, der höhere ab der nächsten Zahl. -/
theorem bgld_unterschriften_grenzen :
    unterschriftenMinimum 500 = 5 ∧ unterschriftenMinimum 501 = 10 ∧ unterschriftenMinimum 1000 = 10 ∧
    unterschriftenMinimum 1001 = 15 ∧ unterschriftenMinimum 2000 = 15 ∧ unterschriftenMinimum 2001 = 20 ∧
    unterschriftenMinimum 3000 = 20 ∧ unterschriftenMinimum 3001 = 30 := by
  decide

/-- **Satz (Frist an einem Werktag, § 31 Abs 2):** Für die Wahl am 14. März 2027 endet die Frist am Freitag, 15. Jänner 2027. -/
theorem bgld_frist_werktag : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 1, 15⟩ := by
  decide +kernel

/-- **Satz (Frist am Karfreitag, § 106 Abs 1):** Für die Wahl am 23. Mai 2027 ist der 58. Tag davor der Karfreitag (26. März);
    nach Lesart A endet die Frist am Dienstag nach Ostern. -/
theorem bgld_frist_karfreitag :
    fristTag ⟨2027, 5, 23⟩ = ⟨2027, 3, 26⟩ ∧ fristEnde ⟨2027, 5, 23⟩ = ⟨2027, 3, 30⟩ := by
  decide +kernel

/-- **Satz (nie früher, § 106 Abs 1):** Für jeden Wahltag liegt das verschobene Ende, aus dem `fristEnde` das Datum macht, nicht
    vor dem 58. Tag davor. -/
theorem fristEnde_nie_frueher (wahltag : Datum) :
    ∃ tag, Datum.toTag wahltag - 58 ≤ tag ∧ fristEnde wahltag = Datum.ofTag tag :=
  ⟨_, Fristende.verschiebeP_nie_frueher _ _ _, rfl⟩

/-- **Satz (Einbringung an den Grenzen):** An einem Werktag (Wahl am 14. März 2027) sind die Ausgänge vor, am und nach dem 58. Tag
    rechtzeitig, Uhrzeit offen und verspätet. Am Karfreitag (Wahl am 23. Mai 2027): der Tag davor rechtzeitig, der Karfreitag
    Uhrzeit offen, die Tage bis zum Dienstag nach Ostern offen, danach verspätet. Vor `giltAb` nicht erfasst. -/
theorem bgld_einbringung_grenzen :
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 14⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 15⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 16⟩ = .verspaetet ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 25⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 26⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 27⟩ = .verschiebungOffen ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 29⟩ = .verschiebungOffen ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 30⟩ = .verschiebungOffen ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 31⟩ = .verspaetet ∧
    einbringung ⟨2025, 2, 18⟩ ⟨2024, 12, 1⟩ = .vorGiltAb ∧
    einbringung ⟨2025, 2, 19⟩ ⟨2024, 12, 1⟩ = .rechtzeitig := by
  decide +kernel

/-- **Satz (Stichtag, § 3 Abs 2 Z 2):** Der 84. Tag vor dem Wahltag ist zulässig, der 83. nicht, und auch der 84. nicht, wenn er vor
    der Ausschreibung liegt. -/
theorem bgld_stichtag_grenzen :
    stichtagZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 20⟩ ⟨2027, 3, 14⟩ = .ja ∧
    stichtagZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 21⟩ ⟨2027, 3, 14⟩ = .nein ∧
    stichtagZulaessig ⟨2026, 12, 21⟩ ⟨2026, 12, 20⟩ ⟨2027, 3, 14⟩ = .nein ∧
    stichtagZulaessig ⟨2024, 11, 1⟩ ⟨2024, 11, 2⟩ ⟨2025, 2, 18⟩ = .offen ∧
    stichtagZulaessig ⟨2024, 11, 1⟩ ⟨2024, 11, 2⟩ ⟨2025, 2, 19⟩ = .ja := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterschriftenGenug 501 9 = false := by decide
example : unterschriftenGenug 501 10 = true := by decide
example : unterschriftenGenug 3001 29 = false := by decide
example : unterschriftenGenug 3001 30 = true := by decide
example : ∃ tag, Datum.toTag ⟨2027, 5, 23⟩ - 58 ≤ tag ∧ fristEnde ⟨2027, 5, 23⟩ = Datum.ofTag tag := fristEnde_nie_frueher _

/-- Der Stichtag darf auf den Tag der Wahlausschreibung fallen: Er darf nur „nicht vor“ ihm liegen (§ 3 Abs 2 Z 2). -/
example : stichtagZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 3, 14⟩ = .ja := by decide +kernel

end AustrianLawLean.BgldGWO.Wahlvorschlag
