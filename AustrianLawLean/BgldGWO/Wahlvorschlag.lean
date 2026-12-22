import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländische Gemeindewahlordnung 1992: Stichtag, Frist und Unterschriften der Wahlvorschläge (§§ 3, 31 GWO Bgld)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 1992 –
GWO Bgld (Gesetzesnummer `10000304`). Dokumentnummern (NOR): § 3 `LBG40018466`, § 31 `LBG40027753`, § 106 `LBG12004473`.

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

Am 22. Dezember 2026 im RIS mit der Normbezeichnung „GdWO Bgld 1992“ abgefragt: beim VwGH vier Treffer (zwei Entscheidungen),
beim VfGH 30 Trefferzeilen (Entscheidungstexte und Rechtssätze). Vom VfGH wurden vier Rechtssätze gelesen (keiner zu § 106), keine Volltexte; die übrigen Treffer sind
**nicht** gelesen. Die vier gelesenen
Rechtssätze entscheiden nicht, ob § 106 Abs 1 eine vom Wahltag zurückgerechnete Frist verschiebt. Die Modelle
dieser Datei beruhen daher auf dem Gesetzeswortlaut und den genannten Lesarten.

## Befunde

* **Die Unterschriftenzahl hängt an der Zahl der Wahlberechtigten (`unterschriften_grenzen`):** 5, 10, 15, 20 oder 30 Unterschriften;
  bei 500 Wahlberechtigten genügen fünf, bei 501 sind zehn nötig.
* **Die 58-Tage-Frist rückt auf den nächsten Werktag (Beispiel `frist_karfreitag`; allgemein bewiesen ist nur ‚nie früher‘, `fristEnde_nie_frueher`):** Anders als in Salzburg und in
  der Steiermark verschiebt § 106 Abs 1 das Ende. Für die Wahl am 23. Mai 2027 ist der 58. Tag davor Karfreitag, der 26. März; wegen
  des Ostermontags endet die Frist erst am Dienstag, 30. März 2027. Die Uhrzeit (13 Uhr) am letzten Tag ist nicht erfasst.
* **Stichtag (`stichtag_grenzen`):** mindestens 84 Tage vor dem Wahltag und nicht vor dem Tag der Wahlausschreibung.

## Annahmen (Lesarten)

(1) „bis 13 Uhr“ am letzten Tag: die Uhrzeit ist nicht erfasst, der letzte Tag ist ein eigener Ausgang. (2) „am 58. Tage vor dem
Wahltag“ zählt Kalendertage. (3) § 106 Abs 1 (er gilt für jede in diesem Gesetz vorgesehene Frist) wird auch auf die vom Wahltag
zurückgerechnete Frist des § 31 Abs 2 angewandt. (4) „Wahlberechtigte“ in § 31 Abs 3 ist eine Tatsache. (5) Die Gültigkeit der
einzelnen Unterschrift wird nicht geprüft.

## Nicht modelliert

Die öffentliche Aufforderung (§ 31 Abs 1), Inhalt und Zustimmungserklärungen des Wahlvorschlags (§ 31 Abs 4 und 5), die Folge,
wenn kein gültiger Vorschlag vorliegt (§ 31 Abs 6), Wahltag und engere Wahl (§ 3 Abs 2 Z 1 und 3), § 106 Abs 2 und 3 (Verweis auf
§ 32 AVG, Postenlauf), die Verlautbarung (§ 3 Abs 4). Übergangsrecht: § 110 Abs 3 (Wiederholung von Wahlverfahren von vor 1992);
das Modell bildet nur die Fassung vom 18. Dezember 2026 ab.

Außerdem nicht modelliert: Wahlbehörden, Wählerverzeichnis, Wahlkarten, Wahlhandlung, Stimmenermittlung, Anfechtung und alle übrigen hier nicht genannten
Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 31, 106 GWO Bgld (Stichtag, Frist 58 Tage mit Verschiebung, Unterschriften) | `frist_karfreitag`, `fristEnde_nie_frueher`, `stichtag_grenzen`

namespace AustrianLawLean.BgldGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen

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

/-- Letzter Tag der Frist nach § 31 Abs 2 in Verbindung mit § 106 Abs 1: der 58. Tag vor dem Wahltag; fällt er auf einen Samstag,
    Sonntag, Feiertag oder den Karfreitag, der nächste Werktag (Lesart 3). Die Liste der freien Tage ist die des § 126 Abs 2 ZPO
    (`Regel.zpo126`, ohne den 24. Dezember), sie deckt sich mit § 106 Abs 1. -/
def fristEnde (wahltag : Datum) : Datum :=
  Datum.ofTag (Fristende.Regel.zpo126.verschiebe Fristende.argKalender true (Datum.toTag wahltag - 58))

/-- Ergebnis der Einbringung nach § 31 Abs 2. Die Uhrzeit des letzten Tages ist nicht erfasst. -/
inductive Einbringung where
  | rechtzeitig
  | amFristtagUhrzeitOffen
  | verspaetet
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Einbringung bis zum 58. Tag vor dem Wahltag. -/
def einbringung (wahltag eingang : Datum) : Einbringung :=
  if Datum.lt (fristEnde wahltag) eingang then .verspaetet
  else if decide (eingang = fristEnde wahltag) then .amFristtagUhrzeitOffen
  else .rechtzeitig

/-- § 3 Abs 2 Z 2: Der Stichtag liegt mindestens zwölf Wochen (84 Tage) vor dem Wahltag und nicht vor dem Tag der Wahlausschreibung. -/
def stichtagZulaessig (ausschreibung stichtag wahltag : Datum) : Bool :=
  Datum.le ausschreibung stichtag && decide (Datum.toTag stichtag + 84 ≤ Datum.toTag wahltag)

/-! ## Sätze -/

/-- **Satz (Unterschriften, § 31 Abs 3):** Mehr Wahlberechtigte verlangen nie weniger Unterschriften. -/
theorem unterschriftenMinimum_monoton {a b : Nat} (hab : a ≤ b) :
    unterschriftenMinimum a ≤ unterschriftenMinimum b := by
  unfold unterschriftenMinimum
  repeat' split
  all_goals omega

/-- **Satz (Stufen, § 31 Abs 3):** An jeder Stufengrenze gilt der niedrigere Wert bis zur Grenze, der höhere ab der nächsten Zahl. -/
theorem unterschriften_grenzen :
    unterschriftenMinimum 500 = 5 ∧ unterschriftenMinimum 501 = 10 ∧ unterschriftenMinimum 1000 = 10 ∧
    unterschriftenMinimum 1001 = 15 ∧ unterschriftenMinimum 2000 = 15 ∧ unterschriftenMinimum 2001 = 20 ∧
    unterschriftenMinimum 3000 = 20 ∧ unterschriftenMinimum 3001 = 30 := by
  decide

/-- **Satz (Frist an einem Werktag, § 31 Abs 2):** Für die Wahl am 14. März 2027 endet die Frist am Freitag, 15. Jänner 2027. -/
theorem frist_werktag : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 1, 15⟩ := by
  decide +kernel

/-- **Satz (Frist am Karfreitag, § 106 Abs 1):** Für die Wahl am 23. Mai 2027 ist der 58. Tag davor der Karfreitag (26. März);
    die Frist endet am Dienstag nach Ostern. -/
theorem frist_karfreitag :
    Datum.ofTag (Datum.toTag ⟨2027, 5, 23⟩ - 58) = ⟨2027, 3, 26⟩ ∧ fristEnde ⟨2027, 5, 23⟩ = ⟨2027, 3, 30⟩ := by
  decide +kernel

/-- **Satz (nie früher, § 106 Abs 1):** Für jeden Wahltag liegt das verschobene Ende, aus dem `fristEnde` das Datum macht, nicht
    vor dem 58. Tag davor. -/
theorem fristEnde_nie_frueher (wahltag : Datum) :
    ∃ tag, Datum.toTag wahltag - 58 ≤ tag ∧ fristEnde wahltag = Datum.ofTag tag :=
  ⟨_, Fristende.verschiebeP_nie_frueher _ _ _, rfl⟩

/-- **Satz (An einem Werktag bleibt es beim 58. Tag):** Am Freitag, 15. Jänner 2027, wird nichts verschoben. -/
theorem frist_werktag_unverschoben :
    fristEnde ⟨2027, 3, 14⟩ = Datum.ofTag (Datum.toTag ⟨2027, 3, 14⟩ - 58) := by
  decide +kernel

/-- **Satz (Einbringung an den Grenzen):** Die drei Ausgänge an einem Werktag und am verschobenen Ende. -/
theorem einbringung_grenzen :
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 14⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 15⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 16⟩ = .verspaetet ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 29⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 30⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 31⟩ = .verspaetet := by
  decide +kernel

/-- **Satz (Stichtag, § 3 Abs 2 Z 2):** Der 84. Tag vor dem Wahltag ist zulässig, der 83. nicht, und auch der 84. nicht, wenn er vor
    der Ausschreibung liegt. -/
theorem stichtag_grenzen :
    stichtagZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 20⟩ ⟨2027, 3, 14⟩ = true ∧
    stichtagZulaessig ⟨2026, 12, 1⟩ ⟨2026, 12, 21⟩ ⟨2027, 3, 14⟩ = false ∧
    stichtagZulaessig ⟨2026, 12, 21⟩ ⟨2026, 12, 20⟩ ⟨2027, 3, 14⟩ = false := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterschriftenGenug 501 9 = false := by decide
example : unterschriftenGenug 501 10 = true := by decide
example : unterschriftenGenug 3001 29 = false := by decide
example : unterschriftenGenug 3001 30 = true := by decide
example : ∃ tag, Datum.toTag ⟨2027, 5, 23⟩ - 58 ≤ tag ∧ fristEnde ⟨2027, 5, 23⟩ = Datum.ofTag tag := fristEnde_nie_frueher _

end AustrianLawLean.BgldGWO.Wahlvorschlag
